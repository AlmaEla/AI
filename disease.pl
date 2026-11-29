% ==========================================
% AI LAB 8: MEDICAL DIAGNOSIS EXPERT SYSTEM
% SWI-PROLOG
% ==========================================

:- use_module(library(readutil)).
:- dynamic xpositive/1.
:- dynamic xnegative/1.


% ==========================================
% 1. MAIN PREDICATE
% ==========================================

go :-
    clear_facts,
    nl,
    writeln('===================================='),
    writeln('      MEDICAL DIAGNOSIS SYSTEM'),
    writeln('===================================='),
    nl,
    ( hypothesis(Disease) ->
        nl,
        format('The patient probably has: ~w~n', [Disease])
    ;
        nl,
        writeln('Sorry, I could not diagnose the disease.')
    ),
    clear_facts.


% ==========================================
% 2. DISEASE HYPOTHESIS RULES
% ==========================================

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


% ==========================================
% 3. SYMPTOM RULES
% ==========================================

symptom(fever) :-
    positive('Does the patient have fever?', fever).

symptom(rash) :-
    positive('Does the patient have rash?', rash).

symptom(cough) :-
    positive('Does the patient have cough?', cough).

symptom(headache) :-
    positive('Does the patient have headache?', headache).

symptom(runny_nose) :-
    positive('Does the patient have runny nose?', runny_nose).

symptom(conjunctivitis) :-
    positive('Does the patient have conjunctivitis?', conjunctivitis).

symptom(body_ache) :-
    positive('Does the patient have body ache?', body_ache).

symptom(chills) :-
    positive('Does the patient have chills?', chills).

symptom(sore_throat) :-
    positive('Does the patient have sore throat?', sore_throat).

symptom(sneezing) :-
    positive('Does the patient have sneezing?', sneezing).

symptom(swollen_glands) :-
    positive('Does the patient have swollen glands?', swollen_glands).


% ==========================================
% 4. CHECK STORED SYMPTOMS
% ==========================================

positive(_, Symptom) :-
    xpositive(Symptom), !.

positive(_, Symptom) :-
    xnegative(Symptom), !, fail.

positive(Query, Symptom) :-
    ask(Query, Reply),
    remember(Symptom, Reply),
    Reply == yes.


% ==========================================
% 5. ASK USER AND READ INPUT
% ==========================================

ask(Query, Reply) :-
    format('~w (y/n): ', [Query]),
    read_line_to_codes(user_input, Codes),
    (
        Codes == end_of_file
        -> Reply = no
        ;
        atom_codes(RawInput, Codes),
        normalize_space(atom(CleanInput), RawInput),
        downcase_atom(CleanInput, Answer),
        check_answer(Answer, Reply)
    ).


% ==========================================
% 6. VALIDATE USER INPUT
% ==========================================

check_answer(y, yes) :- !.
check_answer(yes, yes) :- !.
check_answer('y.', yes) :- !.
check_answer('yes.', yes) :- !.

check_answer(n, no) :- !.
check_answer(no, no) :- !.
check_answer('n.', no) :- !.
check_answer('no.', no) :- !.

check_answer(_, Reply) :-
    writeln('Invalid input! Please enter y or n.'),
    ask('Please answer again', Reply).


% ==========================================
% 7. REMEMBER USER ANSWERS
% ==========================================

remember(Symptom, yes) :-
    assertz(xpositive(Symptom)).

remember(Symptom, no) :-
    assertz(xnegative(Symptom)).


% ==========================================
% 8. CLEAR STORED ANSWERS
% ==========================================

clear_facts :-
    retractall(xpositive(_)),
    retractall(xnegative(_)).
