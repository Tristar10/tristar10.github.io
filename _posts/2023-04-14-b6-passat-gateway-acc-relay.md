---
layout: post
title: A gateway swap broke my adaptive cruise, and a hidden relay fixed it
date: 2023-04-14 12:00:00-0400
description: Swapping in a newer CAN gateway to get my B6 ready for a 682/684 head unit cost me adaptive cruise control. Tracking it down to the J788 relay behind the dash, and bridging it.
tags: car-mods vw-b6 can-bus
categories: cars
thumbnail: assets/img/blog/b6-gateway/relay479.jpg
related_posts: false
series: cruise
part: 1
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [迈腾B6改网关亏掉八千块钱？？？我是如何解决自适应巡航无法通信的](https://www.bilibili.com/video/BV1Mh4y1W7yU/) ("Lost 8,000 swapping the B6's gateway? How I fixed adaptive cruise not communicating")._

{% include bilibili.liquid bvid="BV1Mh4y1W7yU" title="Fixing adaptive cruise after a gateway swap" %}

My B6 has factory **adaptive cruise control (ACC)**. A few days before this video, I replaced the car's CAN **gateway**, and ACC stopped working: the cluster just showed an ACC fault and nothing I pressed did anything.

{% include figrow.liquid dir="assets/img/blog/b6-gateway" a="no_response" b="warning" caption="The adaptive cruise fault (left), and the steering system warning that a gateway swap always brings (right)." %}

## Why change the gateway at all?

I was preparing for a US-market **682/684 head unit** (installed in [the next video](/blog/2023/b6-passat-carplay-684/)). With a newer gateway, that unit can talk to the cluster, work with the steering-wheel buttons, and avoid battery-drain problems. The alternative is an emulator harness, which I didn't want, so I decided to do it properly and swap the gateway. I pulled one from a **2015 Passat** at a junkyard. Its part number ends in **530AR**.

A friend who works on these cars warned me that this gateway's wiring **doesn't include the adaptive cruise line**. He was right.

## What was actually wrong

ACC was enabled in the gateway's installation list. But the car has a powertrain relay, **J788**, that switches power to the ACC module, and the old gateway kept it closed. The new gateway never closes it. With no power, the ACC module never shows up on the bus, and the car throws the fault.

That suggested a simple fix: find the relay, open it up, and solder it so it stays permanently on.

{% include figrow.liquid dir="assets/img/blog/b6-gateway" a="soldered" caption="The wiring diagram around the gateway (J533) and relay J788." %}

## Finding the relay

This was the hard part. The relay row it lives in exists only on **US-spec** B6s (CCs seem to have it too). VW's documentation only says "lower left of the dashboard", with no picture. I had to take the lower dash apart to find it: the gateway area, the relay carrier behind it (fuel pump, washer and so on), and the fuse box and CAN modules around it.

{% include figrow.liquid dir="assets/img/blog/b6-gateway" a="relays" b="relay479" c="relay_out" caption="The relay row behind the lower dash (left), the relay I was after, marked 479 (centre), and the empty socket it came from (right)." %}

After more than a day of searching, I found it: the relay marked **479**, mounted so deep that it's pressed right up against the **firewall**. I bent a pin getting it out, though that didn't matter in the end. Reaching in there once was enough, so I decided not to put it back in the same spot.

## Bridging it, and a B7 panel on the side

On the bench, I soldered the relevant pins together so the relay's circuit stays closed all the time. While I was there, I also trimmed a **B7 climate control panel** to fit the dash. It's rough, and it leaves a small gap at the top, because the newer CC puts its hazard switch in that spot.

{% include figrow.liquid dir="assets/img/blog/b6-gateway" a="b7_panel" b="panel_gap" caption="The B7 climate panel trimmed to fit (left), and installed with its small gap (right)." %}

## Testing

First, with the relay out, the car started with the ACC fault as expected. With the modified relay plugged in, ACC came back after a restart. I took it for a drive:

- Turned on ACC and brought the speed up.
- It **detected the car ahead**, and the distance bars on the cluster tracked the gap as it closed and opened, shrinking to nothing as the other car pulled away.

If the ACC distance-control module is communicating on the CAN bus, the function is very likely working. I didn't want to test it on the highway, so I kept it to a short loop, and it had no problems.

{% include figrow.liquid dir="assets/img/blog/b6-gateway" a="acc_drive" b="acc_far" caption="Adaptive cruise working again, with the distance display following the car ahead." %}

## Making it serviceable

Rather than burying the relay against the firewall again, I moved its bracket up to the front relay row. Now it sits next to the others, and I can reach it without taking the dash apart. If the always-on relay ever causes a battery drain, I'll solder a switch onto it.

{% include figrow.liquid dir="assets/img/blog/b6-gateway" a="bracket" caption="The 479 relay in its new, reachable home in the front relay row." %}

The adaptive cruise story continues later in 2023 with [the ACC stalk swap](/blog/2023/b6-passat-acc-stalk/) and [getting ACC back again](/blog/2023/b6-passat-acc-back/). There's an overview in [the adaptive cruise series](/blog/2023/b6-passat-adaptive-cruise/).
