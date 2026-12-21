	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 15, 0	sdk_version 26, 2
	.file	0 "/Users/gabrielpaulsrud/lth/hazard_pointers" "src/thread_data_tagged.c" md5 0xeeadcf5b23da1d775d5dd26276d27656
	.file	1 "include" "lock_free_stack.h" md5 0xadbd9676af633d11120ac1860212d17c
	.globl	_create_impl_specific_thread_data ; -- Begin function create_impl_specific_thread_data
	.p2align	2
_create_impl_specific_thread_data:      ; @create_impl_specific_thread_data
Lfunc_begin0:
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: create_impl_specific_thread_data:args <- [DW_OP_deref] $x0
	.loc	0 10 35 prologue_end            ; src/thread_data_tagged.c:10:35
	mov	w0, #1                          ; =0x1
Ltmp0:
	;DEBUG_VALUE: create_impl_specific_thread_data:args <- [DW_OP_LLVM_entry_value 1, DW_OP_deref] $x0
	mov	w1, #8                          ; =0x8
Ltmp1:
	b	_calloc
Ltmp2:
Lfunc_end0:
	.cfi_endproc
	.file	2 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/malloc" "_malloc.h" md5 0x1ff1e04bc418b1c4bb5edfe9e395b8c0
	.file	3 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/arm" "_types.h" md5 0xb270144f57ae258d0ce80b8f87be068c
	.file	4 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_types" "_size_t.h" md5 0xf7981334d28e0c246f35cd24042aa2a4
                                        ; -- End function
	.globl	_delete_impl_specific_thread_data ; -- Begin function delete_impl_specific_thread_data
	.p2align	2
_delete_impl_specific_thread_data:      ; @delete_impl_specific_thread_data
Lfunc_begin1:
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- $x0
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- $x0
	.loc	0 18 9 prologue_end             ; src/thread_data_tagged.c:18:9
	cbz	x0, LBB1_4
Ltmp3:
; %bb.1:
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- $x0
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Ltmp4:
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- $x19
	;DEBUG_VALUE: delete_impl_specific_thread_data:freelistp <- $x19
	.loc	0 21 19                         ; src/thread_data_tagged.c:21:19
	ldr	x0, [x0]
Ltmp5:
	;DEBUG_VALUE: delete_impl_specific_thread_data:cur <- $x0
	.loc	0 23 5                          ; src/thread_data_tagged.c:23:5
	cbz	x0, LBB1_3
