---
permalink: /research/
title: "Research"
author_profile: true
---

<div class="research-intro" markdown="1">

My research focuses on the emergence of unconventional phases of matter in interacting many-body systems, with a particular emphasis on frustrated magnetism, spin liquids, and emergent gauge theories.
A recurring theme is the interplay between symmetry, geometry, and emergence, from the construction of novel spin liquids in frustrated magnets to unconventional symmetry breaking in quantum many-body systems.
Alongside these theoretical investigations, I collaborate with experimental groups to find magnetic materials and synthetic quantum platforms where these phases can be realized.

</div>

<h2 class="research-themes__h">Core themes</h2>

<dl class="research-themes">
  <div><dt>Emergence</dt><dd>How do unconventional gauge structures emerge from microscopic degrees of freedom?</dd></div>
  <div><dt>Construction</dt><dd>How can we systematically construct models realizing exotic phases of matter?</dd></div>
  <div><dt>Stability</dt><dd>Under what conditions do these phases survive fluctuations and microscopic perturbations?</dd></div>
  <div><dt>Symmetry</dt><dd>How does symmetry constrain the nature of phases, correlations, and excitations?</dd></div>
  <div><dt>Realization and detection</dt><dd>How can these phenomena be realized and identified in physical systems?</dd></div>
</dl>

<section id="spin-liquids" class="cv-section research-section research-section--spin" markdown="1">
<h2 class="cv-h"><i class="fas fa-cubes" aria-hidden="true"></i>Spin liquids and emergent gauge theories</h2>

My research on frustrated magnetism began with the study of rare-earth pyrochlore magnets, particularly quantum spin ice and the use of polarized neutron scattering to probe spin liquidity.
This led me to investigate the broader landscape of gauge theories that can emerge in frustrated magnetic systems.

Using insights from Hodge theory and differential forms, I introduced a microscopic model for a higher-form spin liquid, the [2-form U(1) spin liquid](/publications/2024-2-form-spin-liquids/).
Whereas spins in conventional spin ice organize into strings whose endpoints carry point-like excitations, spins in a 2-form spin liquid organize into membranes whose boundaries carry line-like excitations.
In a [fracton spin liquid](/publications/2026-octochlore/), they organize into cage-nets, built from straight strings that meet in threes at corners, whose open ends carry excitations that can only move along a line.

<figure class="research-fig research-fig--wide">
  <div class="research-fig__panels">
    <div><p class="research-fig__title">1-form<br><span>string net</span></p><img src="/images/string-net.png" alt="An open string of spins in spin ice, ending on two point-like charges"></div>
    <div><p class="research-fig__title">2-form<br><span>membrane net</span></p><img src="/images/membrane-net.png" alt="An open membrane of spins in the spin vorticity model, bounded by a line-like excitation"></div>
    <div><p class="research-fig__title">Rank-2<br><span>cage net</span></p><img src="/images/cage-net-jungle-gym.png" alt="An open cage-net of spins in a fracton spin liquid, with three open ends carrying lineons"></div>
  </div>
  <figcaption><strong>Strings, membranes, and cages.</strong> In spin ice, an open string of spins (yellow) ends on point-like charges. In the spin vorticity model, an open membrane of spins (green) ends on a line-like excitation (red). In a fracton spin liquid, an open cage-net ends on lineons (spheres), each of which can move only along the direction matching its color.</figcaption>
</figure>

My current research focuses on the construction, classification, and stability of unconventional spin liquids, including fracton spin liquids, whose excitations exhibit restricted mobility.
I am particularly interested in identifying the microscopic ingredients necessary for these phases to emerge, and in understanding the mechanisms by which spin liquidity can break down.
In the spin vorticity models, for example, we found that [entropy-driven order preempts the spin liquid](/publications/2026-Potts-heights-SVM/), which survives only over intermediate length and temperature scales.

<figure class="research-fig research-fig--wide">
  <img src="https://ktchung-p.github.io/images/pinch-point-smearing.png" alt="Spin structure factors of three spin vorticity models, with pinch points smeared by height locking">
  <figcaption><strong>How a spin liquid breaks down.</strong> Spin structure factors of spin vorticity models on three lattices. The pinch points of the ideal spin liquid (left half of each panel) are smeared in zero-temperature Monte Carlo simulations (right half), over a scale set by the finite locking length <em>ξ<sub>g</sub></em>. Image credit: Michael Burke.</figcaption>
</figure>

<h3 class="cv-subhead">Related papers</h3>
{% include research-papers.html papers="2026-Potts-heights-SVM,2024-2-form-spin-liquids,2022-Polarized_Neutron_Flat_Bands" %}

</section>

<section id="multipolar-constraints" class="cv-section research-section research-section--multipole" markdown="1">
<h2 class="cv-h"><i class="fas fa-cube" aria-hidden="true"></i>Multipolar constraints and unconventional Gauss laws</h2>

One of the central ideas I have been developing is the use of multipolar constraints to systematically construct and understand generalized spin liquids.

In geometrically frustrated magnets, the microscopic spin degrees of freedom on local clusters can be decomposed into [modes transforming under irreducible representations of the point group](/publications/2024-phase_diagram/), each corresponding to a multipole moment of the cluster.
Interactions that suppress selected modes impose local constraints on the spin configurations.
In the continuum limit, the symmetry and multipolar character of these constraints determine the form of the emergent Gauss laws.

<figure class="research-fig research-fig--wide">
  <img src="/images/multipole-irreps.png" alt="Ground states of a single tetrahedron for each irreducible representation, with the corresponding multipole moment below each">
  <figcaption><strong>Each symmetry mode of a tetrahedron is a multipole.</strong> Top: spin configurations on a single tetrahedron of the pyrochlore lattice, labeled by irreducible representations of its point group. Bottom: the corresponding multipole moments: monopole (a), quadrupoles (b, c, f), toroidal dipole (d), and dipole (e). For easy-axis spins, suppressing the monopole gives the ice rule of spin ice.</figcaption>
