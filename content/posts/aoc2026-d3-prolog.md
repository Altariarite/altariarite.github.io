+++
title = "Advent of Code 2026 in Prolog"
date = 2026-12-12
+++

This year I am doing AoC and learning Prolog. Today I came across the problem in Day 3. I think it is particularly nice to solve in Prolog. The first part goes like this:

The map is a grid where each position either contains a tree (#) or just ground (.). Your job is to count the number of times that four trees occur exactly at the four corners of a grid-aligned square. For example:

This map contains 5 squares (four small and one large):
```
#.#.#
.....
#.#.#
.....
#.#.#
```
This map contains 30 squares:
```
#####
#####
#####
#####
#####
```
Analyze your map of all the trees in the area. How many squares does the map contain?

As [Dave](https://codestool.coding-gnome.com/courses/coding-stones-introduction-to-prolog) said, in Prolog, the important thing is to find a representation of the facts and definitions of a problem. The rest will follow naturally. Here first we need to represent where are the trees. That's easy.

```prolog
tree(0,0).
tree(0,2).
tree(0,4).
tree(2,0).
tree(2,2).
tree(2,4).
```
Then we need to define what's a square. This is also sort of similar to another regular programming language.
```prolog
square(R, C, Side) :-
    tree(R, C),
    tree(R, C1),
    C1 > C,
    Side is C1 - C,
    tree(R1, C),
    R1 is R + Side,
    tree(R1, C1).
```
Reading in Prolog, this means: we have a square at `(R,C)`, with side length of `Side`, if
- we have a tree at `(R, C)`
- we have a tree at `(R, C1)` (same R as the previous tree)
- we have other trees that forms the same side length as these 2 trees

Then the problem is just magically solved! If we run square, Prolog would find all the possible values that it can fill in `(R, C, Side)`

I used the following to count all the possible solution to `square`.
```prolog
p1(Ans) :-
    aggregate_all(count, square(_, _, _), Ans).
```

It feels nice that I can just get what I want. Maybe this is vibe coding in the 90s :D?
