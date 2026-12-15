---
permalink: /
title: "Kristian Tyn Kai Chung"
author_profile: true
redirect_from: 
  - /about/
  - /about.html
---

I'm Kai, a theoretical condensed matter physicist and the Carl and Lillian Illig Postdoctoral Fellow at the [Smalley-Curl Institute](https://sci.rice.edu/people/postdoctoral-fellows), Rice University.
Before Rice, I was a postdoc at the Max Planck Institute for the Physics of Complex Systems (MPI-PKS) in Dresden, and I did my Ph.D. at the University of Waterloo.

My research focuses on the emergence of unconventional phases of matter in interacting many-body systems. My main research areas are:

- **[Spin liquids and emergent gauge theories](/research/#spin-liquids):** the construction, classification, and stability of unconventional spin liquids, including higher-form and fracton spin liquids.
- **[Multipolar constraints and unconventional Gauss laws](/research/#multipolar-constraints):** a symmetry-based route to designing frustrated magnets with higher-rank gauge structures.
- **[Generalized symmetries and many-body physics](/research/#generalized-symmetries):** the consequences of modulated and non-invertible symmetries for ground states, excitations, and dynamics.
- **[Experimental realizations of exotic phases](/research/#experimental-realizations):** where these phases could be found in magnetic materials and synthetic quantum platforms, and how to identify them.
- **[Lattice gauge theories and Higgs phases](/research/#gauge-theories):** the phase structure of lattice gauge theories, and symmetry breaking at the boundaries of Higgs phases.

Read more on my [research page](/research/), or see my [publications](/publications/) and [CV](/cv/).

![depiction of a 1-form and 2-form spin liquid](/images/spin_liquids.webp){: width="1256" height="642"}

News
=====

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

Outside physics
=====

I hail from sunny California, completed my Ph.D. in Ontario, Canada, and did my first postdoc in Dresden, Germany. In my free time I'm a big fan of camping in the great outdoors.
