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
- **[Lattice gauge theories and Higgs phases](/research/#gauge-theories):** the phase structure of lattice gauge theories, and symmetry breaking at the boundaries of Higgs phases.
- **[Generalized symmetries and many-body physics](/research/#generalized-symmetries):** the consequences of modulated and non-invertible symmetries for ground states, excitations, and dynamics.
- **[Experimental realizations of exotic phases](/research/#experimental-realizations):** where these phases could be found in magnetic materials and synthetic quantum platforms, and how to identify them.

Read more on my [research page](/research/), or see my [publications](/publications/) and [CV](/cv/).

![depiction of a 1-form and 2-form spin liquid](/images/spin_liquids.webp){: width="1256" height="642"}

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
