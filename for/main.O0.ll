; ModuleID = '8yaav53m7f5hsy3vqspm4z8tq'
source_filename = "8yaav53m7f5hsy3vqspm4z8tq"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseQnTXJ2gVbo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseQnTXJ2gVbo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseQnTXJ2gVbo_4main }>, align 8, !guid !0
@alloc_4463bb994da040f86ab12e3083d86760 = private unnamed_addr constant [19 x i8] c"\0Esum_to(100) = \C0\01\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_a104bdb56c409e70dd366fdc51eb14ce = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\09\00\00\00" }>, align 8, !guid !3

; <core::fmt::rt::Argument>::new_display::<u64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayyECseQnTXJ2gVbo_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #0 !guid !9 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<19, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj13_Kj1_ECseQnTXJ2gVbo_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !10 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECseQnTXJ2gVbo_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !11 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<u64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxyECseQnTXJ2gVbo_4main(i64 %dummy) unnamed_addr #0 !guid !12 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !13
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseQnTXJ2gVbo_4main(ptr %f) unnamed_addr #2 !guid !14 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseQnTXJ2gVbo_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseQnTXJ2gVbo_4main(ptr align 8 %_1) unnamed_addr #0 !guid !15 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseQnTXJ2gVbo_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCseQnTXJ2gVbo_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseQnTXJ2gVbo_4main(ptr %_1) unnamed_addr #0 !guid !16 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseQnTXJ2gVbo_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCseQnTXJ2gVbo_4main4main() unnamed_addr #1 !guid !17 {
start:
  %_8 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %r = alloca [8 x i8], align 8
; call core::hint::black_box::<u64>
  %_2 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxyECseQnTXJ2gVbo_4main(i64 100)
  %0 = call i64 @sum_to(i64 %_2)
  store i64 %0, ptr %r, align 8
; call <core::fmt::rt::Argument>::new_display::<u64>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayyECseQnTXJ2gVbo_4main(ptr sret([16 x i8]) align 8 %_8, ptr align 8 %r)
  %1 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %_8, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<19, 1>
  %2 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj13_Kj1_ECseQnTXJ2gVbo_4main(ptr @alloc_4463bb994da040f86ab12e3083d86760, ptr align 8 %args)
  %_4.0 = extractvalue { ptr, ptr } %2, 0
  %_4.1 = extractvalue { ptr, ptr } %2, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_4.0, ptr %_4.1)
  ret void
}

; <core::ops::range::RangeInclusive<u64>>::new
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMs5_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusiveyE3newCseQnTXJ2gVbo_4main(ptr sret([24 x i8]) align 8 %_0, i64 %start1, i64 %end) unnamed_addr #0 !guid !18 {
start:
  store i64 %start1, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %end, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %_0, i64 16
  store i8 0, ptr %1, align 8
  ret void
}

; <core::ops::range::RangeInclusive<u64> as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_3ops5range14RangeInclusiveyENtB2_12IntoIterator9into_iterCseQnTXJ2gVbo_4main(ptr sret([24 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #0 !guid !19 {
start:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %self, i64 24, i1 false)
  ret void
}

; <u64 as core::iter::range::Step>::forward_overflowing
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i1 } @_RNvXsJ_NtNtCsiNekjdl96nZ_4core4iter5rangeyNtB5_4Step19forward_overflowingCseQnTXJ2gVbo_4main(i64 %start1, i64 %n) unnamed_addr #0 !guid !20 {
start:
  %_0.0 = add i64 %start1, %n
  %_0.1 = icmp ult i64 %_0.0, %start1
  %0 = insertvalue { i64, i1 } poison, i64 %_0.0, 0
  %1 = insertvalue { i64, i1 } %0, i1 %_0.1, 1
  ret { i64, i1 } %1
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCseQnTXJ2gVbo_4main() unnamed_addr #0 !guid !21 {
start:
  ret i8 0
}

