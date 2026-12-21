	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 15, 0	sdk_version 26, 2
	.globl	_init_hp                        ; -- Begin function init_hp
	.p2align	2
_init_hp:                               ; @init_hp
Lfunc_begin0:
	.file	0 "/Users/gabrielpaulsrud/lth/hazard_pointers" "src/hp.c" md5 0x5c2fdbb2b5bc672504d9825d9a3a6bea
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: init_hp:N <- $w0
	;DEBUG_VALUE: init_hp:K <- $w1
	.loc	0 11 40 prologue_end            ; src/hp.c:11:40
	mul	w8, w1, w0
	.loc	0 11 39 is_stmt 0               ; src/hp.c:11:39
	sxtw	x0, w8
Ltmp0:
	;DEBUG_VALUE: init_hp:N <- [DW_OP_LLVM_entry_value 1] $w0
	.loc	0 11 32                         ; src/hp.c:11:32
	mov	w1, #8                          ; =0x8
Ltmp1:
	;DEBUG_VALUE: init_hp:K <- [DW_OP_LLVM_entry_value 1] $w1
	b	_calloc
Ltmp2:
Lfunc_end0:
	.cfi_endproc
	.file	1 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/malloc" "_malloc.h" md5 0x1ff1e04bc418b1c4bb5edfe9e395b8c0
	.file	2 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/arm" "_types.h" md5 0xb270144f57ae258d0ce80b8f87be068c
	.file	3 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_types" "_size_t.h" md5 0xf7981334d28e0c246f35cd24042aa2a4
                                        ; -- End function
	.globl	_in_array                       ; -- Begin function in_array
	.p2align	2
_in_array:                              ; @in_array
Lfunc_begin1:
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: in_array:arr <- $x0
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: i <- 0
	.loc	0 16 5 prologue_end is_stmt 1   ; src/hp.c:16:5
	cmp	w1, #1
	b.lt	LBB1_6
Ltmp3:
; %bb.1:
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:arr <- $x0
	;DEBUG_VALUE: i <- 0
	.loc	0 17 13                         ; src/hp.c:17:13
	ldr	x8, [x0]
Ltmp4:
	.loc	0 17 13 is_stmt 0               ; src/hp.c:17:13
	cmp	x8, x2
	b.eq	LBB1_7
Ltmp5:
; %bb.2:
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:arr <- $x0
	.loc	0 0 13                          ; src/hp.c:0:13
	mov	w8, w1
	mov	w10, #1                         ; =0x1
Ltmp6:
LBB1_3:                                 ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:arr <- $x0
	mov	x9, x10
Ltmp7:
	;DEBUG_VALUE: i <- $x9
	.loc	0 16 5 is_stmt 1                ; src/hp.c:16:5
	cmp	x8, x10
	b.eq	LBB1_5
Ltmp8:
; %bb.4:                                ;   in Loop: Header=BB1_3 Depth=1
	;DEBUG_VALUE: i <- $x9
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:arr <- $x0
	;DEBUG_VALUE: i <- $x9
	.loc	0 17 13                         ; src/hp.c:17:13
	ldr	x11, [x0, x9, lsl #3]
Ltmp9:
	;DEBUG_VALUE: i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $x9
	.loc	0 17 13 is_stmt 0               ; src/hp.c:17:13
	add	x10, x9, #1
	cmp	x11, x2
	b.ne	LBB1_3
Ltmp10:
LBB1_5:
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:arr <- $x0
	.loc	0 0 13                          ; src/hp.c:0:13
	cmp	x9, x8
	cset	w0, lo
Ltmp11:
	;DEBUG_VALUE: in_array:arr <- [DW_OP_LLVM_entry_value 1] $x0
	.loc	0 22 1 is_stmt 1                ; src/hp.c:22:1
	ret
Ltmp12:
LBB1_6:
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:arr <- $x0
	.loc	0 0 1 is_stmt 0                 ; src/hp.c:0:1
	mov	w0, #0                          ; =0x0
Ltmp13:
	;DEBUG_VALUE: in_array:arr <- [DW_OP_LLVM_entry_value 1] $x0
	.loc	0 22 1                          ; src/hp.c:22:1
	ret
Ltmp14:
LBB1_7:
	;DEBUG_VALUE: in_array:val <- $x2
	;DEBUG_VALUE: in_array:len <- $w1
	;DEBUG_VALUE: in_array:arr <- $x0
	.loc	0 0 1                           ; src/hp.c:0:1
	mov	w0, #1                          ; =0x1
Ltmp15:
	;DEBUG_VALUE: in_array:arr <- [DW_OP_LLVM_entry_value 1] $x0
	.loc	0 22 1                          ; src/hp.c:22:1
	ret
Ltmp16:
Lfunc_end1:
	.cfi_endproc
                                        ; -- End function
	.globl	_scan                           ; -- Begin function scan
	.p2align	2
_scan:                                  ; @scan
Lfunc_begin2:
	.loc	0 24 0 is_stmt 1                ; src/hp.c:24:0
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: scan:hpd <- $x0
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	sub	sp, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x19, x0
Ltmp17:
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 26 23 prologue_end            ; src/hp.c:26:23
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	ldp	w8, w9, [x0, #28]
	.loc	0 26 25 is_stmt 0               ; src/hp.c:26:25
	mul	w12, w9, w8
Ltmp18:
	;DEBUG_VALUE: scan:__vla_expr0 <- undef
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	.loc	0 27 5 is_stmt 1                ; src/hp.c:27:5
	ubfiz	x9, x12, #3, #32
	add	x8, x9, #15
	and	x8, x8, #0xffffffff0
Lloh3:
	adrp	x16, ___chkstk_darwin@GOTPAGE
Lloh4:
	ldr	x16, [x16, ___chkstk_darwin@GOTPAGEOFF]
	blr	x16
Ltmp19:
	mov	x9, sp
	sub	x20, x9, x8
Ltmp20:
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	mov	sp, x20
Ltmp21:
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:hp_cnt <- 0
	.loc	0 30 5                          ; src/hp.c:30:5
	cmp	w12, #1
	b.lt	LBB2_8
Ltmp22:
; %bb.1:
	;DEBUG_VALUE: scan:hp_cnt <- 0
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	and	x8, x12, #0x7
	cmp	w12, #8
	b.hs	LBB2_17
Ltmp23:
; %bb.2:
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:hp_cnt <- 0
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 0 5 is_stmt 0                 ; src/hp.c:0:5
	mov	x9, #0                          ; =0x0
	mov	w21, #0                         ; =0x0
Ltmp24:
LBB2_3:
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 32 13 is_stmt 1               ; src/hp.c:32:13
	cbz	x8, LBB2_9
Ltmp25:
; %bb.4:
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	lsl	x9, x9, #3
	b	LBB2_6
Ltmp26:
LBB2_5:                                 ;   in Loop: Header=BB2_6 Depth=1
	;DEBUG_VALUE: hp <- $x10
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_LLVM_arg 0, DW_OP_consts 8, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_minus, DW_OP_consts 8, DW_OP_div, DW_OP_consts 1, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_plus, DW_OP_stack_value] undef
	add	x9, x9, #8
Ltmp27:
	.loc	0 30 5                          ; src/hp.c:30:5
	subs	x8, x8, #1
	b.eq	LBB2_9
Ltmp28:
LBB2_6:                                 ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_LLVM_arg 0, DW_OP_consts 8, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_minus, DW_OP_consts 8, DW_OP_div, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_stack_value] undef
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x10, [x19]
	add	x10, x10, x9
	ldar	x10, [x10]
