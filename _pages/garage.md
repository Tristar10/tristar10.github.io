---
layout: page
title: Garage / Automotive Engineering
permalink: /garage/
description: Two Volkswagen Group cars, and what I've built, broken and fixed on each.
nav: true
nav_order: 2
nav_section: garage
---

<div class="tiles tiles-2 tiles-large">
  <div class="tile">
    <div class="tile-media">
      {% include figure.liquid loading="eager" path="assets/img/prof_pic.jpg" sizes="(min-width: 768px) 440px, 95vw" alt="" class="tile-img tile-img-low" %}
    </div>
    <div class="tile-body">
      <p class="tile-meta">3.6 VR6 · 4Motion · Wagon</p>
      <h2 class="tile-title"><a class="tile-link" href="{{ '/projects/passat/' | relative_url }}">B6 Passat</a></h2>
      <p class="tile-text">
        The long-running one. Cluster swaps, adaptive cruise, head-unit firmware, junkyard seats, and autocross
        in a Snow Miku livery.
      </p>
    </div>
  </div>
  <div class="tile">
    <div class="tile-media">
      {% include figure.liquid loading="eager" path="assets/img/altscreen/panel_pictures.png" sizes="(min-width: 768px) 440px, 95vw" alt="" class="tile-img" %}
    </div>
    <div class="tile-body">
      <p class="tile-meta">2019 · quattro · Virtual Cockpit</p>
      <h2 class="tile-title"><a class="tile-link" href="{{ '/garage/audi-tt/' | relative_url }}">Audi TT</a></h2>
      <p class="tile-text">
        The software one. CarPlay maps on the Virtual Cockpit, a DIY all-wheel-drive controller, and lap telemetry.
      </p>
    </div>
  </div>
</div>
