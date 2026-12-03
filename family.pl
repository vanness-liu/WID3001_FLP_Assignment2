/*  WID3001 Assignment 2 - Logic Programming (family.pl)
    Group members:
    1. Matthewdass A/L Sandanadass (23004906)
    2. Vanness Liu Chuen Wei (23005021)
    3. Ong Zhao Qian (23004986)
    - Section 3 Student ID: 23005021 (odd) -> new children's parents: edward, sophie
*/

% ===== FACTS (Person A) =====
% Person C adds x_23005021 / y_23005021 facts here, next to the others.

% male/1
male(william).
male(harry).
male(charles).
male(george).
male(philip).
male(edward).
male(james).
male(x_23005021). 

% female/1
female(diana).
female(camilla).
female(elizabeth).
female(sophie).
female(louise).
female(y_23005021). 

% parent(Parent, Child)
parent(george, elizabeth).
parent(elizabeth, charles).
parent(philip, charles).
parent(elizabeth, edward).
parent(philip, edward).
parent(charles, william).
parent(diana, william).
parent(charles, harry).
parent(diana, harry).
parent(edward, louise).
parent(sophie, louise).
parent(edward, james).
parent(sophie, james).
parent(edward, x_23005021).
parent(sophie, x_23005021).
parent(edward, y_23005021).
parent(sophie, y_23005021).

% wife(Wife, Husband)
wife(elizabeth, philip).
wife(diana, charles).
wife(camilla, charles).
wife(sophie, edward).

% ===== RULES 1-2 (Person A) =====

% husband(Man, Woman)
husband(Man, Woman) :- wife(Woman, Man).

% person(P)
person(P) :- male(P).
person(P) :- female(P).



% ===== RULES 3-5 (Person B) =====

% mother(Mother, Child)
mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

% father(Father, Child)
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

% sibling(Sibling1, Sibling2, Parent)
sibling(Sibling1, Sibling2, Parent) :-
    parent(Parent, Sibling1),
    parent(Parent, Sibling2),
    Sibling1 \= Sibling2.

% brother(Brother, Person)
brother(Brother, Person) :-
    male(Brother),
    sibling(Brother, Person, _).



% ===== RULE 6 (Person C) =====

% ancestor(Predecessor, Successor)
ancestor(Predecessor, Successor) :-
    parent(Predecessor, Successor).
ancestor(Predecessor, Successor) :-
    parent(Predecessor, Middle),
    ancestor(Middle, Successor).

