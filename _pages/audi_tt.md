---
layout: page
title: Audi TT
permalink: /garage/audi-tt/
description: My 2019 Audi TT quattro, where most of the work is firmware and data.
nav: false
nav_section: garage
---

The TT 8S has no centre screen. Everything runs through the 12.3" Virtual Cockpit behind the wheel, so changing how the car works mostly means working on its software and its CAN bus.

<section class="group">
  <h2>Projects on this car</h2>
  <div class="tiles tiles-2">
    {% assign tt = "altscreen,openhaldex,telemetry_analyzer" | split: "," %}
    {% for key in tt %}
      {% assign match = "/projects/" | append: key | append: "/" %}
      {% assign project = site.projects | where: "url", match | first %}
      {% include project_card.liquid project=project %}
    {% endfor %}
  </div>
</section>

## Also on this car

- [Custom dashboard](https://github.com/Tristar10/audi-tt-custom-dashboard): a live telemetry view on the Virtual Cockpit, with a big rev counter, shift lights, boost, temperatures and Haldex state. It's a showcase built for one car, not something to install on yours.
- [MQB telemetry reader](https://github.com/Tristar10/mqbtelemetryreader): an ESP32 board that listens to the engine data on the powertrain CAN bus and feeds it to RaceChrono, alongside OpenHaldex-S3.
