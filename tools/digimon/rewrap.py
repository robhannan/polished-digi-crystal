#!/usr/bin/env python3
"""Rewrap dialogue and signs to fill the 144 pixels of a message box in the narrow font.

Usage: python3 tools/digimon/rewrap.py [--write] [--list REASON] [--diff N] [FILE...]

Without --write, this only prints a summary. Lines are filled as far as they go, and
paragraphs that stop in the middle of a sentence are joined with the next one and laid
out again. Names and numbers count as the widest they can be. A paragraph or a break
that looks deliberate is left as it is; --list shows those with the given reason.
"""

import argparse
import random
import re
import subprocess
from collections import Counter

import text_width
from roster import WIDE_RE, read, width as old_width, write

MAX_WIDTH = text_width.MAX_WIDTH
OLD_LENGTH = 18  # how many letters fit when the text was written
OLD_NAME = 10  # a guess at how long the writers took a name to be
EARLY = 96  # a line shorter than this looks broken too early
PAGE = 2  # lines in a message box

# Text for message boxes. The rest of data and engine is menus, descriptions and battle messages.
FOLDERS = ('maps', 'data/phone/text', 'data/text/common.asm', 'data/text/std_text.asm',
	'data/battle_tower/trainer_text.asm')
AUTOMATIC = 'data/text/common.asm'  # messages here with names in them wrap while they print, where they need to

LABEL = re.compile(r'(\.?\w+(?:\.\w+)?)::?(?=\s|$)|(\.\w+)$')
STRING = re.compile(r'(text|line|cont|para)[ \t]+"([^"]*)"$')
PRINTS = re.compile(r'(text|line|cont|para|wrap|next1?|page|done|prompt|text_\w+)\b')
CONDITION = re.compile(r'(if|elif|else|endc)\b')
# An entry of a department store or tower directory, and the rest of it on the next line
FLOOR = re.compile(r'\dF:? ')
INDENTED = re.compile(r' {2,}(?=\S)')
VALUES = ('text_ram', 'text_decimal', 'text_today')

SENTENCE_END = re.compile(r'(?<!Prof)(?<!Mr)(?<!Mrs)(?<!Dr)(?<!Mt)(?<!Lt)([.!?…:]["”\')]*|[♪♥]|8-\))$')
CLAUSE_END = re.compile(r'([,;]["”\')]*|--)$')
CONJUNCTION = re.compile(r'(and|but|or|so|because|if|when|while|why|how|what|that|who|which|where|than|without|to|for|with|by|as)$')
# A sentence can't stop after one of these
DANGLING = re.compile(r"(?:^| |--)(the|a|an|of|to|in|at|on|for|from|with|by|your|my|our|his|her|its|their|and|or|but|as|if"
	r"|than|without|any|some|every|other|called|into|through|between|against|is|are|was|were|has|have)$")
SPEAKER = re.compile(r"[A-Z<][\w.<>' ]{0,20}:( |$)")
LIST_ITEM = re.compile(r'[↑↓←→▲▼◀▶♂♀0-9]|[A-Z][\w\'. ]*:|[-*•] ?')

# Hyphens that end a line, whose word is not written in full anywhere else.
# Anything that is in neither set keeps its line break, and shows up under "unsure hyphen".
JOINED = set("""
	#com #mopolis abducting accidentally acknowledge acquaintance adventuring advertise affectionate allergic
	anticipation apologizes appointment archipelago arrangements audition backstroke blackglasses breathtaking
	campers capturing careless cheating chilling choosing chutney citizens cliché cliffsides coincidence companions
	composing condolences confidently conspiracy consult contribution contributions conveying deceive delirious
	delivering depths differences disadvantage disappoint disciplined dynamicpunch electrical embarassed
	encountered encouragement engineering entertained excels exceptional expectation expects expensive
	exponentially fascinated featherweight fridays gamecube generation glaceon graduates graduating grandmother
	guesswork impervious import impression individuals influenced insignificant instruction intensity introduction
	invigorated leaped materials medical medicines meditated melancholy memorable motives necessity nighttime
	numbered observation oldest outbreak overabundance overwrite palindromes paralyzing partake participates
	pedometer persevered pigtails pioneered pleasantly pointing portraits pounding preconceptions prevailed
	protagonist psychics pursuit ragecandybar rambunctious reflected refracting resulted rigorous roulette
	scrapfolio searched shortcomings silhouette sinking somberly soundboard speculate spotless stairway
	straightened stranded struggling submitted supremacy surprisingly swimsuits synchronized threatened transported
	unacceptable unbeatable uncharted uncomfortable underside undiscovered unnerve unraveling unyielding uprooted
	promote rewrite southeast understood upstanding ursaring valentine weaklings wrangling
""".split())
HYPHENATED = set("""
	#-journey #mon-themed after-school ah-dee awe-inspiring cinnabar-style data-analyzing door-shaped dragon-master
	egg-shaped exotic-looking fairy-type fire-breather fruit-bearing full-body great-great higher-level hocus-pocus
	impressive-looking jive-talking lamp-flame limited-edition mean-looking oddly-formed off-limits one-and-only
	and-only post-evolution same-gender
	scaredy-cat scary-powerful scary-strong scizor-hands serious-looking silver-colored six-pack straight-arm
	weird-colored well-disguised well-read well-trained well-trodden
""".split())

