#!/bin/sh
nasm -f elf64 -g -F stabs -o $1.o $1.asm
ld -s -o $1 $1.o
rm -f $1.o