	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 15, 0	sdk_version 26, 2
	.file	0 "/Users/gabrielpaulsrud/lth/hazard_pointers" "src/lock_free_stack_tagged.c" md5 0x1db303dd7c250be7cceafdcbfc3c374d
	.file	1 "include" "lock_free_stack.h" md5 0xadbd9676af633d11120ac1860212d17c
	.globl	_new_node                       ; -- Begin function new_node
	.p2align	2
_new_node:                              ; @new_node
Lfunc_begin0:
	.loc	0 21 0                          ; src/lock_free_stack_tagged.c:21:0
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: new_node:free_list <- $x0
	;DEBUG_VALUE: new_node:key <- $w1
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x8, x0
Ltmp0:
	;DEBUG_VALUE: new_node:free_list <- $x8
	.loc	0 23 9 prologue_end             ; src/lock_free_stack_tagged.c:23:9
	ldr	x0, [x0]
Ltmp1:
	.loc	0 23 9 is_stmt 0                ; src/lock_free_stack_tagged.c:23:9
	cbz	x0, LBB0_2
Ltmp2:
; %bb.1:
	;DEBUG_VALUE: new_node:free_list <- $x8
	;DEBUG_VALUE: new_node:key <- $w1
	;DEBUG_VALUE: recycled <- $x0
	.loc	0 28 32 is_stmt 1               ; src/lock_free_stack_tagged.c:28:32
	ldr	x9, [x0, #8]
	.loc	0 28 20 is_stmt 0               ; src/lock_free_stack_tagged.c:28:20
	str	x9, [x8]
	.loc	0 30 23 is_stmt 1               ; src/lock_free_stack_tagged.c:30:23
	str	w1, [x0]
	.loc	0 31 24                         ; src/lock_free_stack_tagged.c:31:24
	str	xzr, [x0, #8]
Ltmp3:
	.loc	0 44 1 epilogue_begin           ; src/lock_free_stack_tagged.c:44:1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
Ltmp4:
LBB0_2:
	;DEBUG_VALUE: new_node:free_list <- $x8
	;DEBUG_VALUE: new_node:key <- $w1
	.loc	0 0 1 is_stmt 0                 ; src/lock_free_stack_tagged.c:0:1
	mov	x19, x1
	.loc	0 36 17 is_stmt 1               ; src/lock_free_stack_tagged.c:36:17
	mov	w0, #1                          ; =0x1
	mov	w1, #16                         ; =0x10
Ltmp5:
	;DEBUG_VALUE: new_node:key <- [DW_OP_LLVM_entry_value 1] $w1
	bl	_calloc
Ltmp6:
	;DEBUG_VALUE: new_node:a <- $x0
	.loc	0 37 9                          ; src/lock_free_stack_tagged.c:37:9
	cbz	x0, LBB0_4
Ltmp7:
; %bb.3:
	;DEBUG_VALUE: new_node:a <- $x0
	;DEBUG_VALUE: new_node:key <- [DW_OP_LLVM_entry_value 1] $w1
	.loc	0 41 12                         ; src/lock_free_stack_tagged.c:41:12
	str	w19, [x0]
	.loc	0 44 1 epilogue_begin           ; src/lock_free_stack_tagged.c:44:1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
Ltmp8:
LBB0_4:
	;DEBUG_VALUE: new_node:a <- $x0
	;DEBUG_VALUE: new_node:key <- [DW_OP_LLVM_entry_value 1] $w1
	.loc	0 38 9                          ; src/lock_free_stack_tagged.c:38:9
Lloh0:
	adrp	x0, l_.str@PAGE
Ltmp9:
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
	bl	_perror
Ltmp10:
	.loc	0 39 9                          ; src/lock_free_stack_tagged.c:39:9
	mov	w0, #1                          ; =0x1
	bl	_exit
Ltmp11:
	.loh AdrpAdd	Lloh0, Lloh1
Lfunc_end0:
	.cfi_endproc
	.file	2 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/malloc" "_malloc.h" md5 0x1ff1e04bc418b1c4bb5edfe9e395b8c0
	.file	3 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/arm" "_types.h" md5 0xb270144f57ae258d0ce80b8f87be068c
	.file	4 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_types" "_size_t.h" md5 0xf7981334d28e0c246f35cd24042aa2a4
	.file	5 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_stdio.h" md5 0x408854bf044de8817de416b1bc5ecdcb
	.file	6 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_stdlib.h" md5 0x3d0c06785d9f6367bf8af617fa81283d
                                        ; -- End function
	.globl	_push                           ; -- Begin function push
	.p2align	2
_push:                                  ; @push
Lfunc_begin1:
	.loc	0 46 0                          ; src/lock_free_stack_tagged.c:46:0
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: push:s <- $x0
	;DEBUG_VALUE: push:key <- $w1
	;DEBUG_VALUE: push:arg <- $x2
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Ltmp12:
	;DEBUG_VALUE: push:free_list <- $x2
	mov	x19, x0
Ltmp13:
	;DEBUG_VALUE: push:s <- $x19
	.loc	0 52 9 prologue_end             ; src/lock_free_stack_tagged.c:52:9
	mov	x0, x2
Ltmp14:
	;DEBUG_VALUE: push:free_list <- $x0
	;DEBUG_VALUE: push:arg <- $x0
	bl	_new_node
Ltmp15:
	;DEBUG_VALUE: push:key <- [DW_OP_LLVM_entry_value 1] $w1
                                        ; kill: def $x0 killed $x0 def $x0_x1
	;DEBUG_VALUE: push:new <- [DW_OP_LLVM_fragment 0 64] $x0
	;DEBUG_VALUE: push:a <- $x0
	.loc	0 53 11                         ; src/lock_free_stack_tagged.c:53:11
	ldp	x2, x3, [x19]
	dmb	ish
Ltmp16:
	;DEBUG_VALUE: push:old <- [DW_OP_LLVM_fragment 0 64] undef
	;DEBUG_VALUE: push:old <- [DW_OP_LLVM_fragment 64 64] undef
	.loc	0 0 11 is_stmt 0                ; src/lock_free_stack_tagged.c:0:11
Lloh2:
	adrp	x8, _n_cas@PAGE
Lloh3:
	add	x8, x8, _n_cas@PAGEOFF
	mov	w9, #1                          ; =0x1
Ltmp17:
LBB1_1:                                 ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: push:key <- [DW_OP_LLVM_entry_value 1] $w1
	;DEBUG_VALUE: push:s <- $x19
	;DEBUG_VALUE: push:old <- [DW_OP_LLVM_fragment 64 64] $x3
	;DEBUG_VALUE: push:old <- [DW_OP_LLVM_fragment 0 64] $x2
	.loc	0 59 24 is_stmt 1               ; src/lock_free_stack_tagged.c:59:24
	str	x2, [x0, #8]
	.loc	0 60 26                         ; src/lock_free_stack_tagged.c:60:26
	add	x1, x3, #1
Ltmp18:
	;DEBUG_VALUE: push:new <- [DW_OP_LLVM_fragment 64 64] $x1
	.loc	0 62 13                         ; src/lock_free_stack_tagged.c:62:13
	ldaddal	x9, x10, [x8]
Ltmp19:
	.loc	0 64 19                         ; src/lock_free_stack_tagged.c:64:19
	mov	x4, x2
	mov	x5, x3
	caspal	x4, x5, x0, x1, [x19]
Ltmp20:
	;DEBUG_VALUE: push:old <- [DW_OP_LLVM_fragment 0 64] undef
	;DEBUG_VALUE: push:old <- [DW_OP_LLVM_fragment 64 64] undef
	.loc	0 64 9 is_stmt 0                ; src/lock_free_stack_tagged.c:64:9
	cmp	x5, x3
	ccmp	x4, x2, #0, eq
	mov	x2, x4
	mov	x3, x5
	b.ne	LBB1_1
Ltmp21:
; %bb.2:
	;DEBUG_VALUE: push:new <- [DW_OP_LLVM_fragment 64 64] $x1
	;DEBUG_VALUE: push:key <- [DW_OP_LLVM_entry_value 1] $w1
	;DEBUG_VALUE: push:s <- $x19
	.loc	0 65 1 epilogue_begin is_stmt 1 ; src/lock_free_stack_tagged.c:65:1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
Ltmp22:
	;DEBUG_VALUE: push:s <- [DW_OP_LLVM_entry_value 1] $x0
	ret
Ltmp23:
	.loh AdrpAdd	Lloh2, Lloh3
Lfunc_end1:
	.cfi_endproc
                                        ; -- End function
	.globl	_pop                            ; -- Begin function pop
	.p2align	2
_pop:                                   ; @pop
Lfunc_begin2:
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: pop:s <- $x0
	;DEBUG_VALUE: pop:arg <- $x1
	;DEBUG_VALUE: pop:free_list <- $x1
	.loc	0 73 11 prologue_end            ; src/lock_free_stack_tagged.c:73:11
	ldp	x4, x8, [x0]
	dmb	ish
Ltmp24:
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 0 64] undef
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 64 64] undef
	.loc	0 0 11 is_stmt 0                ; src/lock_free_stack_tagged.c:0:11
Lloh4:
	adrp	x9, _n_cas@PAGE
Lloh5:
	add	x9, x9, _n_cas@PAGEOFF
	mov	w10, #1                         ; =0x1
Ltmp25:
LBB2_1:                                 ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: pop:free_list <- $x1
	;DEBUG_VALUE: pop:arg <- $x1
	;DEBUG_VALUE: pop:s <- $x0
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 0 64] $x4
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 64 64] $x8
	.loc	0 76 13 is_stmt 1               ; src/lock_free_stack_tagged.c:76:13
	cbz	x4, LBB2_4
Ltmp26:
; %bb.2:                                ;   in Loop: Header=BB2_1 Depth=1
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 64 64] $x8
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 0 64] $x4
	;DEBUG_VALUE: pop:free_list <- $x1
	;DEBUG_VALUE: pop:arg <- $x1
	;DEBUG_VALUE: pop:s <- $x0
	.loc	0 0 13 is_stmt 0                ; src/lock_free_stack_tagged.c:0:13
	mov	x2, x4
Ltmp27:
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 0 64] $x2
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 0 64] $x2
	.loc	0 79 26 is_stmt 1               ; src/lock_free_stack_tagged.c:79:26
	add	x7, x8, #1
