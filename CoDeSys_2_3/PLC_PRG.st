PROGRAM PLC_PRG
VAR
    (* Inputs for logic operations and expression variants *)
    A1, B1, C1                 : BOOL := FALSE;
    A2, B2, C2                 : BOOL := FALSE;

    (* Rising-edge button for equation calculation *)
    in1                        : BOOL := FALSE;
    in1_old                    : BOOL := FALSE;

    (* Logical operation outputs *)
    logic_and                  : BOOL;
    logic_or                   : BOOL;
    logic_xor                  : BOOL;
    logic_not                  : BOOL;

    (* Expression outputs for variants 1 and 2 *)
    expr_v1                    : BOOL;
    expr_v2                    : BOOL;

    (* Arithmetic operation inputs and outputs *)
    NumA1, NumB1               : INT := 0;
    AddOut, MulOut, SubOut     : INT;
    DivOut                     : REAL;
    ModOut                     : INT;
    DivError                   : BOOL;

    (* Equation inputs and output *)
    R1                         : REAL := 60.0;
    R2                         : REAL := 89.0;
    R3                         : REAL := 20.0;
    R4                         : REAL := 4.0;
    R5                         : REAL;
    CalcError                  : BOOL;
END_VAR

(* Task 1: logic operations *)
logic_and := A1 AND B1;
logic_or  := A1 OR B1;
logic_xor := A1 XOR B1;
logic_not := NOT A1;

(* Task 1: arithmetic operations *)
AddOut := NumA1 + NumB1;
MulOut := NumA1 * NumB1;
SubOut := NumA1 - NumB1;

DivError := NumB1 = 0;
IF NOT DivError THEN
    DivOut := INT_TO_REAL(NumA1) / INT_TO_REAL(NumB1);
    ModOut := NumA1 MOD NumB1;
ELSE
    DivOut := 0.0;
    ModOut := 0;
END_IF;

(* Task 2, variant 1: NOT A OR B AND (NOT C XOR A) *)
expr_v1 := (NOT A1) OR (B1 AND ((NOT C1) XOR A1));

(* Task 2, variant 2: NOT(A AND NOT B XOR C) OR A *)
expr_v2 := (NOT ((A2 AND (NOT B2)) XOR C2)) OR A2;

(* Task 3: calculate R5 on the rising edge of in1 *)
IF in1 AND NOT in1_old THEN
    CalcError := (R2 + 11.0) = 0.0;
    IF NOT CalcError THEN
        R5 := ((R1 - 10.0) / (R2 + 11.0)) * (R3 - 4.0) + R4;
    ELSE
        R5 := 0.0;
    END_IF;
END_IF;

in1_old := in1;
