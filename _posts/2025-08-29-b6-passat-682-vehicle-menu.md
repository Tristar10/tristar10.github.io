---
layout: post
title: "Unlocking the vehicle menu on a North American VW head unit, part 1"
date: 2025-08-29 18:00:00-0400
description: North American 684 head units don't have the vehicle-info menu or the grid home screen in their HMI. Trying to cross-flash mine to European firmware, and bricking it again.
tags: car-mods vw-b6 infotainment
categories: cars
thumbnail: assets/img/blog/b6-682-vehicle-menu/download.jpg
related_posts: false
series: head-unit
part: 5
---

_Part of [Project Passat](/projects/passat/). Written version of my Bilibili video [北美版682车机解锁车辆菜单，为什么要费这么大劲？【第一期】](https://www.bilibili.com/video/BV14jhQzHEiS/) ("Unlocking the vehicle menu on a North American 682: why does it take so much effort? Part 1")._

{% include bilibili.liquid bvid="BV14jhQzHEiS" title="Unlocking the vehicle menu on a North American head unit" %}

Before the new semester got busy, I went back to my head unit. After watching another creator's video, I wanted the vehicle-info screens and the grid home screen too.

## Why it isn't just a setting

I assumed that once the unit was on the **0478** firmware ([which I flashed in 2023](/blog/2023/b6-passat-682d/)), the grid layout could simply be switched on. It can't. **North American units don't have it**. That's also why my custom theme stopped working after the 0478T update, and why I [bricked the unit](/blog/2023/b6-passat-684-unbrick/) trying to put it back.

The vehicle menu, the grid tiles and so on all live in the theme's **HMI** (human-machine interface). On the US firmware, the **resources** for those menus are present, but the HMI that lays them out isn't. I'd thought about making my own theme, but this firmware's themes expose very little to replace, so I gave up on that.

{% include figrow.liquid dir="assets/img/blog/b6-682-vehicle-menu" a="theme" caption="My theme on the head unit." %}

## The plan: cross-flash to European firmware

The European units (the 680-series firmware) support the most features. So the plan was to flash mine to an **EU** version, changing it from US to EU. The process is the same as [the 478 upgrade](/blog/2023/b6-passat-682d/):

1. Long-press into the **Toolbox**, go to the green engineering menu, then to MIB.
2. Run the **SWDL patch**. I had forgotten my Toolbox SD card, but the card I had worked. Then reboot.
3. Run **`metainfo_link_generator.py`** (by the Toolbox authors) to set the CPU ID. This time I answered **Yes** to "convert to EU". It first failed with "cannot open" because the files weren't in the same folder.
4. Copy the newly generated metainfo file into the **EU firmware** folder, replacing the original.
5. Put that firmware on the SD card in slot **1**, long-press Menu to open **SWDL**, open **Software Download Menu**, tick it, then **Start Download**.
6. Choose the SD card and **Select All**.

{% include figrow.liquid dir="assets/img/blog/b6-682-vehicle-menu" a="toolbox" b="swdl" c="script" caption="The Toolbox service menu, the SWDL patch, and the metainfo generator converting to EU." %}

{% include figrow.liquid dir="assets/img/blog/b6-682-vehicle-menu" a="sd" b="download" c="select" caption="The unit before the flash, the software version screen (0478, part number 5C0035684D), and selecting the modules to update." %}

On the first try, every module showed **N/A**. I wondered whether I had the wrong card. I reselected everything and started the update...

## ...and bricked it again

You can guess what happened. **Bricked, again.**

It's clearly not that simple. My current theory: this is an **02xx hardware** unit, so maybe it first needs an **02xx EU firmware**, and only then can it be upgraded further. That's for part 2.

If you brick one too, [the first brick](/blog/2023/b6-passat-684-unbrick/) shows how I recovered over UART.
