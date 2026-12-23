---
layout: post
title: Getting factory adaptive cruise working on my B6 Passat
date: 2023-12-15 12:00:00-0500
description: Four videos over nine months. Driving with the B6's factory adaptive cruise, an expensive gateway mistake, swapping the ACC stalk, and finally getting it all working again.
tags: car-mods vw-b6 can-bus
categories: cars
related_posts: false
hidden: true
---

_Part of [Project Passat](/projects/passat/). The videos are on my Bilibili channel, narrated in Chinese._

A 2008 B6 can have factory adaptive cruise control (ACC), radar-based cruise that keeps a set distance to the car ahead. That was rare tech for a car of its age and price. Keeping it working on my car took most of 2023 and a lot of trial and error with the CAN gateway and the cruise stalk.

## 1. What factory ACC is like (March 2023)

{% include bilibili.liquid bvid="BV1W84y1A7TF" title="Using the 2008 Magotan's factory adaptive cruise" %}

<div class="caption">
  比肩奔驰S的"黑科技"？2008迈腾原厂自适应巡航使用体验 "Tech to rival a Mercedes S-Class? Driving with the 2008 Magotan's factory adaptive cruise."
</div>

My most-watched Passat video, showing what the system does on the road.

## 2. The gateway problem (April 2023)

{% include bilibili.liquid bvid="BV1Mh4y1W7yU" title="Fixing adaptive cruise that couldn't communicate after a gateway change" %}

<div class="caption">
  迈腾B6改网关亏掉八千块钱？？？我是如何解决自适应巡航无法通信的 "Lost 8,000 on a B6 gateway swap? How I fixed adaptive cruise not communicating."
</div>

I swapped in a gateway from a 2015 Passat to prepare for a newer head unit. The new gateway never switches on relay J788, which powers the ACC module, so ACC vanished. I found the relay (marked 479) pressed against the firewall and bridged it. Full write-up: [A gateway swap broke my adaptive cruise](/blog/2023/b6-passat-gateway-acc-relay/).

## 3. Swapping the ACC stalk (December 2023)

{% include bilibili.liquid bvid="BV1s94y1N7Yc" title="Swapping the adaptive cruise stalk on the B6" %}

<div class="caption">
  自己动手给痛车R36换自适应巡航拨杆 "Swapping the adaptive cruise stalk on my itasha R36 myself."
</div>

I had broken the ACC part of my stalk during an earlier steering wheel swap. A rare new wagon + ACC stalk turned up on eBay for about $50. Full write-up: [Swapping in a rare adaptive-cruise stalk](/blog/2023/b6-passat-acc-stalk/).

## 4. ACC is back (December 2023)

{% include bilibili.liquid bvid="BV1Hc411y7Ry" title="Getting the B6's factory adaptive cruise back" %}

<div class="caption">
  可靠的德国车又又又给我手贱搞坏了，迈腾B6的原厂自适应巡航回来了！ "I broke my 'reliable German car' again by tinkering, but the B6's factory adaptive cruise is back!"
</div>

The new stalk came without the steering-angle-sensor piece that sits on the clock spring, which caused headlight and power steering faults. Refitting it, running the G85 basic setting and reseating a loose plug brought ACC back, along with a strange 255 mph set-speed bug. Full write-up: [The missing steering angle sensor piece](/blog/2023/b6-passat-acc-back/).