# Pages where a sentence goes on with a capital letter, which the rules can't tell from a new one
GOES_ON = tuple(line.split('/') for line in """
	Snowtop/Mountain have
	harsh,/Solar Beam
	The Rock,/Ground
	raining,/Fire-type
	boosting/Fire-type
	to use/Counter if
	to use/Metronome.
	The/Mystery of
	why/Ultra Balls
	Magnet/Train station
	money,/Battle Points
	technique,/Skill Swap
	Key/Items for
	Ice/Path and
	Tempo/Ability won't
	Underground/Path!
	Gym/Trainer and
	burnt,/Electric types
	#mon,/Edward Scizor-hands
	Shamouti/Island on
	#mon/Master is
	like, all/Fire-type
	System/Administration Service
	Communication/Center--or
	#Maniac/I can tell
	Cycling/Road without
	Lt./Surge saved
	WHEN I/ROAR!
	Bug-Catching/Contest at
""".strip().splitlines())

# Breaks between separate things that the rules can't tell apart, up to where they may change
KEEP = tuple("""
	Everyone Welcome!/Fighting Dojo
	Olivine Lighthouse/Also known
	Mt.Moon Gift Shop/Now open!
	Mt.Moon Square/Don't Litter
	Ruins of Alph/Visitors Welcome
	Relaxation Square/National Park
	Ilex Forest/Somewhere Between
	Monday, Monica/Route 40
	Tuesday, Tuscany/Route 29
	Wednesday, Wesley/Lake of Rage
	Thursday, Arthur/Route 36
	Friday, Frieda/Route 32
	Saturday, Santos/Blackthorn City
	Sunday, Sunny/Route 37
""".replace('\t', '').strip().split('\n'))


class Paragraph:
	def __init__(self, path, label, first, sign, title):
		self.path, self.label, self.first = path, label, first
		self.sign, self.title = sign, title
		self.last = first + 1  # one past the last source line
		self.rows = []  # lists of strings and (command, args)
		self.problem = None


