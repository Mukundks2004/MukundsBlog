---
title: A Hypothetical New Mathematical Field
date: 2025-09-02 17:00:00 +1000

categories: [Technical]
tags: [maths,hott,computer-science,programming,dsa,dijkstra,time-complexity,optimization]
image:
    path: https://img.mukunds.blog/posts/2025/09/a-hypothetical-new-mathematical-field/jwXisYO.jpeg
math: true
---

For the longest time have wanted to invent my own math. The way this typically goes is someone works their way to the edge of human knowledge through the years of research and study, and finally pushes that boundary back slightly by earning a PhD. In a small fraction of these cases, the existing tools are insufficient to establish the thesis in a meaningful way. And so new tools must be created.

I'm many years away from this, but I still fantasise. I would like to present a collection of thoughts in which I pose a problem and an innovative tool for solving it. Please note this is technically unfounded- my purpose is to expose my thought process when breaking down this problem.

## Background and Motivation

In computer science, perhaps the most famous algorithm studied by all undergraduate students is Dijkstra's algorithm. Named after computer scientist Edsger Dijkstra, it is a shockingly simple solution to the Single Source Shortest Path (SSSP) problem prevalent in the real world.

Algorithms can be measured and compared using a method call complexity analysis. The resources an algorithm can use are time and memory (space) so we use time complexity and space complexity to measure them. These tools do not have a standard unit, e.g., metres or seconds. Complexity is determined by how the running time/space scales relative to the size of the input. If running time scales linearly relative to input size, we describe the algorithm as taking 'linear time'. If output scales quadratically relative to input we call the algorithmic complexity 'quadratic'. If output is constant relative to input time we call it 'constant time' or 'unit time'.

If our goal is to measure computational cost, it is more 'accurate' to count discrete steps or instructions- perhaps modelled algebraically- rather than use complexity theory. But we’ll stay with time complexity for now. Returning to Dijkstra- strange news was doing rounds on LinkedIn only a few months ago. This longstanding giant was beaten! A new algorithm, also solving SSSP, was published with a lower time complexity.

For $$m$$ edges and $$n$$ vertices, instead of Dijkstra's $$O(m + n * log(n))$$, the new algorithm has $$O(m * log^{\frac{2}{3}}(n))$$. You can read the details of the implementation [in this paper](https://arxiv.org/abs/2504.17033). It remains to be seen: since both algorithms solve the same problem but one is "better", is this the *most* optimal algorithm or "best" algorithm that can exist ever? Can we do better?

Here is a simpler example of an algorithm to optimize, with a definitive answer. Say you have a nonempty unsorted list of positive integers. The task: to identify and return the largest integer in the list, using list operations. What is the most optimal (in terms of time complexity) solution? In this case, there is no way to find the largest element apart from iterating through the list linearly and keeping the maximum number saved in memory. Although I can write less efficient algorithms with redundant steps, like comparing every element to every other element and then doing a binary elimination. The linear search will never be beaten; it is the algorithmic equivalent of a straight line. The question we are interested in is "what is required to prove this?" and more broadly "how can this be derived?"

Unfortunately, it is a trivial consequence of Rice's theorem, which tells us that any non-trivial semantic property of a Turing Machine is undecidable, that no algorithm can ever tell if another algorithm is optimal. A more in depth explanation can be found [in this post](https://mathoverflow.net/questions/381795/algorithmically-decide-if-an-algorithm-has-optimal-time-complexity). It seems a shame that such a promising, novel posit is quashed so mercilessly before it even got the chance to be explored. Let us pretend that the argument we just made were not the case and provide it this chance anyway. This is how I would go about exploring the problem.

## Basics of Optimization

In high school we study calculus and learn that a function of a variable that varies continuously and is differentiable, e.g. $$f(x) = x^2 + 12x + 38$$, can be optimized to find a single, concrete, provably minimum value for $$x$$. For a student that has not yet learnt calculus, the task of "optimisation" may sound incredibly difficult as $$x$$ can be any value on the continuum. There are uncountably many options! It is easy to see how this could seem impossible. And yet for anyone that has completed high school mathematics, it is trivial.

