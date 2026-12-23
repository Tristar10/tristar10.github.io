---
layout: page
title: Project Passat
description: Four years of retrofits, wiring, head-unit hacking and autocross on a North American 3.6 VR6 4Motion B6 Passat wagon, documented on my Bilibili channel.
img: assets/img/blog/b6-cluster/cover.jpg
category: garage
importance: 1
nav_section: garage
---

My B6 Passat has been my main car project since May 2022. It is a North American-spec 3.6 VR6 wagon with the 6-speed automatic and 4Motion all-wheel drive (the same generation is sold in China as the Magotan B6), wearing R36-style looks and a Snow Miku livery. It has been my commuter, my electronics test bench and, more recently, my autocross car.

Almost everything I did to it is on my Bilibili channel, [Tristarrrr](https://space.bilibili.com/14719943), narrated in Chinese. The bigger jobs are written up in English below, and every video is listed at the bottom.

{% include figure.liquid loading="eager" path="assets/img/blog/b6-cluster/cover.jpg" class="img-fluid rounded z-depth-1" zoomable=true caption="The Passat CC cluster swap, one of the first electronics jobs on the car." %}

<nav class="jump" aria-label="Sections on this page">
{% for series in site.data.series %}<a href="#{{ series.id }}">{{ series.title }}</a>{% endfor %}<a href="#videos">All videos</a>
</nav>

{% for series in site.data.series %}
{% assign series_posts = site.posts | where: "series", series.id | sort: "part" %}

<section class="group" id="{{ series.id }}">
  <div class="group-head">
    <h2>{{ series.title }}</h2>
    {% if series.overview %}<a href="{{ series.overview | relative_url }}">Watch the series</a>{% endif %}
  </div>
  <p class="group-blurb">{{ series.blurb }}</p>
  <div class="tiles tiles-3">
    {% for post in series_posts %}
      {% include post_card.liquid post=post parts=series_posts.size %}
    {% endfor %}
  </div>
</section>
{% endfor %}

## All videos
{: #videos}

The videos are on Bilibili, narrated in Chinese.

<details markdown="1">
<summary>Electronics and retrofits</summary>

| Date     | Video                                                                                           | What it is                                                                  |
| -------- | ----------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| Jan 2023 | [迈腾B6/高尔夫5 一抹蓝流水转向灯接线教程](https://www.bilibili.com/video/BV1ed4y157vT/)                       | Wiring tutorial for blue sequential turn signals (B6 Passat / Golf 5)       |
| Mar 2023 | [2008迈腾原厂自适应巡航使用体验](https://www.bilibili.com/video/BV1W84y1A7TF/)                               | Using the factory adaptive cruise control                                   |
| Mar 2023 | [迈腾B6四驱版本改黑白仪表有多难？](https://www.bilibili.com/video/BV1sc411L7Yj/)                              | Fitting a 2012 Passat CC's black-and-white cluster to the 4Motion car            |
| Mar 2023 | [迈腾B6 没法刷隐藏？拆开仪表烧写软件不就好了！](https://www.bilibili.com/video/BV1KL411X7x5/)                     | Opening the cluster and flashing its software to unlock hidden features     |
| Apr 2023 | [迈腾B6改网关亏掉八千块钱？？？](https://www.bilibili.com/video/BV1Mh4y1W7yU/)                              | An expensive gateway swap, and how I fixed adaptive cruise not communicating |
| Apr 2023 | [给3.6瓦罐老迈腾B6装Carplay主机684和麦克风](https://www.bilibili.com/video/BV1ik4y1a7Md/)                     | Installing a CarPlay head unit (684) and microphone                         |
| Apr 2023 | [自制大众车机孤独摇滚主题展示](https://www.bilibili.com/video/BV1hP411S7Fy/)                                 | A head-unit theme I made, inspired by _Bocchi the Rock!_                    |
| Nov 2023 | [在美国的迈腾B6改3D仪表，改的焦头烂额啊！](https://www.bilibili.com/video/BV1Qz4y1A7A6/)                        | Swapping in the 3D-display cluster, and all the headaches that came with it |
| Nov 2023 | [大众迈腾B6之破解我的682主机，刷到682D版本](https://www.bilibili.com/video/BV1xj411Y78Y/)                       | Flashing my 684 head unit to the 684D firmware (title says 682)             |
| Nov 2023 | [给我的断触682车机换一个触摸屏](https://www.bilibili.com/video/BV1ca4y1Q7du/) | Replacing the head unit's touchscreen with dead spots |
| Nov 2023 | [我把684车机刷成砖了！然后妙手回春救回来了！](https://www.bilibili.com/video/BV17j411h71q/) | Bricking the 684 head unit and bringing it back over UART |
| Dec 2023 | [自己动手给痛车R36换自适应巡航拨杆](https://www.bilibili.com/video/BV1s94y1N7Yc/)                             | Swapping in the adaptive cruise control stalk myself                        |
| Dec 2023 | [迈腾B6的原厂自适应巡航回来了！](https://www.bilibili.com/video/BV1Hc411y7Ry/)                                | I broke it again while tinkering, then got factory adaptive cruise back     |
| Apr 2025 | [给迈腾B6换垃圾场捡到的通风按摩座椅](https://www.bilibili.com/video/BV1vgGkzfEkT/)                              | Fitting ventilated, massaging seats I pulled from a junkyard                |
| Aug 2025 | [北美版682车机解锁车辆菜单，为什么要费这么大劲？](https://www.bilibili.com/video/BV14jhQzHEiS/)                   | Unlocking the vehicle menu on a North American 682 head unit, part 1        |

</details>

<details markdown="1">
<summary>Mechanical, wheels and looks</summary>

| Date     | Video                                                                                    | What it is                                                         |
| -------- | ---------------------------------------------------------------------------------------- | ------------------------------------------------------------------ |
| May 2022 | [8888喜提一手冒牌大众R36](https://www.bilibili.com/video/BV1ag411d7ft/)                          | Picking up the car: a "fake R36"                        |
| May 2022 | [VR6瓦罐冷车启动排气声](https://www.bilibili.com/video/BV1ba411E7Nw/)                               | VR6 cold start                                                     |
| Jun 2022 | [【VR6瓦罐进化之路】定制了一个Miku车牌](https://www.bilibili.com/video/BV1L34y1L7WZ/)                    | A custom Miku licence plate                                        |
| Jun 2022 | [【VR6瓦罐进化之路】Rotiform永远滴神！](https://www.bilibili.com/video/BV1QS4y1i75R/)                   | Rotiform wheels                                                    |
| Jun 2022 | [【VR6瓦罐进化之路】500块一片的塑料轮毂盖是不是智商税？](https://www.bilibili.com/video/BV1nW4y1k7Vn/)          | Are expensive plastic wheel centre caps worth it?                  |
| Jun 2022 | [PQ35/46平台大众集团汽车踏板更换教学](https://www.bilibili.com/video/BV1LW4y1679g/)                      | Pedal replacement tutorial for PQ35/PQ46 cars (B6 Passat, Golf 5/6) |
| Aug 2022 | [【VR6瓦罐进化之路】维护保养多少钱？绞牙调多低？](https://www.bilibili.com/video/BV1NU4y1C7xx/)               | Car chat: maintenance costs and how low to set the coilovers       |
| Feb 2023 | [美国特供R36瓦罐痛车 绞牙车高不到一指通勤实录](https://www.bilibili.com/video/BV1gG4y1K7L2/)                   | Commuting on coilovers with less than a finger of tyre gap         |
| Feb 2023 | [VR6瓦罐沉浸式改车Vlog！大排量自吸改性能进气！](https://www.bilibili.com/video/BV1Cb411Q7j6/)                | Fitting a performance intake to the naturally aspirated VR6        |

</details>

<details markdown="1">
<summary>Driving</summary>

| Date     | Video                                                                                   | What it is                                                     |
| -------- | --------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| Jun 2022 | [【第二人称驾驶】美国通勤跑山 "最好听V6"帕萨特3.6瓦罐](https://www.bilibili.com/video/BV1YS4y1H7Wd/)           | Commute and mountain drive in the "best-sounding V6"           |
| Oct 2022 | [R36 vs 335? VR6 vs N54? 最好听6缸机之争](https://www.bilibili.com/video/BV1o84y1z7cu/)              | VR6 vs BMW N54: which six sounds best, in a campus parking garage |
| Oct 2022 | [【第一人称跑山】335 vs VR6帕萨特瓦罐](https://www.bilibili.com/video/BV1zG411L7x3/)                    | Autumn mountain drive with a friend's BMW 335                  |
| Dec 2022 | [【跑山】B6迈腾雪初音痛车 跑山日常](https://www.bilibili.com/video/BV1e841157E1/)                         | A day of mountain driving in the Snow Miku itasha              |
| Jan 2023 | [3.6迈腾旅行 跟着夕阳在美国最美公路之一兜风吧！](https://www.bilibili.com/video/BV1Es4y147Cw/)                 | A sunset drive on one of America's most scenic roads           |
| Mar 2023 | [美国匹明山到此一游 R36排气纯享跑山](https://www.bilibili.com/video/BV1xs4y1V7pC/)                        | Mountain drive, exhaust sound only                             |
| Sep 2023 | [【美国跑山Vlog】2023秋新学期第一跑 Pt.1](https://www.bilibili.com/video/BV1H841167U3/) / [Pt.2](https://www.bilibili.com/video/BV1xP411a7Ra/) | First mountain drive of the fall 2023 semester                 |

</details>

Autocross and track-day videos are in the [motorsport write-up](/blog/2026/b6-passat-motorsport/).
