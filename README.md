OS Assignment 2: Process Management & C Development (CSE233)

Alamein International University | Faculty of Computer Science & Engineering

Overview

This repository holds the solution for Assignment 2 on Operating Systems, covering fundamental Linux process management using the fork() system call and the C development toolchain.

The goal was to implement the concepts from Lab 5, automate compilation with a Makefile, and formally explain the roles of the Linker and the Loader.

Deliverables

This project contains all files required for submission, including the necessary C code, automation scripts, and documentation.

File Name

Purpose

Based on Lab 5 Exercise

fork_basic.c

Demonstrates basic process creation and concurrency (fork()).

Ex. 1

fork_wait.c

Implements process synchronization using wait() to prevent zombies.

Conceptual

file1.c, file2.c

Two source files compiled together to demonstrate Linker operation.

Ex. 5

simple_program.c

Program used to check dynamic libraries with ldd for Loader illustration.

Ex. 6

Makefile

Script that compiles all programs and executes them with the make run command.

Assignment Requirement

answers.txt

Detailed, written explanations for the Linker, Loader, and the C code examples.

Assignment Requirement

LICENSE

The permissive MIT Open Source License.

Assignment Requirement

How to Build and Run (In Linux Terminal)

To build and run all programs required for the assignment, use the Makefile commands below:

Installation Check: Ensure the make utility is installed (sudo apt install make).

Clone the Repo:

git clone [https://github.com/Ama-nda/Assignment2.git]
cd [Assignment2]


Compile Everything:
This runs the compiler (gcc) against all four C examples and creates the executables.

make


Execute All Programs:
This runs the required proof-of-concept programs sequentially, generating the output needed for the screenshot deliverable.

make run


Note: The final submission includes the answers.txt file and screenshots of the successful make run output.
