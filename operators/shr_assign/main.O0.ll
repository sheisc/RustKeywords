; ModuleID = '0r15zsyh4da1dmuhlier0uoac'
source_filename = "0r15zsyh4da1dmuhlier0uoac"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5oe0KCnaIEo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5oe0KCnaIEo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5oe0KCnaIEo_4main }>, align 8, !guid !0
@alloc_d390b165dba796acfdbac0a7251697aa = private unnamed_addr constant [32 x i8] c"\07v[1] = \C3 \00\80i\0A\00\06, b = \C3 \00\80i\0A\00\01\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_361915a9124061409035f6a80af33ebb = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\13\00\00\00\09\00\00\00" }>, align 8, !guid !3
@alloc_9019da78d8b73a6ff9f6d43bc7bee5a1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0A\00\00\00\05\00\00\00" }>, align 8, !guid !4

; <core::fmt::rt::Argument>::new_binary::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument10new_binaryhECs5oe0KCnaIEo_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsa_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_6Binary3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<32, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj20_Kj2_ECs5oe0KCnaIEo_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !11 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs5oe0KCnaIEo_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECs5oe0KCnaIEo_4main(i8 %dummy) unnamed_addr #0 !guid !13 {
start:
  %_0 = alloca [1 x i8], align 1
  store i8 %dummy, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i8, ptr %_0, align 1
  ret i8 %0
}

; core::hint::black_box::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECs5oe0KCnaIEo_4main(i64 %dummy) unnamed_addr #0 !guid !15 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs5oe0KCnaIEo_4main(i32 %dummy) unnamed_addr #0 !guid !16 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5oe0KCnaIEo_4main(ptr %f) unnamed_addr #2 !guid !17 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5oe0KCnaIEo_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !14
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5oe0KCnaIEo_4main(ptr align 8 %_1) unnamed_addr #0 !guid !18 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5oe0KCnaIEo_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs5oe0KCnaIEo_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5oe0KCnaIEo_4main(ptr %_1) unnamed_addr #0 !guid !19 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5oe0KCnaIEo_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs5oe0KCnaIEo_4main4main() unnamed_addr #1 !guid !20 {
start:
  %_20 = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %b = alloca [1 x i8], align 1
  %v = alloca [4 x i8], align 1
  %0 = getelementptr inbounds nuw i8, ptr %v, i64 0
  store i8 -16, ptr %0, align 1
  %1 = getelementptr inbounds nuw i8, ptr %v, i64 1
  store i8 12, ptr %1, align 1
  %2 = getelementptr inbounds nuw i8, ptr %v, i64 2
  store i8 0, ptr %2, align 1
  %3 = getelementptr inbounds nuw i8, ptr %v, i64 3
  store i8 0, ptr %3, align 1
; call core::hint::black_box::<usize>
  %_4 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECs5oe0KCnaIEo_4main(i64 1)
; call core::hint::black_box::<u32>
  %_5 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs5oe0KCnaIEo_4main(i32 3)
  call void @shr_assign_u8(ptr %v, i64 %_4, i32 %_5)
; call core::hint::black_box::<u8>
  %_7 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECs5oe0KCnaIEo_4main(i8 12)
  store i8 %_7, ptr %b, align 1
; call core::hint::black_box::<u32>
  %_10 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs5oe0KCnaIEo_4main(i32 3)
  call void @shr_assign_bits(ptr %b, i32 %_10)
  %_14 = getelementptr inbounds nuw i8, ptr %v, i64 1
; call <core::fmt::rt::Argument>::new_binary::<u8>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument10new_binaryhECs5oe0KCnaIEo_4main(ptr sret([16 x i8]) align 8 %_19, ptr %_14)
; call <core::fmt::rt::Argument>::new_binary::<u8>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument10new_binaryhECs5oe0KCnaIEo_4main(ptr sret([16 x i8]) align 8 %_20, ptr %b)
  %4 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %4, ptr align 8 %_19, i64 16, i1 false)
  %5 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %5, ptr align 8 %_20, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<32, 2>
  %6 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj20_Kj2_ECs5oe0KCnaIEo_4main(ptr @alloc_d390b165dba796acfdbac0a7251697aa, ptr align 8 %args)
  %_12.0 = extractvalue { ptr, ptr } %6, 0
  %_12.1 = extractvalue { ptr, ptr } %6, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_12.0, ptr %_12.1)
  ret void
}

