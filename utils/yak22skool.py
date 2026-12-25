#!/usr/bin/env python3
# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
import sys
import os
import argparse
import textwrap
from collections import OrderedDict

try:
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna
except ImportError:
    SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
    if not SKOOLKIT_HOME:
        sys.stderr.write('SKOOLKIT_HOME is not set; aborting\n')
        sys.exit(1)
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}; directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna

YIEARKUNGFU2_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD_DIR = '{}/sources'.format(YIEARKUNGFU2_HOME)
YIEARKUNGFU2_Z80 = '{}/YieArKungFu2.z80'.format(YIEARKUNGFU2_HOME)

OPPONENT_NAMES = 0xACF0
OPPONENTS = 0x08

OPPONENT_MOVES = 0xB32A
OPPONENT_MOVES_RIGHT = 0xB332
RANDOM_MOVES = 0xB33A
RANDOM_MOVES_FAR = 0xB35A
RANDOM_MOVES_LENGTH = 0x20

OPPONENT_FRAMES = 0xBCD9
MIRRORED_FRAMES = 0xBD89
FRAME_HEIGHTS = 0xBDE1
ATTACK_SHIFTS = 0xBE39
ATTACK_POSITIONS = 0xBE51

# These follow the order of the bytes in the tables.
MOVES = (
    'Second attack', 'First attack', 'Third attack', 'Crouch', 'Walk',
    'High weapon', 'Middle weapon', 'Low weapon'
)
CONTROLS = ((0x08, 'up'), (0x04, 'down'), (0x02, 'left'), (0x01, 'right'), (0x10, 'fire'))
FRAMES = (
    'Standing', 'Walking', 'First attack', 'Second attack', 'Third attack',
    'Crouching', 'High weapon', 'Middle weapon', 'Low weapon', 'Defeated',
    'Weapon ready'
)
ATTACKS = ('First attack', 'Second attack', 'Third attack')


