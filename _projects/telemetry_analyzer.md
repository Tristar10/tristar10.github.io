---
layout: page
title: RaceChrono Telemetry Analyzer
description: A browser app that compares RaceChrono laps corner by corner, with speed traces, time deltas and GPS driving lines.
importance: 1
category: software
featured: true
icon: fa-solid fa-chart-line
demo: /telemetry/
short: Telemetry Analyzer
card: Compare laps corner by corner in your browser and see where the time goes. Your files stay on your device.
stack: [JavaScript, Data visualization, GPS]
---

I log my autocross runs and track laps with RaceChrono, and I wanted a quick way to see where one lap beats another. This app does that in the browser: drop in RaceChrono CSV or VBO exports, pick a reference lap, and compare.

[Open the analyzer]({{ '/telemetry/' | relative_url }}){: .btn-solid}

## What it shows

- **Speed over distance** for both laps, with the running **time delta** to the reference.
- A **GPS track map** of the driving lines, with replay.
- A **corner-by-corner table**: minimum speed, exit, braking, grip used and time gained or lost.
- **Sector times**, and a printable report.

If the log came from my [OpenHaldex-S3]({{ '/projects/openhaldex/' | relative_url }}) controller, its channels (lock, mode, pedal, brake, steering and more) show up automatically.

## Privacy

Files are read and analyzed in the browser and never leave your device. The coaching tips are worked out locally too. There is an optional AI coach. Only when you press it does the app send a short text summary of the corner numbers, with no GPS trace or raw log.
