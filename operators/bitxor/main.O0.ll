; ModuleID = 'dcnhlfzz343bgpmy3qwyscga2'
source_filename = "dcnhlfzz343bgpmy3qwyscga2"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCscLvP7QyOcVI_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscLvP7QyOcVI_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscLvP7QyOcVI_4main }>, align 8, !guid !0
@alloc_9cf60e03284ba64e8ace0d203dc645a7 = private unnamed_addr constant [60 x i8] c"\120b1100 ^ 0b1010 = \C3 \00\80i\06\00\11, true ^ false = \C0\0A, flags = \C0\01\0A\00", align 1, !guid !1
@alloc_38a1644f0621b224b5b25e65610dfa8b = private unnamed_addr constant [5 x i8] c"Flags", align 1, !guid !2
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCsf3RRM65UiN6_14rustc_demangle }>, align 8, !guid !3

; <core::fmt::rt::Argument>::new_binary::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument10new_binarymECscLvP7QyOcVI_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !9 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsq_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_6Binary3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECscLvP7QyOcVI_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_debug::<main::Flags>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugNtCscLvP7QyOcVI_4main5FlagsEBX_(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !11 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs2_CscLvP7QyOcVI_4mainNtB5_5FlagsNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtB5_, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<60, 3>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj3c_Kj3_ECscLvP7QyOcVI_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !12 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECscLvP7QyOcVI_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !13 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<main::Flags>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCscLvP7QyOcVI_4main5FlagsEBE_(i8 %dummy) unnamed_addr #0 !guid !14 {
start:
  %_0 = alloca [1 x i8], align 1
  store i8 %dummy, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !15
  %0 = load i8, ptr %_0, align 1
  ret i8 %0
}

; core::hint::black_box::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECscLvP7QyOcVI_4main(i1 zeroext %dummy) unnamed_addr #0 !guid !16 {
start:
  %_0 = alloca [1 x i8], align 1
  %0 = zext i1 %dummy to i8
  store i8 %0, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !15
  %1 = load i8, ptr %_0, align 1
  %2 = trunc nuw i8 %1 to i1
  ret i1 %2
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECscLvP7QyOcVI_4main(i32 %dummy) unnamed_addr #0 !guid !17 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !15
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECscLvP7QyOcVI_4main(ptr %f) unnamed_addr #2 !guid !18 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscLvP7QyOcVI_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !15
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscLvP7QyOcVI_4main(ptr align 8 %_1) unnamed_addr #0 !guid !19 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECscLvP7QyOcVI_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCscLvP7QyOcVI_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCscLvP7QyOcVI_4main(ptr %_1) unnamed_addr #0 !guid !20 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscLvP7QyOcVI_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCscLvP7QyOcVI_4main4main() unnamed_addr #1 !guid !21 {
start:
  %_21 = alloca [16 x i8], align 8
  %_20 = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %args1 = alloca [48 x i8], align 8
  %args = alloca [24 x i8], align 8
  %f = alloca [1 x i8], align 1
  %t = alloca [1 x i8], align 1
  %r = alloca [4 x i8], align 4
; call core::hint::black_box::<u32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECscLvP7QyOcVI_4main(i32 12)
; call core::hint::black_box::<u32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECscLvP7QyOcVI_4main(i32 10)
  %0 = call i32 @bitxor_u32(i32 %_2, i32 %_3)
  store i32 %0, ptr %r, align 4
; call core::hint::black_box::<bool>
  %_5 = call zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECscLvP7QyOcVI_4main(i1 zeroext true)
; call core::hint::black_box::<bool>
  %_6 = call zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECscLvP7QyOcVI_4main(i1 zeroext false)
  %1 = call zeroext i1 @bitxor_bool(i1 zeroext %_5, i1 zeroext %_6)
  %2 = zext i1 %1 to i8
  store i8 %2, ptr %t, align 1
; call core::hint::black_box::<main::Flags>
  %_8 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCscLvP7QyOcVI_4main5FlagsEBE_(i8 12)
; call core::hint::black_box::<main::Flags>
  %_10 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCscLvP7QyOcVI_4main5FlagsEBE_(i8 10)
  %3 = call i8 @bitxor_flags(i8 %_8, i8 %_10)
  store i8 %3, ptr %f, align 1
  store ptr %r, ptr %args, align 8
  %4 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %t, ptr %4, align 8
  %5 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %f, ptr %5, align 8
  %_24 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_binary::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument10new_binarymECscLvP7QyOcVI_4main(ptr sret([16 x i8]) align 8 %_19, ptr align 4 %_24)
  %6 = getelementptr inbounds i8, ptr %args, i64 8
  %_25 = load ptr, ptr %6, align 8
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECscLvP7QyOcVI_4main(ptr sret([16 x i8]) align 8 %_20, ptr %_25)
  %7 = getelementptr inbounds i8, ptr %args, i64 16
  %_26 = load ptr, ptr %7, align 8
