---
layout: post
title: The missing steering angle sensor piece, and factory ACC back on my B6
date: 2023-12-15 12:00:00-0500
description: After the ACC stalk swap, my B6 threw adaptive headlight and power steering faults. A steering-angle-sensor part had stayed on the old stalk. Refitting it, G85 basic settings, a loose plug, and a strange 255 mph cruise bug.
tags: car-mods vw-b6 can-bus
categories: cars
thumbnail: assets/img/blog/b6-acc-back/acc_golf.jpg
related_posts: false
series: cruise
part: 3
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [可靠的德国车又又又给我手贱搞坏了，迈腾B6的原厂自适应巡航回来了！](https://www.bilibili.com/video/BV1Hc411y7Ry/) ("I broke my 'reliable German car' again by tinkering, but the B6's factory adaptive cruise is back!")._

{% include bilibili.liquid bvid="BV1Hc411y7Ry" title="Getting factory ACC back on the B6" %}

## New stalk, new problems

After [fitting the new ACC stalk](/blog/2023/b6-passat-acc-stalk/), the car had two new problems:

- The **adaptive (swivelling) headlights** stopped working.
- The car logged a **power steering** fault. The code blamed the **G85 steering angle sensor** for lacking a proper basic setting.

I've done that basic setting plenty of times, and it normally works first try. This time it kept failing. Had I damaged the sensor taking things apart?

{% include figrow.liquid dir="assets/img/blog/b6-acc-back" a="faults" caption="Warning lights after the stalk swap." %}

## The part that stayed behind

A YouTube video pointed me to the answer. Part of the **steering angle sensor sits on the clock spring**, as a small piece that plugs into the steering control module. I compared photos of the stalk I'd removed and the one I'd installed, and sure enough, the removed one had an extra piece.

When I fitted my friend's stalk earlier, that piece came along with it, so I assumed it was part of the stalk assembly. The new stalk I bought didn't include it. So the car was **missing part of its steering angle sensor**.

{% include figrow.liquid dir="assets/img/blog/b6-acc-back" a="sensor_part" b="clockspring" caption="Comparing the old and new assemblies, the extra piece circled (left), and the clock spring it mounts to (right)." %}

## Refitting it

1. Release the steering control module. It has one small clip on the left and two on the right. I left its wiring plugged in.
2. Unclip the **clock spring** (two small clips).
3. Fit the sensor piece. Its round hole goes over the post underneath, and it pushes into place.
4. Refit the clock spring first, then the steering control module, then the screw. I got the order wrong once.

{% include figrow.liquid dir="assets/img/blog/b6-acc-back" a="fit" b="lights_ok" caption="Fitting the sensor piece (left), and after the next ignition-on, the adaptive headlight fault is gone (right)." %}

## Basic settings

The adaptive headlight fault cleared as soon as the ignition was on. During a drive with a full turn to the left, the steering fault **fixed itself**. But the **ESP light** stayed on, and there was **no steering limit stop**: at full lock the wheel sprang back. So I did the steering angle sensor basic setting properly:

1. Drive a full circle to the left, then straighten up and stop with the wheel centred.
2. In the diagnostic app, open the **brakes (ABS) module**, enter the security access code **40168**, and go to **basic settings**.
3. Run group **60** ("Adjustment of steering angle sensor G85") until it reports OK.
4. Turn to **full left lock and hold for 10 seconds**, then **full right lock and hold**.
5. If it still isn't right, drive while turning.

After a drive with very heavy steering at first, **all faults cleared** and the steering weight went back to normal.

{% include figrow.liquid dir="assets/img/blog/b6-acc-back" a="group60" caption="Basic setting group 60 for the G85 steering angle sensor." %}

## The last ACC fault

Adaptive cruise still showed a fault. A full scan found a pile of codes, mostly distance-control DTCs plus some old ones. I cleared them and checked the **steering column electronics** coding, which reads **1822**:

- **1**: automatic transmission
- **8**: the variant with push-to-talk
- **2**: ACC

The coding looked fine, but a **steering column electronics** fault kept coming back. I'd been able to use this stalk without any recoding before, so something physical was wrong. I took the covers off again and found **a connector that wasn't fully plugged in**. After reseating every plug and a full **power cycle** (disconnect, then ignition on again), the codes cleared and stayed cleared.

{% include figrow.liquid dir="assets/img/blog/b6-acc-back" a="coding" b="connector" caption="Steering column coding (left), and the steering column electronics fault before the loose plug was found (right)." %}

## Adaptive cruise is back

On the road, the cluster shows the **distance to the car ahead** (a Golf, at that moment). If you get too close, or it loses the target, the display goes blank.

{% include figrow.liquid dir="assets/img/blog/b6-acc-back" a="acc_golf" b="blank" caption="ACC tracking the car ahead (left), and the blank display when no target is locked (right)." %}

### A 255 mph bug

Something odd happened while I played with the **distance setting**. With the new 3D cluster, the setting seems to have only six or seven steps, compared with about 12 before. While I was counting them by pushing it forward and back, the **set speed suddenly jumped to 255 mph**, roughly 400 km/h, and an ACC fault popped up.

My guess is a **firmware mismatch with the new cluster**. Small-font and large-font clusters seem to use different coding addresses, so maybe the value overflowed. But I'm not sure. A restart clears it, and it only happens when the distance is pushed all the way forward. So, lesson learned: **don't set the ACC distance to its closest step**.

{% include figrow.liquid dir="assets/img/blog/b6-acc-back" a="speed255" b="highway" caption="The ACC fault after the set speed jumped to 255 mph (left), and adaptive cruise on the highway (right)." %}

On the highway, adaptive cruise works great.
