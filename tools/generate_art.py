#!/usr/bin/env python3
"""Generates the original placeholder pixel art. Run from the project root."""
import random
from PIL import Image, ImageDraw

OUT = "assets/sprites/"
INK = (28, 24, 38, 255)


def new(w, h):
    img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    return img, ImageDraw.Draw(img)


def player_sheet():
    # Columns: idle, step A, idle, step B. Rows: S, SE, E, NE, N, NW, W, SW.
    sheet, _ = new(16 * 4, 24 * 8)
    hair, skin = (232, 176, 74, 255), (232, 190, 160, 255)
    coat, scarf, boot = (52, 112, 128, 255), (196, 78, 92, 255), (62, 46, 56, 255)
    facing = [(0, 1), (1, 1), (1, 0), (1, -1), (0, -1), (-1, -1), (-1, 0), (-1, 1)]
    for row, (dx, dy) in enumerate(facing):
        for col in range(4):
            img, d = new(16, 24)
            step = {1: 1, 3: -1}.get(col, 0)
            d.rectangle([5, 19, 7, 22 - (step == 1)], fill=boot)
            d.rectangle([9, 19, 11, 22 - (step == -1)], fill=boot)
            d.rectangle([4, 11, 11, 19], fill=coat, outline=INK)
            d.rectangle([4, 11, 11, 12], fill=scarf)
            d.rectangle([4, 3, 11, 10], fill=skin if dy >= 0 else hair, outline=INK)
            d.rectangle([4, 2, 11, 5], fill=hair)
            if dy >= 0:  # face visible
                if dx <= 0:
                    d.point((6 + dx, 7), fill=INK)
                if dx >= 0:
                    d.point((9 + dx, 7), fill=INK)
            if dx:  # hair on the far side of the head
                edge = 4 if dx > 0 else 11
                d.line([edge, 4, edge, 9], fill=hair)
                d.line([edge - dx * 2, 12, edge - dx * 2, 15], fill=scarf)
            sheet.paste(img, (col * 16, row * 24))
    sheet.save(OUT + "player.png")


def ground():
    rng = random.Random(7)
    img = Image.new("RGBA", (64, 64), (74, 112, 82, 255))
    for _ in range(260):
        x, y = rng.randrange(64), rng.randrange(64)
        img.putpixel((x, y), rng.choice([(66, 100, 76, 255), (88, 128, 88, 255)]))
    img.save(OUT + "ground.png")


def tree():
    img, d = new(32, 48)
    d.rectangle([13, 30, 18, 46], fill=(104, 74, 66, 255), outline=INK)
    d.ellipse([2, 2, 29, 34], fill=(46, 92, 96, 255), outline=INK)
    d.ellipse([7, 6, 21, 20], fill=(70, 128, 118, 255))
    for p in [(9, 24), (20, 15), (23, 26)]:
        d.rectangle([p[0], p[1], p[0] + 1, p[1] + 1], fill=(150, 232, 210, 255))
    img.save(OUT + "tree.png")


def rock():
    img, d = new(20, 16)
    d.polygon([(1, 14), (4, 5), (10, 1), (16, 4), (18, 14)], fill=(118, 116, 134, 255), outline=INK)
    d.line([(5, 6), (10, 3)], fill=(164, 162, 178, 255))
    img.save(OUT + "rock.png")


def wall():
    img, d = new(32, 32)
    d.rectangle([0, 0, 31, 31], fill=(92, 84, 104, 255), outline=INK)
    d.rectangle([1, 1, 30, 11], fill=(134, 126, 146, 255))
    for y, shift in [(12, 0), (19, 8), (26, 0)]:
        d.line([0, y, 31, y], fill=INK)
        for x in range(shift + 8, 32, 16):
            d.line([x, y, x, min(y + 7, 31)], fill=INK)
    img.save(OUT + "wall.png")


def monolith():
    img, d = new(16, 32)
    d.polygon([(2, 30), (4, 4), (8, 1), (12, 4), (14, 30)], fill=(70, 66, 96, 255), outline=INK)
    d.line([8, 7, 8, 22], fill=(120, 240, 226, 255))
    d.line([6, 12, 10, 12], fill=(120, 240, 226, 255))
    img.save(OUT + "monolith.png")


for make in (player_sheet, ground, tree, rock, wall, monolith):
    make()
