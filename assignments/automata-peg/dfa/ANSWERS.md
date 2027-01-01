# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: The immutable characteristic of structs(hash tables) is well suited for the static DFA structure. So a nested struct is used.

```
   Q is :states = tuple(ordered list).
   Σ is :alphabet = tuple.
   δ is :deltaTransitions, a struct of structs.
   q₀ is :startState = single keyword.
   F is :acceptingState, struct used as a set.
```

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?


   Answer: In even-as, the startState is even, and even is accepting. In div-by-3 an empty string parses as 0 which has a remainder of 0 which is accepting. 


3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: Four transitions lead to the dead state, which is a self loop on both a and b: 
```
   q0 on b. 
   q1 on a. 
   q2 on a. 
   q2 on b. 
```

   For a byte outside the alphabet (Σ), rejecting is better sense wise than raising an error because normally errors are reserved for exceptional situations, such as bugs or a broken program state, where the function can't produce a meaningful answer. 

   
   The question "is this word in the language" always has a meaningful answer, which is "no". A string containing a symbol outside Σ isn't in Σ*, so it can't be in the language, and rejecting it is the correct approach.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.


   Answer: Because modulo of 3 has three possible outputs and each needs to be mapped separately.
   

   To show that no state can be removed, we look for a word that behaves differently for each state pair.

```
   For r1,r2 with word 1 = 
      start r1 -> read 1 -> r0 -> accepting
      start r2 -> read 1 -> r2 -> not accepting
   ```
```
   For r0 and r1 with the empty word:
      start r0 → read nothing → r0 → accepting
      start r1 → read nothing → r1 → not accepting
```     

```
   For r0 and r2 with the empty word:
      start r0 → read nothing → r0 → accepting
      start r2 → read nothing → r2 → not accepting
```

Sources and help used (if any): Course materials, https://janet-lang.org/1.12.2/api/misc.html Top Level Bindings for all the available functions, Claude for feedback and explanations.
https://janetdocs.org/core-api/string/format
