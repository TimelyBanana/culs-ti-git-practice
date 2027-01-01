# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn accepts? [dfa input]
  ``
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ``
  (var state (dfa :startState))
  (var i 0)
  (var alive true)
  #(printf "START input=%q startState=%q" input state)
  (while (and alive (< i (length input)))
    (def byte (get input i))
    (def row (get (dfa :deltaTransitions) state))
    #(printf "  step %d: state=%q byte=%d row=%q" i state byte row)
    (if (= row nil)
      (do
        #(print "  -> no row for this state, reject")
        (set alive false))
      (do
        (def next-state (get row byte))
        (if (= next-state nil)
          (do
            #(print "  -> no transition for this byte, reject")
            (set alive false))
          (do
            #(printf "  -> moves to %q" next-state)
            (set state next-state)))))
    (set i (+ i 1)))
  (var result false)
  (if alive
    (if (= true (get (dfa :acceptingState) state))
      (set result true)))
  #(printf "END alive=%q finalState=%q result=%q" alive state result)
  result
)

(defn complete? [dfa]
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  (var result true)
  (each state (dfa :states)
    (each symbol (dfa :alphabet)
      (def row (get (dfa :deltaTransitions) state))
      (def missing (or (= row nil) (= (get row symbol) nil)))
      #(printf "check state=%q symbol=%d missing=%q" state symbol missing)
      (if missing
        (set result false))))
  #(printf "complete? = %q" result)
  result
)


(defn state-count  [dfa]
  "The number of states of `dfa`."
  (var n 0)
  (each s (dfa :states)
    (set n (+ n 1)))
  n
)


# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as 
  { 
    :states    [:even :odd] #Q
    :alphabet  [(chr "a") (chr "b")] #Σ
    :deltaTransitions     { :even {(chr "a") :odd  (chr "b") :even} #δ
                            :odd  {(chr "a") :even (chr "b") :odd}} 
    :startState     :even #q₀
    :acceptingState {:even true} #F
  }
  ) # DONE

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3 
  { 
    :states    [:r0 :r1 :r2] #r0 = remainder 0, r1 = remainder 1, r2 = remainder 2
    :alphabet  [(chr "0") (chr "1")]
    :deltaTransitions     { :r0 {(chr "0") :r0  (chr "1") :r1}
                            :r1 {(chr "0") :r2 (chr "1") :r0}
                            :r2 {(chr "0") :r1 (chr "1") :r2}}
    :startState     :r0
    :acceptingState {:r0 true}
  }
  ) # Done

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab 
  { 
    :states    [:q0 :q1 :q2] #q0 = no a yet, q1 = last was a, q2 = last was ab
    :alphabet  [(chr "a") (chr "b")]
    :deltaTransitions     { :q0 {(chr "a") :q1  (chr "b") :q0}
                            :q1 {(chr "a") :q1 (chr "b") :q2}
                            :q2 {(chr "a") :q1 (chr "b") :q0}}
    :startState     :q0
    :acceptingState {:q2 true}
  }
  ) # Done

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab 
  { 
    :states    [:q0 :q1 :q2] #q0 = nothing read yet, q1 = read exactly a, q2 = read exactly ab
    :alphabet  [(chr "a") (chr "b")]
    :deltaTransitions     { :q0 {(chr "a") :q1 }
                            :q1 {(chr "b") :q2}
                            :q2 {}}
    :startState     :q0
    :acceptingState {:q2 true}
  }
  ) # Done


#(accepts? even-as "aab")
#(complete? even-as)
#(accepts? exactly-ab "abb")
#(complete? exactly-ab)

#(print (chr "a"))