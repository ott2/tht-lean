# AroraBarak07: *Computational Complexity: A Modern Approach*, web draft 2007-01-08

Passages behind the alphabet-reduction citation (#19067), extracted with `pdftotext -layout` from
`papers/arorabarak-book.pdf` (PDF pp. 30–36, printed pp. 14–20; printed = PDF − 16). The
extraction drops the blank symbol and renders the start symbol `▷` as `B`; both are restored
below in brackets. Lines are rejoined; nothing else is changed.

## §1.2.1 The Turing Machine (printed p. 15, PDF p. 31)

> **Scratch Pad:** The scratch pad consists of k tapes. A tape is an infinite one-directional
> line of cells, each of which can hold a symbol from a finite set Γ called the alphabet of the
> machine. Each tape is equipped with a tape head that can potentially read or write symbols to
> the tape one cell at a time. The machine's computation is divided into discrete time steps, and
> the head can move left or right one cell in each step.
>
> The first tape of the machine is designated as the input tape. The machine's head can can only
> read symbols from that tape, not write them —a so-called read-only head.
>
> The k − 1 read-write tapes are called work tapes and the last one of them is designated as the
> output tape of the machine, on which it writes its final answer before halting its computation.

(printed p. 16)

> • A set Γ of the symbols that M's tapes can contain. We assume that Γ contains a designated
> "blank" symbol, denoted [□], a designated "start" symbol, denoted [▷] and the numbers 0 and 1.
> We call Γ the alphabet of M.
>
> • A set Q of possible states M's register can be in. We assume that Q contains a designated
> start state, denoted q_start and a designated halting state, denoted q_halt.
>
> • A function δ : Q × Γ^k → Q × Γ^{k−1} × {L, S, R}^k describing the rule M uses in performing
> each step.

(printed p. 17, PDF p. 33)

> (If the machine tries to move left from the leftmost position of a tape then it will stay in
> place.) All tapes except for the input are initialized in their first location to the start
> symbol [▷] and in all other locations to the blank symbol [□]. The input tape contains initially
> the start symbol [▷], a finite non-blank string ("the input"), and the rest of its cells are
> initialized with the blank symbol [□]. All heads start at the left ends of the tapes and the
> machine is in the special starting state q_start. ... The special halting state q_halt has the
> property that once the machine is in q_halt, the transition function δ does not allow it to
> further modify the tape or change states.

## Definition 1.4 (Computing a function and running time), printed p. 17, PDF p. 33

> Let f : {0,1}* → {0,1}* and let T : N → N be some functions, and let M be a Turing machine. We
> say that M computes f in T(n)-time if for every x ∈ {0,1}*, if M is initialized to the start
> configuration on input x, then after at most T(|x|) steps it halts with f(x) written on its
> output tape.

## Remark 1.5 (Time-constructible functions), printed p. 17

> We say that a function T : N → N is time constructible if T(n) ≥ n and there is a TM M that
> computes the function x ↦ ⌞T(|x|)⌟ in time T(n).

## §1.2.2 and Claim 1.8, printed p. 19 (p1.9), PDF p. 35

> Most of the specific details of our definition of Turing machines are quite arbitrary. For
> example, the following simple claims show that restricting the alphabet Γ to be {0, 1, [□],
> [▷]}, restricting the machine to have a single work tape, or allowing the tapes to be infinite
> in both directions will not have a significant effect on the time to compute functions.

> **Claim 1.8** For every f : {0,1}* → {0,1} and time-constructible T : N → N, if f is computable
> in time T(n) by a TM M using alphabet Γ then it is computable in time 4 log |Γ| T(n) by a TM M̃
> using the alphabet {0, 1, [□], [▷]}.

Proof sketch (printed pp. 19–20):

> Let M be a TM with alphabet Γ, k tapes, and state set Q that computes the function f in T(n)
> time. We will show a TM M̃ computing f with alphabet {0, 1, [□], [▷]}, k tapes and a set Q′ of
> states which will be described below. The idea behind the proof is simple: one can encode any
> member of Γ using log |Γ| bits. Thus, each of M̃'s work tapes will simply encode one of M's
> tapes: for every cell in M's tape we will have log |Γ| cells in the corresponding tape of M̃.
>
> To simulate one step of M, the machine M̃ will: (1) use log |Γ| steps to read from each tape
> the log |Γ| bits encoding a symbol of Γ (2) use its state register to store the symbols read,
> (3) use M's transition function to compute the symbols M writes and M's new state given this
> information, (3) store this information in its state register, and (4) use log |Γ| steps to
> write the encodings of these symbols on its tapes.
>
> ... It is not hard to see that for every input x ∈ {0,1}^n, if on input x the TM M outputs
> f(x) within T(n) steps, then M̃ will output the same value within less than 4 log |Γ| T(n)
> steps.

Footnote 3: "Recall our conventions that log is taken to base 2, and non-integer numbers are
rounded up when necessary."
