; ModuleID = 'bfk4j2rjuapa2mz2a48998umi'
source_filename = "bfk4j2rjuapa2mz2a48998umi"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsc63C9ycSxpO_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc63C9ycSxpO_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc63C9ycSxpO_4main }>, align 8, !guid !0
@alloc_7fafc0a3a1f0b9b5927e9e93ce1b785e = private unnamed_addr constant [37 x i8] c" safe_div(10,3), safe_div(1,0) = \C0\01\0A\00", align 1, !guid !1
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCsc63C9ycSxpO_4main }>, align 8, !guid !2
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !3
@alloc_9893aa3e53777b860df8e2deaa7e1d71 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\05\00\00\00" }>, align 8, !guid !4

; <core::fmt::rt::Argument>::new_debug::<(i32, i32)>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugTllEECsc63C9ycSxpO_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs1G_NtCsiNekjdl96nZ_4core3fmtTllENtB6_5Debug3fmtCsc63C9ycSxpO_4main, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<37, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj25_Kj1_ECsc63C9ycSxpO_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !11 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsc63C9ycSxpO_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsc63C9ycSxpO_4main(i32 %dummy) unnamed_addr #0 !guid !13 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsc63C9ycSxpO_4main(ptr %f) unnamed_addr #2 !guid !15 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc63C9ycSxpO_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !14
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc63C9ycSxpO_4main(ptr align 8 %_1) unnamed_addr #0 !guid !16 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsc63C9ycSxpO_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsc63C9ycSxpO_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsc63C9ycSxpO_4main(ptr %_1) unnamed_addr #0 !guid !17 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc63C9ycSxpO_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsc63C9ycSxpO_4main4main() unnamed_addr #1 !guid !18 {
start:
  %_13 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %r = alloca [8 x i8], align 4
; call core::hint::black_box::<i32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsc63C9ycSxpO_4main(i32 10)
; call core::hint::black_box::<i32>
  %_4 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsc63C9ycSxpO_4main(i32 3)
  %_2 = call i32 @safe_div(i32 %_3, i32 %_4)
; call core::hint::black_box::<i32>
  %_6 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsc63C9ycSxpO_4main(i32 1)
; call core::hint::black_box::<i32>
  %_7 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsc63C9ycSxpO_4main(i32 0)
  %_5 = call i32 @safe_div(i32 %_6, i32 %_7)
  store i32 %_2, ptr %r, align 4
  %0 = getelementptr inbounds i8, ptr %r, i64 4
  store i32 %_5, ptr %0, align 4
; call <core::fmt::rt::Argument>::new_debug::<(i32, i32)>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugTllEECsc63C9ycSxpO_4main(ptr sret([16 x i8]) align 8 %_13, ptr align 4 %r)
  %1 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %_13, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<37, 1>
  %2 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj25_Kj1_ECsc63C9ycSxpO_4main(ptr @alloc_7fafc0a3a1f0b9b5927e9e93ce1b785e, ptr align 8 %args)
  %_9.0 = extractvalue { ptr, ptr } %2, 0
  %_9.1 = extractvalue { ptr, ptr } %2, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_9.0, ptr %_9.1)
  ret void
}

; <(i32, i32) as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs1G_NtCsiNekjdl96nZ_4core3fmtTllENtB6_5Debug3fmtCsc63C9ycSxpO_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #1 !guid !19 {
start:
  %T = alloca [8 x i8], align 8
  %U = alloca [8 x i8], align 8
  %builder = alloca [24 x i8], align 8
; call <core::fmt::Formatter>::debug_tuple
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter11debug_tuple(ptr sret([24 x i8]) align 8 %builder, ptr align 8 %f, ptr inttoptr (i64 1 to ptr), i64 0)
  store ptr %self, ptr %U, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 4
  store ptr %0, ptr %T, align 8
; call <core::fmt::builders::DebugTuple>::field
  %_6 = call align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr align 8 %builder, ptr %U, ptr align 8 @vtable.1)
; call <core::fmt::builders::DebugTuple>::field
  %_10 = call align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr align 8 %builder, ptr %T, ptr align 8 @vtable.1)
; call <core::fmt::builders::DebugTuple>::finish
  %_0 = call zeroext i1 @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple6finish(ptr align 8 %builder)
  ret i1 %_0
}

; <&i32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCsc63C9ycSxpO_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !guid !20 {
start:
  %_3 = load ptr, ptr %self, align 8
; call <i32 as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmtCsc63C9ycSxpO_4main(ptr align 4 %_3, ptr align 8 %f)
  ret i1 %_0
}

