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

My research ranges from frustrated magnetism to lattice gauge theory and generalized symmetries:

- **Exotic spin liquids and fractons:** the construction, classification, and realization of spin liquids and topological orders, including 2-form U(1) spin liquids and phases whose excitations have constrained mobility.
- **Lattice gauge theory:** the nature of Higgs phases, and a bridge from spin liquidity to theoretical models harboring generalized symmetries.
- **Generalized symmetries:** modulated and non-invertible symmetries, how they can be broken, and how they organize the excitation spectrum.

At both ends of this spectrum I collaborate with experimental groups to find materials (rare earth magnets) and synthetic platforms (such as Rydberg quantum simulators) where these predictions can be observed.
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
