---
layout: archive
title: "CV"
permalink: /cv/
author_profile: true
redirect_from:
  - /resume
---

{% include base_path %}

<p class="cv-download"><a class="pub__btn pub__btn--cv" href="{{ base_path }}/files/CV_Kristian_Chung.pdf"><i class="fas fa-file-pdf" aria-hidden="true"></i> Download CV (PDF)</a></p>

<p class="cv-lede">My research focuses on frustrated magnetism, emergent gauge theories, and the role of symmetry in many-body physics; see my <a href="/research/">research page</a> for details.</p>

<section class="cv-section cv-section--experience">
<h2 class="cv-h"><i class="fas fa-briefcase" aria-hidden="true"></i>Academic experience</h2>
{% include cv-entries.html items=site.data.cv.experience %}
</section>

<section class="cv-section cv-section--education">
<h2 class="cv-h"><i class="fas fa-graduation-cap" aria-hidden="true"></i>Education</h2>
{% include cv-entries.html items=site.data.cv.education %}
</section>

<section class="cv-section cv-section--pubs">
<h2 class="cv-h"><i class="fas fa-file-alt" aria-hidden="true"></i>Publications</h2>
{% include cv-publications.html %}
</section>

<section class="cv-section cv-section--talks">
<h2 class="cv-h"><i class="fas fa-microphone" aria-hidden="true"></i>Talks</h2>
<h3 class="cv-subhead">Invited talks</h3>
{% include cv-talks.html type="Invited talk" %}
<h3 class="cv-subhead">Invited seminars</h3>
{% include cv-talks.html type="Invited seminar" %}
<h3 class="cv-subhead">Contributed talks</h3>
{% include cv-talks.html type="Contributed talk" %}
<h3 class="cv-subhead">Posters</h3>
{% include cv-talks.html type="Poster" %}
<p>See the <a href="/talks/">talks page</a> for abstracts, posters, and video.</p>
</section>

<section class="cv-section cv-section--awards">
<h2 class="cv-h"><i class="fas fa-trophy" aria-hidden="true"></i>Awards</h2>
{% include cv-entries.html items=site.data.cv.awards %}
</section>

<section class="cv-section cv-section--teaching" markdown="1">
<h2 class="cv-h"><i class="fas fa-chalkboard-teacher" aria-hidden="true"></i>Teaching, mentoring, and outreach</h2>

- Teaching assistant and undergraduate tutor during my Ph.D., University of Waterloo.
- Worked with undergraduate, master's, and Ph.D. students on collaborative research projects as a postdoc.
- [A Gentle Introduction to Generalized Symmetries](/talks/2024-Intro_to_syms/): two-part tutorial in the "Condensed Matter for Dummies" series, MPI-PKS (2024), [recorded on YouTube](https://youtu.be/5fwz-5uyTzg).

</section>

<section class="cv-section cv-section--organizing">
<h2 class="cv-h"><i class="fas fa-users" aria-hidden="true"></i>Organizing</h2>
{% include cv-entries.html items=site.data.cv.organizing %}
</section>

<section class="cv-section cv-section--skills" markdown="1">
<h2 class="cv-h"><i class="fas fa-code" aria-hidden="true"></i>Numerical skills</h2>

- Large-scale classical Monte Carlo simulation of spin models
- Design of cluster Monte Carlo algorithms
- Parallelization and high-performance computing

</section>

<section class="cv-section cv-section--refs">
<h2 class="cv-h"><i class="fas fa-envelope" aria-hidden="true"></i>References</h2>
<p>Available on request.</p>
</section>