Our student may then go on to study physics and learn the concept of a functional- a way to assign a numeric quantity to a function such that we can extremise not just a function but a family of functions. For example, finding the function with the shortest path from the point $$(0, 0)$$ to the point $$(1, 0)$$ on the cartesian plane.

$$C([0, 1])$$, which is the set of all continuous functions on the interval $$[0, 1]$$ ($$f: [0, 1] \to \mathbb{R}$$), is the broadest set of functions we will consider. Of those, take the ones that satisfy the boundary conditions $$f(0) = f(1) = 0$$ as candidates. We can use the calculus of variations- beltrami identity/euler lagrange equation- to find the exact unique function we are interested in and to prove it is a straight line.

What’s to stop us from taking a similar approach with algorithms, such as Dijkstra’s?

![optimization](https://img.mukunds.blog/posts/2025/09/a-hypothetical-new-mathematical-field/soap.jpg)
*The calculus of variations can be used to show the shape soap bubbles will take*

## My Proposition- Algorithmic Type Theory

SSSP can be formally defined. While there may be better preexisting mathematical frameworks suited for formally encoding constraints, type theory is an excellent starting point. Using techniques developed in HoTT and other fields connected to formal verification, we can define our data structures in a way that guarantee their properties. For example, the proposition that a graph is connected is a type, a connected graph is its own type, the proposition that a list is sorted is a type, and so on. Terms of these types prove the proposition that is the type. We can create and pass around these proofs, and we can create and pass around types that encode functions or operations on data structures in measurable, formally verifiable ways.

For (a simple) example, rather than adding an element to the end of a vector, we can add an element to the end of a vector and track the length as part of the type. This is a compile time constant that we can use in proofs rather than an unknown runtime quantity that may result in us performing an undefined operation on a data structure like popping an empty stack. These mistakes are the next generation of null pointer exceptions. If you have the technology, which we do, we should write our code to contain stronger compile time guarantees, the same way modern C# code never runs into `NullReferenceException` at runtime.

It is possible for us to define the requirements of an SSSP algorithm- that is, any algorithm that satisfies the SSSP contract, formally, as a type. Then any algorithm such as Dijkstra's or Bellman-Ford that meets the requirements of SSSP is a term of that type. While these algorithms vary, for example Bellman-Ford has the additional benefit of working on graphs with negative weights, the formal contract wouldn't require it. So both algorithms would be interchangeable terms of the type. The HoTT interpretation is that the formal contract is a type, which is a space, and each algorithm is a point in that space, between which there can be paths representing equalities. That way if an algorithm has the steps "swap $a$ and $b$" and another has "swap $b$ and $a$" at a different point, yet it does not affect the function of the algorithm and the contract is still met, the natural symmetry of the two algorithms would be accounted for as a path between them in the space of interest, representing an equality.

There are a few interesting realisations to be had here- firstly, that two algorithms that do exactly the same thing are actually connected. Many small steps can be made to transform one algorithm into the other. This transformation, or "homotopy equivalence", is the foundation of the field of Homotopy when applied to spaces. And now we are doing the same to algorithms. Secondly, the idea that when adding an instruction to an algorithm, we change the algorithm not in a discrete way by a finite amount but in a continuous way by a nonstandard, infinitesmal amount. Composition of successive instructions can be compared to successive compositions of generators of a lie algebra, in that they both continuify a discrete concept. Treating algorithms as continuous allows calculus to be introduced, which finally gives us a foundation to optimise mechanically.

I'm coining this imaginary field "Algorithmic Type Theory". Despite knowing of its impossibility, I think these sorts of exercises and thought experiments have value at multiple levels. It is fun to think about, it is educational, it is realistic that known mathematical theories are rediscovered, and who knows- fooling around always has the potential to prompt a novel discovery. It has happened before and it will happen again.
