; ModuleID = 'e9yzkza3ly6xyfrmauhwylztr'
source_filename = "e9yzkza3ly6xyfrmauhwylztr"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1nXqcAyUKnc_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1nXqcAyUKnc_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1nXqcAyUKnc_4main }>, align 8, !guid !0
@alloc_075cab6026d53ab023b96fa69ebac057 = private unnamed_addr constant [42 x i8] c"\091 << 4 = \C0\0C, 1 << 33 = \C0\0C (release), \C0\01\0A\00", align 1, !guid !1
@alloc_68c0183d9028596aa04207b58ff613c5 = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/num/mod.rs\00", align 1, !guid !2
@alloc_02ddad82bf98e0c9d91ffcccb1b49d26 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_68c0183d9028596aa04207b58ff613c5, [16 x i8] c"K\00\00\00\00\00\00\00N\02\00\00\05\00\00\00" }>, align 8, !guid !3
@alloc_57df2bd3515ba57ec27b75aa1042dee2 = private unnamed_addr constant [183 x i8] c"unsafe precondition(s) violated: u8::unchecked_shl cannot overflow\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !4
@alloc_cf5bfcefa10553c8ec657b1f3e004bba = private unnamed_addr constant [4 x i8] c"Bits", align 1, !guid !5
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCsf3RRM65UiN6_14rustc_demangle }>, align 8, !guid !6
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !7
@alloc_1817a389837195d82a4b991a8a502526 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0B\00\00\00\05\00\00\00" }>, align 8, !guid !8

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs1nXqcAyUKnc_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !14 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_debug::<main::Bits>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugNtCs1nXqcAyUKnc_4main4BitsEBX_(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !15 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs2_Cs1nXqcAyUKnc_4mainNtB5_4BitsNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtB5_, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<42, 3>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj2a_Kj3_ECs1nXqcAyUKnc_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !16 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs1nXqcAyUKnc_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !17 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<main::Bits>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCs1nXqcAyUKnc_4main4BitsEBE_(i8 %dummy) unnamed_addr #0 !guid !18 {
start:
  %_0 = alloca [1 x i8], align 1
  store i8 %dummy, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !19
  %0 = load i8, ptr %_0, align 1
  ret i8 %0
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs1nXqcAyUKnc_4main(i32 %dummy) unnamed_addr #0 !guid !20 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !19
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1nXqcAyUKnc_4main(ptr %f) unnamed_addr #2 !guid !21 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1nXqcAyUKnc_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !19
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1nXqcAyUKnc_4main(ptr align 8 %_1) unnamed_addr #0 !guid !22 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1nXqcAyUKnc_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs1nXqcAyUKnc_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1nXqcAyUKnc_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1nXqcAyUKnc_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs1nXqcAyUKnc_4main4main() unnamed_addr #1 !guid !24 {
start:
  %_20 = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %_18 = alloca [16 x i8], align 8
  %args1 = alloca [48 x i8], align 8
  %args = alloca [24 x i8], align 8
  %b = alloca [1 x i8], align 1
  %m = alloca [4 x i8], align 4
  %r = alloca [4 x i8], align 4
; call core::hint::black_box::<u32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs1nXqcAyUKnc_4main(i32 1)
; call core::hint::black_box::<u32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs1nXqcAyUKnc_4main(i32 4)
  %0 = call i32 @shl_u32(i32 %_2, i32 %_3)
  store i32 %0, ptr %r, align 4
; call core::hint::black_box::<u32>
  %_5 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs1nXqcAyUKnc_4main(i32 1)
; call core::hint::black_box::<u32>
  %_6 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs1nXqcAyUKnc_4main(i32 33)
  %1 = call i32 @shl_u32(i32 %_5, i32 %_6)
  store i32 %1, ptr %m, align 4
; call core::hint::black_box::<main::Bits>
  %_8 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCs1nXqcAyUKnc_4main4BitsEBE_(i8 1)
; call core::hint::black_box::<u32>
  %_10 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs1nXqcAyUKnc_4main(i32 3)
  %2 = call i8 @shl_bits(i8 %_8, i32 %_10)
  store i8 %2, ptr %b, align 1
  store ptr %r, ptr %args, align 8
  %3 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %m, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %b, ptr %4, align 8
  %_23 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs1nXqcAyUKnc_4main(ptr sret([16 x i8]) align 8 %_18, ptr align 4 %_23)
  %5 = getelementptr inbounds i8, ptr %args, i64 8
  %_24 = load ptr, ptr %5, align 8
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs1nXqcAyUKnc_4main(ptr sret([16 x i8]) align 8 %_19, ptr align 4 %_24)
  %6 = getelementptr inbounds i8, ptr %args, i64 16
  %_25 = load ptr, ptr %6, align 8
; call <core::fmt::rt::Argument>::new_debug::<main::Bits>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugNtCs1nXqcAyUKnc_4main4BitsEBX_(ptr sret([16 x i8]) align 8 %_20, ptr %_25)
  %7 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %7, ptr align 8 %_18, i64 16, i1 false)
  %8 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %_19, i64 16, i1 false)
  %9 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %9, ptr align 8 %_20, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<42, 3>
  %10 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj2a_Kj3_ECs1nXqcAyUKnc_4main(ptr @alloc_075cab6026d53ab023b96fa69ebac057, ptr align 8 %args1)
  %_12.0 = extractvalue { ptr, ptr } %10, 0
  %_12.1 = extractvalue { ptr, ptr } %10, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_12.0, ptr %_12.1)
  ret void
}