Ltmp29:
	;DEBUG_VALUE: hp <- $x10
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x10, LBB2_5
Ltmp30:
; %bb.7:                                ;   in Loop: Header=BB2_6 Depth=1
	;DEBUG_VALUE: hp <- $x10
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x10
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x10, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp31:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	.loc	0 0 19 is_stmt 0                ; src/hp.c:0:19
	b	LBB2_5
Ltmp32:
LBB2_8:
	;DEBUG_VALUE: scan:hp_cnt <- 0
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	mov	w21, #0                         ; =0x0
Ltmp33:
LBB2_9:
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:kept <- 0
	.loc	0 42 27 is_stmt 1               ; src/hp.c:42:27
	ldr	w24, [x19, #20]
Ltmp34:
	.loc	0 42 5 is_stmt 0                ; src/hp.c:42:5
	cmp	w24, #1
	b.lt	LBB2_14
Ltmp35:
; %bb.10:
	;DEBUG_VALUE: scan:kept <- 0
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 0 5                           ; src/hp.c:0:5
	mov	x25, #0                         ; =0x0
	mov	w23, #0                         ; =0x0
	b	LBB2_12
Ltmp36:
LBB2_11:                                ;   in Loop: Header=BB2_12 Depth=1
	;DEBUG_VALUE: scan:kept <- $w23
	;DEBUG_VALUE: i <- $x25
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 48 13 is_stmt 1               ; src/hp.c:48:13
	ldp	x8, x1, [x19, #40]
	mov	x0, x22
	blr	x8
Ltmp37:
	.loc	0 42 27                         ; src/hp.c:42:27
	ldr	w24, [x19, #20]
	;DEBUG_VALUE: scan:kept <- $w23
	.loc	0 42 31 is_stmt 0               ; src/hp.c:42:31
	add	x25, x25, #1
Ltmp38:
	;DEBUG_VALUE: i <- $x25
	.loc	0 42 5                          ; src/hp.c:42:5
	cmp	x25, w24, sxtw
	b.ge	LBB2_15
Ltmp39:
LBB2_12:                                ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: i <- $x25
	;DEBUG_VALUE: scan:kept <- $w23
	.loc	0 43 42 is_stmt 1               ; src/hp.c:43:42
	ldr	x26, [x19, #8]
	.loc	0 43 37 is_stmt 0               ; src/hp.c:43:37
	ldr	x22, [x26, x25, lsl #3]
	.loc	0 43 13                         ; src/hp.c:43:13
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_in_array
Ltmp40:
	.loc	0 43 13                         ; src/hp.c:43:13
	cbz	w0, LBB2_11
Ltmp41:
; %bb.13:                               ;   in Loop: Header=BB2_12 Depth=1
	;DEBUG_VALUE: scan:kept <- $w23
	;DEBUG_VALUE: i <- $x25
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 44 30 is_stmt 1               ; src/hp.c:44:30
	str	x22, [x26, w23, sxtw #3]
	.loc	0 45 17                         ; src/hp.c:45:17
	add	w23, w23, #1
Ltmp42:
	;DEBUG_VALUE: scan:kept <- $w23
	;DEBUG_VALUE: scan:kept <- $w23
	.loc	0 42 31                         ; src/hp.c:42:31
	add	x25, x25, #1
Ltmp43:
	;DEBUG_VALUE: i <- $x25
	.loc	0 42 5 is_stmt 0                ; src/hp.c:42:5
	cmp	x25, w24, sxtw
	b.lt	LBB2_12
	b	LBB2_15
Ltmp44:
LBB2_14:
	;DEBUG_VALUE: scan:kept <- 0
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 0 5                           ; src/hp.c:0:5
	mov	w23, #0                         ; =0x0
Ltmp45:
LBB2_15:
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 51 12 is_stmt 1               ; src/hp.c:51:12
	str	w23, [x19, #20]
	ldur	x8, [x29, #-72]
Lloh5:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh6:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh7:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_35
Ltmp46:
; %bb.16:
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 71 1 epilogue_begin           ; src/hp.c:71:1
	sub	sp, x29, #64
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
Ltmp47:
	;DEBUG_VALUE: scan:hpd <- [DW_OP_LLVM_entry_value 1] $x0
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
Ltmp48:
LBB2_17:
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:hp_cnt <- 0
	;DEBUG_VALUE: i <- 0
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	.loc	0 0 1 is_stmt 0                 ; src/hp.c:0:1
	mov	x9, #0                          ; =0x0
	mov	w21, #0                         ; =0x0
Ltmp49:
	.loc	0 30 5 is_stmt 1                ; src/hp.c:30:5
	and	x10, x12, #0x7ffffff8
	b	LBB2_19
Ltmp50:
LBB2_18:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 7, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	.loc	0 30 34 is_stmt 0               ; src/hp.c:30:34
	add	x9, x9, #8
Ltmp51:
	;DEBUG_VALUE: i <- $x9
	.loc	0 30 5                          ; src/hp.c:30:5
	cmp	x10, x9
	b.eq	LBB2_3
Ltmp52:
LBB2_19:                                ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- $x9
	.loc	0 31 20 is_stmt 1               ; src/hp.c:31:20
	ldr	x11, [x19]
	add	x11, x11, x9, lsl #3
	ldar	x11, [x11]
Ltmp53:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_21
Ltmp54:
; %bb.20:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: i <- $x9
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp55:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
LBB2_21:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: i <- $x9
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $x9
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x11, [x19]
Ltmp56:
	add	x11, x11, x9, lsl #3
	add	x11, x11, #8
	ldar	x11, [x11]
Ltmp57:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_23
Ltmp58:
; %bb.22:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp59:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
LBB2_23:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $x9
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x11, [x19]
Ltmp60:
	add	x11, x11, x9, lsl #3
	add	x11, x11, #16
	ldar	x11, [x11]
Ltmp61:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_25
Ltmp62:
; %bb.24:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp63:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
LBB2_25:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $x9
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x11, [x19]
Ltmp64:
	add	x11, x11, x9, lsl #3
	add	x11, x11, #24
	ldar	x11, [x11]
Ltmp65:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_27
Ltmp66:
; %bb.26:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp67:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
LBB2_27:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_constu 4, DW_OP_or, DW_OP_stack_value] $x9
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x11, [x19]
Ltmp68:
	add	x11, x11, x9, lsl #3
	add	x11, x11, #32
	ldar	x11, [x11]
Ltmp69:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_29
Ltmp70:
; %bb.28:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 4, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp71:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
LBB2_29:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 4, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_constu 5, DW_OP_or, DW_OP_stack_value] $x9
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x11, [x19]
Ltmp72:
	add	x11, x11, x9, lsl #3
	add	x11, x11, #40
	ldar	x11, [x11]
Ltmp73:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_31
Ltmp74:
; %bb.30:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 5, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp75:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
LBB2_31:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 5, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_constu 6, DW_OP_or, DW_OP_stack_value] $x9
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x11, [x19]
Ltmp76:
	add	x11, x11, x9, lsl #3
	add	x11, x11, #48
	ldar	x11, [x11]
Ltmp77:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_33
Ltmp78:
; %bb.32:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 6, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp79:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
LBB2_33:                                ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 6, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: i <- [DW_OP_constu 7, DW_OP_or, DW_OP_stack_value] $x9
	.loc	0 31 20                         ; src/hp.c:31:20
	ldr	x11, [x19]
Ltmp80:
	add	x11, x11, x9, lsl #3
	add	x11, x11, #56
	ldar	x11, [x11]
Ltmp81:
	;DEBUG_VALUE: hp <- $x11
	.loc	0 32 13                         ; src/hp.c:32:13
	cbz	x11, LBB2_18
Ltmp82:
; %bb.34:                               ;   in Loop: Header=BB2_19 Depth=1
	;DEBUG_VALUE: i <- [DW_OP_constu 7, DW_OP_or, DW_OP_stack_value] $x9
	;DEBUG_VALUE: hp <- $x11
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	;DEBUG_VALUE: scan:__vla_expr0 <- $x12
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:MAX_HP <- $w12
	;DEBUG_VALUE: scan:hpd <- $x19
	;DEBUG_VALUE: hp <- $x11
	.loc	0 33 27                         ; src/hp.c:33:27
	str	x11, [x20, w21, sxtw #3]
	.loc	0 34 19                         ; src/hp.c:34:19
	add	w21, w21, #1
Ltmp83:
	;DEBUG_VALUE: scan:hp_cnt <- $w21
	.loc	0 0 19 is_stmt 0                ; src/hp.c:0:19
	b	LBB2_18
Ltmp84:
LBB2_35:
	;DEBUG_VALUE: scan:plist <- [$x20+0]
	;DEBUG_VALUE: scan:hpd <- $x19
	bl	___stack_chk_fail
Ltmp85:
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdrGotLdr	Lloh5, Lloh6, Lloh7
	.loh AdrpLdrGot	Lloh3, Lloh4
Lfunc_end2:
	.cfi_endproc
                                        ; -- End function
	.globl	_retireNode                     ; -- Begin function retireNode
	.p2align	2
_retireNode:                            ; @retireNode
Lfunc_begin3:
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: retireNode:p <- $x0
	;DEBUG_VALUE: retireNode:hpd <- $x1
	.loc	0 76 10 prologue_end is_stmt 1  ; src/hp.c:76:10
	ldr	x8, [x1, #8]
	.loc	0 76 21 is_stmt 0               ; src/hp.c:76:21
	ldp	w9, w10, [x1, #20]
                                        ; kill: def $w9 killed $w9 def $x9
	sxtw	x9, w9
	.loc	0 76 24                         ; src/hp.c:76:24
	str	x0, [x8, x9, lsl #3]
	.loc	0 77 12 is_stmt 1               ; src/hp.c:77:12
	add	w8, w9, #1
	str	w8, [x1, #20]
	.loc	0 78 9                          ; src/hp.c:78:9
	cmp	w8, w10
	b.ge	LBB3_2
Ltmp86:
; %bb.1:
	;DEBUG_VALUE: retireNode:hpd <- $x1
	;DEBUG_VALUE: retireNode:p <- $x0
	.loc	0 81 1                          ; src/hp.c:81:1
	ret
Ltmp87:
LBB3_2:
	;DEBUG_VALUE: retireNode:hpd <- $x1
	;DEBUG_VALUE: retireNode:p <- $x0
	.loc	0 79 9                          ; src/hp.c:79:9
	mov	x0, x1
Ltmp88:
	;DEBUG_VALUE: retireNode:p <- [DW_OP_LLVM_entry_value 1] $x0
	b	_scan
Ltmp89:
Lfunc_end3:
	.cfi_endproc
                                        ; -- End function
	.file	4 "include" "hp.h" md5 0x710fd256a440b38fe83cbaa592cf3caf
	.section	__DWARF,__debug_loclists,regular,debug
Lsection_debug_loc0:
.set Lset0, Ldebug_list_header_end0-Ldebug_list_header_start0 ; Length
	.long	Lset0
Ldebug_list_header_start0:
	.short	5                               ; Version
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
	.long	14                              ; Offset entry count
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
Ldebug_loc0:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin0-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp0-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp0-Lfunc_begin0             ;   starting offset
	.uleb128 Lfunc_end0-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc1:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin0-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp1-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	81                              ; DW_OP_reg1
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp1-Lfunc_begin0             ;   starting offset
	.uleb128 Lfunc_end0-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	81                              ; DW_OP_reg1
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc2:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin1-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp11-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp11-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp12-Lfunc_begin0            ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp12-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp13-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp13-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp14-Lfunc_begin0            ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp14-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp15-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp15-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end1-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc3:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin1-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp6-Lfunc_begin0             ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp7-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp9-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	89                              ; DW_OP_reg9
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp9-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp10-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	1                               ; 1
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc4:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin2-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp17-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp17-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp47-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	99                              ; DW_OP_reg19
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp47-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp48-Lfunc_begin0            ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp48-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end2-Lfunc_begin0        ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	99                              ; DW_OP_reg19
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc5:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp22-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp32-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp48-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp84-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc6:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp18-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp36-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp44-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp45-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp48-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp84-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc7:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp20-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp47-Lfunc_begin0            ;   ending offset
	.byte	2                               ; Loc expr size
	.byte	132                             ; DW_OP_breg20
	.byte	0                               ; 0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp48-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end2-Lfunc_begin0        ;   ending offset
	.byte	2                               ; Loc expr size
	.byte	132                             ; DW_OP_breg20
	.byte	0                               ; 0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc8:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp21-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp24-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp48-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp50-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp50-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp51-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	55                              ; DW_OP_lit7
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp51-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp55-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	89                              ; DW_OP_reg9
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp55-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp59-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	49                              ; DW_OP_lit1
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp59-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp63-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	50                              ; DW_OP_lit2
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp63-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp67-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	51                              ; DW_OP_lit3
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp67-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp71-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	52                              ; DW_OP_lit4
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp71-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp75-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	53                              ; DW_OP_lit5
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp75-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp79-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	54                              ; DW_OP_lit6
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp79-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp84-Lfunc_begin0            ;   ending offset
	.byte	5                               ; Loc expr size
	.byte	121                             ; DW_OP_breg9
	.byte	0                               ; 0
	.byte	55                              ; DW_OP_lit7
	.byte	33                              ; DW_OP_or
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc9:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp21-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp24-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp26-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp32-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	101                             ; DW_OP_reg21
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp32-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp33-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp48-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp50-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp50-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp84-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	101                             ; DW_OP_reg21
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc10:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp26-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp28-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	90                              ; DW_OP_reg10
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp29-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp32-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	90                              ; DW_OP_reg10
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp53-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp56-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp57-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp60-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp61-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp64-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp65-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp68-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp69-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp72-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp73-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp76-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp77-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp80-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp81-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp84-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc11:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp33-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp36-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp36-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp44-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	105                             ; DW_OP_reg25
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc12:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp33-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp36-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp36-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp44-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	103                             ; DW_OP_reg23
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp44-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp45-Lfunc_begin0            ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc13:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin3-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp88-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp88-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end3-Lfunc_begin0        ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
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
	.byte	116                             ; DW_AT_rnglists_base
	.byte	23                              ; DW_FORM_sec_offset
	.ascii	"\214\001"                      ; DW_AT_loclists_base
	.byte	23                              ; DW_FORM_sec_offset
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	2                               ; Abbreviation Code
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
	.byte	3                               ; Abbreviation Code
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
	.byte	4                               ; Abbreviation Code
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
	.byte	5                               ; Abbreviation Code
	.byte	72                              ; DW_TAG_call_site
	.byte	1                               ; DW_CHILDREN_yes
	.byte	127                             ; DW_AT_call_origin
	.byte	19                              ; DW_FORM_ref4
	.ascii	"\202\001"                      ; DW_AT_call_tail_call
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\201\001"                      ; DW_AT_call_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
	.byte	73                              ; DW_TAG_call_site_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	126                             ; DW_AT_call_value
	.byte	24                              ; DW_FORM_exprloc
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	7                               ; Abbreviation Code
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
	.byte	8                               ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	9                               ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	10                              ; Abbreviation Code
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
	.byte	11                              ; Abbreviation Code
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
	.byte	12                              ; Abbreviation Code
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
	.byte	13                              ; Abbreviation Code
	.byte	11                              ; DW_TAG_lexical_block
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	14                              ; Abbreviation Code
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
	.byte	15                              ; Abbreviation Code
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
	.byte	16                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	34                              ; DW_FORM_loclistx
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	52                              ; DW_AT_artificial
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	17                              ; Abbreviation Code
	.byte	11                              ; DW_TAG_lexical_block
	.byte	1                               ; DW_CHILDREN_yes
	.byte	85                              ; DW_AT_ranges
	.byte	35                              ; DW_FORM_rnglistx
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	18                              ; Abbreviation Code
	.byte	72                              ; DW_TAG_call_site
	.byte	1                               ; DW_CHILDREN_yes
	.ascii	"\203\001"                      ; DW_AT_call_target
	.byte	24                              ; DW_FORM_exprloc
	.byte	125                             ; DW_AT_call_return_pc
	.byte	27                              ; DW_FORM_addrx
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
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	21                              ; Abbreviation Code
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
	.byte	22                              ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	23                              ; Abbreviation Code
	.byte	71                              ; DW_TAG_atomic_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	24                              ; Abbreviation Code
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
	.byte	25                              ; Abbreviation Code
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
	.byte	26                              ; Abbreviation Code
	.byte	21                              ; DW_TAG_subroutine_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	27                              ; Abbreviation Code
	.byte	1                               ; DW_TAG_array_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	28                              ; Abbreviation Code
	.byte	33                              ; DW_TAG_subrange_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	55                              ; DW_AT_count
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	29                              ; Abbreviation Code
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
	.byte	0                               ; EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
.set Lset15, Ldebug_info_end0-Ldebug_info_start0 ; Length of Unit
	.long	Lset15
Ldebug_info_start0:
	.short	5                               ; DWARF version number
	.byte	1                               ; DWARF Unit Type
	.byte	8                               ; Address Size (in bytes)
.set Lset16, Lsection_abbrev-Lsection_abbrev ; Offset Into Abbrev. Section
	.long	Lset16
	.byte	1                               ; Abbrev [1] 0xc:0x211 DW_TAG_compile_unit
	.byte	0                               ; DW_AT_producer
	.short	29                              ; DW_AT_language
	.byte	1                               ; DW_AT_name
	.byte	2                               ; DW_AT_LLVM_sysroot
	.byte	3                               ; DW_AT_APPLE_sdk
.set Lset17, Lstr_offsets_base0-Lsection_str_off ; DW_AT_str_offsets_base
	.long	Lset17
.set Lset18, Lline_table_start0-Lsection_line ; DW_AT_stmt_list
	.long	Lset18
	.byte	4                               ; DW_AT_comp_dir
                                        ; DW_AT_APPLE_optimized
	.byte	0                               ; DW_AT_low_pc
.set Lset19, Lfunc_end3-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset19
.set Lset20, Laddr_table_base0-Lsection_info0 ; DW_AT_addr_base
	.long	Lset20
.set Lset21, Lrnglists_table_base0-Ldebug_range0 ; DW_AT_rnglists_base
	.long	Lset21
.set Lset22, Lloclists_table_base0-Lsection_debug_loc0 ; DW_AT_loclists_base
	.long	Lset22
	.byte	2                               ; Abbrev [2] 0x2d:0x36 DW_TAG_subprogram
	.byte	0                               ; DW_AT_low_pc
.set Lset23, Lfunc_end0-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset23
                                        ; DW_AT_APPLE_omit_frame_ptr
	.byte	1                               ; DW_AT_frame_base
	.byte	111
                                        ; DW_AT_call_all_calls
	.byte	9                               ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	377                             ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	3                               ; Abbrev [3] 0x3c:0x9 DW_TAG_formal_parameter
	.byte	0                               ; DW_AT_location
	.byte	14                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	3                               ; Abbrev [3] 0x45:0x9 DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	15                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	4                               ; Abbrev [4] 0x4e:0x8 DW_TAG_variable
	.byte	16                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	11                              ; DW_AT_decl_line
	.long	377                             ; DW_AT_type
	.byte	5                               ; Abbrev [5] 0x56:0xc DW_TAG_call_site
	.long	99                              ; DW_AT_call_origin
                                        ; DW_AT_call_tail_call
	.byte	1                               ; DW_AT_call_pc
	.byte	6                               ; Abbrev [6] 0x5c:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	1                               ; DW_AT_call_value
	.byte	56
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	7                               ; Abbrev [7] 0x63:0x13 DW_TAG_subprogram
	.byte	5                               ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	55                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	118                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	8                               ; Abbrev [8] 0x6b:0x5 DW_TAG_formal_parameter
	.long	119                             ; DW_AT_type
	.byte	8                               ; Abbrev [8] 0x70:0x5 DW_TAG_formal_parameter
	.long	119                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	9                               ; Abbrev [9] 0x76:0x1 DW_TAG_pointer_type
	.byte	10                              ; Abbrev [10] 0x77:0x8 DW_TAG_typedef
	.long	127                             ; DW_AT_type
	.byte	8                               ; DW_AT_name
	.byte	3                               ; DW_AT_decl_file
	.byte	50                              ; DW_AT_decl_line
	.byte	10                              ; Abbrev [10] 0x7f:0x8 DW_TAG_typedef
	.long	135                             ; DW_AT_type
	.byte	7                               ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	87                              ; DW_AT_decl_line
	.byte	11                              ; Abbrev [11] 0x87:0x4 DW_TAG_base_type
	.byte	6                               ; DW_AT_name
	.byte	7                               ; DW_AT_encoding
	.byte	8                               ; DW_AT_byte_size
	.byte	2                               ; Abbrev [2] 0x8b:0x3d DW_TAG_subprogram
	.byte	2                               ; DW_AT_low_pc
.set Lset24, Lfunc_end1-Lfunc_begin1    ; DW_AT_high_pc
	.long	Lset24
                                        ; DW_AT_APPLE_omit_frame_ptr
	.byte	1                               ; DW_AT_frame_base
	.byte	111
                                        ; DW_AT_call_all_calls
	.byte	10                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	15                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	387                             ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	3                               ; Abbrev [3] 0x9a:0x9 DW_TAG_formal_parameter
	.byte	2                               ; DW_AT_location
	.byte	17                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	15                              ; DW_AT_decl_line
	.long	391                             ; DW_AT_type
	.byte	12                              ; Abbrev [12] 0xa3:0xa DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	18                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	15                              ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	12                              ; Abbrev [12] 0xad:0xa DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	82
	.byte	19                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	15                              ; DW_AT_decl_line
	.long	118                             ; DW_AT_type
	.byte	13                              ; Abbrev [13] 0xb7:0x10 DW_TAG_lexical_block
	.byte	2                               ; DW_AT_low_pc
.set Lset25, Ltmp10-Lfunc_begin1        ; DW_AT_high_pc
	.long	Lset25
	.byte	14                              ; Abbrev [14] 0xbd:0x9 DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	20                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	16                              ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	15                              ; Abbrev [15] 0xc8:0x8c DW_TAG_subprogram
	.byte	3                               ; DW_AT_low_pc
.set Lset26, Lfunc_end2-Lfunc_begin2    ; DW_AT_high_pc
	.long	Lset26
	.byte	1                               ; DW_AT_frame_base
	.byte	109
                                        ; DW_AT_call_all_calls
	.byte	12                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	24                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	3                               ; Abbrev [3] 0xd3:0x9 DW_TAG_formal_parameter
	.byte	4                               ; DW_AT_location
	.byte	21                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	24                              ; DW_AT_decl_line
	.long	396                             ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0xdc:0x7 DW_TAG_variable
	.byte	5                               ; DW_AT_location
	.byte	32                              ; DW_AT_name
	.long	135                             ; DW_AT_type
                                        ; DW_AT_artificial
	.byte	14                              ; Abbrev [14] 0xe3:0x9 DW_TAG_variable
	.byte	6                               ; DW_AT_location
	.byte	33                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	26                              ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0xec:0x9 DW_TAG_variable
	.byte	7                               ; DW_AT_location
	.byte	34                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	27                              ; DW_AT_decl_line
	.long	521                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0xf5:0x9 DW_TAG_variable
	.byte	9                               ; DW_AT_location
	.byte	36                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	28                              ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0xfe:0x9 DW_TAG_variable
	.byte	12                              ; DW_AT_location
	.byte	38                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	41                              ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x107:0x18 DW_TAG_lexical_block
	.byte	0                               ; DW_AT_ranges
	.byte	14                              ; Abbrev [14] 0x109:0x9 DW_TAG_variable
	.byte	8                               ; DW_AT_location
	.byte	20                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	30                              ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x112:0xc DW_TAG_lexical_block
	.byte	1                               ; DW_AT_ranges
	.byte	14                              ; Abbrev [14] 0x114:0x9 DW_TAG_variable
	.byte	10                              ; DW_AT_location
	.byte	37                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	31                              ; DW_AT_decl_line
	.long	118                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	13                              ; Abbrev [13] 0x11f:0x10 DW_TAG_lexical_block
	.byte	4                               ; DW_AT_low_pc
.set Lset27, Ltmp44-Ltmp33              ; DW_AT_high_pc
	.long	Lset27
	.byte	14                              ; Abbrev [14] 0x125:0x9 DW_TAG_variable
	.byte	11                              ; DW_AT_location
	.byte	20                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	42                              ; DW_AT_decl_line
	.long	387                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	18                              ; Abbrev [18] 0x12f:0xb DW_TAG_call_site
	.byte	1                               ; DW_AT_call_target
	.byte	88
	.byte	5                               ; DW_AT_call_return_pc
	.byte	6                               ; Abbrev [6] 0x133:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	134
	.byte	0
	.byte	0                               ; End Of Children Mark
	.byte	19                              ; Abbrev [19] 0x13a:0x19 DW_TAG_call_site
	.long	139                             ; DW_AT_call_origin
	.byte	6                               ; DW_AT_call_return_pc
	.byte	6                               ; Abbrev [6] 0x140:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	82
	.byte	2                               ; DW_AT_call_value
	.byte	134
	.byte	0
	.byte	6                               ; Abbrev [6] 0x146:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	2                               ; DW_AT_call_value
	.byte	133
	.byte	0
	.byte	6                               ; Abbrev [6] 0x14c:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	132
	.byte	0
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	20                              ; Abbrev [20] 0x154:0x25 DW_TAG_subprogram
	.byte	7                               ; DW_AT_low_pc
.set Lset28, Lfunc_end3-Lfunc_begin3    ; DW_AT_high_pc
	.long	Lset28
                                        ; DW_AT_APPLE_omit_frame_ptr
	.byte	1                               ; DW_AT_frame_base
	.byte	111
                                        ; DW_AT_call_all_calls
	.byte	13                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	73                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	3                               ; Abbrev [3] 0x15f:0x9 DW_TAG_formal_parameter
	.byte	13                              ; DW_AT_location
	.byte	39                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	73                              ; DW_AT_decl_line
	.long	118                             ; DW_AT_type
	.byte	12                              ; Abbrev [12] 0x168:0xa DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	21                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	73                              ; DW_AT_decl_line
	.long	396                             ; DW_AT_type
	.byte	21                              ; Abbrev [21] 0x172:0x6 DW_TAG_call_site
	.long	200                             ; DW_AT_call_origin
                                        ; DW_AT_call_tail_call
	.byte	8                               ; DW_AT_call_pc
	.byte	0                               ; End Of Children Mark
	.byte	22                              ; Abbrev [22] 0x179:0x5 DW_TAG_pointer_type
	.long	382                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x17e:0x5 DW_TAG_atomic_type
	.long	118                             ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0x183:0x4 DW_TAG_base_type
	.byte	11                              ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	4                               ; DW_AT_byte_size
	.byte	22                              ; Abbrev [22] 0x187:0x5 DW_TAG_pointer_type
	.long	118                             ; DW_AT_type
	.byte	22                              ; Abbrev [22] 0x18c:0x5 DW_TAG_pointer_type
	.long	401                             ; DW_AT_type
	.byte	10                              ; Abbrev [10] 0x191:0x8 DW_TAG_typedef
	.long	409                             ; DW_AT_type
	.byte	31                              ; DW_AT_name
	.byte	4                               ; DW_AT_decl_file
	.byte	18                              ; DW_AT_decl_line
	.byte	24                              ; Abbrev [24] 0x199:0x57 DW_TAG_structure_type
	.byte	31                              ; DW_AT_name
	.byte	56                              ; DW_AT_byte_size
	.byte	4                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.byte	25                              ; Abbrev [25] 0x19e:0x9 DW_TAG_member
	.byte	22                              ; DW_AT_name
	.long	377                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	9                               ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1a7:0x9 DW_TAG_member
	.byte	23                              ; DW_AT_name
	.long	391                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	10                              ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1b0:0x9 DW_TAG_member
	.byte	24                              ; DW_AT_name
	.long	387                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	11                              ; DW_AT_decl_line
	.byte	16                              ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1b9:0x9 DW_TAG_member
	.byte	25                              ; DW_AT_name
	.long	387                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	12                              ; DW_AT_decl_line
	.byte	20                              ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1c2:0x9 DW_TAG_member
	.byte	26                              ; DW_AT_name
	.long	387                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	13                              ; DW_AT_decl_line
	.byte	24                              ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1cb:0x9 DW_TAG_member
	.byte	15                              ; DW_AT_name
	.long	387                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	14                              ; DW_AT_decl_line
	.byte	28                              ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1d4:0x9 DW_TAG_member
	.byte	27                              ; DW_AT_name
	.long	387                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	15                              ; DW_AT_decl_line
	.byte	32                              ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1dd:0x9 DW_TAG_member
	.byte	28                              ; DW_AT_name
	.long	496                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	16                              ; DW_AT_decl_line
	.byte	40                              ; DW_AT_data_member_location
	.byte	25                              ; Abbrev [25] 0x1e6:0x9 DW_TAG_member
	.byte	30                              ; DW_AT_name
	.long	118                             ; DW_AT_type
	.byte	4                               ; DW_AT_decl_file
	.byte	17                              ; DW_AT_decl_line
	.byte	48                              ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x1f0:0x8 DW_TAG_typedef
	.long	504                             ; DW_AT_type
	.byte	29                              ; DW_AT_name
	.byte	4                               ; DW_AT_decl_file
	.byte	6                               ; DW_AT_decl_line
	.byte	22                              ; Abbrev [22] 0x1f8:0x5 DW_TAG_pointer_type
	.long	509                             ; DW_AT_type
	.byte	26                              ; Abbrev [26] 0x1fd:0xc DW_TAG_subroutine_type
                                        ; DW_AT_prototyped
	.byte	8                               ; Abbrev [8] 0x1fe:0x5 DW_TAG_formal_parameter
	.long	118                             ; DW_AT_type
	.byte	8                               ; Abbrev [8] 0x203:0x5 DW_TAG_formal_parameter
	.long	118                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	27                              ; Abbrev [27] 0x209:0xf DW_TAG_array_type
	.long	118                             ; DW_AT_type
	.byte	28                              ; Abbrev [28] 0x20e:0x9 DW_TAG_subrange_type
	.long	536                             ; DW_AT_type
	.long	220                             ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	29                              ; Abbrev [29] 0x218:0x4 DW_TAG_base_type
	.byte	35                              ; DW_AT_name
	.byte	8                               ; DW_AT_byte_size
	.byte	7                               ; DW_AT_encoding
	.byte	0                               ; End Of Children Mark
Ldebug_info_end0:
	.section	__DWARF,__debug_rnglists,regular,debug
Ldebug_range0:
.set Lset29, Ldebug_list_header_end1-Ldebug_list_header_start1 ; Length
	.long	Lset29
Ldebug_list_header_start1:
	.short	5                               ; Version
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
	.long	2                               ; Offset entry count
Lrnglists_table_base0:
.set Lset30, Ldebug_ranges0-Lrnglists_table_base0
	.long	Lset30
.set Lset31, Ldebug_ranges1-Lrnglists_table_base0
	.long	Lset31
Ldebug_ranges0:
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 Ltmp21-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp32-Lfunc_begin0            ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 Ltmp49-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp84-Lfunc_begin0            ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
Ldebug_ranges1:
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 Ltmp24-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp27-Lfunc_begin0            ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 Ltmp28-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp32-Lfunc_begin0            ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 Ltmp52-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp84-Lfunc_begin0            ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
Ldebug_list_header_end1:
	.section	__DWARF,__debug_str_offs,regular,debug
Lsection_str_off:
	.long	164                             ; Length of String Offsets Set
	.short	5
	.short	0
Lstr_offsets_base0:
	.section	__DWARF,__debug_str,regular,debug
Linfo_string:
	.asciz	"Apple clang version 17.0.0 (clang-1700.6.4.2)" ; string offset=0
	.asciz	"src/hp.c"                      ; string offset=46
	.asciz	"/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" ; string offset=55
	.asciz	"MacOSX.sdk"                    ; string offset=107
	.asciz	"/Users/gabrielpaulsrud/lth/hazard_pointers" ; string offset=118
	.asciz	"init_hp"                       ; string offset=161
	.asciz	"calloc"                        ; string offset=169
	.asciz	"size_t"                        ; string offset=176
	.asciz	"__darwin_size_t"               ; string offset=183
	.asciz	"unsigned long"                 ; string offset=199
	.asciz	"in_array"                      ; string offset=213
	.asciz	"scan"                          ; string offset=222
	.asciz	"retireNode"                    ; string offset=227
	.asciz	"int"                           ; string offset=238
	.asciz	"N"                             ; string offset=242
	.asciz	"K"                             ; string offset=244
	.asciz	"records"                       ; string offset=246
	.asciz	"arr"                           ; string offset=254
	.asciz	"len"                           ; string offset=258
	.asciz	"val"                           ; string offset=262
	.asciz	"i"                             ; string offset=266
	.asciz	"hpd"                           ; string offset=268
	.asciz	"hp_thread_data_t"              ; string offset=272
	.asciz	"hps"                           ; string offset=289
	.asciz	"rlist"                         ; string offset=293
	.asciz	"idx"                           ; string offset=299
	.asciz	"r"                             ; string offset=303
	.asciz	"max_r"                         ; string offset=305
	.asciz	"n_threads"                     ; string offset=311
	.asciz	"reclaim"                       ; string offset=321
	.asciz	"hp_reclaim_fn"                 ; string offset=329
	.asciz	"reclaim_ctx"                   ; string offset=343
	.asciz	"__vla_expr0"                   ; string offset=355
	.asciz	"MAX_HP"                        ; string offset=367
	.asciz	"plist"                         ; string offset=374
	.asciz	"__ARRAY_SIZE_TYPE__"           ; string offset=380
	.asciz	"hp_cnt"                        ; string offset=400
	.asciz	"hp"                            ; string offset=407
	.asciz	"kept"                          ; string offset=410
	.asciz	"p"                             ; string offset=415
	.section	__DWARF,__debug_str_offs,regular,debug
	.long	0
	.long	46
	.long	55
	.long	107
	.long	118
	.long	169
	.long	199
	.long	183
	.long	176
	.long	161
	.long	213
	.long	238
	.long	222
	.long	227
	.long	242
	.long	244
	.long	246
	.long	254
	.long	258
	.long	262
	.long	266
	.long	268
	.long	289
	.long	293
	.long	299
	.long	303
	.long	305
	.long	311
	.long	321
	.long	329
	.long	343
	.long	272
	.long	355
	.long	367
	.long	374
	.long	380
	.long	400
	.long	407
	.long	410
	.long	415
	.section	__DWARF,__debug_addr,regular,debug
Lsection_info0:
.set Lset32, Ldebug_addr_end0-Ldebug_addr_start0 ; Length of contribution
	.long	Lset32
Ldebug_addr_start0:
	.short	5                               ; DWARF version number
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
Laddr_table_base0:
	.quad	Lfunc_begin0
	.quad	Ltmp1
	.quad	Lfunc_begin1
	.quad	Lfunc_begin2
	.quad	Ltmp33
	.quad	Ltmp37
	.quad	Ltmp40
	.quad	Lfunc_begin3
	.quad	Ltmp88
Ldebug_addr_end0:
	.section	__DWARF,__debug_names,regular,debug
Ldebug_names_begin:
.set Lset33, Lnames_end0-Lnames_start0  ; Header: unit length
	.long	Lset33
Lnames_start0:
	.short	5                               ; Header: version
	.short	0                               ; Header: padding
	.long	1                               ; Header: compilation unit count
	.long	0                               ; Header: local type unit count
	.long	0                               ; Header: foreign type unit count
	.long	11                              ; Header: bucket count
	.long	11                              ; Header: name count
.set Lset34, Lnames_abbrev_end0-Lnames_abbrev_start0 ; Header: abbreviation table size
	.long	Lset34
	.long	8                               ; Header: augmentation string size
	.ascii	"LLVM0700"                      ; Header: augmentation string
.set Lset35, Lcu_begin0-Lsection_info   ; Compilation unit 0
	.long	Lset35
	.long	1                               ; Bucket 0
	.long	0                               ; Bucket 1
	.long	2                               ; Bucket 2
	.long	3                               ; Bucket 3
	.long	4                               ; Bucket 4
	.long	0                               ; Bucket 5
	.long	5                               ; Bucket 6
	.long	7                               ; Bucket 7
	.long	9                               ; Bucket 8
	.long	11                              ; Bucket 9
	.long	0                               ; Bucket 10
	.long	-487230880                      ; Hash in Bucket 0
	.long	-1633204080                     ; Hash in Bucket 2
	.long	-282664779                      ; Hash in Bucket 3
	.long	-103762318                      ; Hash in Bucket 4
	.long	193495088                       ; Hash in Bucket 6
	.long	217009403                       ; Hash in Bucket 6
	.long	2090717482                      ; Hash in Bucket 7
	.long	-1455394762                     ; Hash in Bucket 7
	.long	372855436                       ; Hash in Bucket 8
	.long	1525647098                      ; Hash in Bucket 8
	.long	466678419                       ; Hash in Bucket 9
	.long	272                             ; String in Bucket 0: hp_thread_data_t
	.long	161                             ; String in Bucket 2: init_hp
	.long	183                             ; String in Bucket 3: __darwin_size_t
	.long	199                             ; String in Bucket 4: unsigned long
	.long	238                             ; String in Bucket 6: int
	.long	380                             ; String in Bucket 6: __ARRAY_SIZE_TYPE__
	.long	222                             ; String in Bucket 7: scan
	.long	227                             ; String in Bucket 7: retireNode
	.long	329                             ; String in Bucket 8: hp_reclaim_fn
	.long	213                             ; String in Bucket 8: in_array
	.long	176                             ; String in Bucket 9: size_t
.set Lset36, Lnames8-Lnames_entries0    ; Offset in Bucket 0
	.long	Lset36
.set Lset37, Lnames0-Lnames_entries0    ; Offset in Bucket 2
	.long	Lset37
.set Lset38, Lnames2-Lnames_entries0    ; Offset in Bucket 3
	.long	Lset38
.set Lset39, Lnames3-Lnames_entries0    ; Offset in Bucket 4
	.long	Lset39
.set Lset40, Lnames7-Lnames_entries0    ; Offset in Bucket 6
	.long	Lset40
.set Lset41, Lnames10-Lnames_entries0   ; Offset in Bucket 6
	.long	Lset41
.set Lset42, Lnames5-Lnames_entries0    ; Offset in Bucket 7
	.long	Lset42
.set Lset43, Lnames6-Lnames_entries0    ; Offset in Bucket 7
	.long	Lset43
.set Lset44, Lnames9-Lnames_entries0    ; Offset in Bucket 8
	.long	Lset44
.set Lset45, Lnames4-Lnames_entries0    ; Offset in Bucket 8
	.long	Lset45
.set Lset46, Lnames1-Lnames_entries0    ; Offset in Bucket 9
	.long	Lset46
Lnames_abbrev_start0:
	.byte	1                               ; Abbrev code
	.byte	22                              ; DW_TAG_typedef
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	2                               ; Abbrev code
	.byte	19                              ; DW_TAG_structure_type
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	3                               ; Abbrev code
	.byte	46                              ; DW_TAG_subprogram
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	4                               ; Abbrev code
	.byte	36                              ; DW_TAG_base_type
	.byte	3                               ; DW_IDX_die_offset
	.byte	19                              ; DW_FORM_ref4
	.byte	4                               ; DW_IDX_parent
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev
	.byte	0                               ; End of abbrev list
Lnames_abbrev_end0:
Lnames_entries0:
Lnames8:
L10:
	.byte	1                               ; Abbreviation code
	.long	401                             ; DW_IDX_die_offset
L3:                                     ; DW_IDX_parent
	.byte	2                               ; Abbreviation code
	.long	409                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: hp_thread_data_t
Lnames0:
L7:
	.byte	3                               ; Abbreviation code
	.long	45                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: init_hp
Lnames2:
L4:
	.byte	1                               ; Abbreviation code
	.long	127                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __darwin_size_t
Lnames3:
L9:
	.byte	4                               ; Abbreviation code
	.long	135                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: unsigned long
Lnames7:
L1:
	.byte	4                               ; Abbreviation code
	.long	387                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: int
Lnames10:
L6:
	.byte	4                               ; Abbreviation code
	.long	536                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __ARRAY_SIZE_TYPE__
Lnames5:
L5:
	.byte	3                               ; Abbreviation code
	.long	200                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: scan
Lnames6:
L11:
	.byte	3                               ; Abbreviation code
	.long	340                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: retireNode
Lnames9:
L0:
	.byte	1                               ; Abbreviation code
	.long	496                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: hp_reclaim_fn
Lnames4:
L8:
	.byte	3                               ; Abbreviation code
	.long	139                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: in_array
Lnames1:
L2:
	.byte	1                               ; Abbreviation code
	.long	119                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: size_t
	.p2align	2, 0x0
Lnames_end0:
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