; <i32 as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmtCsc63C9ycSxpO_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !21 {
start:
  %_0 = alloca [1 x i8], align 1
  %0 = getelementptr inbounds i8, ptr %f, i64 16
  %_6 = load i32, ptr %0, align 8
  %_5 = and i32 %_6, 33554432
  %_3 = icmp ne i32 %_5, 0
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %f, i64 16
  %_8 = load i32, ptr %1, align 8
  %_7 = and i32 %_8, 67108864
  %_4 = icmp ne i32 %_7, 0
  br i1 %_4, label %bb3, label %bb4

bb1:                                              ; preds = %start
; call <i32 as core::fmt::LowerHex>::fmt
  %2 = call zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr align 4 %self, ptr align 8 %f)
  %3 = zext i1 %2 to i8
  store i8 %3, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %bb2
; call <i32 as core::fmt::Display>::fmt
  %4 = call zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4 %self, ptr align 8 %f)
  %5 = zext i1 %4 to i8
  store i8 %5, ptr %_0, align 1
  br label %bb5

bb3:                                              ; preds = %bb2
; call <i32 as core::fmt::UpperHex>::fmt
  %6 = call zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr align 4 %self, ptr align 8 %f)
  %7 = zext i1 %6 to i8
  store i8 %7, ptr %_0, align 1
  br label %bb5

bb5:                                              ; preds = %bb3, %bb4
  br label %bb6

bb6:                                              ; preds = %bb1, %bb5
  %8 = load i8, ptr %_0, align 1
  %9 = trunc nuw i8 %8 to i1
  ret i1 %9
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsc63C9ycSxpO_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc63C9ycSxpO_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc63C9ycSxpO_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc63C9ycSxpO_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @safe_div(i32 %a, i32 %b) unnamed_addr #2 !guid !25 {
start:
  %_0 = alloca [4 x i8], align 4
  %_3 = icmp eq i32 %b, 0
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
  %_4 = icmp eq i32 %b, 0
  br i1 %_4, label %panic, label %bb3

bb1:                                              ; preds = %start
  store i32 -1, ptr %_0, align 4
  br label %bb5

bb3:                                              ; preds = %bb2
  %_5 = icmp eq i32 %b, -1
  %_6 = icmp eq i32 %a, -2147483648
  %_7 = and i1 %_5, %_6
  br i1 %_7, label %panic1, label %bb4

panic:                                            ; preds = %bb2
; call core::panicking::panic_const::panic_const_div_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_div_by_zero(ptr align 8 @alloc_9893aa3e53777b860df8e2deaa7e1d71) #7
  unreachable

bb4:                                              ; preds = %bb3
  %0 = sdiv i32 %a, %b
  store i32 %0, ptr %_0, align 4
  br label %bb5

panic1:                                           ; preds = %bb3
; call core::panicking::panic_const::panic_const_div_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_div_overflow(ptr align 8 @alloc_9893aa3e53777b860df8e2deaa7e1d71) #7
  unreachable

bb5:                                              ; preds = %bb1, %bb4
  %1 = load i32, ptr %_0, align 4
  ret i32 %1
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; <core::fmt::Formatter>::debug_tuple
; Function Attrs: nonlazybind uwtable
declare void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter11debug_tuple(ptr sret([24 x i8]) align 8, ptr align 8, ptr, i64) unnamed_addr #1

; <core::fmt::builders::DebugTuple>::field
; Function Attrs: nonlazybind uwtable
declare align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr align 8, ptr, ptr align 8) unnamed_addr #1

; <core::fmt::builders::DebugTuple>::finish
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple6finish(ptr align 8) unnamed_addr #1

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <i32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <i32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; core::panicking::panic_const::panic_const_div_by_zero
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_div_by_zero(ptr align 8) unnamed_addr #5

; core::panicking::panic_const::panic_const_div_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_div_overflow(ptr align 8) unnamed_addr #5

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !26 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsc63C9ycSxpO_4main(ptr @_RNvCsc63C9ycSxpO_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "target-cpu"="x86-64" }
attributes #7 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 1446309702207152902}
!1 = !{i64 -8282386337778475559}
!2 = !{i64 -9098675603280983694}
!3 = !{i64 3647621379758277802}
!4 = !{i64 9066399697390236089}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 -6530658897318402430}
!11 = !{i64 -8746212064394440216}
!12 = !{i64 -9039068115629061250}
!13 = !{i64 -6019970528358147535}
!14 = !{i64 1307873376511326}
!15 = !{i64 314857407291130904}
!16 = !{i64 4667606278764800524}
!17 = !{i64 -5144110967602427892}
!18 = !{i64 1428690998770726336}
!19 = !{i64 -3613889092431810226}
!20 = !{i64 7273723068717046279}
!21 = !{i64 4337367646313684424}
!22 = !{i64 -6098326187453792431}
!23 = !{i64 -4975552290560545121}
!24 = !{i64 502629143962889827}
!25 = !{i64 9145871025480991537}
!26 = !{i64 -2624081020897602054}
