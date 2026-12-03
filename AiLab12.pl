% --- Facts: Graph edges between cities ---
edge('Dammam', 'Qatif').
edge('Qatif', 'Madinah').
edge('Madinah', 'Makkah').
edge('Madinah', 'Tabuk').
edge('Tabuk', 'Taif').
edge('Taif', 'Makkah').
edge('Taif', 'Dammam').
edge('Dammam', 'Riyadh').

% --- Undirected connection helper ---
connected(X, Y) :-
    edge(X, Y);
    edge(Y, X).

% --- Main predicate: travel(Start, Finish, Path) ---
travel(From, To, Path) :-
    path(From, To, [From], RevPath),
    reverse(RevPath, Path).

% --- Base case: reached destination ---
path(Goal, Goal, Visited, Visited).

% --- Recursive case: move to an unvisited neighboring city ---
path(Current, Goal, Visited, Path) :-
    connected(Current, Next),
    \+ member(Next, Visited),
    path(Next, Goal, [Next | Visited], Path).
