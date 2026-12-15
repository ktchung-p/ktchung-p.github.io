(* ::Package:: *)
(* Cage-nets with three open ends in the U(1) X-cube fracton spin liquid.
   Companion to the 1-form (spin ice) and 2-form (spin vorticity) pictures; the
   style follows "Pyrochlore Diamond Spin Ice Strings.nb".

   A net is a list of unit links {p, mu, s}: the link from p to p+e_mu, with the
   flipped spin pointing along s e_mu. With Q_mu(v) the flux out of vertex v
   through its two mu-links, the ground-state rule is Q_x = Q_y = Q_z at every
   octahedron (zero E_u quadrupole). Only the open ends (lineons) violate it. *)

siteColor = Black; spinColor = RGBColor[1., 0.28, 0.1];
axisColor = {RGBColor[0.25, 0.62, 1.], RGBColor[0.3, 0.9, 0.15], RGBColor[0.95, 0.25, 0.2]};
e = IdentityMatrix[3];

arm[p_, mu_, len_] := Table[{p + If[len > 0, i, -i - 1] e[[mu]], mu, Sign[len]}, {i, 0, Abs[len] - 1}];

(* ---- local rule ---- *)
charges[net_] := Merge[Flatten[{#[[1]] -> #[[3]] e[[#[[2]]]],
      (#[[1]] + e[[#[[2]]]]) -> -#[[3]] e[[#[[2]]]]} & /@ net], Total];
ends[net_] := Keys@Select[charges[net], ! SameQ @@ # &];
checkNet[net_, nEnds_] := Module[{q = charges[net], x = ends[net], g},
   g = Graph[UndirectedEdge[#[[1]], #[[1]] + e[[#[[2]]]]] & /@ net];
   If[! (DuplicateFreeQ[net[[All, ;; 2]]] && ConnectedGraphQ[g] && Length[x] == nEnds &&
       AllTrue[x, Count[q[#], 0] == 2 && VertexDegree[g, #] == 1 &]),
    Print["INVALID NET"]; Exit[1]];
   Print["valid: ", Length[net], " links, ", Length[x], " lineons at ", x]];

(* ---- drawing ---- *)
octa[r_, o_, c_ : Lighter@Brown] := {c, Opacity[o], EdgeForm[{GrayLevel[.35], Opacity[.5], Thickness[.0006]}],
   GraphicsComplex[Flatten[{r + #/2, r - #/2} & /@ e, 1],
    Polygon[Flatten[Table[{i, j, k}, {i, {1, 2}}, {j, {3, 4}}, {k, {5, 6}}], 2]]]};
spin[{p_, mu_, s_}, op_, rad_, ah_] := With[{m = p + e[[mu]]/2, d = s e[[mu]]},
   {AmbientLight[GrayLevel[.5]], Arrowheads[ah], spinColor, Opacity[op], Arrow@Tube[{m - .27 d, m + .36 d}, rad]}];
link[{p_, mu_, ___}, rad_, c_ : Black] := {c, Tube[{p, p + e[[mu]]}, rad]};

(* straight runs of links, each drawn as one tube *)
runs[net_] := Flatten[Table[Module[{l = Select[net, #[[2]] == mu &][[All, 1]], g},
     g = GatherBy[l, Delete[#, mu] &];
     Flatten[Split[SortBy[#, #[[mu]] &], #2[[mu]] == #1[[mu]] + 1 &] & /@ g, 1] /.
       r : {{_Integer, _, _} ..} :> {mu, First[r], Last[r] + e[[mu]]}], {mu, 3}], 1];
tubes[net_, rad_, op_] := {AmbientLight@White, Opacity[op],
   {axisColor[[#1]], CapForm["Round"], Tube[{#2, #3}, rad]} & @@@ runs[net]};
(* a lineon carries charge only along its line of motion, which sets its colour *)
lineon[net_, r_, rad_] := {Specularity[White, 25], AmbientLight[GrayLevel[.45]],
   axisColor[[First@FirstPosition[charges[net][r], _?(# != 0 &)]]], Sphere[r, rad]};

render[prims_, vp_, size_] := Graphics3D[prims, Boxed -> False, SphericalRegion -> False,
   ViewPoint -> vp, ViewVertical -> {0, 0, 1}, PlotRangePadding -> .6,
   Lighting -> {"Standard"}, ImageSize -> size, Background -> White];

(* ---- 1. three lineon lines meeting at a point ---- *)
star = Join[arm[{0, 0, 0}, 1, 2], arm[{0, 0, 0}, 2, -2], arm[{0, 0, 0}, 3, 2]];
checkNet[star, 3];
(* surrounding spins (faded), chosen so that Q_x = Q_y = Q_z = 0 at the centre and
   along the arms, while each end has Q != 0 only along its own line *)
starEnv = Join[
   {{{-1, 0, 0}, 1, 1}, {{0, 0, 0}, 2, -1}, {{0, 0, -1}, 3, 1}},       (* into the centre *)
   {{{2, 0, 0}, 1, -1}, {{0, -3, 0}, 2, 1}, {{0, 0, 2}, 3, -1}},       (* into the lineons *)
   {{{1, 0, 0}, 2, 1}, {{1, -1, 0}, 2, 1}, {{1, 0, 0}, 3, -1}, {{1, 0, -1}, 3, -1},
    {{0, -1, 0}, 1, 1}, {{-1, -1, 0}, 1, 1}, {{0, -1, 0}, 3, 1}, {{0, -1, -1}, 3, 1},
    {{0, 0, 1}, 1, -1}, {{-1, 0, 1}, 1, -1}, {{0, 0, 1}, 2, -1}, {{0, -1, 1}, 2, -1}}];
Module[{q = charges[Join[star, starEnv]]},
  Print["star, full octahedra: ", {#, q[#]} & /@ Keys@charges[star]]];

(* faded links stop short of the next octahedron centre, which is not drawn *)
stub[{p_, mu_, _}] := With[{q = p + e[[mu]], v = Keys@charges[star]},
   {GrayLevel[.6], Tube[If[MemberQ[v, p], {p, p + .88 e[[mu]]}, {q, q - .88 e[[mu]]}], .006]}];

starPrims = {
   link[#, .012] & /@ star, stub /@ starEnv,
   {siteColor, Sphere[#, .035] & /@ Complement[Keys@charges[star], ends[star]]},
   octa[#, .14] & /@ Keys@charges[star],
   spin[#, 1, .032, .034] & /@ star, spin[#, .3, .024, .026] & /@ starEnv,
   tubes[star, .095, .35], lineon[star, #, .17] & /@ ends[star]};
starFig = render[starPrims, 3.4 Normalize[{2.6, -4.2, 2.1}], 900];

(* ---- 2. "jungle gym" cage-net ---- *)
jungleGym = {{{1,2,3},1,-1}, {{1,2,3},2,-1}, {{1,2,3},3,-1}, {{1,2,4},1,1}, {{1,2,4},2,1},
   {{1,3,3},2,-1}, {{1,3,4},2,1}, {{1,4,3},1,1}, {{1,4,3},3,1}, {{1,4,4},1,-1}, {{2,-1,2},2,-1},
   {{2,0,2},1,1}, {{2,0,2},3,1}, {{2,0,3},1,-1}, {{2,0,3},2,-1}, {{2,1,3},2,-1}, {{2,2,-1},3,-1},
   {{2,2,0},3,-1}, {{2,2,1},3,-1}, {{2,2,2},3,-1}, {{2,2,4},1,1}, {{2,4,3},1,1}, {{2,4,4},1,-1},
   {{3,0,2},1,1}, {{3,0,3},1,-1}, {{3,2,3},1,1}, {{3,2,3},2,1}, {{3,2,3},3,1}, {{3,2,4},2,-1},
   {{3,3,3},1,-1}, {{3,3,3},3,-1}, {{3,3,4},1,1}, {{3,4,3},1,1}, {{3,4,4},1,-1}, {{4,0,2},2,-1},
   {{4,0,2},3,-1}, {{4,0,3},2,1}, {{4,1,2},2,-1}, {{4,1,3},2,1}, {{4,2,2},1,1}, {{4,2,2},3,1},
   {{4,3,3},2,1}, {{4,3,3},3,1}, {{4,3,4},2,-1}, {{4,4,3},3,-1}, {{5,2,2},1,1}};
checkNet[jungleGym, 3];
gymPrims = {
   link[#, .015] & /@ jungleGym,
   {siteColor, Sphere[#, .045] & /@ Complement[Keys@charges[jungleGym], ends[jungleGym]]},
   spin[#, 1, .032, .027] & /@ jungleGym,
   tubes[jungleGym, .1, .4], lineon[jungleGym, #, .23] & /@ ends[jungleGym]};
gymFig = render[gymPrims, 3.4 Normalize[{2.3, -4.2, 1.7}], 900];

(* ---- export: separate panels, and the two side by side with a title ---- *)
out = FileNameJoin[{DirectoryName[$InputFileName], "..", "images"}];
trim[img_] := ImageTake[img, Sequence @@ (MinMax[#] + {-4, 4} & /@
      Transpose@Position[ImageData[ColorConvert[img, "Grayscale"]], _?(# < .985 &), {2}])];
raster[g_] := trim@RemoveAlphaChannel[Rasterize[g, "Image", ImageResolution -> 200], White];
{starImg, gymImg} = raster /@ {starFig, gymFig};
(* scale so that the spins have comparable size in both panels *)
fit[img_, w_, h_] := ImageCrop[ImageResize[img, {{w}, {h}}], {w, h}, Padding -> White];
panels = ImagePad[ImageAssemble[{{fit[starImg, 1000, 1000], Image[ConstantArray[1, {1000, 90, 3}]],
      fit[gymImg, 1060, 1000]}}], 40, White];
title = trim@ImagePad[#, 10, White] &@RemoveAlphaChannel[#, White] &@Rasterize[Style["Fracton\[NonBreakingSpace]Spin\[NonBreakingSpace]Liquid\[NonBreakingSpace](Cage\:2010Net)", Bold, Underlined, Black,
     FontFamily -> "Helvetica", 22], "Image", ImageResolution -> 160, Background -> White];
combined = ImageAssemble[{{ImageCrop[title, {ImageDimensions[panels][[1]], 130}, Padding -> White]}, {panels}}];
Export[FileNameJoin[{out, "cage-net-star.png"}], ImagePad[ImageResize[starImg, 1400], 30, White]];
Export[FileNameJoin[{out, "cage-net-jungle-gym.png"}], ImagePad[ImageResize[gymImg, 1400], 30, White]];
Export[FileNameJoin[{out, "cage-nets.png"}], combined];
