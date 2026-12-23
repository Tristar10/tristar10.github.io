---
layout: page
title: Projects
permalink: /projects/
description: Things I've designed and built, from car electronics and embedded systems to music tools.
nav: true
nav_order: 1
nav_section: projects
---

{% for group in site.data.project_groups %}
{% assign items = site.projects | where: "category", group.id | sort: "importance" %}

<section class="group" id="{{ group.id }}">
  <h2>{{ group.title }}</h2>
  <p class="group-blurb">{{ group.blurb }}</p>
  <div class="tiles tiles-2">
    {% for project in items %}
      {% include project_card.liquid project=project %}
    {% endfor %}
  </div>
</section>
{% endfor %}

<p class="group-more">
  Looking for the car builds? They're in the <a href="{{ '/garage/' | relative_url }}">Garage / Automotive Engineering</a>. For everything else, see <a href="https://github.com/{{ site.github_username }}?tab=repositories">my GitHub</a>.
</p>