class Rewrapper:
	def __init__(self, paths):
		self.font = text_width.Font()
		species = text_width.set_inserts(self.font)
		self.checker = text_width.Checker(self.font, species,
			self.font.widest(text_width.all_names() + [species]))
		self.paths = paths
		self.skipped, self.kept = [], []
		self.changed = []
		self.rejoined = Counter()

	# Reading

	@staticmethod
	def continuations():
		"""Find the messages that carry on with a line from another one."""
		found = set()
		for path in subprocess.check_output(['git', 'ls-files', 'engine', 'home', *FOLDERS], text=True).splitlines():
			started = False
			for line in read(path).splitlines() if path.endswith('.asm') else ():
				line = line.split(';')[0].strip()
				far = re.match(r'text_far(?:end)? (\w+)$', line)
				if far and started:
					found.add(far[1])
				if line:
					started = bool(STRING.match(line)) or line.startswith(VALUES)
		return found

	def paragraphs(self, path, source):
		"""Split a file into paragraphs of message box text."""
		found, scope, label = [], '', ''
		current, first_in_message = None, True
		commands, branch = False, False
		for i, raw in enumerate(source):
			line = raw.strip()
			match = LABEL.match(line)
			if match and not raw[:1].isspace():
				name = match[1] or match[2]
				if not name.startswith('.'):
					scope = name
				label = name if not name.startswith('.') else scope + name
				line = line[match.end():].strip()
				if current:
					current.problem = current.problem or 'runs into another label'
				current, first_in_message = None, True
			if not line or line.startswith(';'):
				continue
			string = STRING.match(line)
			name = PRINTS.match(line)
			if name and name[1] in ('text', 'para'):
				if name[1] == 'text' and current and current.rows[-1] and not isinstance(current.rows[-1][-1], str):
					pass  # more of the line after a value
				else:
					current = Paragraph(path, label, i, 'Sign' in label, name[1] == 'text')
					found.append(current)
					current.rows.append([])
					commands = branch = False
			if name and name[1] in VALUES and not current:
				# A message can start with a value
				current = Paragraph(path, label, i, 'Sign' in label, True)
				found.append(current)
				current.rows.append([])
				commands = branch = False
			if name and current:
				if name[1] in ('done', 'prompt'):
					current = None
				elif name[1] == 'text_promptbutton' or name[1] in ('text_sound', 'text_pause'):
					commands = True
				elif name[1] == 'text_end':
					current.problem = current.problem or 'continued by code'
					current = None
				elif name[1] in VALUES:
					if commands or branch or not current.rows:
						current.problem = current.problem or 'timing or condition'
					else:
						if current.rows[-1] == ['']:
							current.rows[-1].clear()
						current.rows[-1].append((name[1], line[len(name[1]):].strip()))
						current.last = i + 1
				elif name[1] == 'wrap':
					current.problem = current.problem or 'wraps while printing'
				elif not string:
					if name[1].startswith('text_'):
						current.problem = current.problem or 'continued by code'
					else:
						current.problem = current.problem or 'unusual command'
				elif commands or branch:
					current.problem = current.problem or 'timing or condition'
				else:
					if string[1] in ('line', 'cont'):
						current.rows.append([])
					elif string[1] == 'para' and current.first != i:
						current.problem = 'unusual command'
					current.rows[-1].append(string[2])
					if any(not text.strip() for text in source[current.last:i]):
						current.problem = current.problem or 'unusual command'
					current.last = i + 1
			elif CONDITION.match(line):
				branch = True
			elif not name and current:
				# Code after a message that had no end
				current.problem = current.problem or 'continued by code'
				current = None
		return found

	# Measuring

	def text_of(self, label, part):
		"""What a part of a row prints at its widest."""
		if isinstance(part, str):
			return re.sub(r'\{d:(\w+)\}', lambda m: self.checker.constant(m[1]), part)
		return self.checker.print_command(label, part[0], part[1], [])

	def width(self, label, parts):
		return self.font.width(''.join(self.text_of(label, part) for part in parts))

	def old_length(self, label, parts):
		return sum(old_width(self.text_of(label, part).replace('¯', ' ')) if isinstance(part, str)
			else OLD_NAME if part[0] == 'text_ram' else len(self.text_of(label, part)) for part in parts)

	# Hyphens

	def read_words(self, paragraphs):
		"""Find the words that are written in full, and those that have a capital within a sentence."""
		words, names, small = Counter(), Counter(), Counter()
		self.places = set()
		for p in paragraphs:
			for r, row in enumerate(p.rows):
				text = ''.join(part if isinstance(part, str) else '\0' for part in row)
				tokens = [self.clean(word) for word in re.split(r'[ ¯]|--|…', text)]
				if re.search(r'\w-$', text) or re.search(r'#-$', text):
					tokens = tokens[:-1]
				if r and self.hyphen(p.rows[r - 1]):
					tokens = tokens[1:]
				words.update(tokens)
				self.places.update(re.findall(r"(?<=[a-z] )[A-Z][\w']* [A-Z][\w']*|(?<=[a-z] )[A-Z]\w*-\w+", text))
				names.update(re.findall(r"(?<=[a-z] )[A-Z][\w']*", text))
				small.update(re.findall(r"(?<![\w'])[a-z][\w']*", text))
		self.words = set(words) | JOINED
		self.names = {name for name in names if names[name] > small[name.lower()]}
		self.dashed = {word for word in words if '-' in word} | HYPHENATED

	@staticmethod
	def clean(word):
		word = re.sub(r"^[^\w#]+|[^\w#]+$", '', word.lower())
		return re.sub(r"'s$", '', word)

	@staticmethod
	def hyphen(row):
		return row and isinstance(row[-1], str) and re.search(r'[\w#]-$', row[-1])

	def halves(self, row, after):
		left = re.split(r'[ ¯…]|--', row[-1])[-1][:-1]
		right = re.split(r'[ ¯…]|--', after[0] if isinstance(after[0], str) else '')[0]
		return left, right

	def is_split_word(self, left, right):
		"""Return whether a hyphen is only there because of the line break, or None if unknown."""
		if left.endswith('#') and right.lower().startswith('mon'):
			return True
		a, b = self.clean(left), self.clean(right)
		last, first = a.split('-')[-1], b.split('-')[0]
		if not a or not b:
			return None
		if f'{a}-{b}' in self.dashed or f'{last}-{first}' in self.dashed:
			return False
		if last + first in JOINED:
			return True
		if right[:1].isupper() or right[:1].isdigit() or right[:1] == '#':
			return False
		if last + first in self.words:
			return True
		return None

	# Wrapping

	def keeps_break(self, p, r):
		"""Return why the break after row r looks deliberate, if it does."""
		row, after = p.rows[r], p.rows[r + 1]
		text = ''.join(self.text_of(p.label, part) for part in row)
		following = ''.join(self.text_of(p.label, part) for part in after)
		if self.hyphen(row):
			split = self.is_split_word(*self.halves(row, after))
			if split is None:
				return 'unsure hyphen'
			return None
		if f'{text}/{following}'.startswith(KEEP):
			return 'layout by hand'
		title = self.is_title(p)
		if following.startswith('- '):
			return 'list'
		if LIST_ITEM.match(following) and (title or LIST_ITEM.match(text)):
			return 'list'
		word = re.match(r'\S*', following)[0]
		value = after[0] if not isinstance(after[0], str) else None
		length = OLD_NAME if value and value[0] == 'text_ram' else old_width(word)
		if any(self.old_length(p.label, other) > OLD_LENGTH for other in p.rows
				if all(isinstance(part, str) for part in other)):
			# It has been wrapped for the narrow font already
			first = [word] if isinstance(after[0], str) else [after[0]]
			early = self.width(p.label, row + [' '] + first) <= MAX_WIDTH
		else:
			early = self.old_length(p.label, row) + 1 + length <= OLD_LENGTH
		if early:
			if SENTENCE_END.search(text):
				return 'short sentence'
			if title and not re.match(r'[a-z]', following):
				return 'short line'
		return None

	def is_title(self, p):
		"""Return whether this is a heading or a name rather than sentences."""
		text = ' '.join(''.join(self.text_of(p.label, part) for part in row) for row in p.rows)
		return not SENTENCE_END.search(text) and not re.search(r"(?<![\w'’])[a-z]{4}", text)

	def splits_words(self, p):
		return any(self.hyphen(row) and self.is_split_word(*self.halves(row, after))
			for row, after in zip(p.rows, p.rows[1:]))

	def join_floors(self, p):
		"""Put each floor of a directory on one line, if it fits."""
		rows = []
		for row in p.rows:
			if (rows and all(len(parts) == 1 and isinstance(parts[0], str) for parts in (rows[-1], row))
					and FLOOR.match(rows[-1][0]) and INDENTED.match(row[0])):
				joined = [INDENTED.sub(rows[-1][0] + ' ', row[0])]
				if self.width(p.label, joined) <= MAX_WIDTH:
					rows[-1] = joined
					continue
			rows.append(row)
		return rows

	def layout(self, p):
		"""Return why a paragraph should be left alone, if it should."""
		if p.problem:
			return p.problem
		if p.path == AUTOMATIC and any(isinstance(part, str) and WIDE_RE.search(re.sub('#(mon)?', '', part))
				or not isinstance(part, str) for row in p.rows for part in row):
			return 'name in common.asm'
		texts = [''.join(self.text_of(p.label, part) for part in row) for row in p.rows]
		if any(not text.strip() for text in texts):
			return 'empty line'
		if any(text != text.strip() or '  ' in text for text in texts):
			return 'spaced text'
		if any(re.search(r'[<@]', re.sub(r'<(PLAYER|RIVAL|TRENDY|PO|KE|PK|MN|LV|ID|BOLD\w)>', '', part))
				for row in p.rows for part in row if isinstance(part, str)):
			return 'unusual character'
		return None

	def words_of(self, p, rows):
		"""Split rows into words, each a list of parts."""
		words, glue = [[]], False
		for r, row in enumerate(rows):
			if r and not glue and not str(row[0]).startswith('--'):
				words.append([])
			glue = False
			for k, part in enumerate(row):
				if not isinstance(part, str):
					words[-1].append(part)
					continue
				if k == len(row) - 1 and r + 1 < len(rows) and self.hyphen(row):
					glue = True
					left, right = self.halves(row, rows[r + 1])
					if self.is_split_word(left, right):
						part = part[:-1]
						self.rejoined[left + right] += 1
				elif k == len(row) - 1 and r + 1 < len(rows) and part.endswith('--'):
					glue = True  # there are no spaces around a dash
				first, *rest = part.split(' ')
				if first and words[-1] and isinstance(words[-1][-1], str):
					words[-1][-1] += first
				elif first:
					words[-1].append(first)
				for text in rest:
					words.append([text] if text else [])
		return words

	def fits(self, p, words):
		return self.width(p.label, self.join(words)) <= MAX_WIDTH

	@staticmethod
	def join(words):
		"""Put words next to each other again, as parts of a row."""
		parts = []
		for i, word in enumerate(words):
			for part in ([' '] if i else []) + word:
				if isinstance(part, str) and parts and isinstance(parts[-1], str):
					parts[-1] += part
				else:
					parts.append(part)
		return parts

	def wrap(self, p, words):
		"""Fill lines with words, and only break one at its hyphen if that saves a line."""
		rows = self.fill(p, words, False)
		if len(rows) > 1 and any('-' in part for word in words for part in word if isinstance(part, str)):
			broken = self.fill(p, words, True)
			if len(broken) < len(rows):
				return broken
		return rows

	def fill(self, p, words, hyphens):
		lines = [[]]
		for word in words:
			if lines[-1] and not self.fits(p, lines[-1] + [word]):
				# A dash is a place to break as well, and so is a real hyphen
				plain = len(word) == 1 and isinstance(word[0], str)
				dash = word[0].find('--') + 2 if plain else 0
				cut = word[0].find('-') + 1 if plain else 0
				if 2 < dash < len(word[0]) and self.fits(p, lines[-1] + [[word[0][:dash]]]):
					lines[-1].append([word[0][:dash]])
					word = [word[0][dash:]]
				elif hyphens and 2 < cut < len(word[0]) - 1 and word[0][cut] != '-' and self.fits(p, lines[-1] + [[word[0][:cut]]]):
					left, right = word[0][:cut - 1], word[0][cut:]
					if self.is_split_word(left, right) is False:
						lines[-1].append([word[0][:cut]])
						word = [right]
				lines.append([])
			lines[-1].append(word)
		# Give a single word on the last line some company, unless the line above would look too short
		if len(lines) > 1 and len(lines[-1]) == 1:
			moved = lines[-2][-1]
			if (not str(moved[-1]).endswith('-') and self.fits(p, [moved] + lines[-1])
					and self.width(p.label, self.join(lines[-2][:-1])) >= EARLY):
				lines[-1].insert(0, lines[-2].pop())
		return [self.join(line) for line in lines]

	def wrap_blocks(self, p, blocks):
		return [row for block in blocks for row in self.wrap(p, block)]

	def split_pages(self, p, blocks):
		"""Divide words into as few pages as possible, preferably between sentences or clauses."""
		words = [(b, word) for b, block in enumerate(blocks) for word in block]
		best = {len(words): (0, 0, [])}

		def page(i, j):
			parts = {}
			for b, word in words[i:j]:
				parts.setdefault(b, []).append(word)
			return self.wrap_blocks(p, parts.values())

		def cost(j):
			text = str(words[j - 1][1][-1])
			if j == len(words) or SENTENCE_END.search(text):
				return 0
			if CLAUSE_END.search(text):
				return 1
			after = str(words[j][1][0])
			if DANGLING.search(text) or re.match('[A-Z#]', text) and re.match('[A-Z0-9]', after):
				return 6  # in the middle of a name, or after a word like "the"
			return 2 if CONJUNCTION.match(after) and not CONJUNCTION.match(text) else 4

		for i in reversed(range(len(words))):
			options = []
			for j in range(i + 1, len(words) + 1):
				rows = page(i, j)
				if len(rows) > PAGE:
					break
				pages, total, rest = best[j]
				lonely = {1: 5, 2: 2, 3: 2}.get(j - i, 0) if j == len(words) and i else 0
				here = cost(j)
				if len(rows) == 1 and (here > 1 or re.fullmatch(r'[\w.]+:', str(rows[0][0]))):
					# Worst is a page with little more on it than who is speaking
					here += 4 if self.width(p.label, rows[0]) < EARLY else 1
				options.append((pages + 1, total + here + lonely, -j, [rows] + rest))
			pages, total, _, rest = min(options, key=lambda option: option[:3])
			best[i] = pages, total, rest
		return best[0][2]

	# Paragraphs that belong together

	def joins(self, p, q, between):
		"""Return whether a sentence goes on from p to q, or why that is doubtful."""
		if any(line.strip() for line in between) or p.label != q.label or q.title:
			return None
		if self.layout(p) or self.layout(q):
			return None
		text = ''.join(self.text_of(p.label, part) for part in p.rows[-1])
		after = ''.join(self.text_of(q.label, part) for part in q.rows[0])
		start = after.lstrip('“"\'(')
		if SENTENCE_END.search(text):
			return None
		if self.hyphen(p.rows[-1]):
			split = self.is_split_word(*self.halves(p.rows[-1], q.rows[0]))
			return True if split is not None else 'unsure hyphen'
		if SPEAKER.match(after):
			return None
		if LIST_ITEM.match(after) and (self.is_title(p) or LIST_ITEM.match(text)):
			return None
		if re.match(r'[a-z]', start):
			return True
		if text.endswith('--'):
			return None
		if DANGLING.search(text) or any(text.endswith(end.strip()) and after.startswith(start) for end, start in GOES_ON):
			return True
		if self.is_title(p) and (p.sign or not text.endswith(',')):
			return 'after a heading'
		word = re.match(r"[\w']*", start)[0]
		if not isinstance(q.rows[0][0], str) or not re.match(r'[A-Z]', start) or re.match(r"I('\w+)?$", word):
			return True
		name = re.match(r"[\w']* [A-Z][\w']*|\w+-\w+", start)
		if name and name[0] in self.places and not text.endswith(','):
			return True
		return True if word in self.names or re.sub("'s$", '', word) in self.names else 'capital letter'

	def blocks_of(self, run):
		"""Return the words of some paragraphs, divided where a line break has to stay."""
		blocks, kept = [[]], []
		for p in run:
			for r, row in enumerate(p.rows):
				if r:
					reason = self.keeps_break(p, r - 1)
					if reason:
						kept.append((reason, p.path, p.first, p.label, show(p.rows[r - 1:r + 1])))
						blocks.append([])
				blocks[-1].append(row)
		return [self.words_of(run[0], block) for block in blocks], kept

	def lay_out(self, run):
		"""Return the pages for paragraphs that belong together, or None if there is no good way."""
		blocks, kept = self.blocks_of(run)
		if len(run) > 1:
			pages = self.split_pages(run[0], blocks)
			if len(pages) - 1 > sum(max(0, len(p.rows) - PAGE) for p in run) + len(run) - 1:
				return None
		else:
			p = run[0]
			rows = self.wrap_blocks(p, blocks)
			if len(rows) > len(p.rows) or len(rows) == len(p.rows) and self.is_title(p) and not self.splits_words(p):
				rows = p.rows
			pages = [rows]
		self.kept += kept
		return pages

	@staticmethod
	def emit(rows, indent, first):
		lines = []
		for r, row in enumerate(rows):
			command = first if not r else 'line' if r == 1 else 'cont'
			for k, part in enumerate(row):
				if isinstance(part, str):
					lines.append(f'{indent}{command if not k else "text"} "{part}"')
				else:
					if not k:
						lines += [f'{indent}{command} ""'] if command != 'text' else []
					lines.append(f'{indent}{part[0]} {part[1]}'.rstrip())
		return lines

	def load(self):
		"""Find the paragraphs of every file, as changed so far."""
		found = {path: self.paragraphs(path, source) for path, source in self.sources.items()}
		everything = [p for paragraphs in found.values() for p in paragraphs]
		self.read_words(everything)
		for p in everything:
			if p.title and p.label in self.continued:
				p.problem = p.problem or 'continued by code'
		return found

	def rewrap_file(self, source, paragraphs):
		runs = []
		for p in paragraphs:
			joined = self.joins(runs[-1][-1], p, source[runs[-1][-1].last:p.first]) if runs else None
			if joined is True:
				runs[-1].append(p)
				continue
			if joined:
				self.skipped.append((f'doubtful: {joined}', p, show(runs[-1][-1].rows) + ' // ' + show(p.rows)))
			runs.append([p])
		edits = []
		for run in runs:
			p = run[0]
			floors = self.join_floors(p)
			if floors != p.rows:
				edits.append((run, [floors]))
				continue
			reason = self.layout(p)
			if reason:
				if len(p.rows) > 1:
					self.skipped.append((reason, p, show(p.rows)))
				continue
			pages = self.lay_out(run)
			if not pages:
				self.skipped.append(('needs more pages', p, ' // '.join(show(p.rows) for p in run)))
				edits += [([p], self.lay_out([p])) for p in run]
			else:
				edits.append((run, pages))
		edits = [(run, pages) for run, pages in edits if pages != [p.rows for p in run]]
		for run, pages in reversed(edits):
			p = run[0]
			indent = re.match(r'\s*', source[p.first])[0]
			lines = []
			for k, rows in enumerate(pages):
				lines += ([''] if k else []) + self.emit(rows, indent, 'text' if p.title and not k else 'para')
			source[p.first:run[-1].last] = lines
		return edits

	def run(self, write_files):
		self.sources = {path: read(path).split('\n') for path in files(FOLDERS)}
		self.continued = self.continuations()
		found = self.load()
		self.before = self.count(found)
		for _ in range(10):
			edits = [edit for path in self.paths for edit in self.rewrap_file(self.sources[path], found[path])]
			self.changed = self.changed or edits
			found = self.load()
			# Longer lines can make another break look less deliberate, so go on until nothing changes
			if not edits:
				break
			self.skipped, self.kept = [], []
		else:
			raise SystemExit(f'{edits[0][0][0].label} changes again every time')
		self.after = self.count(found)
		for path in self.paths if write_files else ():
			text = '\n'.join(self.sources[path])
			if text != read(path):
				write(path, text)

	def count(self, found):
		"""Count paragraphs, and the button presses to get through them."""
		paragraphs = [p for path in self.paths for p in found[path]]
		return len(paragraphs), sum(not p.title for p in paragraphs) + sum(max(0, len(p.rows) - PAGE) for p in paragraphs)


