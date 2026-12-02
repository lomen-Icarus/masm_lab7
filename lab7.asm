.586
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

.data
valX     DQ 2.0
valM     DQ 0.5
minusOne DQ -1.0
three    DQ 3.0
five     DQ 5.0
thousand DQ 1000.0
fx       DQ ?
res      DQ 0.0
resInt   DD 0

.code
calc_j PROC
  fld valX
  fmul valX
  fstp fx

  fld valX
  fcomp valM
  fstsw ax
  sahf
  je  branch3
  jb  finish

  fld valM
  fcomp minusOne
  fstsw ax
  sahf
  ja  branch1
  jmp branch2

branch1:
  fld fx
  fabs
  fmul valM
  fmul three
  fld fx
  fmul five
  faddp st(1), st
  fsin
  fstp res
  jmp finish

branch2:
  fld fx
  fabs
  fmul valM
  fmul five
  fld fx
  fmul three
  faddp st(1), st
  fcos
  fstp res
  jmp finish

branch3:
  fld fx
  fadd valM
  fld st(0)
  fmulp st(1), st
  fstp res

finish:
  ret
calc_j ENDP

main:
  call calc_j
  fld res
  fmul thousand
  fistp resInt
  INVOKE ExitProcess, resInt
END main
