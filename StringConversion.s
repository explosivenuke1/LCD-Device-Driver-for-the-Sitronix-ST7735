// StringConversion.s
// Student names: change this to your names or look very silly
// Last modification date: change this to the last modification date or look very silly
// Runs on any Cortex M0
// ECE319K lab 6 number to string conversion
//
// You write udivby10 and Dec2String
     .data
     .align 2
// no globals allowed for Lab 6
    .global OutChar    // virtual output device
    .global OutDec     // your Lab 6 function
    .global Test_udivby10

    .text
    .align 2
// **test of udivby10**
// since udivby10 is not AAPCS compliant, we must test it in assembly
Test_udivby10:
    PUSH {LR}

    MOVS R0,#123
    BL   udivby10
// put a breakpoint here
// R0 should equal 12 (0x0C)
// R1 should equal 3

    LDR R0,=12345
    BL   udivby10
// put a breakpoint here
// R0 should equal 1234 (0x4D2)
// R1 should equal 5

    MOVS R0,#0
    BL   udivby10
// put a breakpoint here
// R0 should equal 0
// R1 should equal 0
    POP {PC}

//****************************************************
// divisor=10
// Inputs: R0 is 16-bit dividend
// quotient*10 + remainder = dividend
// Output: R0 is 16-bit quotient=dividend/10
//         R1 is 16-bit remainder=dividend%10 (modulus)
// not AAPCS compliant because it returns two values
udivby10:
   PUSH {LR}
   MOVS R3, #1
   MOVS R1, #10
   CMP R0, R1
   BLO ZERO
   LOOP:
   MOVS R2, R1
   LSLS R1, #1
   LSLS R3, #1
   CMP R0, R1
   BHI LOOP
   LSRS R3, #1
   LOOP2:
   MOVS R1, R2
   ADDS R2, R2, #10
   ADDS R3, R3, #1
   CMP R0, R2
   BHI LOOP2
   CMP R0, R2
   BEQ ISEQUALTO
   SUBS R2, R0, R1
   MOVS R0, R3
   MOVS R1, R2
   SUBS R0, R0, #1
   B END
   ZERO: 
   MOVS R1, R0
   MOVS R0, #0
   B END
   ISEQUALTO:
   MOVS R0, R3
   MOVS R1, #0
   END:
   POP  {PC}

  
//-----------------------OutDec-----------------------
// Convert a 16-bit number into unsigned decimal format
// Call the function OutChar to output each character
// You will call OutChar 1 to 5 times
// OutChar does not do actual output, OutChar does virtual output used by the grader
// Input: R0 (call by value) 16-bit unsigned number
// Output: none
// Invariables: This function must not permanently modify registers R4 to R11
OutDec2:
   PUSH {LR}
// write this
BL OutDec

   POP  {PC}
//* * * * * * * * End of OutDec * * * * * * * *

// ECE319H recursive version
// Call the function OutChar to output each character
// You will call OutChar 1 to 5 times
// Input: R0 (call by value) 16-bit unsigned number
// Output: none
// Invariables: This function must not permanently modify registers R4 to R11

OutDec:
   PUSH {LR}
   
// write this

BL udivby10
PUSH {R1}
CMP R0, #0
BEQ GOON
BL OutDec
GOON:
POP {R0}
ADDS R0, R0, 0x30
BL OutChar
   POP  {PC}
     .end