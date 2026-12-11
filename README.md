# CIT-217 Computer Organization
Fall 2026  
This repository contains my work for CIT-217

CIT-217 is a computer organization class. We learned about different elements of a computer, like the CPU, and memory, different programming concepts like pipelining and abtraction, and we learned about the basics of coding in assembly language using MARS.

--PROGRAM OVERVIEW--

simple_input_and_display.asm - asks for the user's name and favorite number, and then displays both. Terminates on display.

NUMBER_ANALYZER.asm - takes a number from user as input and returns whether the number is even/odd and positive/negative. Runs until the sentinel value 9999 is entered.

2s_Complement_XOR_ADD.axm - takes an integer from user as input and returns the two's complement of that integer. Terminates on display.

--WHAT I LEARNED--

Pre planning is very important in MIPS, so I got a lot of experience writing psuedocode. It's very helpful to visualize what the program does and what the structure generally needs to be before implementing it. A little bit of extra time at the beginning saves time experimenting while you code.

I learned all about registers. They're really important to programming in MIPS, because you're going to be loading pretty much any value you want to use into them before you can use it. A register is a very fast storage location on the CPU. Each one has 32 bits, and for the sake of MIPS they hold any values the program needs to add, compared, or move.

--REFLECTION--

The biggest challenge I took on this semester was the NUMBER_ANALYZER project. I think it was hard for me to translate my experience of nested if then in Java to branches. It feels a little more cohesive to have a nestive if then or a switch as one unit in a HLL. In the number analyzer, it was more important to pay attention to what happens when the program drops out of a branch and if it's executing the right thing when it does. I'd like to experiment with larger and more complicated branches going forward, to build out that skill.
