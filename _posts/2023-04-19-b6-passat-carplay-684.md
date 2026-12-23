---
layout: post
title: Installing a CarPlay head unit and factory-position mic in my B6
date: 2023-04-19 12:00:00-0400
description: Swapping the RNS 315 in my 3.6 VR6 B6 Passat for a CarPlay-capable 684 head unit, patching CarPlay on through the engineering menu, and routing a microphone to the factory overhead position.
tags: car-mods vw-b6 infotainment
categories: cars
thumbnail: assets/img/blog/b6-carplay-684/final.jpg
related_posts: false
series: head-unit
part: 1
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [今天来给3.6瓦罐老迈腾B6装Carplay主机684和麦克风](https://www.bilibili.com/video/BV1ik4y1a7Md/) ("Installing a CarPlay 684 head unit and microphone in my old 3.6 VR6 B6")._

{% include bilibili.liquid bvid="BV1ik4y1a7Md" title="Installing a CarPlay 684 head unit in a B6" %}

A package showed up with new material for the channel: a **684 head unit**. It replaced the RNS 315 that had been in the car for about a month. The plan was to pull the old unit, fit the new one with an adapter harness, patch it to enable CarPlay, run a cable for the phone, and finish with a microphone in the factory position. The [gateway swap](/blog/2023/b6-passat-gateway-acc-relay/) a few days earlier was the preparation for this unit.

{% include figrow.liquid dir="assets/img/blog/b6-carplay-684" a="unbox" b="harness" caption="The 684 out of its box (left; it got knocked a little in shipping and needed bending back), and the empty radio slot with the adapter harness (right)." %}

## Fitting the unit

With the RNS 315 out, I connected the adapter harness to the car's plug and the new unit, and powered it up for a first test before pushing it into the dash. It lit up straight away. The screen looked dim at first, but that was just the brightness set to its darkest.

## Enabling CarPlay

With developer mode switched on, a long press opens the **Testmode** menu. From there:

1. Choose **Green Engineering Menu** to get into the unit's internal menus.
2. Open **Toolbox**, which I had installed beforehand. It's a patching tool for these units.
3. Under its tools, run **Patch for CP**, and the patch starts.
4. When it finishes, hold the power knob down until the unit restarts on its own.

{% include figrow.liquid dir="assets/img/blog/b6-carplay-684" a="eng_menu" b="toolbox" c="patch" caption="The engineering menu, the Toolbox, and the CarPlay patch running." %}

## Running the cable and the microphone

It started raining, so I moved the car into a parking garage to finish. For the phone cable, US-market cars have a **passenger airbag indicator** in the centre console by the climate panel. I hollowed out its housing and fed the cable through, and it reached the unit perfectly.

The last job was the **microphone**, which I wanted in the **factory position** in the overhead console. Once the console is off, there's a pre-made opening for the mic. Even my 2008 car has it. The mic just clips in.

{% include figrow.liquid dir="assets/img/blog/b6-carplay-684" a="cable" b="mic_in" caption="Feeding the cable in at the centre console (left), and the microphone clipped into the overhead console (right)." %}

Getting the mic wire to the radio:

- **Along the headliner.** Unclip and unscrew the overhead console, then feed the wire along the edge of the headliner towards the A-pillar. A wire-pulling tool would help. Feeding it by hand left my headliner a bit saggy, though not badly, and a little glue would fix it.
- **Down the A-pillar.** Pry off the airbag badge on the pillar trim to reach a **T25** screw. Remove it and the trim comes loose. The wire then follows the airbag down the pillar.
- **Into the dash** behind the side panel, and over to the back of the radio.

{% include figrow.liquid dir="assets/img/blog/b6-carplay-684" a="airbag_cap" b="glovebox" caption="The A-pillar trim, held by a T25 screw behind the airbag badge (left), and the glovebox area I used for routing (right)." %}

## A junkyard bonus

From a junkyard I'd picked up the storage cubby that **lower-trim cars** have in place of the iPod interface in my glovebox. I fitted it for two reasons:

- **Easier routing.** The glovebox was already out, so running wires through there was easy.
- **More useful space.** The iPod interface is useless after the head-unit swap and just takes up space. So does the owner's manual. The cubby keeps the manual hidden, and the glovebox gets its space back.

## Result

The microphone sits in the factory spot, with its wire running down to the head unit. CarPlay works, and so does **voice control**.

{% include figrow.liquid dir="assets/img/blog/b6-carplay-684" a="final" caption="The 684 installed in the B6." %}

Later I cracked this unit's sibling, [flashing a 682 to the 682D firmware](/blog/2023/b6-passat-682d/). The full head-unit story is in [the head-unit series](/blog/2025/b6-passat-head-unit/).