</figure>

This provides a route beyond the conventional divergence-free constraint of spin ice, to higher-rank gauge structures and unconventional forms of spin liquidity.
It connects crystalline symmetries to emergent conservation laws, the mobility of fractionalized excitations, and characteristic signatures in spin correlation functions.
We have used it to construct a [fracton spin liquid](/publications/2026-octochlore/) whose excitations carry quadrupole moments and move only along lines.

<figure class="research-fig research-fig--wide">
  <img src="https://ktchung-p.github.io/images/octochlore.png" alt="Octochlore crystal structures, the phase diagram of octochlore Ising magnets, and a cage-net spin flip of the fracton spin liquid">
  <figcaption><strong>A fracton spin liquid on the octochlore lattice.</strong> Left: two families of compounds in which magnetic ions (R) form corner-sharing octahedra. Center: phase diagram of the Ising model, with spin ice and a fracton spin liquid at opposite ends of a frustrated-chains phase. Right: a “cage-net” of spins that can be flipped at no energy cost in the fracton spin liquid.</figcaption>
</figure>

The same approach applied to frustrated quadrupoles gives a [rank-3 tensor spin liquid](/publications/2025-quadrupoles/).

<figure class="research-fig">
  <img src="https://ktchung-p.github.io/images/6-fold-pinch.png" alt="A six-fold pinch point in the quadrupolar structure factor">
  <figcaption><strong>Signature of a rank-3 Gauss law.</strong> A six-fold pinch point in the correlations of a quadrupolar spin liquid on the pyrochlore lattice; conventional spin ice has two-fold pinch points.</figcaption>
</figure>

I am interested in developing this approach into a systematic framework for designing exotic spin liquids and identifying their potential realizations in magnetic materials.

<h3 class="cv-subhead">Related papers</h3>
{% include research-papers.html papers="2026-octochlore,2025-quadrupoles,2024-phase_diagram" %}

</section>

<section id="gauge-theories" class="cv-section research-section research-section--gauge" markdown="1">
<h2 class="cv-h"><i class="fas fa-project-diagram" aria-hidden="true"></i>Lattice gauge theories and Higgs phases</h2>

Complementing my work on emergent gauge theories, I study more fundamental questions concerning the phase structure of lattice gauge theories and their interplay with symmetry.

In particular, my collaborators and I have investigated the [symmetry-breaking nature of Higgs phases](/publications/2024-Higgs_Boundaries/), demonstrating that they exhibit spontaneous symmetry breaking at their boundaries under appropriate boundary conditions.
This holds for Abelian, non-Abelian, and higher-form gauge theories coupled to Higgs fields.

<figure class="research-fig research-fig--wide">
  <img src="https://ktchung-p.github.io/images/Higgs_figures.png" alt="Phase diagrams of the Abelian and SU(2) Higgs models, and an illustration of the higher-form case">
  <figcaption><strong>Higgs phases break symmetry at their boundaries.</strong> Left: phase diagram of the Abelian Higgs model, where a boundary phase transition separates the Higgs and confined regimes. Center: boundary transition lines in the SU(2) Higgs model for different ratios <em>α</em> of boundary to bulk coupling. Right: the same mechanism in a higher-form gauge theory.</figcaption>
</figure>

I am interested in how insights from lattice gauge theory can inform our understanding of emergent gauge structures, confinement, and phase transitions in condensed matter systems.

<h3 class="cv-subhead">Related papers</h3>
{% include research-papers.html papers="2024-Higgs_Boundaries,2017-Coulomb-Flux-Tube" %}

</section>

<section id="generalized-symmetries" class="cv-section research-section research-section--sym" markdown="1">
<h2 class="cv-h"><i class="fas fa-shapes" aria-hidden="true"></i>Generalized symmetries and many-body physics</h2>

A newer direction of my research concerns generalized symmetries, particularly modulated symmetries, which intertwine internal and spatial transformations, and non-invertible symmetries, which extend the conventional group-based notion of symmetry.

In [recent work](/publications/2025-Non-Inv-Sym_Breaking/) on a family of quantum spin chains generalizing the transverse-field Ising model, my collaborators and I showed that spontaneous breaking of a non-invertible symmetry can give rise to ground states with inequivalent entanglement structures, blending conventional local order with non-local order.

<figure class="research-fig research-fig--wide">
  <img src="https://ktchung-p.github.io/images/non-inv-sym-breaking.png" alt="Local order parameter, entanglement spectrum, and string order parameter across the transition">
  <figcaption><strong>Local and non-local order in the same phase.</strong> Local order parameter (left), entanglement spectrum (center), and string order parameter (right) as a function of the transverse field <em>h</em>/<em>J</em>. The non-invertible symmetry is broken for <em>h</em>/<em>J</em> &lt; 1. Image credit: Umberto Borla.</figcaption>
</figure>

I am interested in exploring the implications of generalized symmetries beyond ground-state properties, particularly how they organize quasiparticle excitations, constrain their interactions, and govern quantum many-body dynamics.

<h3 class="cv-subhead">Related papers</h3>
{% include research-papers.html papers="2025-Non-Inv-Sym_Breaking" %}

</section>

<p class="research-aside"><i class="fas fa-cube" aria-hidden="true"></i> You'll note I am a big fan of making nice 3D figures (which I make using Mathematica); you'll find lots more on my <a href="/publications/">publications page</a> and in my papers.</p>
