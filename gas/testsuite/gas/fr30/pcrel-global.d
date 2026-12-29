#as:
#objdump: -dr
#name: pcrel-global

.*: +file format .*

Disassembly of section \.text:

0+0000 <_start>:
   0:	9f a0       	nop
   2:	9f a0       	nop
   4:	d7 ff       	call 4 <_start\+0x4>
			4: R_FR30_12_PCREL	_f
   6:	9f a0       	nop
   8:	e0 ff       	bra 8 <_start\+0x8>
			8: R_FR30_9_PCREL	_f2
   a:	9f a0       	nop
   c:	e0 05       	bra 18 <_local_tgt>
   e:	9f a0       	nop
  10:	d7 ff       	call 10 <_start\+0x10>
			10: R_FR30_12_PCREL	_weak_fn
  12:	9f a0       	nop
  14:	d0 00       	call 16 <_start\+0x16>
			14: R_FR30_12_PCREL	_f\+0x2
  16:	9f a0       	nop

0+0018 <_local_tgt>:
  18:	9f a0       	nop

0+001a <_f>:
  1a:	9f a0       	nop
  1c:	97 20       	ret
  1e:	9f a0       	nop

0+0020 <_f2>:
  20:	97 20       	ret
  22:	9f a0       	nop

0+0024 <_weak_fn>:
  24:	97 20       	ret
  26:	9f a0       	nop

Disassembly of section \.text\.sec2:

0+0000 <_sec2_caller-0x6>:
   0:	9f a0       	nop
   2:	9f a0       	nop
   4:	9f a0       	nop

0+0006 <_sec2_caller>:
   6:	9f a0       	nop
   8:	d7 ff       	call 8 <_sec2_caller\+0x2>
			8: R_FR30_12_PCREL	_sec2_fn
   a:	9f a0       	nop
   c:	e0 ff       	bra c <_sec2_caller\+0x6>
			c: R_FR30_9_PCREL	_sec2_target
   e:	9f a0       	nop
  10:	e0 01       	bra 14 <_sec2_local>
  12:	9f a0       	nop

0+0014 <_sec2_local>:
  14:	e0 ff       	bra 14 <_sec2_local>
			14: R_FR30_9_PCREL	_sec2_caller
  16:	9f a0       	nop

0+0018 <_sec2_fn>:
  18:	97 20       	ret
  1a:	9f a0       	nop

0+001c <_sec2_target>:
  1c:	97 20       	ret
