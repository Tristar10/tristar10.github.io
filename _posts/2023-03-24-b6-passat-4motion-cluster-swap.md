---
layout: post
title: Swapping a Passat CC cluster into my 4Motion B6 Passat
date: 2023-03-24 10:33:38-0400
description: A junkyard 2012 Passat CC instrument cluster, an eBay adapter harness that was missing the 4Motion fuel sender, a jumper-wire fix, and what changed (and broke) after the swap.
tags: car-mods vw-b6 wiring
categories: cars
thumbnail: assets/img/blog/b6-cluster/cover.jpg
related_posts: false
series: clusters
part: 1
---

_Part of [Project Passat](/projects/passat/), my B6 Passat build. This post is the written version of my Bilibili video [迈腾B6四驱版本改黑白仪表有多难？](https://www.bilibili.com/video/BV1sc411L7Yj/) ("How hard is it to fit the black-and-white cluster to a 4WD Magotan B6?")._

{% include bilibili.liquid bvid="BV1sc411L7Yj" title="B6 cluster swap video on Bilibili" %}

## Why swap the cluster

B6 Passats built up to 2010 use the original B6 instrument cluster, with blue-lit gauges and a red multifunction display in the middle. It works, but after a while the red screen is hard on the eyes, and the whole thing looks its age. The later cluster from the Passat CC (and the B7) has a white-on-black display, known in China as the "black-and-white" cluster, and it's a popular upgrade for older B6s.

I found a 2012 Passat CC at a junkyard, pulled its cluster, and set out to fit it to my car. Mine is a North American 3.6 VR6 wagon with 4Motion all-wheel drive, and that detail turned out to matter.

{% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/cover.jpg" class="img-fluid rounded z-depth-1" zoomable=true caption="The goal: the CC cluster, running in the B6." %}

## The adapter harness, and what it was missing

The CC cluster's connector and pinout are different from the B6's, so you need an adapter harness between the car's plug and the new cluster. I bought one on eBay, shipped from Shenzhen. It was sold as an "R36" adapter. The R36 is the all-wheel-drive B6, so I assumed it would suit a 4Motion car.

It didn't. A friend who had done this swap pointed out that these adapters have **no input for the 4Motion car's second fuel level sender**. All-wheel-drive B6s use a different fuel tank with two level sender outputs instead of one. On the old cluster, the first sender (G) comes in on pins 1 and 2 and the second sender (G169) on pins 3 and 4. On the newer CC / B7-style cluster, G169 goes to pins 16 and 23. The adapter simply didn't have those two wires. With it plugged in as-is, the cluster only ever sees half of the tank, so the fuel gauge would never read full.

<div class="row mt-3">
  <div class="col-sm-4 mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/pinout.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm-8 mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/adapter_and_cc_plug.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="caption">
  Left: part of the pin map I worked from. The old cluster's G169 fuel sender pins (3 and 4) sit next to the first sender (G) on pins 1 and 2, and G169 lands on pin 16 of the new cluster. Right: the eBay adapter's white plug next to the blue CC cluster connector, with my notes underneath.
</div>

## Fixing the adapter myself

My first plan was to sell the adapter cheaply and bring back a ready-made 4Motion version from China. Then I noticed the connector's small locking slide (the pink piece). Lifting it releases the terminal insert, so the whole connector body comes off and the pins become reachable. That meant I could add the two missing wires myself.

<div class="row mt-3">
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/connector_lock.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/jumper_pins.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="caption">
  Left: lifting the locking slide on the cluster connector. Right: female jumper-wire terminals, cut out of their plastic housings so they fit the connector.
</div>

As a computer engineering student, I had a box of breadboard jumper wires on my desk. I picked a couple, cut open the plastic housing on each female end, and pulled out the metal terminal. A bare terminal is small enough to sit in the cluster connector's pin positions. I then extended those wires and wired them to the matching pins.

I didn't have proper crimping tools on hand, so the build is rough. The jumpers come in through an opening in the big adapter connector and are wrapped tightly around their target pins. I'll be honest: wrapping wires around pins is **not the correct way to do this**. I made it work for two reasons:

- The connector is a push-together design, so when it mates, the counterpart presses the wrapped wire down onto the pin and keeps it from shifting.
- The jumpers are solid-core, so they hold their shape and don't wander. I also checked that the added wires don't touch any neighbouring pins.

It was a bold experiment. The question was whether it would fix the missing 4Motion fuel input, and with it the fuel gauge that could never read full.

<div class="row mt-3">
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/adapter_wrapped.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/adapter_face.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="caption">
  The modified adapter, taped up (left), and its face with the two added wires in place (right).
</div>

## Installing it

After some disassembly, the old cluster came out of the dash, the adapter went in, and the CC cluster went in. The important check was the fuel gauge, and it swung right up the dial. That meant the G169 wires were doing their job, and the gauge now reads the whole tank.

<div class="row mt-3">
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/first_power.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/fuel_gauge.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="caption">
  First power-up with the cluster still loose in the dash (left), and the fuel gauge reading properly (right).
</div>

## What didn't work (yet)

The swap wasn't completely clean:

- **Oil temperature fault.** After the swap the car logged an engine fault for the oil temperature sensor, reporting no signal or a value out of range. A friend thought the gateway was to blame and suggested swapping in the gateway from a 2011 CC as well. That turned into its own saga, in [the next video](https://www.bilibili.com/video/BV1Mh4y1W7yU/) and [the adaptive cruise write-up](/blog/2023/b6-passat-adaptive-cruise/).
- **Doors shown on the wrong side.** Open the left rear door and the cluster shows the right rear one open. My old cluster had no door graphic at all, so this isn't a big deal. It's probably also a gateway / CAN-bus issue that a gateway swap could fix.
- **Mileage.** A junkyard cluster carries the donor car's mileage, so the odometer no longer matches my car. I didn't want any trouble at registration or inspection, where a mismatched odometer can look like rollback. So I set the top-left field of my LUFI OBD gauge, which used to show oil temperature, to show the car's real mileage.

{% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/lufi_mileage.jpg" class="img-fluid rounded z-depth-1" zoomable=true caption="The LUFI OBD gauge on the dash, now showing the car's real mileage in its top-left field." %}

## What changed

The CC cluster opens with a needle sweep and a "Volkswagen Group information system" boot screen. Everything the old cluster showed is still there, and it all looks a lot better in white on black.

<div class="row mt-3">
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/boot_logo.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/range_screen.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="caption">
  The boot screen on start-up (left) and the range page of the multifunction display (right).
</div>

- **Adaptive cruise page.** The display has a page for the factory adaptive cruise control.
- **Comfort and settings menus.** These include convenience and lighting options, units, clock, and the service interval display.
- **A customisable multifunction display.** You can switch off pages you don't use (driving time, for example) to keep the trip computer tidy.
- **A digital speed readout**, plus a turn-signal click that sounds nicer than the old one.
- **Missing pages.** The compass and audio pages are missing for now. People who have done this swap say they show up after disconnecting the battery for about an hour. That isn't important to me yet, so I left it.

<div class="row mt-3">
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/acc_screen.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/settings_menu.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="row mt-3">
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/mfi_menu.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/service_screen.jpg" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="caption">
  The adaptive cruise page, the settings menu, choosing which multifunction-display pages to show, and the service reminder (9,600 km or 201 days).
</div>

## Takeaways

- **Know your car's variant before buying an adapter.** "R36" on the listing didn't mean it handled the 4Motion fuel tank.
- **Learn your connectors.** Once I knew how the locking slide worked, an adapter I was about to sell became something I could fix myself.
- **Expect knock-on effects.** A cluster from a newer car can disagree with an older gateway, which showed up here as the oil-temp fault and the mirrored doors. Fixing that was the next chapter.

This was the first of three cluster jobs on the car. Next, I [flashed the cluster's firmware and moved to a 3D cluster](/blog/2023/b6-passat-cluster-series/).
