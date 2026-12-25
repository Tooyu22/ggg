PROGRAM PLC_PRG
VAR
    (* Логические входы *)
    A1, B1, C1                 : BOOL := FALSE;
    A2, B2, C2                 : BOOL := FALSE;

    (* Кнопка расчёта уравнения *)
    in1                        : BOOL := FALSE;
    in1_old                    : BOOL := FALSE;

    (* Логические выходы, вариант 1 *)
    logic_and                  : BOOL;
    logic_or                   : BOOL;
    logic_xor                  : BOOL;
    logic_not                  : BOOL;

    (* Логические выражения вариантов 1 и 2 *)
    expr_v1                    : BOOL;
    expr_v2                    : BOOL;

    (* Числовые входы и выходы *)
    NumA1, NumB1               : INT := 0;
    AddOut, MulOut, SubOut     : INT;
    DivOut                     : REAL;
    ModOut                     : INT;

    (* Переменные для задания 3 *)
    R1                         : REAL := 60.0;
    R2                         : REAL := 89.0;
    R3                         : REAL := 20.0;
    R4                         : REAL := 4.0;
    R5                         : REAL;
END_VAR

(* Задание 1: логические операции *)
logic_and := A1 AND B1;
logic_or  := A1 OR B1;
logic_xor := A1 XOR B1;
logic_not := NOT A1;

(* Задание 1: арифметические операции *)
AddOut := NumA1 + NumB1;
MulOut := NumA1 * NumB1;
SubOut := NumA1 - NumB1;

IF NumB1 <> 0 THEN
    DivOut := REAL(NumA1) / REAL(NumB1);
    ModOut := NumA1 MOD NumB1;
ELSE
    DivOut := 0.0;
    ModOut := 0;
END_IF;

(* Задание 2, вариант 1: NOT A + B*(NOT C xor A) *)
expr_v1 := (NOT A1) OR (B1 AND ((NOT C1) XOR A1));

(* Задание 2, вариант 2: NOT(A*NOT B xor C)+A *)
expr_v2 := NOT ((A2 AND (NOT B2)) XOR C2) OR A2;

(* Задание 3: расчёт выполняется по фронту кнопки in1 *)
IF in1 AND NOT in1_old THEN
    IF (R2 + 11.0) <> 0.0 THEN
        R5 := ((R1 - 10.0) / (R2 + 11.0)) * (R3 - 4.0) + R4;
    ELSE
        R5 := 0.0;
    END_IF;
END_IF;

in1_old := in1;
