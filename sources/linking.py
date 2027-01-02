# Copyright 2027 Paul Maddern (paul@arcadegeek.co.uk)
#
# This program is free software: you can redistribute it and/or modify it under
# the terms of the GNU General Public License as published by the Free Software
# Foundation, either version 3 of the License, or (at your option) any later
# version.
#
# This program is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
# FOR A PARTICULAR PURPOSE. See the GNU General Public License for more
# details.
#
# You should have received a copy of the GNU General Public License along with
# this program. If not, see <http://www.gnu.org/licenses/>.

# The three Yie Ar Kung-Fu disassemblies each have a copy of this file, as each
# one also has its own repository. Keep them the same.

from skoolkit.skoolasm import AsmWriter
from skoolkit.skoolhtml import HtmlWriter, T_LAYOUT
from skoolkit.skoolmacro import parse_brackets, parse_r

SITE = 'https://skoolkit.arcadegeek.co.uk'

class YieArKungFuHtmlWriter(HtmlWriter):
	def init(self):
		self._type = '' if self.base == 16 else 'dec/'
		# The other games aren't in a release (when SkoolKit's tools/mkdtarball
		# sets 'pub' to 1 or 3), so link to the website from there.
		self._root = SITE if self.fields['vars']['pub'] in (1, 3) else ''

	def init_page(self, skoolkit, game):
		# SkoolKit's tools/publish.py sets 'Path', but it doesn't convert the
		# address in the file name of a page for one of the 128K banks.
		HtmlWriter.init_page(self, skoolkit, game)
		page_id = skoolkit['page_id']
		if 'Path' in skoolkit and page_id.startswith('bank') and '-Asm' in page_id:
			folder, name = skoolkit['Path'].rsplit('/', 1)
			address = name[:-len('.html')]
			if game['alt_base'] == 'decimal':
				address = str(int(address, 16))
			else:
				address = '{:04X}'.format(int(address))
			skoolkit['Path'] = f"{folder}/{address}.html"

	def format_template(self, name, fields):
		if name == T_LAYOUT and self._get_page_id() == 'GameIndex':
			for section in fields['sections']:
				if section['header'] == 'Other code':
					section['header'] = 'Other Code'
		return HtmlWriter.format_template(self, name, fields)

	def _link_game(self, game, default_text, text, index):
		# The code ID is the name of the folder for a bank in the 128K version.
		end, addr_str, address, code_id, anchor, link_text = parse_r(self.fields, text, index)
		href = f"{self._root}/{game}/{self._type}{code_id or 'asm'}/{self.asm_fname(address)}"
		if anchor:
			href += '#' + self.asm_anchor(int(anchor[2:], 16))
		return end, self.format_link(href, link_text or default_text)

	def expand_yakf(self, text, index, cwd):
		# #YAKFaddress[#anchor][(link text)]
		return self._link_game("yiearkungfu", "Yie Ar Kung-Fu", text, index)

	def expand_yakfother(self, text, index, cwd):
		# #YAKFOTHERaddress[@bank][#anchor][(link text)]
		return self._link_game("yiearkungfu128k", "Yie Ar Kung-Fu 128K", text, index)

	def expand_yakftwo(self, text, index, cwd):
		# #YAKFTWOaddress[#anchor][(link text)]
		return self._link_game("yiearkungfu2", "Yie Ar Kung Fu 2", text, index)

	def expand_yakfpoke(self, text, index, cwd):
		# #YAKFPOKE(anchor)(link text)
		end, anchor = parse_brackets(text, index)
		end, link_text = parse_brackets(text, end)
		return end, self.format_link(f"{self._root}/yiearkungfu/{self._type}reference/pokes.html#{anchor}", link_text)

class YieArKungFuAsmWriter(AsmWriter):
	def _link_text(self, default_text, text, index):
		end, addr_str, address, code_id, anchor, link_text = parse_r(self.fields, text, index)
		return end, link_text or default_text

	def expand_yakf(self, text, index):
		return self._link_text("Yie Ar Kung-Fu", text, index)

	def expand_yakfother(self, text, index):
		return self._link_text("Yie Ar Kung-Fu 128K", text, index)

	def expand_yakftwo(self, text, index):
		return self._link_text("Yie Ar Kung Fu 2", text, index)

	def expand_yakfpoke(self, text, index):
		end, anchor = parse_brackets(text, index)
		return parse_brackets(text, end)
