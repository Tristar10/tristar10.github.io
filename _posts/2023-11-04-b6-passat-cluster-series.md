---
layout: post
title: "B6 Passat instrument clusters: from black-and-white to 3D"
date: 2023-11-04 12:00:00-0400
description: Three videos, three cluster jobs on my 4Motion B6 Passat. A Passat CC cluster swap, flashing the cluster's firmware to unlock hidden features, and a 3D-display cluster.
tags: car-mods vw-b6 wiring
categories: cars
thumbnail: assets/img/blog/b6-cluster/cover.jpg
related_posts: false
hidden: true
---

_Part of [Project Passat](/projects/passat/). The videos are on my Bilibili channel, narrated in Chinese._

The instrument cluster was the first module I really dug into on the Passat, and I ended up going through it three times in 2023. Each step needed a little more than the last: first wiring, then firmware, then a cluster the car was never meant to have.

## 1. The black-and-white Passat CC cluster (March 2023)

{% include bilibili.liquid bvid="BV1sc411L7Yj" title="Fitting the black-and-white cluster to a 4Motion B6" %}

<div class="caption">
  迈腾B6四驱版本改黑白仪表有多难？ "How hard is it to fit the black-and-white cluster to a 4WD Magotan B6?"
</div>

B6s up to 2010 have the original cluster with a red display. I fitted a white-on-black cluster from a junkyard 2012 Passat CC. The eBay adapter harness was missing the 4Motion car's second fuel sender (G169), so I added those wires myself with jumper-wire terminals. The full write-up is in [Swapping a Passat CC cluster into my 4Motion B6 Passat](/blog/2023/b6-passat-4motion-cluster-swap/).

## 2. Flashing the cluster to unlock hidden features (March 2023)

{% include bilibili.liquid bvid="BV1KL411X7x5" title="Opening the B6 cluster and flashing its software" %}

<div class="caption">
  迈腾B6 没法刷隐藏？拆开仪表烧写软件不就好了！ "Can't enable hidden features on the B6? Just open the cluster and flash the software!"
</div>

Settings like the mileage can't be changed over OBD, so I took the cluster apart, read its 24LC32 EEPROM with a CH341A clip, corrected the mileage and switched the coolant needle to its real reading, then wrote it back. Full write-up: [Flashing the cluster EEPROM](/blog/2023/b6-passat-cluster-eeprom-flash/).

## 3. The 3D-display cluster (November 2023)

{% include bilibili.liquid bvid="BV1Qz4y1A7A6" title="Swapping a 3D cluster into a US-market B6" %}

<div class="caption">
  在美国的迈腾B6改3D仪表，改的焦头烂额啊！ "Swapping a 3D cluster into a B6 in the US, and it gave me a real headache!"
</div>

The last step was a colour 3D cluster from a 2021-23 US Passat, with its internals moved into my Magotan housing. Getting EEPROMs that matched my car's immobiliser took about two weeks and caused ABS and start-up trouble along the way. Full write-up: [Fitting a 2021-23 US Passat 3D colour cluster](/blog/2023/b6-passat-3d-cluster/).
