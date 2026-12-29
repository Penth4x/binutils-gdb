	.text
	.global _start
_start:
	nop
	nop
	call	_f
	nop
	bra	_f2
	nop
	bra	_local_tgt
	nop
	call	_weak_fn
	nop
	call	_f + 2
	nop
_local_tgt:
	nop
	.global _f
_f:
	nop
	ret
	nop
	.global _f2
_f2:
	ret
	nop
	.weak _weak_fn
_weak_fn:
	ret
	nop

	.section .text.sec2,"ax",@progbits
	nop
	nop
	nop
	.global _sec2_caller
_sec2_caller:
	nop
	call	_sec2_fn
	nop
	bra	_sec2_target
	nop
	bra	_sec2_local
	nop
_sec2_local:
	bra	_sec2_caller
	nop
	.global _sec2_fn
_sec2_fn:
	ret
	nop
	.global _sec2_target
_sec2_target:
	ret
