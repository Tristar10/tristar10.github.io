---
layout: post
title: Flashing the cluster EEPROM to fix the mileage and unlock settings
date: 2023-03-26 12:00:00-0400
description: Taking apart the Passat CC cluster in my B6, reading its 24LC32 EEPROM with a CH341A clip, editing the mileage and hidden options, and writing it back.
tags: car-mods vw-b6 eeprom
categories: cars
thumbnail: assets/img/blog/b6-cluster-flash/board.jpg
related_posts: false
series: clusters
part: 2
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [迈腾B6 没法刷隐藏？拆开仪表烧写软件不就好了！](https://www.bilibili.com/video/BV1KL411X7x5/) ("Can't unlock hidden features on the B6? Just open the cluster and flash it!")._

{% include bilibili.liquid bvid="BV1KL411X7x5" title="Flashing the B6 cluster EEPROM" %}

A few days after [swapping a junkyard Passat CC cluster into my B6](/blog/2023/b6-passat-4motion-cluster-swap/), I went back in for two things: the **mileage**, since the donor cluster read lower than my car, and any **hidden options** worth turning on.

## Why not just use a scan tool?

A friend who also works on these cars pointed out that cluster settings like the start-up needle sweep or the mileage can't be changed through the OBD port, whatever tool you use. That goes for the usual handheld code readers (the 5053 / 5054 type) and for OBDeleven. The cluster stores them in an EEPROM chip on its circuit board. The way in is to read that chip directly with a cheap programmer, edit the dump in a cluster editor, and write it back. Besides the mileage, the dump holds options that turn features on or off, and even the pictures the display shows.

{% include figrow.liquid dir="assets/img/blog/b6-cluster-flash" a="programmer" b="cluster_open" caption="The cluster on the bench (left), and with the back housing off (right)." %}

## Taking the cluster apart

1. Remove the four screws on the back, then release the small clip on the side, and the rear housing lifts off. There's a sticker across the seam that has to be cut first.
2. The front cover (lens) comes off next.
3. To remove a needle, hold it and turn it clockwise as you lift. It comes straight off.
4. Each gauge face is held by small round pegs. Lift the face slightly and push it sideways to free it.
5. On the back, straighten the two tabs until the openings line up.
6. Release the display's ribbon cable by lifting its latch, then lift the whole display assembly out.
7. Finally, lift off the motor unit that drives the two needles. That leaves the main circuit board.

{% include figrow.liquid dir="assets/img/blog/b6-cluster-flash" a="needles" b="faces" c="ribbon" caption="Needles off, gauge faces out, then the display's ribbon cable." %}

## Reading the EEPROM

The chip to read sits on the main board. Mine is a **24LC32A** (a 32-kbit I²C EEPROM). I clipped onto it with a SOIC test clip wired to a **CH341A** USB programmer, then used the CH341A software on my laptop to pick the chip type. I chose the generic 24C32 profile instead of the exact 24LC32, read the chip, and verified the read.

{% include figrow.liquid dir="assets/img/blog/b6-cluster-flash" a="board" b="chip" c="software" caption="The main board, the 24LC32A EEPROM, and the CH341A software after a read." %}

Some tips:

- **Check the verify message.** If verify reports the buffer matches the chip, the read is good.
- **All FF or all 00 means a bad clip connection.** Re-seat the clip and read again.
- **Line up pin 1.** The red wire on the clip cable must go to pin 1 of the chip, the corner marked with a small round dot. It makes sense once you're looking at the chip.
- **Save the dump** to a `.bin` file before changing anything.

## Editing it

I opened the dump in a VW cluster editor. It lists the settings it understands. Some parts were garbled because my laptop isn't set to a Chinese locale, but it was still readable.

- **Fuel scale**, set for the Passat's 70-litre tank.
- **Coolant temperature: Standard or Real.** Standard parks the needle in the middle once the engine is near operating temperature. Real shows the actual reading, so the needle moves up and down. I switched mine to **Real**.
- **Speedometer scale.** My car has the 180 mph dial, so I left it alone.
- **Speed display and units**, such as an alternate digital speed in km/h with the main display in miles.
- **Mileage.** The cluster came from another car and read lower than mine. I didn't want a service centre recording a lower mileage, or the car looking like it had its odometer rolled back. So I changed the value from about 166,000 to **180,011**, my car's real mileage.

{% include figrow.liquid dir="assets/img/blog/b6-cluster-flash" a="editor" b="write" caption="Editing the dump in the cluster editor (left), and writing it back with the CH341A software (right)." %}

To write it back, I opened the modified file in the programmer software and pressed Auto. It erases, programs and verifies, then reports the operation complete. Then the cluster went back together and back into the car.

## The result

The odometer now reads **180,001**. That's 10 short of what I typed, probably my typo, but close enough to the real figure. I also tried something with the lights. With the headlights switched off, the daytime running light indicator stays on but the other backlighting stays off, exactly as I expected.

{% include figrow.liquid dir="assets/img/blog/b6-cluster-flash" a="drl" caption="Back in the car with the corrected mileage." %}

Later in 2023 this cluster made way for a 3D-display one. See [the cluster series](/blog/2023/b6-passat-cluster-series/) and [the 3D cluster post](/blog/2023/b6-passat-3d-cluster/).