Ltmp6:
LBB1_2:                                 ; =>This Inner Loop Header: Depth=1
	;DEBUG_VALUE: delete_impl_specific_thread_data:cur <- $x0
	;DEBUG_VALUE: delete_impl_specific_thread_data:freelistp <- $x19
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- $x19
	;DEBUG_VALUE: delete_impl_specific_thread_data:cur <- $x0
	.loc	0 24 29                         ; src/thread_data_tagged.c:24:29
	ldr	x20, [x0, #8]
Ltmp7:
	;DEBUG_VALUE: next <- $x20
	.loc	0 25 9                          ; src/thread_data_tagged.c:25:9
	bl	_free
Ltmp8:
	;DEBUG_VALUE: delete_impl_specific_thread_data:cur <- $x20
	.loc	0 0 9 is_stmt 0                 ; src/thread_data_tagged.c:0:9
	mov	x0, x20
Ltmp9:
	;DEBUG_VALUE: delete_impl_specific_thread_data:cur <- $x0
	;DEBUG_VALUE: next <- $x0
	.loc	0 23 5 is_stmt 1                ; src/thread_data_tagged.c:23:5
	cbnz	x20, LBB1_2
Ltmp10:
LBB1_3:
	;DEBUG_VALUE: delete_impl_specific_thread_data:cur <- $x0
	;DEBUG_VALUE: delete_impl_specific_thread_data:freelistp <- $x19
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- $x19
	.loc	0 29 5                          ; src/thread_data_tagged.c:29:5
	mov	x0, x19
Ltmp11:
	.loc	0 29 5 epilogue_begin is_stmt 0 ; src/thread_data_tagged.c:29:5
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
Ltmp12:
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- [DW_OP_LLVM_entry_value 1] $x0
	b	_free
Ltmp13:
LBB1_4:
	;DEBUG_VALUE: delete_impl_specific_thread_data:impl_data <- $x0
	.loc	0 30 1 is_stmt 1                ; src/thread_data_tagged.c:30:1
	ret
Ltmp14:
Lfunc_end1:
	.cfi_endproc
                                        ; -- End function
	.file	5 "include" "thread_data.h" md5 0x4c1e0d52f8669ab0f8bdb85f37060604
	.section	__DWARF,__debug_loclists,regular,debug
Lsection_debug_loc0:
.set Lset0, Ldebug_list_header_end0-Ldebug_list_header_start0 ; Length
	.long	Lset0
Ldebug_list_header_start0:
	.short	5                               ; Version
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
	.long	5                               ; Offset entry count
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
Ldebug_loc0:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin0-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp0-Lfunc_begin0             ;   ending offset
	.byte	2                               ; Loc expr size
	.byte	112                             ; DW_OP_breg0
	.byte	0                               ; 0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp0-Lfunc_begin0             ;   starting offset
	.uleb128 Lfunc_end0-Lfunc_begin0        ;   ending offset
	.byte	3                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc1:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Lfunc_begin1-Lfunc_begin0      ;   starting offset
	.uleb128 Ltmp4-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp4-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp12-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	99                              ; DW_OP_reg19
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp12-Lfunc_begin0            ;   starting offset
	.uleb128 Ltmp13-Lfunc_begin0            ;   ending offset
	.byte	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp13-Lfunc_begin0            ;   starting offset
	.uleb128 Lfunc_end1-Lfunc_begin0        ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc2:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp4-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp12-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	99                              ; DW_OP_reg19
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc3:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp5-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp8-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp8-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp9-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	100                             ; DW_OP_reg20
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp9-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp11-Lfunc_begin0            ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
	.byte	0                               ; DW_LLE_end_of_list
Ldebug_loc4:
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp7-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp9-Lfunc_begin0             ;   ending offset
	.byte	1                               ; Loc expr size
	.byte	100                             ; DW_OP_reg20
	.byte	4                               ; DW_LLE_offset_pair
	.uleb128 Ltmp9-Lfunc_begin0             ;   starting offset
	.uleb128 Ltmp10-Lfunc_begin0            ;   ending offset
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
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	3                               ; Abbreviation Code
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
	.byte	4                               ; Abbreviation Code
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
	.byte	5                               ; Abbreviation Code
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
	.byte	6                               ; Abbreviation Code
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
	.byte	7                               ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	8                               ; Abbreviation Code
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
	.byte	9                               ; Abbreviation Code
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
	.byte	10                              ; Abbreviation Code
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
	.byte	11                              ; Abbreviation Code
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
	.byte	12                              ; Abbreviation Code
	.byte	73                              ; DW_TAG_call_site_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	126                             ; DW_AT_call_value
	.byte	24                              ; DW_FORM_exprloc
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	13                              ; Abbreviation Code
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
	.byte	14                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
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
	.byte	72                              ; DW_TAG_call_site
	.byte	0                               ; DW_CHILDREN_no
	.byte	127                             ; DW_AT_call_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	125                             ; DW_AT_call_return_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	19                              ; Abbreviation Code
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
	.byte	20                              ; Abbreviation Code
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
	.byte	21                              ; Abbreviation Code
	.byte	71                              ; DW_TAG_atomic_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	0                               ; EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
.set Lset6, Ldebug_info_end0-Ldebug_info_start0 ; Length of Unit
	.long	Lset6
Ldebug_info_start0:
	.short	5                               ; DWARF version number
	.byte	1                               ; DWARF Unit Type
	.byte	8                               ; Address Size (in bytes)
.set Lset7, Lsection_abbrev-Lsection_abbrev ; Offset Into Abbrev. Section
	.long	Lset7
	.byte	1                               ; Abbrev [1] 0xc:0x13d DW_TAG_compile_unit
	.byte	0                               ; DW_AT_producer
	.short	29                              ; DW_AT_language
	.byte	1                               ; DW_AT_name
	.byte	2                               ; DW_AT_LLVM_sysroot
	.byte	3                               ; DW_AT_APPLE_sdk
.set Lset8, Lstr_offsets_base0-Lsection_str_off ; DW_AT_str_offsets_base
	.long	Lset8
.set Lset9, Lline_table_start0-Lsection_line ; DW_AT_stmt_list
	.long	Lset9
	.byte	4                               ; DW_AT_comp_dir
                                        ; DW_AT_APPLE_optimized
	.byte	0                               ; DW_AT_low_pc
.set Lset10, Lfunc_end1-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset10
.set Lset11, Laddr_table_base0-Lsection_info0 ; DW_AT_addr_base
	.long	Lset11
.set Lset12, Lloclists_table_base0-Lsection_debug_loc0 ; DW_AT_loclists_base
	.long	Lset12
	.byte	2                               ; Abbrev [2] 0x29:0x5 DW_TAG_pointer_type
	.long	46                              ; DW_AT_type
	.byte	2                               ; Abbrev [2] 0x2e:0x5 DW_TAG_pointer_type
	.long	51                              ; DW_AT_type
	.byte	3                               ; Abbrev [3] 0x33:0x8 DW_TAG_typedef
	.long	59                              ; DW_AT_type
	.byte	8                               ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	5                               ; DW_AT_decl_line
	.byte	4                               ; Abbrev [4] 0x3b:0x18 DW_TAG_structure_type
	.byte	8                               ; DW_AT_name
	.byte	16                              ; DW_AT_byte_size
	.byte	1                               ; DW_AT_decl_file
	.byte	2                               ; DW_AT_decl_line
	.byte	5                               ; Abbrev [5] 0x40:0x9 DW_TAG_member
	.byte	5                               ; DW_AT_name
	.long	83                              ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	3                               ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	5                               ; Abbrev [5] 0x49:0x9 DW_TAG_member
	.byte	7                               ; DW_AT_name
	.long	87                              ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	4                               ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	6                               ; Abbrev [6] 0x53:0x4 DW_TAG_base_type
	.byte	6                               ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	4                               ; DW_AT_byte_size
	.byte	2                               ; Abbrev [2] 0x57:0x5 DW_TAG_pointer_type
	.long	59                              ; DW_AT_type
	.byte	7                               ; Abbrev [7] 0x5c:0x1 DW_TAG_pointer_type
	.byte	8                               ; Abbrev [8] 0x5d:0x32 DW_TAG_subprogram
	.byte	0                               ; DW_AT_low_pc
.set Lset13, Lfunc_end0-Lfunc_begin0    ; DW_AT_high_pc
	.long	Lset13
                                        ; DW_AT_APPLE_omit_frame_ptr
	.byte	1                               ; DW_AT_frame_base
	.byte	111
                                        ; DW_AT_call_all_calls
	.byte	14                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	6                               ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	92                              ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	9                               ; Abbrev [9] 0x6c:0x9 DW_TAG_formal_parameter
	.byte	0                               ; DW_AT_location
	.byte	16                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	6                               ; DW_AT_decl_line
	.long	259                             ; DW_AT_type
	.byte	10                              ; Abbrev [10] 0x75:0x8 DW_TAG_variable
	.byte	24                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	10                              ; DW_AT_decl_line
	.long	41                              ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0x7d:0x11 DW_TAG_call_site
	.long	143                             ; DW_AT_call_origin
                                        ; DW_AT_call_tail_call
	.byte	1                               ; DW_AT_call_pc
	.byte	12                              ; Abbrev [12] 0x83:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.byte	1                               ; DW_AT_call_value
	.byte	56
	.byte	12                              ; Abbrev [12] 0x88:0x5 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	1                               ; DW_AT_call_value
	.byte	49
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	13                              ; Abbrev [13] 0x8f:0x13 DW_TAG_subprogram
	.byte	9                               ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	55                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	92                              ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	14                              ; Abbrev [14] 0x97:0x5 DW_TAG_formal_parameter
	.long	162                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0x9c:0x5 DW_TAG_formal_parameter
	.long	162                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0xa2:0x8 DW_TAG_typedef
	.long	170                             ; DW_AT_type
	.byte	12                              ; DW_AT_name
	.byte	4                               ; DW_AT_decl_file
	.byte	50                              ; DW_AT_decl_line
	.byte	3                               ; Abbrev [3] 0xaa:0x8 DW_TAG_typedef
	.long	178                             ; DW_AT_type
	.byte	11                              ; DW_AT_name
	.byte	3                               ; DW_AT_decl_file
	.byte	87                              ; DW_AT_decl_line
	.byte	6                               ; Abbrev [6] 0xb2:0x4 DW_TAG_base_type
	.byte	10                              ; DW_AT_name
	.byte	7                               ; DW_AT_encoding
	.byte	8                               ; DW_AT_byte_size
	.byte	15                              ; Abbrev [15] 0xb6:0x43 DW_TAG_subprogram
	.byte	2                               ; DW_AT_low_pc
.set Lset14, Lfunc_end1-Lfunc_begin1    ; DW_AT_high_pc
	.long	Lset14
	.byte	1                               ; DW_AT_frame_base
	.byte	109
                                        ; DW_AT_call_all_calls
	.byte	15                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	17                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	9                               ; Abbrev [9] 0xc1:0x9 DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	25                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	17                              ; DW_AT_decl_line
	.long	92                              ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0xca:0x9 DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	26                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	20                              ; DW_AT_decl_line
	.long	41                              ; DW_AT_type
	.byte	16                              ; Abbrev [16] 0xd3:0x9 DW_TAG_variable
	.byte	3                               ; DW_AT_location
	.byte	27                              ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	21                              ; DW_AT_decl_line
	.long	46                              ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0xdc:0x10 DW_TAG_lexical_block
	.byte	3                               ; DW_AT_low_pc
.set Lset15, Ltmp9-Ltmp6                ; DW_AT_high_pc
	.long	Lset15
	.byte	16                              ; Abbrev [16] 0xe2:0x9 DW_TAG_variable
	.byte	4                               ; DW_AT_location
	.byte	7                               ; DW_AT_name
	.byte	0                               ; DW_AT_decl_file
	.byte	24                              ; DW_AT_decl_line
	.long	46                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	18                              ; Abbrev [18] 0xec:0x6 DW_TAG_call_site
	.long	249                             ; DW_AT_call_origin
	.byte	4                               ; DW_AT_call_return_pc
	.byte	19                              ; Abbrev [19] 0xf2:0x6 DW_TAG_call_site
	.long	249                             ; DW_AT_call_origin
                                        ; DW_AT_call_tail_call
	.byte	5                               ; DW_AT_call_pc
	.byte	0                               ; End Of Children Mark
	.byte	20                              ; Abbrev [20] 0xf9:0xa DW_TAG_subprogram
	.byte	13                              ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	56                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	14                              ; Abbrev [14] 0xfd:0x5 DW_TAG_formal_parameter
	.long	92                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x103:0x8 DW_TAG_typedef
	.long	267                             ; DW_AT_type
	.byte	23                              ; DW_AT_name
	.byte	5                               ; DW_AT_decl_file
	.byte	9                               ; DW_AT_decl_line
	.byte	4                               ; Abbrev [4] 0x10b:0x33 DW_TAG_structure_type
	.byte	22                              ; DW_AT_name
	.byte	24                              ; DW_AT_byte_size
	.byte	5                               ; DW_AT_decl_file
	.byte	3                               ; DW_AT_decl_line
	.byte	5                               ; Abbrev [5] 0x110:0x9 DW_TAG_member
	.byte	17                              ; DW_AT_name
	.long	318                             ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	4                               ; DW_AT_decl_line
	.byte	0                               ; DW_AT_data_member_location
	.byte	5                               ; Abbrev [5] 0x119:0x9 DW_TAG_member
	.byte	18                              ; DW_AT_name
	.long	83                              ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	5                               ; DW_AT_decl_line
	.byte	8                               ; DW_AT_data_member_location
	.byte	5                               ; Abbrev [5] 0x122:0x9 DW_TAG_member
	.byte	19                              ; DW_AT_name
	.long	83                              ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	6                               ; DW_AT_decl_line
	.byte	12                              ; DW_AT_data_member_location
	.byte	5                               ; Abbrev [5] 0x12b:0x9 DW_TAG_member
	.byte	20                              ; DW_AT_name
	.long	83                              ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	7                               ; DW_AT_decl_line
	.byte	16                              ; DW_AT_data_member_location
	.byte	5                               ; Abbrev [5] 0x134:0x9 DW_TAG_member
	.byte	21                              ; DW_AT_name
	.long	83                              ; DW_AT_type
	.byte	5                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.byte	20                              ; DW_AT_data_member_location
	.byte	0                               ; End Of Children Mark
	.byte	2                               ; Abbrev [2] 0x13e:0x5 DW_TAG_pointer_type
	.long	323                             ; DW_AT_type
	.byte	21                              ; Abbrev [21] 0x143:0x5 DW_TAG_atomic_type
	.long	92                              ; DW_AT_type
	.byte	0                               ; End Of Children Mark
Ldebug_info_end0:
	.section	__DWARF,__debug_str_offs,regular,debug
Lsection_str_off:
	.long	116                             ; Length of String Offsets Set
	.short	5
	.short	0
Lstr_offsets_base0:
	.section	__DWARF,__debug_str,regular,debug
Linfo_string:
	.asciz	"Apple clang version 17.0.0 (clang-1700.6.4.2)" ; string offset=0
	.asciz	"src/thread_data_tagged.c"      ; string offset=46
	.asciz	"/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" ; string offset=71
	.asciz	"MacOSX.sdk"                    ; string offset=123
	.asciz	"/Users/gabrielpaulsrud/lth/hazard_pointers" ; string offset=134
	.asciz	"node_t"                        ; string offset=177
	.asciz	"key"                           ; string offset=184
	.asciz	"int"                           ; string offset=188
	.asciz	"next"                          ; string offset=192
	.asciz	"create_impl_specific_thread_data" ; string offset=197
	.asciz	"calloc"                        ; string offset=230
	.asciz	"size_t"                        ; string offset=237
	.asciz	"__darwin_size_t"               ; string offset=244
	.asciz	"unsigned long"                 ; string offset=260
	.asciz	"delete_impl_specific_thread_data" ; string offset=274
	.asciz	"free"                          ; string offset=307
	.asciz	"args"                          ; string offset=312
	.asciz	"thread_data_init_args_t"       ; string offset=317
	.asciz	"thread_data_init_args"         ; string offset=341
	.asciz	"hps"                           ; string offset=363
	.asciz	"idx"                           ; string offset=367
	.asciz	"max_r"                         ; string offset=371
	.asciz	"K"                             ; string offset=377
	.asciz	"n_threads"                     ; string offset=379
	.asciz	"freelist"                      ; string offset=389
	.asciz	"impl_data"                     ; string offset=398
	.asciz	"freelistp"                     ; string offset=408
	.asciz	"cur"                           ; string offset=418
	.section	__DWARF,__debug_str_offs,regular,debug
	.long	0
	.long	46
	.long	71
	.long	123
	.long	134
	.long	184
	.long	188
	.long	192
	.long	177
	.long	230
	.long	260
	.long	244
	.long	237
	.long	307
	.long	197
	.long	274
	.long	312
	.long	363
	.long	367
	.long	371
	.long	377
	.long	379
	.long	341
	.long	317
	.long	389
	.long	398
	.long	408
	.long	418
	.section	__DWARF,__debug_addr,regular,debug
Lsection_info0:
.set Lset16, Ldebug_addr_end0-Ldebug_addr_start0 ; Length of contribution
	.long	Lset16
Ldebug_addr_start0:
	.short	5                               ; DWARF version number
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
Laddr_table_base0:
	.quad	Lfunc_begin0
	.quad	Ltmp1
	.quad	Lfunc_begin1
	.quad	Ltmp6
	.quad	Ltmp8
	.quad	Ltmp12
Ldebug_addr_end0:
	.section	__DWARF,__debug_names,regular,debug
Ldebug_names_begin:
.set Lset17, Lnames_end0-Lnames_start0  ; Header: unit length
	.long	Lset17
Lnames_start0:
	.short	5                               ; Header: version
	.short	0                               ; Header: padding
	.long	1                               ; Header: compilation unit count
	.long	0                               ; Header: local type unit count
	.long	0                               ; Header: foreign type unit count
	.long	9                               ; Header: bucket count
	.long	9                               ; Header: name count
.set Lset18, Lnames_abbrev_end0-Lnames_abbrev_start0 ; Header: abbreviation table size
	.long	Lset18
	.long	8                               ; Header: augmentation string size
	.ascii	"LLVM0700"                      ; Header: augmentation string
.set Lset19, Lcu_begin0-Lsection_info   ; Compilation unit 0
	.long	Lset19
	.long	1                               ; Bucket 0
	.long	0                               ; Bucket 1
	.long	2                               ; Bucket 2
	.long	3                               ; Bucket 3
	.long	4                               ; Bucket 4
	.long	5                               ; Bucket 5
	.long	6                               ; Bucket 6
	.long	8                               ; Bucket 7
	.long	9                               ; Bucket 8
	.long	-103762318                      ; Hash in Bucket 0
	.long	193495088                       ; Hash in Bucket 2
	.long	506552808                       ; Hash in Bucket 3
	.long	1740478207                      ; Hash in Bucket 4
	.long	469795829                       ; Hash in Bucket 5
	.long	277326366                       ; Hash in Bucket 6
	.long	466678419                       ; Hash in Bucket 6
	.long	-282664779                      ; Hash in Bucket 7
	.long	-222363266                      ; Hash in Bucket 8
	.long	260                             ; String in Bucket 0: unsigned long
	.long	188                             ; String in Bucket 2: int
	.long	317                             ; String in Bucket 3: thread_data_init_args_t
	.long	197                             ; String in Bucket 4: create_impl_specific_thread_data
	.long	341                             ; String in Bucket 5: thread_data_init_args
	.long	177                             ; String in Bucket 6: node_t
	.long	237                             ; String in Bucket 6: size_t
	.long	244                             ; String in Bucket 7: __darwin_size_t
	.long	274                             ; String in Bucket 8: delete_impl_specific_thread_data
.set Lset20, Lnames5-Lnames_entries0    ; Offset in Bucket 0
	.long	Lset20
.set Lset21, Lnames1-Lnames_entries0    ; Offset in Bucket 2
	.long	Lset21
.set Lset22, Lnames7-Lnames_entries0    ; Offset in Bucket 3
	.long	Lset22
.set Lset23, Lnames2-Lnames_entries0    ; Offset in Bucket 4
	.long	Lset23
.set Lset24, Lnames8-Lnames_entries0    ; Offset in Bucket 5
	.long	Lset24
.set Lset25, Lnames0-Lnames_entries0    ; Offset in Bucket 6
	.long	Lset25
.set Lset26, Lnames3-Lnames_entries0    ; Offset in Bucket 6
	.long	Lset26
.set Lset27, Lnames4-Lnames_entries0    ; Offset in Bucket 7
	.long	Lset27
.set Lset28, Lnames6-Lnames_entries0    ; Offset in Bucket 8
	.long	Lset28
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
	.byte	22                              ; DW_TAG_typedef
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
Lnames5:
L2:
	.byte	1                               ; Abbreviation code
	.long	178                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: unsigned long
Lnames1:
L5:
	.byte	1                               ; Abbreviation code
	.long	83                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: int
Lnames7:
L8:
	.byte	2                               ; Abbreviation code
	.long	259                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: thread_data_init_args_t
Lnames2:
L0:
	.byte	3                               ; Abbreviation code
	.long	93                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: create_impl_specific_thread_data
Lnames8:
L4:
	.byte	4                               ; Abbreviation code
	.long	267                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: thread_data_init_args
Lnames0:
L9:
	.byte	2                               ; Abbreviation code
	.long	51                              ; DW_IDX_die_offset
L7:                                     ; DW_IDX_parent
	.byte	4                               ; Abbreviation code
	.long	59                              ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: node_t
Lnames3:
L1:
	.byte	2                               ; Abbreviation code
	.long	162                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: size_t
Lnames4:
L3:
	.byte	2                               ; Abbreviation code
	.long	170                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: __darwin_size_t
Lnames6:
L6:
	.byte	3                               ; Abbreviation code
	.long	182                             ; DW_IDX_die_offset
	.byte	0                               ; DW_IDX_parent
                                        ; End of list: delete_impl_specific_thread_data
	.p2align	2, 0x0
Lnames_end0:
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