; <main::Bits as core::ops::bit::ShrAssign<u32>>::shr_assign
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXCs5oe0KCnaIEo_4mainNtB2_4BitsINtNtNtCsiNekjdl96nZ_4core3ops3bit9ShrAssignmE10shr_assign(ptr %self, i32 %rhs) unnamed_addr #1 !guid !21 {
start:
  %_3 = icmp ult i32 %rhs, 8
  br i1 %_3, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = load i8, ptr %self, align 1
  %1 = and i32 %rhs, 7
  %2 = trunc i32 %1 to i8
  %3 = lshr i8 %0, %2
  store i8 %3, ptr %self, align 1
  ret void

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_shr_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shr_overflow(ptr align 8 @alloc_361915a9124061409035f6a80af33ebb) #8
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs5oe0KCnaIEo_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5oe0KCnaIEo_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5oe0KCnaIEo_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5oe0KCnaIEo_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @shr_assign_bits(ptr %b, i32 %n) unnamed_addr #2 !guid !25 {
start:
; call <main::Bits as core::ops::bit::ShrAssign<u32>>::shr_assign
  call void @_RNvXCs5oe0KCnaIEo_4mainNtB2_4BitsINtNtNtCsiNekjdl96nZ_4core3ops3bit9ShrAssignmE10shr_assign(ptr %b, i32 %n)
  ret void
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @shr_assign_u8(ptr %v, i64 %i, i32 %n) unnamed_addr #2 !guid !26 {
start:
  %_4 = icmp ult i64 %i, 4
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %_5 = icmp ult i32 %n, 8
  br i1 %_5, label %bb2, label %panic1

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %i, i64 4, ptr align 8 @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #8
  unreachable

bb2:                                              ; preds = %bb1
  %0 = getelementptr inbounds nuw i8, ptr %v, i64 %i
  %1 = getelementptr inbounds nuw i8, ptr %v, i64 %i
  %2 = load i8, ptr %1, align 1
  %3 = and i32 %n, 7
  %4 = trunc i32 %3 to i8
  %5 = lshr i8 %2, %4
  store i8 %5, ptr %0, align 1
  ret void

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_shr_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shr_overflow(ptr align 8 @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #8
  unreachable
}

; <u8 as core::fmt::Binary>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsa_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_6Binary3fmt(ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; core::panicking::panic_const::panic_const_shr_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shr_overflow(ptr align 8) unnamed_addr #4

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; core::panicking::panic_bounds_check
; Function Attrs: cold minsize noinline noreturn nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64, i64, ptr align 8) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !27 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs5oe0KCnaIEo_4main(ptr @_RNvCs5oe0KCnaIEo_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold minsize noinline noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 -5759742274587836684}
!1 = !{i64 8296222213174531068}
!2 = !{i64 1591622615076312523}
!3 = !{i64 2764593608012956715}
!4 = !{i64 8814892344233075219}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 -8863591843879593846}
!11 = !{i64 5746180991949232962}
!12 = !{i64 -5448074102358603117}
!13 = !{i64 -6829845309483886791}
!14 = !{i64 1310257083361161}
!15 = !{i64 -2172476478181608693}
!16 = !{i64 7084921925611323691}
!17 = !{i64 -8401720595924939575}
!18 = !{i64 4199172934805793330}
!19 = !{i64 8158515266857248362}
!20 = !{i64 5933644231876086672}
!21 = !{i64 -6171239729976976254}
!22 = !{i64 7139595692447594464}
!23 = !{i64 7433924480960821256}
!24 = !{i64 -7983211352740805716}
!25 = !{i64 -8221538347014659396}
!26 = !{i64 -5627952303509532233}
!27 = !{i64 -2624081020897602054}
