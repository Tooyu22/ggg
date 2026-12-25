CoDeSys 2.3 source for Laboratory Work 3

PLC_PRG.st contains the Structured Text source. It is not a native .pro
project file and cannot be opened by changing its extension.

Create a native CoDeSys 2.3 project:
1. Start CoDeSys 2.3 and create a Standard Project.
2. Select the target PLC/device required by your lab.
3. Create a PROGRAM POU named PLC_PRG using Structured Text (ST).
4. Open PLC_PRG.st in a text editor, copy its contents into the POU, and save.
5. Add PLC_PRG to the PLC_PRG task if the project wizard did not do so.
6. Use File -> Save As and save the project with the .pro extension.

The source covers:
- Task 1: AND, OR, XOR, NOT, addition, multiplication, subtraction,
  division, and modulo. DivError is TRUE when NumB1 is zero.
- Task 2: Boolean-expression variants 1 and 2 from the supplied table.
- Task 3: R5 = ((R1 - 10) / (R2 + 11)) * (R3 - 4) + R4.
  The calculation is triggered by the rising edge of in1. CalcError is TRUE
  when the denominator is zero.

Suggested visualization bindings:
- Task 1: A1/B1, NumA1/NumB1 as inputs; logic_and, logic_or, logic_xor,
  logic_not and arithmetic outputs as indicators.
- Task 2: A1/B1/C1 and A2/B2/C2 as inputs; expr_v1 and expr_v2 as indicators.
- Task 3: R1-R4 as inputs, in1 as a button, R5 as the result, CalcError as
  an error indicator.

The supplied PDF asks for CFC. This POU is written in ST; to submit a CFC
implementation, create the operators and connections in the CoDeSys CFC editor.
The exact device package is specific to the PLC model used in the lab.

Check for Task 3:
R1=60, R2=89, R3=20, R4=4 -> R5=12.