Ltmp28:
	;DEBUG_VALUE: pop:new <- [DW_OP_LLVM_fragment 64 64] $x7
	.loc	0 80 30                         ; src/lock_free_stack_tagged.c:80:30
	ldr	x6, [x4, #8]
Ltmp29:
	;DEBUG_VALUE: pop:new <- [DW_OP_LLVM_fragment 0 64] undef
	.loc	0 82 13                         ; src/lock_free_stack_tagged.c:82:13
	ldaddal	x10, x11, [x9]
Ltmp30:
	.loc	0 84 14                         ; src/lock_free_stack_tagged.c:84:14
	mov	x3, x8
Ltmp31:
	mov	x4, x2
	mov	x5, x3
	caspal	x4, x5, x6, x7, [x0]
Ltmp32:
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 0 64] undef
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 64 64] undef
	.loc	0 84 5 is_stmt 0                ; src/lock_free_stack_tagged.c:84:5
	cmp	x5, x8
	ccmp	x4, x2, #0, eq
	mov	x8, x5
	b.ne	LBB2_1
Ltmp33:
; %bb.3:
	;DEBUG_VALUE: pop:free_list <- $x1
	;DEBUG_VALUE: pop:arg <- $x1
	;DEBUG_VALUE: pop:s <- $x0
	.loc	0 85 22 is_stmt 1               ; src/lock_free_stack_tagged.c:85:22
	ldr	x8, [x1]
	.loc	0 85 20 is_stmt 0               ; src/lock_free_stack_tagged.c:85:20
	str	x8, [x2, #8]
	.loc	0 86 16 is_stmt 1               ; src/lock_free_stack_tagged.c:86:16
	str	x2, [x1]
	.loc	0 87 24                         ; src/lock_free_stack_tagged.c:87:24
	ldr	w0, [x2]
Ltmp34:
	;DEBUG_VALUE: pop:s <- [DW_OP_LLVM_entry_value 1] $x0
	.loc	0 88 1                          ; src/lock_free_stack_tagged.c:88:1
	ret
Ltmp35:
LBB2_4:
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 64 64] $x8
	;DEBUG_VALUE: pop:old <- [DW_OP_LLVM_fragment 0 64] $x4
	;DEBUG_VALUE: pop:free_list <- $x1
	;DEBUG_VALUE: pop:arg <- $x1
	;DEBUG_VALUE: pop:s <- $x0
	.loc	0 0 1 is_stmt 0                 ; src/lock_free_stack_tagged.c:0:1
	mov	w0, #0                          ; =0x0
Ltmp36:
	;DEBUG_VALUE: pop:s <- [DW_OP_LLVM_entry_value 1] $x0
	.loc	0 88 1                          ; src/lock_free_stack_tagged.c:88:1
	ret
Ltmp37:
	.loh AdrpAdd	Lloh4, Lloh5
Lfunc_end2:
	.cfi_endproc
                                        ; -- End function
	.globl	_sum                            ; -- Begin function sum
	.p2align	2
_sum:                                   ; @sum
Lfunc_begin3:
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: sum:stack <- $x0
	;DEBUG_VALUE: sum:sum <- 0
	.loc	0 93 21 prologue_end is_stmt 1  ; src/lock_free_stack_tagged.c:93:21
	ldp	x8, xzr, [x0]
	dmb	ish
Ltmp38:
	;DEBUG_VALUE: sum:current <- $x8
	;DEBUG_VALUE: sum:top <- [DW_OP_LLVM_fragment 0 64] $x8
	;DEBUG_VALUE: sum:top <- [DW_OP_LLVM_fragment 64 64] undef
	;DEBUG_VALUE: sum:top <- [DW_OP_LLVM_fragment 0 64] $x8
	;DEBUG_VALUE: sum:current <- $x8
	.loc	0 0 21 is_stmt 0                ; src/lock_free_stack_tagged.c:0:21
	mov	x0, #0                          ; =0x0
Ltmp39:
	;DEBUG_VALUE: sum:stack <- [DW_OP_LLVM_entry_value 1] $x0
	.loc	0 95 5 is_stmt 1                ; src/lock_free_stack_tagged.c:95:5
	cbz	x8, LBB3_2
Ltmp40:
LBB3_1:                                 ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: sum:stack <- [DW_OP_LLVM_entry_value 1] $x0
	;DEBUG_VALUE: sum:current <- $x8
	;DEBUG_VALUE: sum:sum <- $x0
	;DEBUG_VALUE: sum:current <- $x8
	.loc	0 96 41                         ; src/lock_free_stack_tagged.c:96:41
	ldrsw	x9, [x8]
	.loc	0 96 13 is_stmt 0               ; src/lock_free_stack_tagged.c:96:13
	add	x0, x0, x9
