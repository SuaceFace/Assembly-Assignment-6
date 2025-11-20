; November 12, 2025. 
; Assignment 6
; Takes 1 number as input, outputs all prime numbers less than it as output

include irvine32.inc

.data
prompt BYTE "Please enter a number: ",0
resultsMessage BYTE "Primes found until the given number: ",0
endOfProgram BYTE "Press any button to continue...",0
input DWORD 0
loopHolder DWORD 0


.code
primeLoop proc
	mov ecx, input
	dec ecx
	mov eax, 2 ; Start divisors at 2
	printPrimesLoop:
		call isPrime
		cmp edx, 1
		jz PRINTPRIME	;if(edx == 1){print the prime dividend}
		jmp NOTPRIME	;else {continue}

		PRINTPRIME:
			call writeDec
			mov ebx, eax
			mov eax, ' '
			call writeChar
			mov eax, ebx
		NOTPRIME:
			inc eax
	LOOP printPrimesLoop
	ret
primeLoop endp

;Takes eax and ecx. 
;ecx is the printPrimesLoop counter, and has to be stored and restored later.
;eax is main number checked to be prime. It will range from 2 to input
;This will test all numbers from eax-1 to 2, and see if eax % tester = 0
;If ever 0, it will fail the test, and not be prime. 
;Output is edx flag, if edx = 1, eax input was prime. If edx = 0, not prime
isPrime proc
	mov loopHolder, ecx ;store outer loop's counter
	mov ebx, eax
	cmp eax, 2	
	jb NO		; if(input < 2){not prime}
	jz YES		; if(input == 2){is prime}
	mov ecx, eax
	dec ecx			;start at input-1
	primeCheckLoop:
		cmp ecx, 1	;if counter reaches 1, that means input number was not divided by all other numbers, and is prime.
		jz YES

		xor edx, edx
		div ecx		;divide input by counter (goes from input-1 -> 1)
		cmp edx, 0	;if(input % smaller number == 0) {not prime}
		jz NO
		mov eax, ebx
	LOOP primeCheckLoop

	YES:
		mov ecx, loopHolder
		mov eax, ebx			;restore current prime number
		mov edx, 1
		ret
	NO:
		mov ecx, loopHolder
		mov eax, ebx
		mov edx, 0
		ret
isPrime endp

;reused from Assignment 5
waitForKey proc
	mov edx, offset endOfProgram
	call writeString
	call crlf
	call readChar
	ret
waitForKey ENDP

main proc
	mov edx, offset prompt
	call writeString
	call readDec
	mov input, eax	
	call crlf

	mov edx, offset resultsMessage
	call writeString
	call crlf

	call primeLoop
	call waitForKey

	exit
main endp
end main


COMMENT @ Sample run
Please enter a number: 44

Primes found until the given number:
2 3 5 7 11 13 17 19 23 29 31 37 41 43 Press any button to continue...

C:\Users\20631837\Desktop\Project32_VS2022\Debug\Project.exe (process 10528) exited with code 0.
To automatically close the console when debugging stops, enable Tools->Options->Debugging->Automatically close the console when debugging stops.
@
