
/* ANIMAL IDENTIFICATION EXPERT SYSTEM */

:- dynamic known/2.

identify(Animal) :-
    clear_facts,
    animal(Animal), !,
    write('Animal is likely: '),
    write(Animal), nl,
    clear_facts.

identify(_) :-
    write('Sorry, unknown animal.'), nl,
    clear_facts.

ask(Question, Answer) :-
    known(Question, Answer), !.

ask(Question, Answer) :-
    format('Does it ~w? (y/n): ', [Question]),
    read(Input),
    assertz(known(Question, Input)),
    Input = Answer.

has(Feature) :-
    ask(Feature, y).

can(Ability) :-
    ask(Ability, y).

eats(Food) :-
    ask(Food, y).

lives_in(Place) :-
    ask(Place, y).

animal(tiger) :-
    has(have_fur),
    has(have_claws),
    eats(eat_meat),
    lives_in(land).

animal(elephant) :-
    has(have_trunk),
    has(have_big_ears),
    eats(eat_plants),
    lives_in(land).

animal(eagle) :-
    has(have_feathers),
    can(fly),
    eats(eat_meat),
    lives_in(air).

animal(shark) :-
    lives_in(water),
    has(have_fins),
    eats(eat_meat).

animal(cow) :-
    has(have_fur),
    has(have_four_legs),
    eats(eat_plants),
    lives_in(land).

animal(parrot) :-
    has(have_feathers),
    can(fly),
    eats(eat_seeds),
    lives_in(air).

animal(dolphin) :-
    lives_in(water),
    can(swim),
    eats(eat_fish).

clear_facts :-
    retractall(known(_, _)).
