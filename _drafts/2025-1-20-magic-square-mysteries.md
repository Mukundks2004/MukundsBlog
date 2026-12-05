---
title: LDR
date: 2024-12-18 17:00:00 +1100

categories: [Technical]
tags: [maths,programming,magic-square,technical]
image:
    path: /assets/img/lana_del_rey_background.jpg
---

Recently I've been getting into magic squares! I'll take the opportunity to share what I know about them, a fun programming exercise regarding how to solve them, and some mysteries about solvability requirements and its solvability implications when considering a magic square as a linear transformation. I won't actually solve any of these 'open' questions though, and leave that to a later article!

## What is a Magic Square?

A Magic Square (MS) is a mathematical object. And that's roughly the last time my definition will be coincident with the various MS alternatives floating around on the internet and in recreational maths books! I'll start by providing what I have seen to be the most widely accepted definition and modify and add to it to get to mine. 

An MS is an $$n$$ x $$n$$ grid, whose entries are the numbers from $$1$$ to $$n^2$$ without repetition. Note that such a sum ($$n^{2}(n^{2}+1)\frac{1}{2}$$) is always divisible by $$n$$. In the arranged grid, the sum of each row, each column, and both diagonals must be the same quantity -a special constant we shall denote $$k$$. The sum for a particular square is often omitted as it can be expressed in terms of $$n$$, and is precisely equal to $$\frac{1}{2}(n^3+n)$$ (The proof of this fact is left as an exercise for the reader).

## Examples

By our current definition, the following are classic squares:

|2|7|6|
|9|5|1|
|4|3|8|
$$k = \frac{1}{2}(n^3+n) = \frac{1}{2}(3^3+3) = 15$$

|7|12|1|14|
|2|13|8|11|
|16|3|10|5|
|9|6|15|4|
$$k = \frac{1}{2}(n^3+n) = \frac{1}{2}(4^3+4) = 34$$

With just the rudimentary definitions established above, we can already start asking deep and profound questions!
1) Can we construct an MS for any $$n$$?
2) How many such squares are there for a given $$n$$

The answer for the first question is surprisingly complicated! I will dedicate a future article to that. In the meantime, let us focus our attention to varying a preexisting square.

## Permuting the Square

In the case of the $$3 \times 3$$ square, there exists only one unique MS. Any other arrangement of the entries in this square simply yields another square equivalent to the above up to reflection and rotation. This is fairly straightforward to see, as only the $$5$$ can occupy the center entry. Then, the complements that add to $$10$$ ($$9$$ and $$1$$, $$8$$ and $$2$$, etc) most be placed diametrically opposite to each other. Since the $$7$$, $$8$$ and $$9$$ must not occur in any single sum (the same goes for their complements), they must be placed in a "dovetail" pattern.

In the case of the $$4 \times 4$$ square, there are 880 entries (link). This result was proved over several hundred years. In the case of the $$5 \times 5$$ MS, there are over 275 million squares unique up to rotation and reflection. This has not yet been formally proved, and is a result found by a program that systematically enumerates and counts squares. For $$n \ge 6$$ it is clear this is an open problem.

## Incomplete Squares





MSs have two single properties- an integer "size" $$n$$ and an abstract quantity "sum" $$k$$. A working MS consists of an ordered collection $$n^2$$ elements from a field. Since there are a square number of elements, it is conceivable that they can be arranged, on a sheet of paper, and moved around to form the shape of an $$n \times n $$ grid. If it possible to arrange the 
Consider any field, such as the field of reals. A magic square is a collection of elements of this field, meeting a fewA magic square is categorized by two important figures, its size $$n$$ and its "sum", $$k$$. The 