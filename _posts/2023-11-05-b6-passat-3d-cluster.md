---
layout: post
title: Fitting a 2021-23 US Passat 3D colour cluster to my B6
date: 2023-11-05 12:00:00-0400
description: Moving the internals of a last-generation US Passat colour 3D instrument cluster into my Magotan B6's housing, flashing EEPROMs to match my car's immobiliser, and a two-week fight with ABS, parking brake and start-up problems.
tags: car-mods vw-b6 eeprom
categories: cars
thumbnail: assets/img/blog/b6-3d-cluster/four.jpg
related_posts: false
series: clusters
part: 3
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [在美国的迈腾B6改3D仪表，改的焦头烂额啊！](https://www.bilibili.com/video/BV1Qz4y1A7A6/) ("Fitting a 3D cluster to a B6 in the US, and it gave me a real headache!")._

{% include bilibili.liquid bvid="BV1Qz4y1A7A6" title="Fitting a 3D colour cluster to a B6" %}

This was the third cluster in the car, after the [black-and-white Passat CC cluster](/blog/2023/b6-passat-4motion-cluster-swap/) and [flashing its EEPROM](/blog/2023/b6-passat-cluster-eeprom-flash/). This time I wanted the colour display.

## The donor: a last-generation US Passat cluster

The US market's last Passat, the NMS, kept a cluster closely related to the B6/CC family. Mine came from a **2021–23** car, built shortly before production ended. The part number ends in **881**. As I understand the code, the first 8 means a km-scale dial, the second 8 a colour screen, and the 1 the large font. This one is the **colour 3D** version. I'm not sure the US NMS was ever sold with a colour 2D one.

The catch is that it's a **Canadian-spec** cluster, so the speedometer reads to 260 **km/h**, not miles. A shame for a US car, but I could live with it.

{% include figrow.liquid dir="assets/img/blog/b6-3d-cluster" a="code881" b="four" caption="The donor cluster's label, part number 561 920 881 F (left), and lined up with the others (right)." %}

## Four clusters

By now I had four B6-family clusters on my desk: the car's original, the black-and-white CC cluster, the colour cluster, and the cluster I'd already modified. A quick way to tell the black-and-white cluster from the colour one is the **bezel around the display**, which is wider on the black-and-white cluster.

The plan was to keep using the NMS cluster's **internals** (circuit board, display and gauges) and fit them into my **Magotan cluster's housing**.

{% include figrow.liquid dir="assets/img/blog/b6-3d-cluster" a="bezel" b="teardown" c="innards" caption="The display bezels compared, the teardown, and the circuit board and colour display." %}

## Flashing it to work in my car

A friend bought the same cluster and has the same car, so he did a lot of the groundwork and sent me a working firmware to start from. My steps:

1. **Back up the original.** I read the new cluster's EEPROM with my CH341A clip and saved it as an untouched default backup. I opened it in **VAG EEPROM editor** to check the basics.
2. **Start from my friend's EEPROM** and set the mileage to match my car: **183,648**. You can only adjust the mileage **upwards** on these clusters. Going down throws an error and locks the immobiliser, so nobody can use this to roll an odometer back.
3. **Write it** to the cluster.

{% include figrow.liquid dir="assets/img/blog/b6-3d-cluster" a="editor" b="mileage" caption="The EEPROM in the editor (left), and setting the mileage (right)." %}

One hardware change was needed too. A **transistor and resistor** came off the board, and two extra resistors had to be soldered on. I took all of them from my old 2D cluster's board.

{% include figrow.liquid dir="assets/img/blog/b6-3d-cluster" a="resistors" caption="Soldering in the parts taken from the old cluster." %}

## Two weeks of trouble

In the car, things did not go smoothly:

- **The first write failed.** The cluster showed "Error". I'd pressed Program instead of Auto that time, and I'm not sure if that was the cause.
- **ABS and traction control lights flashing.** The first EEPROM couldn't keep my coding. Once this cluster was connected, the **ABS and electronic parking brake** coding were automatically overwritten with a strange value.
- **The second EEPROM** saved the coding, but the car **wouldn't start**.

{% include figrow.liquid dir="assets/img/blog/b6-3d-cluster" a="error" b="abs_light" caption="The first attempt ending in an error (left), and the warning lights once the cluster ran (right)." %}

About two weeks after I started filming, it finally works. My friend made several more EEPROM versions. I modified one with **my car's immobiliser data**, and that did it.

There's a possible problem I haven't been able to reproduce yet. We both changed our gateways for the 682 head unit (that unit needs a newer gateway, see [the gateway post](/blog/2023/b6-passat-gateway-acc-relay/)), and since then the **steering column lock** doesn't behave. On my friend's car, when the steering-lock message pops up, the car **refuses to start**. I haven't seen that on mine yet, and locking and unlocking the car didn't change anything.

What's left is an ABS **basic setting** and **adaptation**, which should clear the ABS lights.

{% include figrow.liquid dir="assets/img/blog/b6-3d-cluster" a="done" caption="The colour 3D cluster working in the B6." %}
