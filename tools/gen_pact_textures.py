#!/usr/bin/env python3
"""Genere les textures PLACEHOLDER du Pacte de Balca (16x16) : un sceau violet de plus en plus abime.
Usage : python3 tools/gen_pact_textures.py  (ecrit resourcepack/assets/muerte/...)
A remplacer par de vraies textures : memes noms de fichiers."""
import json, os, struct, zlib

ROOT = os.path.join(os.path.dirname(__file__), '..', 'resourcepack', 'assets', 'muerte')
STATES = ['neuf', 'fissure', 'effrite', 'mourant']
PURPLE, DARK, RIM, GOLD, CLEAR = (170, 90, 220, 255), (90, 40, 130, 255), (230, 190, 255, 255), (255, 170, 30, 255), (0, 0, 0, 0)

def base():
    px = [[CLEAR] * 16 for _ in range(16)]
    for y in range(16):
        for x in range(16):
            d = (x - 7.5) ** 2 + (y - 7.5) ** 2
            if d <= 49: px[y][x] = PURPLE
            if 36 < d <= 49: px[y][x] = RIM if d <= 42 else DARK
    for (x, y) in [(7, 6), (8, 6), (7, 7), (8, 7), (7, 8), (8, 8), (6, 7), (9, 7)]:  # marque centrale
        px[y][x] = GOLD
    return px

def cracks(px, n):
    lines = [[(8, 1), (8, 3), (7, 4), (8, 5)],
             [(2, 8), (4, 8), (5, 9), (6, 9)],
             [(13, 5), (12, 6), (11, 6), (10, 7), (11, 9), (12, 10)],
             [(3, 12), (4, 11), (5, 12), (7, 13), (9, 12), (10, 13), (12, 12)]]
    for ln in lines[:n]:
        for (x, y) in ln: px[y][x] = DARK if px[y][x] != CLEAR else CLEAR
    if n >= 3:  # morceaux manquants
        for (x, y) in [(13, 3), (14, 4), (2, 3), (1, 5)]: px[y][x] = CLEAR
    if n >= 4:
        for (x, y) in [(14, 10), (13, 11), (2, 13), (3, 14), (8, 14), (9, 14)]: px[y][x] = CLEAR

def png(px):
    raw = b''.join(b'\x00' + b''.join(bytes(p) for p in row) for row in px)
    def ch(t, d): return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    return b'\x89PNG\r\n\x1a\n' + ch(b'IHDR', struct.pack('>IIBBBBB', 16, 16, 8, 6, 0, 0, 0)) + ch(b'IDAT', zlib.compress(raw)) + ch(b'IEND', b'')

for i, st in enumerate(STATES):
    px = base(); cracks(px, i)
    name = 'pact_' + st
    open(os.path.join(ROOT, 'textures', 'item', name + '.png'), 'wb').write(png(px))
    json.dump({'parent': 'minecraft:item/generated', 'textures': {'layer0': 'muerte:item/' + name}},
              open(os.path.join(ROOT, 'models', 'item', name + '.json'), 'w'), indent=2)
    json.dump({'model': {'type': 'minecraft:model', 'model': 'muerte:item/' + name}},
              open(os.path.join(ROOT, 'items', name + '.json'), 'w'), indent=2)