def show(rows):
	return ' / '.join(''.join(part if isinstance(part, str) else f'[{part[1].split(",")[0]}]' for part in row)
		for row in rows)


def files(paths):
	listed = subprocess.check_output(['git', 'ls-files', *paths], text=True).splitlines()
	return [path for path in listed if path.endswith('.asm') and not text_width.MENUS.search(path)]


def main():
	parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
	parser.add_argument('files', nargs='*', help='only rewrap these files')
	parser.add_argument('--write', action='store_true', help='change the files')
	parser.add_argument('--list', metavar='REASON', help='show what was kept for this reason')
	parser.add_argument('--diff', type=int, default=0, metavar='N', help='show N random changes')
	args = parser.parse_args()

	allowed = files(FOLDERS)
	paths = args.files or allowed
	for path in paths:
		if path not in allowed:
			parser.error(f'{path} has no message box text to rewrap')
	rewrapper = Rewrapper(paths)
	rewrapper.run(args.write)

	for run, pages in random.Random(1).sample(rewrapper.changed, min(args.diff, len(rewrapper.changed))):
		print(f'{run[0].path}:{run[0].first + 1} {run[0].label}')
		print('  - ' + ' // '.join(show(p.rows) for p in run))
		print('  + ' + ' // '.join(map(show, pages)))
	if args.list:
		for reason, p, text in rewrapper.skipped:
			if reason == args.list:
				print(f'{p.path}:{p.first + 1} {p.label}: {text}')
		for reason, path, line, label, text in rewrapper.kept:
			if reason == args.list:
				print(f'{path}:{line + 1} {label}: {text}')
	joined = [run for run, _ in rewrapper.changed if len(run) > 1]
	print(f'{len(rewrapper.changed)} changes, {len(joined)} of which join {sum(map(len, joined))} paragraphs')
	for reason, count in Counter(reason for reason, *_ in rewrapper.skipped).most_common():
		print(f'  {count} left alone: {reason}')
	for reason, count in Counter(reason for reason, *_ in rewrapper.kept).most_common():
		print(f'  {count} breaks kept: {reason}')
	print(f'  {sum(rewrapper.rejoined.values())} words rejoined')
	print(f'{rewrapper.before[0]} -> {rewrapper.after[0]} paragraphs, '
		f'{rewrapper.before[1]} -> {rewrapper.after[1]} button presses')


if __name__ == '__main__':
	main()
