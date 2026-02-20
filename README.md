Mealy FSM (Overlapping) for Sequence 01011

A Mealy Finite State Machine (FSM) is a sequential circuit in which the output depends on both the present state and the current input.
In an overlapping sequence detector, the machine can reuse part of the detected sequence to search for the next occurrence without resetting to the initial state.

🔹 Sequence to Detect: 01011

The FSM generates output 1 whenever the input sequence 01011 is detected; otherwise, output is 0.

🔹 Why Overlapping?

If the input is:

0101101011

The second sequence starts before the first one completely resets.
An overlapping FSM detects both sequences efficiently.

🔹 State Description

Let the states represent progress in matching the sequence:

* S0 – Initial state (no match)
* S1 – Detected 0
* S2 – Detected 01
* S3 – Detected 010
* S4 – Detected 0101

When the next input is 1 in state S4, the full sequence 01011 is detected → Output = 1.

Because it is Mealy type, the output is produced on the transition (not stored in the state).

🔹 Key Characteristics

* Output depends on state + input
* Fewer states than Moore machine
* Faster response (output generated immediately)
* Efficient for sequence detection

🔹 Applications

* Pattern recognition
* Digital communication receivers
* Error detection systems
* Serial data monitoring