; call <core::fmt::rt::Argument>::new_debug::<main::Flags>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugNtCscLvP7QyOcVI_4main5FlagsEBX_(ptr sret([16 x i8]) align 8 %_21, ptr %_26)
  %8 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %_19, i64 16, i1 false)
  %9 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %9, ptr align 8 %_20, i64 16, i1 false)
  %10 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 %_21, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<60, 3>
  %11 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj3c_Kj3_ECscLvP7QyOcVI_4main(ptr @alloc_9cf60e03284ba64e8ace0d203dc645a7, ptr align 8 %args1)
  %_13.0 = extractvalue { ptr, ptr } %11, 0
  %_13.1 = extractvalue { ptr, ptr } %11, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_13.0, ptr %_13.1)
  ret void
}

; <main::Flags as core::ops::bit::BitXor>::bitxor
; Function Attrs: nonlazybind uwtable
define internal i8 @_RNvXCscLvP7QyOcVI_4mainNtB2_5FlagsNtNtNtCsiNekjdl96nZ_4core3ops3bit6BitXor6bitxor(i8 %self, i8 %rhs) unnamed_addr #1 !guid !22 {
start:
  %_3 = xor i8 %self, %rhs
  ret i8 %_3
}

; <main::Flags as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXs2_CscLvP7QyOcVI_4mainNtB5_5FlagsNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtB5_(ptr %self, ptr align 8 %f) unnamed_addr #0 !guid !23 {
start:
  %_6 = alloca [8 x i8], align 8
  store ptr %self, ptr %_6, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %_0 = call zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8 %f, ptr @alloc_38a1644f0621b224b5b25e65610dfa8b, i64 5, ptr %_6, ptr align 8 @vtable.1)
  ret i1 %_0
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCscLvP7QyOcVI_4main() unnamed_addr #0 !guid !24 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscLvP7QyOcVI_4main(ptr %_1) unnamed_addr #0 !guid !25 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscLvP7QyOcVI_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !26 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscLvP7QyOcVI_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @bitxor_bool(i1 zeroext %a, i1 zeroext %b) unnamed_addr #2 !guid !27 {
start:
  %_0 = xor i1 %a, %b
  ret i1 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i8 @bitxor_flags(i8 %a, i8 %b) unnamed_addr #2 !guid !28 {
start:
; call <main::Flags as core::ops::bit::BitXor>::bitxor
  %_0 = call i8 @_RNvXCscLvP7QyOcVI_4mainNtB2_5FlagsNtNtNtCsiNekjdl96nZ_4core3ops3bit6BitXor6bitxor(i8 %a, i8 %b)
  ret i8 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @bitxor_u32(i32 %a, i32 %b) unnamed_addr #2 !guid !29 {
start:
  %_0 = xor i32 %a, %b
  ret i32 %_0
}

; <u32 as core::fmt::Binary>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsq_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_6Binary3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; <&u8 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCsf3RRM65UiN6_14rustc_demangle(ptr align 8, ptr align 8) unnamed_addr #1

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8, ptr, i64, ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #5 !guid !30 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECscLvP7QyOcVI_4main(ptr @_RNvCscLvP7QyOcVI_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nonlazybind "target-cpu"="x86-64" }

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 -7965398138201214319}
!1 = !{i64 -9188136748735296479}
!2 = !{i64 -3646703394436406409}
!3 = !{i64 -2723025283062878355}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 2265157537952947311}
!10 = !{i64 7293889741271696502}
!11 = !{i64 -2059791274677231106}
!12 = !{i64 6145631257282951053}
!13 = !{i64 -7318774885038482692}
!14 = !{i64 6012531314077095644}
!15 = !{i64 1310437471987635}
!16 = !{i64 -7845744600507992234}
!17 = !{i64 7620211882652350892}
!18 = !{i64 -2532768023201021649}
!19 = !{i64 8135301851807239514}
!20 = !{i64 4745843087220244173}
!21 = !{i64 8384759115564846645}
!22 = !{i64 75588841937757281}
!23 = !{i64 4380955686128462850}
!24 = !{i64 -2646742243756256225}
!25 = !{i64 6784003314646270572}
!26 = !{i64 -616754959412038310}
!27 = !{i64 -8594374896389864189}
!28 = !{i64 2900213908558426476}
!29 = !{i64 -7048887667671718054}
!30 = !{i64 -2624081020897602054}