class YieArKungFu2:
    def __init__(self, snapshot):
        self.snapshot = snapshot

    def address(self, addr):
        return self.snapshot[addr] + self.snapshot[addr + 0x01] * 0x100

    def wrap(self, text):
        return textwrap.wrap(
            text, 80, subsequent_indent='. ', break_long_words=False, break_on_hyphens=False
        )

    def opponent(self, id):
        return f'#STR(${OPPONENT_NAMES + id * 0x08:04X},$04,$08)'

    def controls(self, byte):
        return ' and '.join(name for bit, name in CONTROLS if byte & bit)

    def height(self, byte):
        if byte == 0x00:
            return 'no change'
        offset, direction = (byte, 'down') if byte < 0x80 else (0x100 - byte, 'up')
        return f"#N${offset:02X} pixel{'' if offset == 0x01 else 's'} {direction}"

    def not_mirrored(self, id):
        # Name the frame which each of the skipped ones shares its graphics with.
        flags = MIRRORED_FRAMES + id * len(FRAMES)
        frames = OPPONENT_FRAMES + id * len(FRAMES) * 0x02
        graphics = [self.address(frames + i * 0x02) for i in range(len(FRAMES))]
        mirrored = [i for i in range(len(FRAMES)) if self.snapshot[flags + i]]
        shared = OrderedDict()
        alone = []
        for i, name in enumerate(FRAMES):
            if i in mirrored:
                continue
            match = [FRAMES[m] for m in mirrored if graphics[m] == graphics[i]]
            if match:
                shared.setdefault(match[0], []).append(name.lower())
            else:
                alone.append(name.lower())
        return shared, alone

    def join(self, names):
        if len(names) == 1:
            return names[0]
        return f"{', '.join(names[:-1])} and {names[-1]}"

    def get_moves(self):
        lines = [
            f'b ${OPPONENT_MOVES:04X} Table: Opponent Moves',
            f'@ ${OPPONENT_MOVES:04X} label=Table_OpponentMoves'
        ]
        lines += self.wrap(
            f'D ${OPPONENT_MOVES:04X} The controls to use for each move, first facing left and then '
            f'facing right. #R${RANDOM_MOVES:04X} also uses a move #N(${len(MOVES):02X}), which is past '
            'the end. When facing left this is the same as move #N($00), but when facing right it is '
            'left and right together, which does nothing.'
        )
        for start, direction in ((OPPONENT_MOVES, 'left'), (OPPONENT_MOVES_RIGHT, 'right')):
            lines.append(f'N ${start:04X} Facing {direction}.')
            for i, move in enumerate(MOVES):
                lines.append(f'  ${start + i:04X},$01 {move}: {self.controls(self.snapshot[start + i])}.')
        lines.append('')

        close = self.snapshot[RANDOM_MOVES:RANDOM_MOVES + RANDOM_MOVES_LENGTH]
        far = self.snapshot[RANDOM_MOVES_FAR:RANDOM_MOVES_FAR + RANDOM_MOVES_LENGTH]
        lines += [
            f'b ${RANDOM_MOVES:04X} Table: Random Moves',
            f'@ ${RANDOM_MOVES:04X} label=Table_RandomMoves'
        ]
        lines += self.wrap(
            f'D ${RANDOM_MOVES:04X} The moves for #R$B2A6 to pick from at random. There are '
            f'#N${RANDOM_MOVES_LENGTH:02X} in each list, so the more times that a move is listed, the '
            'more likely it is to be picked. See '
            f'#R${OPPONENT_MOVES:04X} for the controls which each one uses.'
        )
        lines += [
            '.',
            '. #TABLE(default,centre,centre,centre,centre)',
            '. { =h Move | =h Name | =h Times when close | =h Times when further away }'
        ]
        for i, move in enumerate(MOVES + ('Past the end of the table',)):
            lines.append(f'. {{ #N${i:02X} | {move} | #N${close.count(i):02X} | #N${far.count(i):02X} }}')
        lines += [
            '. TABLE#',
            f'N ${RANDOM_MOVES:04X} These are for when the player is close enough to hit.',
            f'  ${RANDOM_MOVES:04X},${RANDOM_MOVES_LENGTH:02X},$08',
            f'N ${RANDOM_MOVES_FAR:04X} These are for when the player is further away. Li-Jen always uses these.',
            f'@ ${RANDOM_MOVES_FAR:04X} label=Table_RandomMoves_Far',
            f'  ${RANDOM_MOVES_FAR:04X},${RANDOM_MOVES_LENGTH:02X},$08',
            ''
        ]
        return '\n'.join(lines)

    def get_opponent_tables(self):
        lines = [
            f'w ${OPPONENT_FRAMES:04X} Table: Opponent Frames',
            f'@ ${OPPONENT_FRAMES:04X} label=Table_OpponentFrames',
            f'D ${OPPONENT_FRAMES:04X} The graphics for sprites #N$2B to #N($35), for each opponent.'
        ]
        addr = OPPONENT_FRAMES
        for id in range(OPPONENTS):
            lines.append(f'N ${addr:04X} {self.opponent(id)}.')
            for frame in FRAMES:
                lines.append(f'  ${addr:04X},$02 {frame}: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).')
                addr += 0x02
        lines.append('')

        lines += [
            f'b ${MIRRORED_FRAMES:04X} Table: Mirrored Frames',
            f'@ ${MIRRORED_FRAMES:04X} label=Table_MirroredFrames'
        ]
        lines += self.wrap(
            f'D ${MIRRORED_FRAMES:04X} Which of the frames to mirror when an opponent turns around, in '
            f'the same order as #R${OPPONENT_FRAMES:04X}. This is #N$00 when a frame uses the same '
            "graphics as another one, so they aren't mirrored twice. It is also #N$00 for the defeated "
            'frames, which are always shown the same way around.'
        )
        for id in range(OPPONENTS):
            addr = MIRRORED_FRAMES + id * len(FRAMES)
            shared, alone = self.not_mirrored(id)
            text = f'  ${addr:04X},${len(FRAMES):02X} {self.opponent(id)}.'
            for name, others in shared.items():
                verb = 'uses' if len(others) == 1 else 'use'
                text += f' {self.join(others).capitalize()} {verb} the {name.lower()} graphics.'
            if alone != ['defeated']:
                text += f' Not mirrored: {self.join(alone)}.'
            lines += self.wrap(text)
        lines.append('')

        lines += [
            f'b ${FRAME_HEIGHTS:04X} Table: Frame Heights',
            f'@ ${FRAME_HEIGHTS:04X} label=Table_FrameHeights'
        ]
        lines += self.wrap(
            f'D ${FRAME_HEIGHTS:04X} Added to the vertical position of the opponent for each frame, so '
            'that their feet stay on the ground.'
        )
        addr = FRAME_HEIGHTS
        for id in range(OPPONENTS):
            lines.append(f'N ${addr:04X} {self.opponent(id)}.')
            for frame in FRAMES:
                lines.append(f'  ${addr:04X},$01 {frame}: {self.height(self.snapshot[addr])}.')
                addr += 0x01
        lines.append('')

        lines += [
            f'b ${ATTACK_SHIFTS:04X} Table: Attack Shifts',
            f'@ ${ATTACK_SHIFTS:04X} label=Table_AttackShifts'
        ]
        lines += self.wrap(
            f'D ${ATTACK_SHIFTS:04X} The frames for some attacks are wider than the others, so an '
            'opponent who is facing left is moved across to keep their body in the same place. This is '
            'how far to move them in pixels, for the first, second and third attack of each opponent.'
        )
        for id in range(OPPONENTS):
            lines.append(f'  ${ATTACK_SHIFTS + id * 0x03:04X},$03 {self.opponent(id)}.')
        lines.append('')

        lines += [
            f'b ${ATTACK_POSITIONS:04X} Table: Attack Positions',
            f'@ ${ATTACK_POSITIONS:04X} label=Table_AttackPositions'
        ]
        lines += self.wrap(
            f'D ${ATTACK_POSITIONS:04X} Where the fist or foot is for the first, second and third attack '
            "of each opponent, for #R$C428. Li-Jen isn't included."
        )
        lines += [
            '.',
            '. #TABLE(default,centre,centre)',
            '. { =h Byte | =h Meaning }',
            ". { #N$01 | Pixels down from the opponent's vertical position }",
            '. { #N$02 | Which pixels to test, reversed when facing left }',
            '. { #N$03 | Columns to the right, only used when facing right }',
            '. TABLE#'
        ]
        addr = ATTACK_POSITIONS
        for id in range(OPPONENTS - 1):
            lines.append(f'N ${addr:04X} {self.opponent(id)}.')
            for attack in ATTACKS:
                lines.append(f'  ${addr:04X},$03,$01:b$01:$01 {attack}.')
                addr += 0x03
        lines.append('')
        return '\n'.join(lines)


