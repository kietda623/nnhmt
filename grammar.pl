:- encoding(utf8).
:- ensure_loaded(lexicon).

s(s(NP, VP)) -->
    np(NP), vp(VP).
s(s(NP, VP, PP)) -->
    np(NP), vp_core(VP), pp(PP).
s(s(Time, ',', NP, VP)) -->
    advp_time(Time), [','], np(NP), vp(VP).
s(s(Time, ',', NP, VP, PP)) -->
    advp_time(Time), [','], np(NP), vp_core(VP), pp(PP).

vp(VP) -->
    vp_core(VP).
vp(VP) -->
    vp_parts(Parts), pp(PP),
    { append(Parts, [PP], WithPP), VP =.. [vp|WithPP] }.

vp_core(VP) -->
    vp_parts(Parts), { VP =.. [vp|Parts] }.

% Verb class determines which complement the VP must consume.
vp_parts(Parts) -->
    verb_adverb(Adverbs, AdverbClass), verb_negation(Negations),
    v(v(Word), Frame),
    adverb_allowed(AdverbClass, Word),
    complement(Complements, Frame),
    { append(Negations, [v(Word)|Complements], AfterAdverbs),
      append(Adverbs, AfterAdverbs, Parts) }.

verb_adverb([], absent) --> [].
verb_adverb([advp(adv(A))], aspect) --> [A], { entry(A, aspect_adverb) }.
verb_adverb([advp(adv(A))], degree) --> [A], { entry(A, degree_adverb) }.

adverb_allowed(absent, _) --> [].
adverb_allowed(aspect, _) --> [].
adverb_allowed(degree, Word) --> { entry(Word, vp_complement_verb) }.

verb_negation([]) --> [].
verb_negation([neg(W)]) --> [W], { entry(W, negation) }.

complement([], intransitive) --> [].
complement([NP], transitive) --> np(NP).
complement([VP], vp_complement_verb) --> bare_vp(VP).

bare_vp(vp(V)) --> v(V, intransitive).
bare_vp(vp(V, NP)) --> v(V, transitive), np(NP).

v(v(W), Frame) -->
    [W], { member(Frame, [intransitive, transitive, vp_complement_verb]), entry(W, Frame) }.

np(NP) --> np(NP, _).

np(np(pn(W)), person) --> [W], { entry(W, proper_name) }.
np(np(pn(W)), person) --> [W], { entry(W, pronoun) }.
np(NP, Kind) --> nominal(NP, Kind).
np(np(Det, NP), Kind) --> det(Det), nominal(NP, Kind).
np(np(n(T), NP), person) -->
    [T], { entry(T, title_noun) }, simple_nominal(NP, person).

nominal(NP, Kind) --> simple_nominal(NP, Kind).
nominal(NP, Kind) -->
    unit(un(U)), noun(n(N), Kind), { unit_for(U, N) },
    noun_modifiers(Modifiers),
    { UnitNP = np(un(U), n(N)),
      ( Modifiers = [] -> NP = UnitNP
      ; NP =.. [np, UnitNP|Modifiers]
      ) }.

simple_nominal(NP, Kind) -->
    noun(N, Kind), noun_modifiers(Modifiers),
    { NP =.. [np, N|Modifiers] }.

noun_modifiers([]) --> [].
noun_modifiers([AdjP]) --> adjp(AdjP).
noun_modifiers([Dem]) --> dem(Dem).
noun_modifiers([AdjP, Dem]) --> adjp(AdjP), dem(Dem).

noun(n(W), person) --> [W], { entry(W, person_noun) }.
noun(n(W), object) --> [W], { entry(W, object_noun) }.
noun(n(W), place) --> [W], { entry(W, place_noun) }.

unit(un(W)) --> [W], { entry(W, unit_noun) }.

det(det(W)) --> [W], { entry(W, determiner) }.
det(det(cd(W))) --> [W], { entry(W, cardinal) }.

adjp(adjp(adj(W))) --> [W], { entry(W, adjective) }.
adjp(adjp(adv(A), adj(W))) -->
    [A, W], { entry(A, degree_adverb), entry(W, adjective) }.

dem(dem(W)) --> [W], { entry(W, demonstrative) }.

pp(pp(p(P), NP)) -->
    [P], { entry(P, preposition) }, np(NP, place).

advp_time(advp_time(W)) --> [W], { entry(W, time_adverb) }.
