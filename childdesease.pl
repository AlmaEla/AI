
/* MEDICAL DIAGNOSTIC SYSTEM */

:- dynamic xpositive/1.
:- dynamic xnegative/1.

go :-
    clear_facts,
    hypothesis(Disease), !,
    write('The patient probably has: '),
    write(Disease), nl,
    clear_facts.

go :-
    write('Sorry, I cannot diagnose the disease.'), nl,
    clear_facts.

positive(_, Symptom) :-
    xpositive(Symptom), !.

positive(Query, Symptom) :-
    \+ xnegative(Symptom),
    ask(Query, Symptom, Reply),
    Reply = y.

ask(Query, Symptom, Reply) :-
    write(Query), nl,
    read(Reply),
    remember(Symptom, Reply).

remember(Symptom, y) :-
    assertz(xpositive(Symptom)).

remember(Symptom, n) :-
    assertz(xnegative(Symptom)).

clear_facts :-
    retractall(xpositive(_)),
    retractall(xnegative(_)).

symptom(fever) :-
    positive('Does the patient have fever? (y/n)', fever).

symptom(rash) :-
    positive('Does the patient have rash? (y/n)', rash).

symptom(headache) :-
    positive('Does the patient have headache? (y/n)', headache).

symptom(runny_nose) :-
    positive('Does the patient have runny nose? (y/n)', runny_nose).

symptom(conjunctivitis) :-
    positive('Does the patient have conjunctivitis? (y/n)', conjunctivitis).

symptom(cough) :-
    positive('Does the patient have cough? (y/n)', cough).

symptom(body_ache) :-
    positive('Does the patient have body ache? (y/n)', body_ache).

symptom(chills) :-
    positive('Does the patient have chills? (y/n)', chills).

symptom(sore_throat) :-
    positive('Does the patient have sore throat? (y/n)', sore_throat).

symptom(sneezing) :-
    positive('Is the patient sneezing? (y/n)', sneezing).

symptom(swollen_glands) :-
    positive('Does the patient have swollen glands? (y/n)', swollen_glands).

hypothesis(measles) :-
    symptom(fever),
    symptom(cough),
    symptom(conjunctivitis),
    symptom(runny_nose),
    symptom(rash).

hypothesis(german_measles) :-
    symptom(fever),
    symptom(headache),
    symptom(runny_nose),
    symptom(rash).

hypothesis(flu) :-
    symptom(fever),
    symptom(headache),
    symptom(body_ache),
    symptom(conjunctivitis),
    symptom(chills),
    symptom(sore_throat),
    symptom(cough),
    symptom(runny_nose).

hypothesis(common_cold) :-
    symptom(headache),
    symptom(sneezing),
    symptom(sore_throat),
    symptom(chills),
    symptom(runny_nose).

hypothesis(mumps) :-
    symptom(fever),
    symptom(swollen_glands).

hypothesis(chicken_pox) :-
    symptom(fever),
    symptom(rash),
    symptom(body_ache),
    symptom(chills).

hypothesis(whooping_cough) :-
    symptom(cough),
    symptom(sneezing),
    symptom(runny_nose).