; <core::ops::range::RangeInclusive<u64> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvXsd_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range14RangeInclusiveyENtNtNtB7_6traits8iterator8Iterator4nextCseQnTXJ2gVbo_4main(ptr align 8 %self) unnamed_addr #0 !guid !22 {
start:
  %_0 = alloca [16 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 16
  %1 = load i8, ptr %0, align 8
  %_10 = trunc nuw i8 %1 to i1
  br i1 %_10, label %bb6, label %bb7

bb7:                                              ; preds = %start
  %_13 = getelementptr inbounds i8, ptr %self, i64 8
  %_3.i = load i64, ptr %self, align 8
  %_4.i = load i64, ptr %_13, align 8
  %_0.i = icmp ule i64 %_3.i, %_4.i
  %_2 = xor i1 %_0.i, true
  br i1 %_2, label %bb1, label %bb2

bb6:                                              ; preds = %start
  br label %bb1

bb2:                                              ; preds = %bb7
  %_0.i1 = load i64, ptr %self, align 8
; call <u64 as core::iter::range::Step>::forward_overflowing
  %2 = call { i64, i1 } @_RNvXsJ_NtNtCsiNekjdl96nZ_4core4iter5rangeyNtB5_4Step19forward_overflowingCseQnTXJ2gVbo_4main(i64 %_0.i1, i64 1)
  %_5.0 = extractvalue { i64, i1 } %2, 0
  %_5.1 = extractvalue { i64, i1 } %2, 1
  %3 = getelementptr inbounds i8, ptr %self, i64 16
  %4 = zext i1 %_5.1 to i8
  store i8 %4, ptr %3, align 8
  %_8 = load i64, ptr %self, align 8
  store i64 %_5.0, ptr %self, align 8
  %5 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %_8, ptr %5, align 8
  store i64 1, ptr %_0, align 8
  br label %bb5

bb1:                                              ; preds = %bb6, %bb7
  store i64 0, ptr %_0, align 8
  br label %bb5

bb5:                                              ; preds = %bb1, %bb2
  %6 = load i64, ptr %_0, align 8
  %7 = getelementptr inbounds i8, ptr %_0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = insertvalue { i64, i64 } poison, i64 %6, 0
  %10 = insertvalue { i64, i64 } %9, i64 %8, 1
  ret { i64, i64 } %10
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseQnTXJ2gVbo_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseQnTXJ2gVbo_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseQnTXJ2gVbo_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i64 @sum_to(i64 %n) unnamed_addr #2 !guid !25 {
start:
  %_6 = alloca [16 x i8], align 8
  %iter = alloca [24 x i8], align 8
  %_4 = alloca [24 x i8], align 8
  %_3 = alloca [24 x i8], align 8
  %total = alloca [8 x i8], align 8
  store i64 0, ptr %total, align 8
; call <core::ops::range::RangeInclusive<u64>>::new
  call void @_RNvMs5_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusiveyE3newCseQnTXJ2gVbo_4main(ptr sret([24 x i8]) align 8 %_4, i64 1, i64 %n)
; call <core::ops::range::RangeInclusive<u64> as core::iter::traits::collect::IntoIterator>::into_iter
  call void @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_3ops5range14RangeInclusiveyENtB2_12IntoIterator9into_iterCseQnTXJ2gVbo_4main(ptr sret([24 x i8]) align 8 %_3, ptr align 8 %_4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %iter, ptr align 8 %_3, i64 24, i1 false)
  br label %bb3

bb3:                                              ; preds = %bb8, %start
; call <core::ops::range::RangeInclusive<u64> as core::iter::traits::iterator::Iterator>::next
  %0 = call { i64, i64 } @_RNvXsd_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range14RangeInclusiveyENtNtNtB7_6traits8iterator8Iterator4nextCseQnTXJ2gVbo_4main(ptr align 8 %iter)
  %1 = extractvalue { i64, i64 } %0, 0
  %2 = extractvalue { i64, i64 } %0, 1
  store i64 %1, ptr %_6, align 8
  %3 = getelementptr inbounds i8, ptr %_6, i64 8
  store i64 %2, ptr %3, align 8
  %_8 = load i64, ptr %_6, align 8
  %4 = getelementptr inbounds i8, ptr %_6, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = trunc nuw i64 %_8 to i1
  br i1 %6, label %bb6, label %bb7

bb6:                                              ; preds = %bb3
  %7 = getelementptr inbounds i8, ptr %_6, i64 8
  %i = load i64, ptr %7, align 8
  %8 = load i64, ptr %total, align 8
  %_10.0 = add i64 %8, %i
  %_10.1 = icmp ult i64 %_10.0, %8
  br i1 %_10.1, label %panic, label %bb8

bb7:                                              ; preds = %bb3
  %_0 = load i64, ptr %total, align 8
  ret i64 %_0

bb8:                                              ; preds = %bb6
  store i64 %_10.0, ptr %total, align 8
  br label %bb3

panic:                                            ; preds = %bb6
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_a104bdb56c409e70dd366fdc51eb14ce) #7
  unreachable

bb5:                                              ; No predecessors!
  unreachable
}

; <u64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #5

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !26 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECseQnTXJ2gVbo_4main(ptr @_RNvCseQnTXJ2gVbo_4main4main, i64 %2, ptr %1, i8 0)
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

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 2997338302346313578}
!1 = !{i64 220214476375867147}
!2 = !{i64 -4625507219933258801}
!3 = !{i64 3073640238998919309}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 7612624892251698574}
!10 = !{i64 7594972085067905348}
!11 = !{i64 5504573549129002269}
!12 = !{i64 4272316084215892054}
!13 = !{i64 1307508304291081}
!14 = !{i64 103663190765601021}
!15 = !{i64 6331950259235301131}
!16 = !{i64 -8932094698694206733}
!17 = !{i64 -1335073183574029797}
!18 = !{i64 3793407234529946123}
!19 = !{i64 2131369072469018920}
!20 = !{i64 2180601318590295574}
!21 = !{i64 -2195398373556503855}
!22 = !{i64 5679449066810231242}
!23 = !{i64 3067234578934577195}
!24 = !{i64 -8818938559684045574}
!25 = !{i64 -3533801889558273188}
!26 = !{i64 -2624081020897602054}
