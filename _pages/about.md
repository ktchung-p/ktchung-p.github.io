---
permalink: /
title: "Kristian Tyn Kai Chung"
author_profile: true
heading: "I'm Kai, a theoretical condensed matter physicist."
banner: nets-banner.html
wide: true
redirect_from: 
  - /about/
  - /about.html
---

<p class="home-lead">I study how unconventional phases of matter emerge in interacting many-body systems, with a particular emphasis on frustrated magnetism, spin liquids, and emergent gauge theories.</p>

I am the Carl and Lillian Illig Postdoctoral Fellow at the [Smalley-Curl Institute](https://sci.rice.edu/people/postdoctoral-fellows), Rice University.
Before Rice, I was a postdoc at the Max Planck Institute for the Physics of Complex Systems (MPI-PKS) in Dresden, and I did my Ph.D. at the University of Waterloo.

<div class="home-h"><h2>Research</h2><a href="/research/">More about my research</a></div>

{% include research-tiles.html %}

<div class="home-h"><h2>Selected papers</h2><a href="/publications/">All publications</a></div>

<div class="home-papers">
{% include research-papers.html papers="2025-quadrupoles,2025-Non-Inv-Sym_Breaking,2024-2-form-spin-liquids" %}
</div>

<div class="home-h"><h2>News</h2></div>

<div class="news-timeline">
{% assign news = site.data.news | slice: 0, 6 %}
{% assign news_by_year = news | group_by_exp: "n", "n.date | split: ' ' | last" %}
{% for year in news_by_year %}
<section class="talk-year">
<h2 class="talk-year__label">{{ year.name }}</h2>
<div class="talk-year__items">
{% for item in year.items %}
{% assign month = item.date | remove: year.name | strip %}
<article class="talk news-item news-item--{{ item.type | slugify }}">
<div class="news-item__month">{{ month }}</div>
<div class="news-item__text"><span class="talk__type">{{ item.type }}</span>{{ item.text | markdownify | remove: '<p>' | remove: '</p>' | strip }}</div>
</article>
{% endfor %}
</div>
</section>
{% endfor %}
</div>

<div class="home-h"><h2>Outside physics</h2></div>

I hail from sunny California, completed my Ph.D. in Ontario, Canada, and did my first postdoc in Dresden, Germany. In my free time I'm a big fan of camping in the great outdoors.
