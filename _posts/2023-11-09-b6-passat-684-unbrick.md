---
layout: post
title: I bricked my 684 head unit, then brought it back over UART
date: 2023-11-09 12:00:00-0500
description: A theme flash after a firmware update left my VW 684 head unit stuck on the boot logo. Recovering it through the hidden TX/RX pins on the Quadlock connector, a CH340 adapter, PuTTY and the TechniBoot emergency download.
tags: car-mods vw-b6 infotainment
categories: cars
thumbnail: assets/img/blog/b6-684-unbrick/boot_log.jpg
related_posts: false
series: head-unit
part: 4
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [我把684车机刷成砖了！然后妙手回春救回来了！](https://www.bilibili.com/video/BV17j411h71q/) ("I bricked my 684 head unit! Then brought it back to life!")._

{% include bilibili.liquid bvid="BV17j411h71q" title="Unbricking a 684 head unit over UART" %}

## How I bricked it

I had just updated my [684 head unit](/blog/2023/b6-passat-carplay-684/) to a newer firmware. I wanted my old theme back, since the new layout wasn't the grid I'd expected. So, after taking a backup, I flashed my **old custom theme** onto the new firmware. The unit got stuck on the boot logo and never got further. Bricked.

{% include figrow.liquid dir="assets/img/blog/b6-684-unbrick" a="stuck" caption="Stuck on the boot logo." %}

## The way back in: a serial console

These units have a **UART** serial port, with transmit (TX) and receive (RX) lines. Conveniently, the **Quadlock connector** on the back of the unit has reserved positions wired to TX and RX. Through that serial console you can trigger an **emergency download**, which reflashes the unit with an earlier firmware from the SD card.

To reach those two pins, I bought an adapter connector and pulled two of its wires out by force. The bare terminals sit in the Quadlock pin positions, and I connected their other ends to jumper wires for my USB-serial adapter.

(The Amazon package with my serial adapter also contained a hood release cable for a BMW 325 that I never ordered. I checked my orders. No idea.)

{% include figrow.liquid dir="assets/img/blog/b6-684-unbrick" a="harness" b="ch340_vs_341" caption="The connector with the two pins for TX and RX (left), and the CH340 USB-serial adapter (right)." %}

## CH340, not CH341

I already had a **CH341A** from [flashing cluster EEPROMs](/blog/2023/b6-passat-cluster-eeprom-flash/). It's the more capable chip: it can read EEPROMs and also do serial. But its microcontroller runs at **5 V**, and this UART needs **3.3 V**. The board has a 3.3 V output, but switching the logic level would take a lot of rewiring. A **CH340** adapter has a jumper to choose VCC between 3.3 V and 5 V, so I bought one just for this.

On the PC, the adapter showed up as **USB-SERIAL CH340 (COM3)**. I used **PuTTY** and created a **Serial** session on **COM3** at **115200** baud.

{% include figrow.liquid dir="assets/img/blog/b6-684-unbrick" a="putty" caption="Setting up a serial session in PuTTY." %}

## Wiring it up in the car

1. Open the unit's top cover and disconnect its power.
2. Fit the two pins into the Quadlock. In my case the upper wire was red and the lower one black, with the upper on **TX** and the lower on **RX**.
3. **Cross them over** to the adapter: the unit's TX goes to the adapter's RX, and its RX to the adapter's TX.
4. Prepare a jumper wire to **short a pad on the board**, which puts the unit into recovery mode.
5. Add a **ground wire** to the unit's metal housing so the serial link is stable.
6. Put a **known-good older firmware** on an SD card in slot **SD1**. Recovery mode downloads straight from the card, and I wasn't sure it would accept the newer version. The plan was to recover to the old firmware first, then update back up to the version I'd been on (0478) the normal way.

{% include figrow.liquid dir="assets/img/blog/b6-684-unbrick" a="unit_open" b="short_pad" caption="The unit opened up in the car (left), and the pad to short for recovery mode (right)." %}

## Recovery

At first nothing came through. The adapter connector wasn't pushed in fully, which was my own mistake. Once it was, the boot log scrolled up in PuTTY: **"Welcome to TechniBoot"**. The unit is made by **TechniSat**, and the log showed some mismatch errors I ignored.

The recovery sequence:

1. Disconnect power.
2. Short the two points with the jumper.
3. Reconnect power with PuTTY still open.
4. A menu appears. Choose **2: emergency mode**, then **continue boot**. In my case it only started downloading after both steps, not straight after choosing 2 as a guide I'd watched suggested.
5. Wait while it downloads and reaches **update module**.

{% include figrow.liquid dir="assets/img/blog/b6-684-unbrick" a="boot_log" b="menu" c="download" caption="The TechniBoot log, the boot menu, and the emergency download running on the unit." %}

To spare the battery during the long download, I turned off the car's lights. Then I cleaned the fingerprints and a phone-mount mark off the screen while I waited.

## Back alive

After a reboot it installed the software, and the head unit's interface came back. It works again.

{% include figrow.liquid dir="assets/img/blog/b6-684-unbrick" a="ui_back" b="working" caption="The interface back after recovery (left, with a component protection message), and the unit working again (right)." %}