Ltmp41:
	;DEBUG_VALUE: sum:sum <- $x0
	.loc	0 97 28 is_stmt 1               ; src/lock_free_stack_tagged.c:97:28
	ldr	x8, [x8, #8]
Ltmp42:
	;DEBUG_VALUE: sum:current <- $x8
	.loc	0 95 5                          ; src/lock_free_stack_tagged.c:95:5
	cbnz	x8, LBB3_1
Ltmp43:
LBB3_2:
	;DEBUG_VALUE: sum:stack <- [DW_OP_LLVM_entry_value 1] $x0
	;DEBUG_VALUE: sum:current <- $x8
	.loc	0 99 5                          ; src/lock_free_stack_tagged.c:99:5
	ret
Ltmp44:
Lfunc_end3:
	.cfi_endproc
                                        ; -- End function
	.globl	_init_stack                     ; -- Begin function init_stack
	.p2align	2
_init_stack:                            ; @init_stack
Lfunc_begin4:
	.loc	0 102 0                         ; src/lock_free_stack_tagged.c:102:0
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Ltmp45:
	;DEBUG_VALUE: init_stack:stack <- [DW_OP_plus_uconst 24, DW_OP_deref] $sp
	.loc	0 106 15 prologue_end           ; src/lock_free_stack_tagged.c:106:15
	add	x0, sp, #24
	mov	w1, #16                         ; =0x10
	mov	w2, #16                         ; =0x10
	bl	_posix_memalign
Ltmp46:
	;DEBUG_VALUE: init_stack:ret <- $w0
	.loc	0 107 9                         ; src/lock_free_stack_tagged.c:107:9
	cbz	w0, LBB4_2
Ltmp47:
; %bb.1:
	;DEBUG_VALUE: init_stack:ret <- $w0
	;DEBUG_VALUE: init_stack:stack <- [DW_OP_plus_uconst 24, DW_OP_deref] $sp
	.loc	0 108 17                        ; src/lock_free_stack_tagged.c:108:17
Lloh6:
	adrp	x8, ___stderrp@GOTPAGE
Lloh7:
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
Lloh8:
	ldr	x19, [x8]
	.loc	0 111 13                        ; src/lock_free_stack_tagged.c:111:13
	bl	_strerror
Ltmp48:
	.loc	0 0 13 is_stmt 0                ; src/lock_free_stack_tagged.c:0:13
	mov	w8, #16                         ; =0x10
	.loc	0 108 9 is_stmt 1               ; src/lock_free_stack_tagged.c:108:9
	stp	x8, x0, [sp]
Lloh9:
	adrp	x1, l_.str.1@PAGE
Lloh10:
	add	x1, x1, l_.str.1@PAGEOFF
	mov	x0, x19
	bl	_fprintf
Ltmp49:
	.loc	0 0 9 is_stmt 0                 ; src/lock_free_stack_tagged.c:0:9
	mov	x0, #0                          ; =0x0
Ltmp50:
	.loc	0 127 1 epilogue_begin is_stmt 1 ; src/lock_free_stack_tagged.c:127:1
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #64
Ltmp51:
	ret
LBB4_2:
Ltmp52:
	;DEBUG_VALUE: init_stack:ret <- $w0
	;DEBUG_VALUE: init_stack:stack <- [DW_OP_plus_uconst 24, DW_OP_deref] $sp
	.loc	0 114 5                         ; src/lock_free_stack_tagged.c:114:5
	ldr	x0, [sp, #24]
Ltmp53:
	;DEBUG_VALUE: init_stack:stack <- $x0
	.loc	0 125 30                        ; src/lock_free_stack_tagged.c:125:30
	stp	xzr, xzr, [x0]
Ltmp54:
	;DEBUG_VALUE: init_stack:stack <- undef
	.loc	0 127 1 epilogue_begin          ; src/lock_free_stack_tagged.c:127:1
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
Ltmp55:
	.loh AdrpAdd	Lloh9, Lloh10
	.loh AdrpLdrGotLdr	Lloh6, Lloh7, Lloh8
Lfunc_end4:
	.cfi_endproc
	.file	7 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_string.h" md5 0xf3896c7cfc45aebfb770e493ae07cb17
	.file	8 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys" "_types.h" md5 0xaf82ff6119a9fa80fad635d276556d46
                                        ; -- End function
	.globl	_delete_stack                   ; -- Begin function delete_stack
	.p2align	2
_delete_stack:                          ; @delete_stack
Lfunc_begin5:
	.loc	0 129 0                         ; src/lock_free_stack_tagged.c:129:0
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: delete_stack:stack <- $x0
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Ltmp56:
	;DEBUG_VALUE: delete_stack:stack <- $x19
	.loc	0 130 5 prologue_end            ; src/lock_free_stack_tagged.c:130:5
Lloh11:
	adrp	x1, l_.str.2@PAGE
Lloh12:
	add	x1, x1, l_.str.2@PAGEOFF
	mov	w0, #4                          ; =0x4
	bl	_setlocale
Ltmp57:
	.loc	0 132 27                        ; src/lock_free_stack_tagged.c:132:27
Lloh13:
	adrp	x8, _n_cas@PAGE
Lloh14:
	add	x8, x8, _n_cas@PAGEOFF
	ldar	x8, [x8]
	.loc	0 132 5 is_stmt 0               ; src/lock_free_stack_tagged.c:132:5
	str	x8, [sp]
Lloh15:
	adrp	x0, l_.str.3@PAGE
Lloh16:
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
Ltmp58:
	.loc	0 134 21 is_stmt 1              ; src/lock_free_stack_tagged.c:134:21
	ldp	x0, xzr, [x19]
	dmb	ish
Ltmp59:
	;DEBUG_VALUE: delete_stack:cur <- $x0
	;DEBUG_VALUE: delete_stack:top <- [DW_OP_LLVM_fragment 0 64] $x0
	;DEBUG_VALUE: delete_stack:top <- [DW_OP_LLVM_fragment 64 64] undef
	.loc	0 136 5                         ; src/lock_free_stack_tagged.c:136:5
	cbz	x0, LBB5_2
Ltmp60:
LBB5_1:                                 ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: delete_stack:cur <- $x0
	;DEBUG_VALUE: delete_stack:stack <- $x19
	;DEBUG_VALUE: delete_stack:cur <- $x0
	.loc	0 137 29                        ; src/lock_free_stack_tagged.c:137:29
	ldr	x20, [x0, #8]
Ltmp61:
	;DEBUG_VALUE: next <- $x20
	.loc	0 138 9                         ; src/lock_free_stack_tagged.c:138:9
	bl	_free
Ltmp62:
	;DEBUG_VALUE: delete_stack:cur <- $x20
	.loc	0 0 9 is_stmt 0                 ; src/lock_free_stack_tagged.c:0:9
	mov	x0, x20
Ltmp63:
	;DEBUG_VALUE: delete_stack:cur <- $x0
	;DEBUG_VALUE: next <- $x0
	.loc	0 136 5 is_stmt 1               ; src/lock_free_stack_tagged.c:136:5
	cbnz	x20, LBB5_1
Ltmp64:
LBB5_2:
	;DEBUG_VALUE: delete_stack:cur <- $x0
	;DEBUG_VALUE: delete_stack:stack <- $x19
	.loc	0 141 5                         ; src/lock_free_stack_tagged.c:141:5
	mov	x0, x19
Ltmp65:
	.loc	0 141 5 epilogue_begin is_stmt 0 ; src/lock_free_stack_tagged.c:141:5
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
Ltmp66:
	;DEBUG_VALUE: delete_stack:stack <- [DW_OP_LLVM_entry_value 1] $x0
	add	sp, sp, #48
Ltmp67:
	b	_free
Ltmp68:
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpAdd	Lloh11, Lloh12
Lfunc_end5:
	.cfi_endproc
	.file	9 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "locale.h" md5 0xfcf8310e4aaf18e49a21cced49364afb
	.file	10 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_printf.h" md5 0x2d37517bd0342aa326aa1d3660ad4ab4
                                        ; -- End function
	.globl	_n_cas                          ; @n_cas
.zerofill __DATA,__common,_n_cas,8,3
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"calloc"

l_.str.1:                               ; @.str.1
	.asciz	"posix_memalign failed (align=16, size=%zu): %s\n"

l_.str.2:                               ; @.str.2
	.space	1

l_.str.3:                               ; @.str.3
	.asciz	"%'llu cas\n"

	.section	__DWARF,__debug_loclists,regular,debug
Lsection_debug_loc0:
.set Lset0, Ldebug_list_header_end0-Ldebug_list_header_start0 ; Length
	.long	Lset0
Ldebug_list_header_start0:
	.short	5                               ; Version
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
	.long	23                              ; Offset entry count
Lloclists_table_base0:
.set Lset1, Ldebug_loc0-Lloclists_table_base0
	.long	Lset1
.set Lset2, Ldebug_loc1-Lloclists_table_base0
	.long	Lset2
.set Lset3, Ldebug_loc2-Lloclists_table_base0
	.long	Lset3
.set Lset4, Ldebug_loc3-Lloclists_table_base0
	.long	Lset4
.set Lset5, Ldebug_loc4-Lloclists_table_base0
	.long	Lset5
.set Lset6, Ldebug_loc5-Lloclists_table_base0
	.long	Lset6
.set Lset7, Ldebug_loc6-Lloclists_table_base0
	.long	Lset7
.set Lset8, Ldebug_loc7-Lloclists_table_base0
	.long	Lset8
.set Lset9, Ldebug_loc8-Lloclists_table_base0
	.long	Lset9
.set Lset10, Ldebug_loc9-Lloclists_table_base0
	.long	Lset10
.set Lset11, Ldebug_loc10-Lloclists_table_base0
	.long	Lset11
.set Lset12, Ldebug_loc11-Lloclists_table_base0
	.long	Lset12
.set Lset13, Ldebug_loc12-Lloclists_table_base0
	.long	Lset13
.set Lset14, Ldebug_loc13-Lloclists_table_base0
	.long	Lset14
.set Lset15, Ldebug_loc14-Lloclists_table_base0
	.long	Lset15
.set Lset16, Ldebug_loc15-Lloclists_table_base0
	.long	Lset16
.set Lset17, Ldebug_loc16-Lloclists_table_base0
	.long	Lset17
.set Lset18, Ldebug_loc17-Lloclists_table_base0
	.long	Lset18
.set Lset19, Ldebug_loc18-Lloclists_table_base0
	.long	Lset19
.set Lset20, Ldebug_loc19-Lloclists_table_base0
	.long	Lset20
.set Lset21, Ldebug_loc20-Lloclists_table_base0
	.long	Lset21
.set Lset22, Ldebug_loc21-Lloclists_table_base0
	.long	Lset22
.set Lset23, Ldebug_loc22-Lloclists_table_base0
	.long	Lset23
Ldebug_loc0:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin0-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp0-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp0-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp6-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	88                              ; DW_OP_reg8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc1:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin0-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp5-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	81                              ; DW_OP_reg1
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp5-Lfunc_begin0             ;   starting offset
	.uleb128 Lfunc_end0-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	81                              ; DW_OP_reg1
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc2:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp6-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp9-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc3:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin1-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp13-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp13-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp22-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	99                              ; DW_OP_reg19
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp22-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end1-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc4:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin1-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp15-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	81                              ; DW_OP_reg1
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp15-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end1-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	81                              ; DW_OP_reg1
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc5:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin1-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp14-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	82                              ; DW_OP_reg2
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp14-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp15-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc6:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp12-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp14-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	82                              ; DW_OP_reg2
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp14-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp15-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc7:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp15-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp17-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp18-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end1-Lfunc_begin0        ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	81                              ; DW_OP_reg1
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc8:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp15-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp17-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc9:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp17-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp20-Lfunc_begin0            ;   ending offset
	.byte	6                               ; Loc expr size
	.byte	82                              ; DW_OP_reg2
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	83                              ; DW_OP_reg3
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc10:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin2-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp34-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp34-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp35-Lfunc_begin0            ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp35-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp36-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp36-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end2-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc11:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp25-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp27-Lfunc_begin0            ;   ending offset
	.byte	6                               ; Loc expr size
	.byte	84                              ; DW_OP_reg4
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	88                              ; DW_OP_reg8
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp27-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp31-Lfunc_begin0            ;   ending offset
	.byte	6                               ; Loc expr size
	.byte	82                              ; DW_OP_reg2
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	88                              ; DW_OP_reg8
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp31-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp32-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	88                              ; DW_OP_reg8
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp35-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end2-Lfunc_begin0        ;   ending offset
	.byte	6                               ; Loc expr size
	.byte	84                              ; DW_OP_reg4
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	88                              ; DW_OP_reg8
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc12:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp28-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp29-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	87                              ; DW_OP_reg7
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc13:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin3-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp39-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp39-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end3-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc14:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin3-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp40-Lfunc_begin0            ;   ending offset
	.byte	2                               ; Loc expr size
	.byte	48                              ; DW_OP_lit0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp40-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp43-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc15:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp38-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end3-Lfunc_begin0        ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	88                              ; DW_OP_reg8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc16:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp38-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp40-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	88                              ; DW_OP_reg8
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc17:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp45-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp51-Lfunc_begin0            ;   ending offset
	.byte	2                               ; Loc expr size
	.byte	143                             ; DW_OP_breg31
	.byte	24                              ; 24
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp52-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp53-Lfunc_begin0            ;   ending offset
	.byte	2                               ; Loc expr size
	.byte	143                             ; DW_OP_breg31
	.byte	24                              ; 24
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp53-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp54-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc18:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp46-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp48-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp52-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp53-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc19:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin5-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp56-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp56-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp66-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	99                              ; DW_OP_reg19
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp66-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end5-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc20:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp59-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp62-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp62-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp63-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	100                             ; DW_OP_reg20
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp63-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp65-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc21:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp59-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp60-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	147                             ; DW_OP_piece
	.byte	8                               ; 8
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc22:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp61-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp63-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	100                             ; DW_OP_reg20
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp63-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp64-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_list_header_end0:
	.section	__DWARF,__debug_abbrev,regular,debug
Lsection_abbrev:
	.byte	1                               ; Abbreviation Code
	.byte	17                              ; DW_TAG_compile_unit
	.byte	1                               ; DW_CHILDREN_yes
	.byte	37                              ; DW_AT_producer
	.byte	37                              ; DW_FORM_strx1
	.byte	19                              ; DW_AT_language
	.byte	5                               ; DW_FORM_data2
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.ascii	"\202|"                         ; DW_AT_LLVM_sysroot
	.byte	37                              ; DW_FORM_strx1
	.ascii	"\357\177"                      ; DW_AT_APPLE_sdk
	.byte	37                              ; DW_FORM_strx1
	.byte	114                             ; DW_AT_str_offsets_base
	.byte	23                              ; DW_FORM_sec_offset
	.byte	16                              ; DW_AT_stmt_list
	.byte	23                              ; DW_FORM_sec_offset
	.byte	27                              ; DW_AT_comp_dir
	.byte	37                              ; DW_FORM_strx1
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	115                             ; DW_AT_addr_base
	.byte	23                              ; DW_FORM_sec_offset
	.ascii	"\214\001"                      ; DW_AT_loclists_base
	.byte	23                              ; DW_FORM_sec_offset
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	2                               ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	3                               ; Abbreviation Code
	.byte	71                              ; DW_TAG_atomic_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	4                               ; Abbreviation Code
	.byte	36                              ; DW_TAG_base_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	62                              ; DW_AT_encoding
	.byte	11                              ; DW_FORM_data1
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	5                               ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
	.byte	1                               ; DW_TAG_array_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	7                               ; Abbreviation Code
	.byte	33                              ; DW_TAG_subrange_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	55                              ; DW_AT_count
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	8                               ; Abbreviation Code
	.byte	36                              ; DW_TAG_base_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	62                              ; DW_AT_encoding
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	9                               ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	10                              ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	11                              ; Abbreviation Code
	.byte	22                              ; DW_TAG_typedef
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	12                              ; Abbreviation Code
	.byte	19                              ; DW_TAG_structure_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	13                              ; Abbreviation Code
	.byte	13                              ; DW_TAG_member
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	56                              ; DW_AT_data_member_location
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	14                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	64                              ; DW_AT_frame_base
	.byte	24                              ; DW_FORM_exprloc
	.byte	122                             ; DW_AT_call_all_calls
	.byte	25                              ; DW_FORM_flag_present
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	15                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	34                              ; DW_FORM_loclistx
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	16                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	34                              ; DW_FORM_loclistx
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	17                              ; Abbreviation Code
	.byte	11                              ; DW_TAG_lexical_block
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	18                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	19                              ; Abbreviation Code
	.byte	72                              ; DW_TAG_call_site
	.byte	1                               ; DW_CHILDREN_yes
	.byte	127                             ; DW_AT_call_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	125                             ; DW_AT_call_return_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	20                              ; Abbreviation Code
	.byte	73                              ; DW_TAG_call_site_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	126                             ; DW_AT_call_value
	.byte	24                              ; DW_FORM_exprloc
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	21                              ; Abbreviation Code
	.byte	72                              ; DW_TAG_call_site
	.byte	0                               ; DW_CHILDREN_no
	.byte	127                             ; DW_AT_call_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	125                             ; DW_AT_call_return_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	22                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	23                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	24                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	5                               ; DW_FORM_data2
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	25                              ; Abbreviation Code
	.byte	38                              ; DW_TAG_const_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	26                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\207\001"                      ; DW_AT_noreturn
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	27                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	64                              ; DW_AT_frame_base
	.byte	24                              ; DW_FORM_exprloc
	.byte	122                             ; DW_AT_call_all_calls
	.byte	25                              ; DW_FORM_flag_present
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	28                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.ascii	"\347\177"                      ; DW_AT_APPLE_omit_frame_ptr
	.byte	25                              ; DW_FORM_flag_present
	.byte	64                              ; DW_AT_frame_base
	.byte	24                              ; DW_FORM_exprloc
	.byte	122                             ; DW_AT_call_all_calls
	.byte	25                              ; DW_FORM_flag_present
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	29                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	30                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	31                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	110                             ; DW_AT_linkage_name
	.byte	37                              ; DW_FORM_strx1
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	32                              ; Abbreviation Code
	.byte	24                              ; DW_TAG_unspecified_parameters
	.byte	0                               ; DW_CHILDREN_no
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	33                              ; Abbreviation Code
	.byte	55                              ; DW_TAG_restrict_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	34                              ; Abbreviation Code
	.byte	21                              ; DW_TAG_subroutine_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	35                              ; Abbreviation Code
	.byte	19                              ; DW_TAG_structure_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	36                              ; Abbreviation Code
	.byte	72                              ; DW_TAG_call_site
	.byte	0                               ; DW_CHILDREN_no
	.byte	127                             ; DW_AT_call_origin
	.byte	19                              ; DW_FORM_ref4
	.ascii	"\202\001"                      ; DW_AT_call_tail_call
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\201\001"                      ; DW_AT_call_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	37                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	0                               ; EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
.set Lset24, Ldebug_info_end0-Ldebug_info_start0 ; Length of Unit
	.long	Lset24
Ldebug_info_start0:
	.short	5                               ; DWARF version number
	.byte	1                               ; DWARF Unit Type
	.byte	8                               ; Address Size (in bytes)
.set Lset25, Lsection_abbrev-Lsection_abbrev ; Offset Into Abbrev. Section
	.long	Lset25
	.byte	1                               ; Abbrev [1] 0xc:0x535 DW_TAG_compile_unit
	.byte	0                               ; DW_AT_producer
	.short	29                              ; DW_AT_language
	.byte	1                               ; DW_AT_name
	.byte	2                               ; DW_AT_LLVM_sysroot
	.byte	3                               ; DW_AT_APPLE_sdk
.set Lset26, Lstr_offsets_base0-Lsection_str_off ; DW_AT_str_offsets_base
	.long	Lset26
.set Lset27, Lline_table_start0-Lsection_line ; DW_AT_stmt_list
	.long	Lset27
	.byte	4                               ; DW_AT_comp_dir
                                        ; DW_AT_APPLE_optimized
	.byte	5                               ; DW_AT_low_pc
.set Lset28, Lfunc_end5-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset28
.set Lset29, Laddr_table_base0-Lsection_info0 ; DW_AT_addr_base
	.long	Lset29
.set Lset30, Lloclists_table_base0-Lsection_debug_loc0 ; DW_AT_loclists_base
	.long	Lset30
	.byte	2                               ; Abbrev [2] 0x29:0xb DW_TAG_variable
	.byte	5                               ; DW_AT_name
	.long	52                              ; DW_AT_type
                                        ; DW_AT_external
	.byte	0                               ; DW_AT_decl_file
	.byte	9                               ; DW_AT_decl_line
	.byte	2                               ; DW_AT_location
	.byte	161
	.byte	0
	.byte	3                               ; Abbrev [3] 0x34:0x5 DW_TAG_atomic_type
	.long	57                              ; DW_AT_type
	.byte	4                               ; Abbrev [4] 0x39:0x4 DW_TAG_base_type
	.byte	6                               ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	8                               ; DW_AT_byte_size
	.byte	5                               ; Abbrev [5] 0x3d:0xa DW_TAG_variable
	.long	71                              ; DW_AT_type
	.byte	0                               ; DW_AT_decl_file
	.byte	38                              ; DW_AT_decl_line
	.byte	2                               ; DW_AT_location
	.byte	161
	.byte	1
	.byte	6                               ; Abbrev [6] 0x47:0xc DW_TAG_array_type
	.long	83                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x4c:0x6 DW_TAG_subrange_type
	.long	87                              ; DW_AT_type
	.byte	7                               ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	4                               ; Abbrev [4] 0x53:0x4 DW_TAG_base_type
	.byte	7                               ; DW_AT_name
	.byte	6                               ; DW_AT_encoding
	.byte	1                               ; DW_AT_byte_size
	.byte	8                               ; Abbrev [8] 0x57:0x4 DW_TAG_base_type
	.byte	8                               ; DW_AT_name
	.byte	8                               ; DW_AT_byte_size
	.byte	7                               ; DW_AT_encoding
	.byte	5                               ; Abbrev [5] 0x5b:0xa DW_TAG_variable
	.long	101                             ; DW_AT_type
	.byte	0                               ; DW_AT_decl_file
	.byte	109                             ; DW_AT_decl_line
	.byte	2                               ; DW_AT_location
	.byte	161
	.byte	2
	.byte	6                               ; Abbrev [6] 0x65:0xc DW_TAG_array_type
	.long	83                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x6a:0x6 DW_TAG_subrange_type
	.long	87                              ; DW_AT_type
	.byte	48                              ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	5                               ; Abbrev [5] 0x71:0xa DW_TAG_variable
	.long	123                             ; DW_AT_type
	.byte	0                               ; DW_AT_decl_file
	.byte	130                             ; DW_AT_decl_line
	.byte	2                               ; DW_AT_location
	.byte	161
	.byte	3
	.byte	6                               ; Abbrev [6] 0x7b:0xc DW_TAG_array_type
	.long	83                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x80:0x6 DW_TAG_subrange_type
	.long	87                              ; DW_AT_type
	.byte	1                               ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	5                               ; Abbrev [5] 0x87:0xa DW_TAG_variable
	.long	145                             ; DW_AT_type
	.byte	0                               ; DW_AT_decl_file
	.byte	132                             ; DW_AT_decl_line
	.byte	2                               ; DW_AT_location
	.byte	161
	.byte	4
	.byte	6                               ; Abbrev [6] 0x91:0xc DW_TAG_array_type
	.long	83                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x96:0x6 DW_TAG_subrange_type
	.long	87                              ; DW_AT_type
	.byte	11                              ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	9                               ; Abbrev [9] 0x9d:0x1 DW_TAG_pointer_type
	.byte	10                              ; Abbrev [10] 0x9e:0x5 DW_TAG_pointer_type
	.long	163                             ; DW_AT_type
	.byte	10                              ; Abbrev [10] 0xa3:0x5 DW_TAG_pointer_type
	.long	168                             ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0xa8:0x8 DW_TAG_typedef
	.long	176                             ; DW_AT_type
	.byte	12                              ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	5                               ; DW_AT_decl_line
	.byte	12                              ; Abbrev [12] 0xb0:0x18 DW_TAG_structure_type
	.byte	12                              ; DW_AT_name
	.byte	16                              ; DW_AT_byte_size
	.byte	1                               ; DW_AT_decl_file
	.byte	2                               ; DW_AT_decl_line
	.byte	13                              ; Abbrev [13] 0xb5:0x9 DW_TAG_member
	.byte	9                               ; DW_AT_name
	.long	200                             ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	3                               ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0xbe:0x9 DW_TAG_member
	.byte	11                              ; DW_AT_name
	.long	204                             ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	4                               ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	4                               ; Abbrev [4] 0xc8:0x4 DW_TAG_base_type
	.byte	10                              ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	4                               ; DW_AT_byte_size
	.byte	10                              ; Abbrev [10] 0xcc:0x5 DW_TAG_pointer_type
	.long	176                             ; DW_AT_type
	.byte	4                               ; Abbrev [4] 0xd1:0x4 DW_TAG_base_type
	.byte	13                              ; DW_AT_name
	.byte	7                               ; DW_AT_encoding
	.byte	8                               ; DW_AT_byte_size
	.byte	10                              ; Abbrev [10] 0xd5:0x5 DW_TAG_pointer_type
	.long	157                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0xda:0x5f DW_TAG_subprogram
	.byte	5                               ; DW_AT_low_pc
.set Lset31, Lfunc_end0-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset31
	.byte	1                               ; DW_AT_frame_base
	.byte	109
                                        ; DW_AT_call_all_calls
	.byte	57                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	21                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	163                             ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	15                              ; Abbrev [15] 0xe9:0x9 DW_TAG_formal_parameter
	.byte	0                               ; DW_AT_location
	.byte	69                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	21                              ; DW_AT_decl_line
	.long	158                             ; DW_AT_type
	.byte	15                              ; Abbrev [15] 0xf2:0x9 DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	9                               ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	21                              ; DW_AT_decl_line
	.long	200                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0xfb:0x9 DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	71                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	36                              ; DW_AT_decl_line
	.long	163                             ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x104:0x11 DW_TAG_lexical_block
	.byte	6                               ; DW_AT_low_pc
.set Lset32, Ltmp3-Ltmp2                ; DW_AT_high_pc
	.long	Lset32
	.byte	18                              ; Abbrev [18] 0x10a:0xa DW_TAG_variable
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	70                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	24                              ; DW_AT_decl_line
	.long	163                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	19                              ; Abbrev [19] 0x115:0x11 DW_TAG_call_site
	.long	313                             ; DW_AT_call_origin
	.byte	7                               ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x11b:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	1                               ; DW_AT_call_value
	.byte	64
	.byte	20                              ; Abbrev [20] 0x120:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	1                               ; DW_AT_call_value
	.byte	49
	.byte	0                               ; End Of Children Mark
	.byte	21                              ; Abbrev [21] 0x126:0x6 DW_TAG_call_site
	.long	348                             ; DW_AT_call_origin
	.byte	8                               ; DW_AT_call_return_pc
	.byte	19                              ; Abbrev [19] 0x12c:0xc DW_TAG_call_site
	.long	369                             ; DW_AT_call_origin
	.byte	9                               ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x132:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	1                               ; DW_AT_call_value
	.byte	49
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	22                              ; Abbrev [22] 0x139:0x13 DW_TAG_subprogram
	.byte	14                              ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	55                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	157                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x141:0x5 DW_TAG_formal_parameter
	.long	332                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x146:0x5 DW_TAG_formal_parameter
	.long	332                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	11                              ; Abbrev [11] 0x14c:0x8 DW_TAG_typedef
	.long	340                             ; DW_AT_type
	.byte	16                              ; DW_AT_name
	.byte	4                               ; DW_AT_decl_file
	.byte	50                              ; DW_AT_decl_line
	.byte	11                              ; Abbrev [11] 0x154:0x8 DW_TAG_typedef
	.long	209                             ; DW_AT_type
	.byte	15                              ; DW_AT_name
	.byte	3                               ; DW_AT_decl_file
	.byte	87                              ; DW_AT_decl_line
	.byte	24                              ; Abbrev [24] 0x15c:0xb DW_TAG_subprogram
	.byte	17                              ; DW_AT_name
	.byte	5                               ; DW_AT_decl_file
	.short	264                             ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x161:0x5 DW_TAG_formal_parameter
	.long	359                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x167:0x5 DW_TAG_pointer_type
	.long	364                             ; DW_AT_type
	.byte	25                              ; Abbrev [25] 0x16c:0x5 DW_TAG_const_type
	.long	83                              ; DW_AT_type
	.byte	26                              ; Abbrev [26] 0x171:0xa DW_TAG_subprogram
	.byte	18                              ; DW_AT_name
	.byte	6                               ; DW_AT_decl_file
	.byte	165                             ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
                                        ; DW_AT_noreturn
	.byte	23                              ; Abbrev [23] 0x175:0x5 DW_TAG_formal_parameter
	.long	200                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	27                              ; Abbrev [27] 0x17b:0x60 DW_TAG_subprogram
	.byte	10                              ; DW_AT_low_pc
.set Lset33, Lfunc_end1-Lfunc_begin1    ; DW_AT_high_pc
	.long	Lset33
	.byte	1                               ; DW_AT_frame_base
	.byte	109
                                        ; DW_AT_call_all_calls
	.byte	58                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	46                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	15                              ; Abbrev [15] 0x186:0x9 DW_TAG_formal_parameter
	.byte	3                               ; DW_AT_location
	.byte	72                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	46                              ; DW_AT_decl_line
	.long	1331                            ; DW_AT_type
	.byte	15                              ; Abbrev [15] 0x18f:0x9 DW_TAG_formal_parameter
	.byte	4                               ; DW_AT_location
	.byte	9                               ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	46                              ; DW_AT_decl_line
	.long	200                             ; DW_AT_type
	.byte	15                              ; Abbrev [15] 0x198:0x9 DW_TAG_formal_parameter
	.byte	5                               ; DW_AT_location
	.byte	73                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	46                              ; DW_AT_decl_line
	.long	157                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x1a1:0x9 DW_TAG_variable
	.byte	6                               ; DW_AT_location
	.byte	69                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	47                              ; DW_AT_decl_line
	.long	158                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x1aa:0x9 DW_TAG_variable
	.byte	7                               ; DW_AT_location
	.byte	74                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	50                              ; DW_AT_decl_line
	.long	1295                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x1b3:0x9 DW_TAG_variable
	.byte	8                               ; DW_AT_location
	.byte	71                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	48                              ; DW_AT_decl_line
	.long	163                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x1bc:0x9 DW_TAG_variable
	.byte	9                               ; DW_AT_location
	.byte	75                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	49                              ; DW_AT_decl_line
	.long	1295                            ; DW_AT_type
	.byte	19                              ; Abbrev [19] 0x1c5:0x15 DW_TAG_call_site
	.long	218                             ; DW_AT_call_origin
	.byte	11                              ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x1cb:0x7 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	3                               ; DW_AT_call_value
	.byte	163
	.byte	1
	.byte	81
	.byte	20                              ; Abbrev [20] 0x1d2:0x7 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	3                               ; DW_AT_call_value
	.byte	163
	.byte	1
	.byte	82
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	28                              ; Abbrev [28] 0x1db:0x3f DW_TAG_subprogram
	.byte	12                              ; DW_AT_low_pc
.set Lset34, Lfunc_end2-Lfunc_begin2    ; DW_AT_high_pc
	.long	Lset34
                                        ; DW_AT_APPLE_omit_frame_ptr
	.byte	1                               ; DW_AT_frame_base
	.byte	111
                                        ; DW_AT_call_all_calls
	.byte	59                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	67                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	200                             ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	15                              ; Abbrev [15] 0x1ea:0x9 DW_TAG_formal_parameter
	.byte	10                              ; DW_AT_location
	.byte	72                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	67                              ; DW_AT_decl_line
	.long	1331                            ; DW_AT_type
	.byte	29                              ; Abbrev [29] 0x1f3:0xa DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	73                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	67                              ; DW_AT_decl_line
	.long	157                             ; DW_AT_type
	.byte	18                              ; Abbrev [18] 0x1fd:0xa DW_TAG_variable
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	69                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	68                              ; DW_AT_decl_line
	.long	158                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x207:0x9 DW_TAG_variable
	.byte	11                              ; DW_AT_location
	.byte	75                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	70                              ; DW_AT_decl_line
	.long	1295                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x210:0x9 DW_TAG_variable
	.byte	12                              ; DW_AT_location
	.byte	74                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	71                              ; DW_AT_decl_line
	.long	1295                            ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	28                              ; Abbrev [28] 0x21a:0x34 DW_TAG_subprogram
	.byte	13                              ; DW_AT_low_pc
.set Lset35, Lfunc_end3-Lfunc_begin3    ; DW_AT_high_pc
	.long	Lset35
                                        ; DW_AT_APPLE_omit_frame_ptr
	.byte	1                               ; DW_AT_frame_base
	.byte	111
                                        ; DW_AT_call_all_calls
	.byte	60                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	91                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	209                             ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	15                              ; Abbrev [15] 0x229:0x9 DW_TAG_formal_parameter
	.byte	13                              ; DW_AT_location
	.byte	76                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	91                              ; DW_AT_decl_line
	.long	1331                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x232:0x9 DW_TAG_variable
	.byte	14                              ; DW_AT_location
	.byte	60                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	92                              ; DW_AT_decl_line
	.long	209                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x23b:0x9 DW_TAG_variable
	.byte	15                              ; DW_AT_location
	.byte	77                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	94                              ; DW_AT_decl_line
	.long	163                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x244:0x9 DW_TAG_variable
	.byte	16                              ; DW_AT_location
	.byte	62                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	93                              ; DW_AT_decl_line
	.long	1295                            ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	14                              ; Abbrev [14] 0x24e:0x54 DW_TAG_subprogram
	.byte	14                              ; DW_AT_low_pc
.set Lset36, Lfunc_end4-Lfunc_begin4    ; DW_AT_high_pc
	.long	Lset36
	.byte	1                               ; DW_AT_frame_base
	.byte	109
                                        ; DW_AT_call_all_calls
	.byte	61                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	102                             ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	1262                            ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	16                              ; Abbrev [16] 0x25d:0x9 DW_TAG_variable
	.byte	17                              ; DW_AT_location
	.byte	76                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	104                             ; DW_AT_decl_line
	.long	1331                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x266:0x9 DW_TAG_variable
	.byte	18                              ; DW_AT_location
	.byte	78                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	106                             ; DW_AT_decl_line
	.long	200                             ; DW_AT_type
	.byte	30                              ; Abbrev [30] 0x26f:0x8 DW_TAG_variable
	.byte	79                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	117                             ; DW_AT_decl_line
	.long	1295                            ; DW_AT_type
	.byte	19                              ; Abbrev [19] 0x277:0x17 DW_TAG_call_site
	.long	674                             ; DW_AT_call_origin
	.byte	15                              ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x27d:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	82
	.byte	1                               ; DW_AT_call_value
	.byte	64
	.byte	20                              ; Abbrev [20] 0x282:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	1                               ; DW_AT_call_value
	.byte	64
	.byte	20                              ; Abbrev [20] 0x287:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	143
	.byte	24
	.byte	0                               ; End Of Children Mark
	.byte	21                              ; Abbrev [21] 0x28e:0x6 DW_TAG_call_site
	.long	698                             ; DW_AT_call_origin
	.byte	16                              ; DW_AT_call_return_pc
	.byte	19                              ; Abbrev [19] 0x294:0xd DW_TAG_call_site
	.long	718                             ; DW_AT_call_origin
	.byte	17                              ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x29a:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	131
	.byte	0
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	22                              ; Abbrev [22] 0x2a2:0x18 DW_TAG_subprogram
	.byte	19                              ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	68                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	200                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x2aa:0x5 DW_TAG_formal_parameter
	.long	213                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x2af:0x5 DW_TAG_formal_parameter
	.long	332                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x2b4:0x5 DW_TAG_formal_parameter
	.long	332                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	31                              ; Abbrev [31] 0x2ba:0xf DW_TAG_subprogram
	.byte	20                              ; DW_AT_linkage_name
	.byte	21                              ; DW_AT_name
	.byte	7                               ; DW_AT_decl_file
	.byte	95                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	713                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x2c3:0x5 DW_TAG_formal_parameter
	.long	200                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x2c9:0x5 DW_TAG_pointer_type
	.long	83                              ; DW_AT_type
	.byte	22                              ; Abbrev [22] 0x2ce:0x14 DW_TAG_subprogram
	.byte	22                              ; DW_AT_name
	.byte	5                               ; DW_AT_decl_file
	.byte	245                             ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	200                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x2d6:0x5 DW_TAG_formal_parameter
	.long	738                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x2db:0x5 DW_TAG_formal_parameter
	.long	1128                            ; DW_AT_type
	.byte	32                              ; Abbrev [32] 0x2e0:0x1 DW_TAG_unspecified_parameters
	.byte	0                               ; End Of Children Mark
	.byte	33                              ; Abbrev [33] 0x2e2:0x5 DW_TAG_restrict_type
	.long	743                             ; DW_AT_type
	.byte	10                              ; Abbrev [10] 0x2e7:0x5 DW_TAG_pointer_type
	.long	748                             ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0x2ec:0x8 DW_TAG_typedef
	.long	756                             ; DW_AT_type
	.byte	53                              ; DW_AT_name
	.byte	5                               ; DW_AT_decl_file
	.byte	162                             ; DW_AT_decl_line
	.byte	12                              ; Abbrev [12] 0x2f4:0xba DW_TAG_structure_type
	.byte	52                              ; DW_AT_name
	.byte	152                             ; DW_AT_byte_size
	.byte	5                               ; DW_AT_decl_file
	.byte	131                             ; DW_AT_decl_line
	.byte	13                              ; Abbrev [13] 0x2f9:0x9 DW_TAG_member
	.byte	23                              ; DW_AT_name
	.long	942                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	132                             ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x302:0x9 DW_TAG_member
	.byte	25                              ; DW_AT_name
	.long	200                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	133                             ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x30b:0x9 DW_TAG_member
	.byte	26                              ; DW_AT_name
	.long	200                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	134                             ; DW_AT_decl_line
	.byte	12                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x314:0x9 DW_TAG_member
	.byte	27                              ; DW_AT_name
	.long	951                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	135                             ; DW_AT_decl_line
	.byte	16                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x31d:0x9 DW_TAG_member
	.byte	29                              ; DW_AT_name
	.long	951                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	136                             ; DW_AT_decl_line
	.byte	18                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x326:0x9 DW_TAG_member
	.byte	30                              ; DW_AT_name
	.long	955                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	137                             ; DW_AT_decl_line
	.byte	24                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x32f:0x9 DW_TAG_member
	.byte	34                              ; DW_AT_name
	.long	200                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	138                             ; DW_AT_decl_line
	.byte	40                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x338:0x9 DW_TAG_member
	.byte	35                              ; DW_AT_name
	.long	157                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	141                             ; DW_AT_decl_line
	.byte	48                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x341:0x9 DW_TAG_member
	.byte	36                              ; DW_AT_name
	.long	979                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	142                             ; DW_AT_decl_line
	.byte	56                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x34a:0x9 DW_TAG_member
	.byte	37                              ; DW_AT_name
	.long	995                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	143                             ; DW_AT_decl_line
	.byte	64                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x353:0x9 DW_TAG_member
	.byte	38                              ; DW_AT_name
	.long	1021                            ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	144                             ; DW_AT_decl_line
	.byte	72                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x35c:0x9 DW_TAG_member
	.byte	42                              ; DW_AT_name
	.long	1071                            ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	145                             ; DW_AT_decl_line
	.byte	80                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x365:0x9 DW_TAG_member
	.byte	43                              ; DW_AT_name
	.long	955                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	148                             ; DW_AT_decl_line
	.byte	88                              ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x36e:0x9 DW_TAG_member
	.byte	44                              ; DW_AT_name
	.long	1097                            ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	149                             ; DW_AT_decl_line
	.byte	104                             ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x377:0x9 DW_TAG_member
	.byte	46                              ; DW_AT_name
	.long	200                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	150                             ; DW_AT_decl_line
	.byte	112                             ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x380:0x9 DW_TAG_member
	.byte	47                              ; DW_AT_name
	.long	1104                            ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	153                             ; DW_AT_decl_line
	.byte	116                             ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x389:0x9 DW_TAG_member
	.byte	48                              ; DW_AT_name
	.long	1116                            ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	154                             ; DW_AT_decl_line
	.byte	119                             ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x392:0x9 DW_TAG_member
	.byte	49                              ; DW_AT_name
	.long	955                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	157                             ; DW_AT_decl_line
	.byte	120                             ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x39b:0x9 DW_TAG_member
	.byte	50                              ; DW_AT_name
	.long	200                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	160                             ; DW_AT_decl_line
	.byte	136                             ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x3a4:0x9 DW_TAG_member
	.byte	51                              ; DW_AT_name
	.long	1047                            ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	161                             ; DW_AT_decl_line
	.byte	144                             ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x3ae:0x5 DW_TAG_pointer_type
	.long	947                             ; DW_AT_type
	.byte	4                               ; Abbrev [4] 0x3b3:0x4 DW_TAG_base_type
	.byte	24                              ; DW_AT_name
	.byte	8                               ; DW_AT_encoding
	.byte	1                               ; DW_AT_byte_size
	.byte	4                               ; Abbrev [4] 0x3b7:0x4 DW_TAG_base_type
	.byte	28                              ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	2                               ; DW_AT_byte_size
	.byte	12                              ; Abbrev [12] 0x3bb:0x18 DW_TAG_structure_type
	.byte	33                              ; DW_AT_name
	.byte	16                              ; DW_AT_byte_size
	.byte	5                               ; DW_AT_decl_file
	.byte	97                              ; DW_AT_decl_line
	.byte	13                              ; Abbrev [13] 0x3c0:0x9 DW_TAG_member
	.byte	31                              ; DW_AT_name
	.long	942                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	98                              ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x3c9:0x9 DW_TAG_member
	.byte	32                              ; DW_AT_name
	.long	200                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	99                              ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x3d3:0x5 DW_TAG_pointer_type
	.long	984                             ; DW_AT_type
	.byte	34                              ; Abbrev [34] 0x3d8:0xb DW_TAG_subroutine_type
	.long	200                             ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	23                              ; Abbrev [23] 0x3dd:0x5 DW_TAG_formal_parameter
	.long	157                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x3e3:0x5 DW_TAG_pointer_type
	.long	1000                            ; DW_AT_type
	.byte	34                              ; Abbrev [34] 0x3e8:0x15 DW_TAG_subroutine_type
	.long	200                             ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	23                              ; Abbrev [23] 0x3ed:0x5 DW_TAG_formal_parameter
	.long	157                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x3f2:0x5 DW_TAG_formal_parameter
	.long	713                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x3f7:0x5 DW_TAG_formal_parameter
	.long	200                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x3fd:0x5 DW_TAG_pointer_type
	.long	1026                            ; DW_AT_type
	.byte	34                              ; Abbrev [34] 0x402:0x15 DW_TAG_subroutine_type
	.long	1047                            ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	23                              ; Abbrev [23] 0x407:0x5 DW_TAG_formal_parameter
	.long	157                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x40c:0x5 DW_TAG_formal_parameter
	.long	1047                            ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x411:0x5 DW_TAG_formal_parameter
	.long	200                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	11                              ; Abbrev [11] 0x417:0x8 DW_TAG_typedef
	.long	1055                            ; DW_AT_type
	.byte	41                              ; DW_AT_name
	.byte	5                               ; DW_AT_decl_file
	.byte	86                              ; DW_AT_decl_line
	.byte	11                              ; Abbrev [11] 0x41f:0x8 DW_TAG_typedef
	.long	1063                            ; DW_AT_type
	.byte	40                              ; DW_AT_name
	.byte	8                               ; DW_AT_decl_file
	.byte	83                              ; DW_AT_decl_line
	.byte	11                              ; Abbrev [11] 0x427:0x8 DW_TAG_typedef
	.long	57                              ; DW_AT_type
	.byte	39                              ; DW_AT_name
	.byte	3                               ; DW_AT_decl_file
	.byte	37                              ; DW_AT_decl_line
	.byte	10                              ; Abbrev [10] 0x42f:0x5 DW_TAG_pointer_type
	.long	1076                            ; DW_AT_type
	.byte	34                              ; Abbrev [34] 0x434:0x15 DW_TAG_subroutine_type
	.long	200                             ; DW_AT_type
                                        ; DW_AT_prototyped
	.byte	23                              ; Abbrev [23] 0x439:0x5 DW_TAG_formal_parameter
	.long	157                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x43e:0x5 DW_TAG_formal_parameter
	.long	359                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x443:0x5 DW_TAG_formal_parameter
	.long	200                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x449:0x5 DW_TAG_pointer_type
	.long	1102                            ; DW_AT_type
	.byte	35                              ; Abbrev [35] 0x44e:0x2 DW_TAG_structure_type
	.byte	45                              ; DW_AT_name
                                        ; DW_AT_declaration
	.byte	6                               ; Abbrev [6] 0x450:0xc DW_TAG_array_type
	.long	947                             ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x455:0x6 DW_TAG_subrange_type
	.long	87                              ; DW_AT_type
	.byte	3                               ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	6                               ; Abbrev [6] 0x45c:0xc DW_TAG_array_type
	.long	947                             ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x461:0x6 DW_TAG_subrange_type
	.long	87                              ; DW_AT_type
	.byte	1                               ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	33                              ; Abbrev [33] 0x468:0x5 DW_TAG_restrict_type
	.long	359                             ; DW_AT_type
	.byte	27                              ; Abbrev [27] 0x46d:0x55 DW_TAG_subprogram
	.byte	18                              ; DW_AT_low_pc
.set Lset37, Lfunc_end5-Lfunc_begin5    ; DW_AT_high_pc
	.long	Lset37
	.byte	1                               ; DW_AT_frame_base
	.byte	109
                                        ; DW_AT_call_all_calls
	.byte	68                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	129                             ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	15                              ; Abbrev [15] 0x478:0x9 DW_TAG_formal_parameter
	.byte	19                              ; DW_AT_location
	.byte	76                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	129                             ; DW_AT_decl_line
	.long	1331                            ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x481:0x9 DW_TAG_variable
	.byte	20                              ; DW_AT_location
	.byte	80                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	135                             ; DW_AT_decl_line
	.long	163                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0x48a:0x9 DW_TAG_variable
	.byte	21                              ; DW_AT_location
	.byte	62                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	134                             ; DW_AT_decl_line
	.long	1295                            ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x493:0x10 DW_TAG_lexical_block
	.byte	19                              ; DW_AT_low_pc
.set Lset38, Ltmp63-Ltmp60              ; DW_AT_high_pc
	.long	Lset38
	.byte	16                              ; Abbrev [16] 0x499:0x9 DW_TAG_variable
	.byte	22                              ; DW_AT_location
	.byte	11                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	137                             ; DW_AT_decl_line
	.long	163                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	19                              ; Abbrev [19] 0x4a3:0xc DW_TAG_call_site
	.long	1218                            ; DW_AT_call_origin
	.byte	20                              ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x4a9:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	1                               ; DW_AT_call_value
	.byte	52
	.byte	0                               ; End Of Children Mark
	.byte	21                              ; Abbrev [21] 0x4af:0x6 DW_TAG_call_site
	.long	1237                            ; DW_AT_call_origin
	.byte	21                              ; DW_AT_call_return_pc
	.byte	21                              ; Abbrev [21] 0x4b5:0x6 DW_TAG_call_site
	.long	1252                            ; DW_AT_call_origin
	.byte	22                              ; DW_AT_call_return_pc
	.byte	36                              ; Abbrev [36] 0x4bb:0x6 DW_TAG_call_site
	.long	1252                            ; DW_AT_call_origin
                                        ; DW_AT_call_tail_call
	.byte	23                              ; DW_AT_call_pc
	.byte	0                               ; End Of Children Mark
	.byte	22                              ; Abbrev [22] 0x4c2:0x13 DW_TAG_subprogram
	.byte	54                              ; DW_AT_name
	.byte	9                               ; DW_AT_decl_file
	.byte	56                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	713                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x4ca:0x5 DW_TAG_formal_parameter
	.long	200                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x4cf:0x5 DW_TAG_formal_parameter
	.long	359                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	22                              ; Abbrev [22] 0x4d5:0xf DW_TAG_subprogram
	.byte	55                              ; DW_AT_name
	.byte	10                              ; DW_AT_decl_file
	.byte	34                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	200                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x4dd:0x5 DW_TAG_formal_parameter
	.long	1128                            ; DW_AT_type
	.byte	32                              ; Abbrev [32] 0x4e2:0x1 DW_TAG_unspecified_parameters
	.byte	0                               ; End Of Children Mark
	.byte	37                              ; Abbrev [37] 0x4e4:0xa DW_TAG_subprogram
	.byte	56                              ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	56                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	23                              ; Abbrev [23] 0x4e8:0x5 DW_TAG_formal_parameter
	.long	157                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x4ee:0x5 DW_TAG_pointer_type
	.long	1267                            ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0x4f3:0x8 DW_TAG_typedef
	.long	1275                            ; DW_AT_type
	.byte	67                              ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	7                               ; DW_AT_decl_line
	.byte	12                              ; Abbrev [12] 0x4fb:0xf DW_TAG_structure_type
	.byte	67                              ; DW_AT_name
	.byte	16                              ; DW_AT_byte_size
	.byte	0                               ; DW_AT_decl_file
	.byte	16                              ; DW_AT_decl_line
	.byte	13                              ; Abbrev [13] 0x500:0x9 DW_TAG_member
	.byte	62                              ; DW_AT_name
	.long	1290                            ; DW_AT_type
	.byte	0                               ; DW_AT_decl_file
	.byte	17                              ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x50a:0x5 DW_TAG_atomic_type
	.long	1295                            ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0x50f:0x8 DW_TAG_typedef
	.long	1303                            ; DW_AT_type
	.byte	66                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	14                              ; DW_AT_decl_line
	.byte	12                              ; Abbrev [12] 0x517:0x18 DW_TAG_structure_type
	.byte	66                              ; DW_AT_name
	.byte	16                              ; DW_AT_byte_size
	.byte	0                               ; DW_AT_decl_file
	.byte	11                              ; DW_AT_decl_line
	.byte	13                              ; Abbrev [13] 0x51c:0x9 DW_TAG_member
	.byte	63                              ; DW_AT_name
	.long	163                             ; DW_AT_type
	.byte	0                               ; DW_AT_decl_file
	.byte	12                              ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	13                              ; Abbrev [13] 0x525:0x9 DW_TAG_member
	.byte	64                              ; DW_AT_name
	.long	1327                            ; DW_AT_type
	.byte	0                               ; DW_AT_decl_file
	.byte	13                              ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	4                               ; Abbrev [4] 0x52f:0x4 DW_TAG_base_type
	.byte	65                              ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	8                               ; DW_AT_byte_size
	.byte	10                              ; Abbrev [10] 0x533:0x5 DW_TAG_pointer_type
	.long	1336                            ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0x538:0x8 DW_TAG_typedef
	.long	1275                            ; DW_AT_type
	.byte	67                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	18                              ; DW_AT_decl_line
	.byte	0                               ; End Of Children Mark
Ldebug_info_end0:
	.section	__DWARF,__debug_str_offs,regular,debug
Lsection_str_off:
	.long	328                             ; Length of String Offsets Set
	.short	5
	.short	0
Lstr_offsets_base0:
	.section	__DWARF,__debug_str,regular,debug
Linfo_string:
	.asciz	"Apple clang version 17.0.0 (clang-1700.6.4.2)" ; string offset=0
	.asciz	"src/lock_free_stack_tagged.c"  ; string offset=46
	.asciz	"/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" ; string offset=75
	.asciz	"MacOSX.sdk"                    ; string offset=127
	.asciz	"/Users/gabrielpaulsrud/lth/hazard_pointers" ; string offset=138
	.asciz	"n_cas"                         ; string offset=181
	.asciz	"long long"                     ; string offset=187
	.asciz	"char"                          ; string offset=197
	.asciz	"__ARRAY_SIZE_TYPE__"           ; string offset=202
	.asciz	"node_t"                        ; string offset=222
	.asciz	"key"                           ; string offset=229
	.asciz	"int"                           ; string offset=233
	.asciz	"next"                          ; string offset=237
	.asciz	"unsigned long"                 ; string offset=242
	.asciz	"new_node"                      ; string offset=256
	.asciz	"calloc"                        ; string offset=265
	.asciz	"size_t"                        ; string offset=272
	.asciz	"__darwin_size_t"               ; string offset=279
	.asciz	"perror"                        ; string offset=295
	.asciz	"exit"                          ; string offset=302
	.asciz	"push"                          ; string offset=307
	.asciz	"pop"                           ; string offset=312
	.asciz	"sum"                           ; string offset=316
	.asciz	"init_stack"                    ; string offset=320
	.asciz	"posix_memalign"                ; string offset=331
	.asciz	"_strerror"                     ; string offset=346
	.asciz	"strerror"                      ; string offset=356
	.asciz	"fprintf"                       ; string offset=365
	.asciz	"FILE"                          ; string offset=373
	.asciz	"__sFILE"                       ; string offset=378
	.asciz	"_p"                            ; string offset=386
	.asciz	"unsigned char"                 ; string offset=389
	.asciz	"_r"                            ; string offset=403
	.asciz	"_w"                            ; string offset=406
	.asciz	"_flags"                        ; string offset=409
	.asciz	"short"                         ; string offset=416
	.asciz	"_file"                         ; string offset=422
	.asciz	"_bf"                           ; string offset=428
	.asciz	"__sbuf"                        ; string offset=432
	.asciz	"_base"                         ; string offset=439
	.asciz	"_size"                         ; string offset=445
	.asciz	"_lbfsize"                      ; string offset=451
	.asciz	"_cookie"                       ; string offset=460
	.asciz	"_close"                        ; string offset=468
	.asciz	"_read"                         ; string offset=475
	.asciz	"_seek"                         ; string offset=481
	.asciz	"fpos_t"                        ; string offset=487
	.asciz	"__darwin_off_t"                ; string offset=494
	.asciz	"__int64_t"                     ; string offset=509
	.asciz	"_write"                        ; string offset=519
	.asciz	"_ub"                           ; string offset=526
	.asciz	"_extra"                        ; string offset=530
	.asciz	"__sFILEX"                      ; string offset=537
	.asciz	"_ur"                           ; string offset=546
	.asciz	"_ubuf"                         ; string offset=550
	.asciz	"_nbuf"                         ; string offset=556
	.asciz	"_lb"                           ; string offset=562
	.asciz	"_blksize"                      ; string offset=566
	.asciz	"_offset"                       ; string offset=575
	.asciz	"delete_stack"                  ; string offset=583
	.asciz	"setlocale"                     ; string offset=596
	.asciz	"printf"                        ; string offset=606
	.asciz	"free"                          ; string offset=613
	.asciz	"lf_stack_t"                    ; string offset=618
	.asciz	"top"                           ; string offset=629
	.asciz	"pointer_t"                     ; string offset=633
	.asciz	"node"                          ; string offset=643
	.asciz	"num"                           ; string offset=648
	.asciz	"long"                          ; string offset=652
	.asciz	"free_list"                     ; string offset=657
	.asciz	"recycled"                      ; string offset=667
	.asciz	"a"                             ; string offset=676
	.asciz	"s"                             ; string offset=678
	.asciz	"arg"                           ; string offset=680
	.asciz	"new"                           ; string offset=684
	.asciz	"old"                           ; string offset=688
	.asciz	"stack"                         ; string offset=692
	.asciz	"current"                       ; string offset=698
	.asciz	"ret"                           ; string offset=706
	.asciz	"p"                             ; string offset=710
	.asciz	"cur"                           ; string offset=712
	.section	__DWARF,__debug_str_offs,regular,debug
	.long	0
	.long	46
	.long	75
	.long	127
	.long	138
	.long	181
	.long	187
	.long	197
	.long	202
	.long	229
	.long	233
	.long	237
	.long	222
	.long	242
	.long	265
	.long	279
	.long	272
	.long	295
	.long	302
	.long	331
	.long	346
	.long	356
	.long	365
	.long	386
	.long	389
	.long	403
	.long	406
	.long	409
	.long	416
	.long	422
	.long	428
	.long	439
	.long	445
	.long	432
	.long	451
	.long	460
	.long	468
	.long	475
	.long	481
	.long	509
	.long	494
	.long	487
	.long	519
	.long	526
	.long	530
	.long	537
	.long	546
	.long	550
	.long	556
	.long	562
	.long	566
	.long	575
	.long	378
	.long	373
	.long	596
	.long	606
	.long	613
	.long	256
	.long	307
	.long	312
	.long	316
	.long	320
	.long	629
	.long	643
	.long	648
	.long	652
	.long	633
	.long	618
	.long	583
	.long	657
	.long	667
	.long	676
	.long	678
	.long	680
	.long	684
	.long	688
	.long	692
	.long	698
	.long	706
	.long	710
	.long	712
	.section	__DWARF,__debug_addr,regular,debug
Lsection_info0:
.set Lset39, Ldebug_addr_end0-Ldebug_addr_start0 ; Length of contribution
	.long	Lset39
Ldebug_addr_start0:
	.short	5                               ; DWARF version number
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
Laddr_table_base0:
	.quad	_n_cas
	.quad	l_.str
	.quad	l_.str.1
	.quad	l_.str.2
	.quad	l_.str.3
	.quad	Lfunc_begin0
	.quad	Ltmp2
	.quad	Ltmp6
	.quad	Ltmp10
	.quad	Ltmp11
	.quad	Lfunc_begin1
	.quad	Ltmp15
	.quad	Lfunc_begin2
	.quad	Lfunc_begin3
	.quad	Lfunc_begin4
	.quad	Ltmp46
	.quad	Ltmp48
	.quad	Ltmp49
	.quad	Lfunc_begin5
	.quad	Ltmp60
	.quad	Ltmp57
	.quad	Ltmp58
	.quad	Ltmp62
	.quad	Ltmp67
Ldebug_addr_end0:
	.section	__DWARF,__debug_names,regular,debug
Ldebug_names_begin:
.set Lset40, Lnames_end0-Lnames_start0  ; Header: unit length
	.long	Lset40
Lnames_start0:
	.short	5                               ; Header: version
	.short	0                               ; Header: padding
	.long	1                               ; Header: compilation unit count
	.long	0                               ; Header: local type unit count
	.long	0                               ; Header: foreign type unit count
	.long	13                              ; Header: bucket count
	.long	26                              ; Header: name count
.set Lset41, Lnames_abbrev_end0-Lnames_abbrev_start0 ; Header: abbreviation table size
	.long	Lset41
	.long	8                               ; Header: augmentation string size
	.ascii	"LLVM0700"                      ; Header: augmentation string
.set Lset42, Lcu_begin0-Lsection_info   ; Compilation unit 0
	.long	Lset42
	.long	1                               ; Bucket 0
	.long	4                               ; Bucket 1
	.long	5                               ; Bucket 2
	.long	8                               ; Bucket 3
	.long	9                               ; Bucket 4
	.long	10                              ; Bucket 5
	.long	11                              ; Bucket 6
	.long	14                              ; Bucket 7
	.long	18                              ; Bucket 8
	.long	20                              ; Bucket 9
	.long	0                               ; Bucket 10
	.long	23                              ; Bucket 11
	.long	24                              ; Bucket 12
	.long	217009403                       ; Hash in Bucket 0
	.long	-1713625234                     ; Hash in Bucket 0
	.long	-34160304                       ; Hash in Bucket 0
	.long	291461613                       ; Hash in Bucket 1
	.long	193502740                       ; Hash in Bucket 2
	.long	268128681                       ; Hash in Bucket 2
	.long	-282664779                      ; Hash in Bucket 2
	.long	1950644907                      ; Hash in Bucket 3
	.long	2056321622                      ; Hash in Bucket 4
	.long	277326366                       ; Hash in Bucket 5
	.long	193506202                       ; Hash in Bucket 6
	.long	-1921963995                     ; Hash in Bucket 6
	.long	-143589579                      ; Hash in Bucket 6
	.long	193495088                       ; Hash in Bucket 7
	.long	274395349                       ; Hash in Bucket 7
	.long	2090257189                      ; Hash in Bucket 7
	.long	-328142765                      ; Hash in Bucket 7
	.long	2090629861                      ; Hash in Bucket 8
	.long	-1439090433                     ; Hash in Bucket 8
	.long	2067918004                      ; Hash in Bucket 9
	.long	2090147939                      ; Hash in Bucket 9
	.long	2090479413                      ; Hash in Bucket 9
	.long	-188737703                      ; Hash in Bucket 11
	.long	466678419                       ; Hash in Bucket 12
	.long	-104093792                      ; Hash in Bucket 12
	.long	-103762318                      ; Hash in Bucket 12
	.long	202                             ; String in Bucket 0: __ARRAY_SIZE_TYPE__
	.long	320                             ; String in Bucket 0: init_stack
	.long	487                             ; String in Bucket 0: fpos_t
	.long	583                             ; String in Bucket 1: delete_stack
	.long	312                             ; String in Bucket 2: pop
	.long	181                             ; String in Bucket 2: n_cas
	.long	279                             ; String in Bucket 2: __darwin_size_t
	.long	509                             ; String in Bucket 3: __int64_t
	.long	378                             ; String in Bucket 4: __sFILE
	.long	222                             ; String in Bucket 5: node_t
	.long	316                             ; String in Bucket 6: sum
	.long	187                             ; String in Bucket 6: long long
	.long	494                             ; String in Bucket 6: __darwin_off_t
	.long	233                             ; String in Bucket 7: int
	.long	416                             ; String in Bucket 7: short
	.long	373                             ; String in Bucket 7: FILE
	.long	432                             ; String in Bucket 7: __sbuf
	.long	307                             ; String in Bucket 8: push
	.long	618                             ; String in Bucket 8: lf_stack_t
	.long	256                             ; String in Bucket 9: new_node
	.long	197                             ; String in Bucket 9: char
	.long	652                             ; String in Bucket 9: long
	.long	633                             ; String in Bucket 11: pointer_t
	.long	272                             ; String in Bucket 12: size_t
	.long	389                             ; String in Bucket 12: unsigned char
	.long	242                             ; String in Bucket 12: unsigned long
.set Lset43, Lnames3-Lnames_entries0    ; Offset in Bucket 0
	.long	Lset43
.set Lset44, Lnames13-Lnames_entries0   ; Offset in Bucket 0
	.long	Lset44
.set Lset45, Lnames19-Lnames_entries0   ; Offset in Bucket 0
	.long	Lset45
.set Lset46, Lnames22-Lnames_entries0   ; Offset in Bucket 1
	.long	Lset46
.set Lset47, Lnames11-Lnames_entries0   ; Offset in Bucket 2
	.long	Lset47
.set Lset48, Lnames1-Lnames_entries0    ; Offset in Bucket 2
	.long	Lset48
.set Lset49, Lnames9-Lnames_entries0    ; Offset in Bucket 2
	.long	Lset49
.set Lset50, Lnames21-Lnames_entries0   ; Offset in Bucket 3
	.long	Lset50
.set Lset51, Lnames15-Lnames_entries0   ; Offset in Bucket 4
	.long	Lset51
.set Lset52, Lnames4-Lnames_entries0    ; Offset in Bucket 5
	.long	Lset52
.set Lset53, Lnames12-Lnames_entries0   ; Offset in Bucket 6
	.long	Lset53
.set Lset54, Lnames0-Lnames_entries0    ; Offset in Bucket 6
	.long	Lset54
.set Lset55, Lnames20-Lnames_entries0   ; Offset in Bucket 6
	.long	Lset55
.set Lset56, Lnames5-Lnames_entries0    ; Offset in Bucket 7
	.long	Lset56
.set Lset57, Lnames17-Lnames_entries0   ; Offset in Bucket 7
	.long	Lset57
.set Lset58, Lnames14-Lnames_entries0   ; Offset in Bucket 7
	.long	Lset58
.set Lset59, Lnames18-Lnames_entries0   ; Offset in Bucket 7
	.long	Lset59
.set Lset60, Lnames10-Lnames_entries0   ; Offset in Bucket 8
	.long	Lset60
.set Lset61, Lnames23-Lnames_entries0   ; Offset in Bucket 8
	.long	Lset61
.set Lset62, Lnames7-Lnames_entries0    ; Offset in Bucket 9
	.long	Lset62
.set Lset63, Lnames2-Lnames_entries0    ; Offset in Bucket 9
	.long	Lset63
.set Lset64, Lnames25-Lnames_entries0   ; Offset in Bucket 9
	.long	Lset64
.set Lset65, Lnames24-Lnames_entries0   ; Offset in Bucket 11
	.long	Lset65
.set Lset66, Lnames8-Lnames_entries0    ; Offset in Bucket 12
	.long	Lset66
.set Lset67, Lnames16-Lnames_entries0   ; Offset in Bucket 12
	.long	Lset67
.set Lset68, Lnames6-Lnames_entries0    ; Offset in Bucket 12
	.long	Lset68
Lnames_abbrev_start0:
	.byte	1                               ; Abbrev code
	.byte	36                              ; DW_TAG_base_type
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	2                               ; Abbrev code
	.byte	46                              ; DW_TAG_subprogram
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	3                               ; Abbrev code
	.byte	22                              ; DW_TAG_typedef
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	4                               ; Abbrev code
	.byte	52                              ; DW_TAG_variable
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	5                               ; Abbrev code
	.byte	19                              ; DW_TAG_structure_type
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev list
Lnames_abbrev_end0:
Lnames_entries0:
Lnames3:
L17:
	.byte	1                               ; Abbreviation code
	.long	87                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __ARRAY_SIZE_TYPE__
Lnames13:
L21:
	.byte	2                               ; Abbreviation code
	.long	590                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: init_stack
Lnames19:
L1:
	.byte	3                               ; Abbreviation code
	.long	1047                            ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: fpos_t
Lnames22:
L18:
	.byte	2                               ; Abbreviation code
	.long	1133                            ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: delete_stack
Lnames11:
L20:
	.byte	2                               ; Abbreviation code
	.long	475                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: pop
Lnames1:
L4:
	.byte	4                               ; Abbreviation code
	.long	41                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: n_cas
Lnames9:
L27:
	.byte	3                               ; Abbreviation code
	.long	340                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __darwin_size_t
Lnames21:
L14:
	.byte	3                               ; Abbreviation code
	.long	1063                            ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __int64_t
Lnames15:
L29:
	.byte	5                               ; Abbreviation code
	.long	756                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __sFILE
Lnames4:
L26:
	.byte	3                               ; Abbreviation code
	.long	168                             ; DW_IDX_die_offset
L15:                                    ; DW_IDX_parent
	.byte	5                               ; Abbreviation code
	.long	176                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: node_t
Lnames12:
L11:
	.byte	2                               ; Abbreviation code
	.long	538                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: sum
Lnames0:
L10:
	.byte	1                               ; Abbreviation code
	.long	57                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: long long
Lnames20:
L22:
	.byte	3                               ; Abbreviation code
	.long	1055                            ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __darwin_off_t
Lnames5:
L7:
	.byte	1                               ; Abbreviation code
	.long	200                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: int
Lnames17:
L8:
	.byte	1                               ; Abbreviation code
	.long	951                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: short
Lnames14:
L6:
	.byte	3                               ; Abbreviation code
	.long	748                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: FILE
Lnames18:
L3:
	.byte	5                               ; Abbreviation code
	.long	955                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __sbuf
Lnames10:
L2:
	.byte	2                               ; Abbreviation code
	.long	379                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: push
Lnames23:
L28:
	.byte	3                               ; Abbreviation code
	.long	1267                            ; DW_IDX_die_offset
L25:                                    ; DW_IDX_parent
	.byte	5                               ; Abbreviation code
	.long	1275                            ; DW_IDX_die_offset
L13:                                    ; DW_IDX_parent
	.byte	3                               ; Abbreviation code
	.long	1336                            ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: lf_stack_t
Lnames7:
L16:
	.byte	2                               ; Abbreviation code
	.long	218                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: new_node
Lnames2:
L24:
	.byte	1                               ; Abbreviation code
	.long	83                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: char
Lnames25:
L9:
	.byte	1                               ; Abbreviation code
	.long	1327                            ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: long
Lnames24:
L5:
	.byte	3                               ; Abbreviation code
	.long	1295                            ; DW_IDX_die_offset
L19:                                    ; DW_IDX_parent
	.byte	5                               ; Abbreviation code
	.long	1303                            ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: pointer_t
Lnames8:
L12:
	.byte	3                               ; Abbreviation code
	.long	332                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: size_t
Lnames16:
L23:
	.byte	1                               ; Abbreviation code
	.long	947                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: unsigned char
Lnames6:
L0:
	.byte	1                               ; Abbreviation code
	.long	209                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: unsigned long
	.p2align	2, 0x0
Lnames_end0:
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
