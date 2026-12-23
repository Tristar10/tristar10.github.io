---
layout: post
title: Junkyard ventilated massage seats for my B6 Passat
date: 2025-04-28 12:00:00-0400
description: Pulling ventilated, massaging front seats from a wrecked 2013 Passat CC and fitting them to my B6. Swapping occupant-detection modules to clear the airbag fault, and tracing the ventilation wiring.
tags: car-mods vw-b6 wiring
categories: cars
thumbnail: assets/img/blog/b6-massage-seats/seat.jpg
related_posts: false
series: interior
part: 1
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [给迈腾B6换垃圾场捡到的通风按摩座椅](https://www.bilibili.com/video/BV1vgGkzfEkT/) ("Fitting ventilated massage seats from a junkyard to my B6")._

{% include bilibili.liquid bvid="BV1vgGkzfEkT" title="Fitting junkyard ventilated massage seats to a B6" %}

## A top-spec CC at the junkyard

Browsing a junkyard's website one day, I spotted a **2013 Passat CC** in top trim at a yard nearby, with **ventilated, massaging front seats**. I went to see it. The CC was in rough shape, and the other parts I'd hoped for were long gone. The yard wouldn't let me power up the car (I'd brought a power source to move the seats myself), so their staff removed the seats for me.

The seats have a few blemishes, but overall they're in decent condition. I paid **$100 each** for the two ventilated seats.

{% include figrow.liquid dir="assets/img/blog/b6-massage-seats" a="junkyard" b="seat" caption="The donor 2013 CC at the junkyard (left), and its ventilated, massaging seats (right)." %}

## Why bother

- **Broken side bolsters.** The bolster motors in both of my front seats had failed, so new seats fixed that too.
- **A better headrest.** The CC headrest also moves forward and back. Pushed back, it gives room for a helmet at track days.

The one thing I don't love is the colour of the beige inserts.

{% include figrow.liquid dir="assets/img/blog/b6-massage-seats" a="headrest" b="upholstery" caption="The adjustable headrest (left), and the perforated upholstery (right)." %}

## Comparing the seats

Removing a seat is simple. Slide it fully forward and back to reach the **four bolts** that hold it to the floor, then unplug the wiring underneath.

Underneath, the CC seat is quite different:

- The area that's empty on my seat is **solid** on the CC, because it holds the **ventilation fan(s)**.
- There's an **extra motor** and an extra shaft, so two more motors in total.
- The **seat modules** are different. The part numbers read **3C8 959 339 A** and **3C0 959 339 C** (as I read them off the labels).
- The **upholstery** differs. On the CC the seat panel is one perforated piece for ventilation, while my old seat's is split in two. The stitching also has one line instead of two.

Otherwise they're the same design, and in a quick sit test they felt about the same.

{% include figrow.liquid dir="assets/img/blog/b6-massage-seats" a="bolts" b="underside" c="partno" caption="The seat mounting, the underside, and the seat module label." %}

Before installing them, I cleaned the seats thoroughly.

## Problem 1: the passenger airbag

With the new seats in, the car logged **occupant detection** faults. The passenger seat's detection module either isn't interchangeable or is locked to its car. As a result, the car couldn't detect the **passenger seat belt**, and the passenger **airbag** couldn't be switched on or off properly. That's a serious problem.

The fix was to **move my car's original occupant-detection module** onto the new seat. Amusingly, VW puts a sticker on it saying **"do not disconnect"**. My guess is that these modules are tied to each car, perhaps so a module can't simply be swapped in from another car after an airbag deployment. After swapping the modules and running the basic settings and adaptation, the airbag warning cleared, and passenger belt detection works again.

{% include figrow.liquid dir="assets/img/blog/b6-massage-seats" a="ocs_module" caption="Under the passenger seat, where the occupant-detection module lives." %}

## Problem 2: ventilation wiring

Other owners said the ventilation is fed by a **separate wire**. But the seat connectors had exactly the same pins as mine, and I couldn't see where ventilation was supposed to connect.

Tracing it on the seat:

- The **ventilation fan** connector has three wires: brown, yellow/red and black/white.
- The matching connector has those three **plus a black/yellow wire**, all running in the same main harness.

My guess was that black/yellow is the **12 V supply** for ventilation. Then someone I found online (on Xianyu) dug up a **CC wiring diagram**, which I couldn't find in ElsaWin myself, and confirmed which wire carries the switch signal. With that, I made a tidier wire for it. I couldn't get one original connector out of its spot, so I cut and spliced into that wire instead.

{% include figrow.liquid dir="assets/img/blog/b6-massage-seats" a="fan_wires" b="wiring" c="done" caption="The ventilation fan connector, the seat wiring, and splicing in the ventilation feed." %}

## Result

The **massage** works, and it's reasonably strong. It's not essential, but on long drives it keeps you from stiffening up in one position. The **ventilation** blows too. My splice is fragile, though. Nudge it and it drops out, so it needs a proper repair.

It was a fun project and not difficult. The hard part is how little information there is online, which is part of why I wanted to write it up.