def run(subcommand):
    if not os.path.isdir(BUILD_DIR):
        os.mkdir(BUILD_DIR)
    if not os.path.isfile(YIEARKUNGFU2_Z80):
        tap2sna.main(('-d', YIEARKUNGFU2_HOME, '@{}/yiearkungfu2.t2s'.format(YIEARKUNGFU2_HOME)))
    yiearkungfu2 = YieArKungFu2(get_snapshot(YIEARKUNGFU2_Z80))
    ctlfile = '{}/{}.ctl'.format(BUILD_DIR, subcommand)
    with open(ctlfile, 'wt') as f:
        f.write(getattr(yiearkungfu2, methods[subcommand][0])())


###############################################################################
# Begin
###############################################################################
methods = OrderedDict((
    ('moves', ('get_moves', 'Opponent moves (45866-45945)')),
    ('opponent-tables', ('get_opponent_tables', 'Opponent tables (48345-48783)')),
))
subcommands = '\n'.join('  {} - {}'.format(k, v[1]) for k, v in methods.items())
parser = argparse.ArgumentParser(
    usage='%(prog)s SUBCOMMAND',
    description="Produce a ctl file snippet for \"Yie Ar Kung Fu 2\". SUBCOMMAND must be one of:\n\n{}".format(
        subcommands),
    formatter_class=argparse.RawTextHelpFormatter,
    add_help=False
)
parser.add_argument('subcommand', help=argparse.SUPPRESS, nargs='?')
namespace, unknown_args = parser.parse_known_args()
if unknown_args or namespace.subcommand not in methods:
    parser.exit(2, parser.format_help())
run(namespace.subcommand)
