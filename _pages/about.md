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

My research focuses on the emergence of unconventional phases of matter in interacting many-body systems, particularly spin liquids and fractons in frustrated magnets, lattice gauge theories and their Higgs phases, and generalized symmetries. The questions that drive my work are:

- **Emergence:** How do unconventional gauge structures emerge from microscopic degrees of freedom?
- **Construction:** How can we systematically construct models realizing exotic phases of matter?
- **Stability:** Under what conditions do these phases survive fluctuations and microscopic perturbations?
- **Symmetry:** How does symmetry constrain the nature of phases, correlations, and excitations?
- **Realization and detection:** How can these phenomena be realized and identified in magnetic materials and synthetic quantum systems?

Read more on my [research page](/research/), or see my [publications](/publications/) and [CV](/cv/).

![depiction of a 1-form and 2-form spin liquid](https://ktchung-p.github.io/images/spin_liquids.png)

News
=====

<ul class="news-list">
{% for item in site.data.news limit: 6 %}
  <li><strong>{{ item.date }}</strong> — {{ item.text | markdownify | remove: '<p>' | remove: '</p>' | strip }}</li>
{% endfor %}
</ul>

Outside physics
=====

I hail from sunny California, completed my Ph.D. in Ontario, Canada, and did my first postdoc in Dresden, Germany. In my free time I'm a big fan of camping in the great outdoors.
