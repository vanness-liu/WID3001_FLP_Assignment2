/*  WID3001 - Assignment 2 - Logic Programming
    File: family.pl  (SWI-Prolog 10.0+)

    Student ID used for Section 3: 23005021  (last digit 1 = ODD)
      -> new children x_23005021 and y_23005021 are children of edward and sophie.

    Ownership (edit ONLY inside your own section to avoid merge conflicts):
      Person A : Section 1 - ground facts (male/1, female/1, parent/2, wife/2)
      Person B : Section 2 - rules
      Person C : Section 3 - extended facts for the two new children
*/

% male/1, female/1 and parent/2 have clauses in both Section 1 and Section 3.
% This directive stops SWI-Prolog from warning that the clauses are not together.
:- discontiguous male/1, female/1, parent/2.


% ===================================================================
% ===== SECTION 1: FACTS (Person A) =====
% Ground facts only. People: william, harry, charles, diana, camilla,
% george, elizabeth, philip, edward, sophie, louise, james.
% ===================================================================

% --- male(X): X is a man ---


% --- female(X): X is a woman ---


% --- parent(P, C): P is a parent of C (parent first, child second!) ---


% --- wife(W, H): W is (or was) the wife of H ---


% ===== END SECTION 1 (Person A) =====


% ===================================================================
% ===== SECTION 2: RULES (Person B) =====
% ===================================================================

% 2.1 husband(Man, Woman): derive from wife/2, do NOT list as facts.


% 2.2 person(P): P is male or female.


% 2.3 mother(Mother, Child) and father(Father, Child).


% 2.4 sibling(Sibling1, Sibling2, Parent): share Parent, and a person
%     is NOT their own sibling.


% 2.5 brother(Brother, Person).


% 2.6 ancestor(Predecessor, Successor): there is a bloodline from
%     Predecessor to Successor (recursive over parent/2).


% ===== END SECTION 2 (Person B) =====


% ===================================================================
% ===== SECTION 3: EXTENDED DATABASE (Person C) =====
% Student ID 23005021, last digit odd -> parents are edward and sophie.
% ===================================================================

% --- Gender facts for x_23005021 and y_23005021 (choose genders) ---


% --- Parent facts: both edward and sophie for each child ---


% ===== END SECTION 3 (Person C) =====