; <u8>::unchecked_shl::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs4_NtCsiNekjdl96nZ_4core3numh13unchecked_shl18precondition_checkCs1nXqcAyUKnc_4main(i32 %rhs, ptr align 8 %0) unnamed_addr #3 !guid !25 {
start:
  %_2 = icmp ult i32 %rhs, 8
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_57df2bd3515ba57ec27b75aa1042dee2, ptr inttoptr (i64 367 to ptr), i1 zeroext false, ptr align 8 %0) #9
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <main::Bits as core::ops::bit::Shl<u32>>::shl
; Function Attrs: nonlazybind uwtable
define internal i8 @_RNvXCs1nXqcAyUKnc_4mainNtB2_4BitsINtNtNtCsiNekjdl96nZ_4core3ops3bit3ShlmE3shl(i8 %self, i32 %n) unnamed_addr #1 !guid !26 {
start:
  %rhs1.i = and i32 %n, 7
; call <u8>::unchecked_shl::precondition_check
  call void @_RNvNvMs4_NtCsiNekjdl96nZ_4core3numh13unchecked_shl18precondition_checkCs1nXqcAyUKnc_4main(i32 %rhs1.i, ptr align 8 @alloc_02ddad82bf98e0c9d91ffcccb1b49d26) #10
  %0 = trunc nuw i32 %rhs1.i to i8
  %_0.i = shl i8 %self, %0
  ret i8 %_0.i
}

; <main::Bits as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXs2_Cs1nXqcAyUKnc_4mainNtB5_4BitsNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtB5_(ptr %self, ptr align 8 %f) unnamed_addr #0 !guid !27 {
start:
  %_6 = alloca [8 x i8], align 8
  store ptr %self, ptr %_6, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %_0 = call zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8 %f, ptr @alloc_cf5bfcefa10553c8ec657b1f3e004bba, i64 4, ptr %_6, ptr align 8 @vtable.1)
  ret i1 %_0
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs1nXqcAyUKnc_4main() unnamed_addr #0 !guid !28 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1nXqcAyUKnc_4main(ptr %_1) unnamed_addr #0 !guid !29 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1nXqcAyUKnc_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !30 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1nXqcAyUKnc_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i8 @shl_bits(i8 %a, i32 %n) unnamed_addr #2 !guid !31 {
start:
; call <main::Bits as core::ops::bit::Shl<u32>>::shl
  %_0 = call i8 @_RNvXCs1nXqcAyUKnc_4mainNtB2_4BitsINtNtNtCsiNekjdl96nZ_4core3ops3bit3ShlmE3shl(i8 %a, i32 %n)
  ret i8 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @shl_u32(i32 %a, i32 %n) unnamed_addr #2 !guid !32 {
start:
  %_3 = icmp ult i32 %n, 32
  br i1 %_3, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = and i32 %n, 31
  %_0 = shl i32 %a, %0
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_shl_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shl_overflow(ptr align 8 @alloc_1817a389837195d82a4b991a8a502526) #11
  unreachable
}

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #5

; <&u8 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCsf3RRM65UiN6_14rustc_demangle(ptr align 8, ptr align 8) unnamed_addr #1

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8, ptr, i64, ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #6

; core::panicking::panic_const::panic_const_shl_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shl_overflow(ptr align 8) unnamed_addr #7

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #8 !guid !33 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs1nXqcAyUKnc_4main(ptr @_RNvCs1nXqcAyUKnc_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nonlazybind "target-cpu"="x86-64" }
attributes #9 = { noreturn nounwind }
attributes #10 = { nounwind }
attributes #11 = { noreturn }

!llvm.module.flags = !{!9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = !{i64 -2468645920575344440}
!1 = !{i64 2978383034286007015}
!2 = !{i64 -8598993264561171214}
!3 = !{i64 8179368130782370929}
!4 = !{i64 4194442415950683192}
!5 = !{i64 -6703429533382072094}
!6 = !{i64 -6834377271126766098}
!7 = !{i64 6350103973482798885}
!8 = !{i64 -5022185392417393312}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"PIE Level", i32 2}
!11 = !{i32 2, !"RtLibUseGOT", i32 1}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!14 = !{i64 -2927380454952509573}
!15 = !{i64 932488889481789156}
!16 = !{i64 -8683979962224312502}
!17 = !{i64 7067496633770919001}
!18 = !{i64 614909192779936272}
!19 = !{i64 1310119644407657}
!20 = !{i64 7096756329241284170}
!21 = !{i64 -8399501863594220111}
!22 = !{i64 -8737645370500583777}
!23 = !{i64 8888685833762894745}
!24 = !{i64 5004116650734126014}
!25 = !{i64 3763980498942028280}
!26 = !{i64 7874457623373926606}
!27 = !{i64 5354667961311652091}
!28 = !{i64 -5955245168901369949}
!29 = !{i64 5520230390595108477}
!30 = !{i64 2665511927712683884}
!31 = !{i64 6924261768713370043}
!32 = !{i64 -7034204225404800652}
!33 = !{i64 -2624081020897602054}
