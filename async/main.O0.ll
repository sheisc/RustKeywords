; ModuleID = '5deqilbql9c4a44thc0rltakc'
source_filename = "5deqilbql9c4a44thc0rltakc"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs64DeK2DySwO_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs64DeK2DySwO_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs64DeK2DySwO_4main }>, align 8, !guid !0
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !1
@alloc_9893aa3e53777b860df8e2deaa7e1d71 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\05\00\00\00" }>, align 8, !guid !2
@alloc_00f99c0fb11fd20f948c50ad1c15450a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0B\00\00\00$\00\00\00" }>, align 8, !guid !3
@alloc_b1b8e37f82fa746a483cc97918c4d9eb = private unnamed_addr constant <{ ptr, ptr, ptr, ptr }> <{ ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLE0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main, ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main, ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs0_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main, ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs1_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main }>, align 8, !guid !4
@alloc_ea8ffaadca2218fa5bf8ac5507708019 = private unnamed_addr constant [21 x i8] c"\0Afuture is \C0\07 bytes\0A\00", align 1, !guid !5
@alloc_61247b90e1706a3f65e71312b599d3d1 = private unnamed_addr constant [4 x i8] c"\C0\01\0A\00", align 1, !guid !6
@anon.73db3cf0507432f2602e23bc5a614f01.0 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] zeroinitializer, [8 x i8] undef }>, align 8, !guid !7
@alloc_135cda72662f990f11dd8155be9f0067 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_b1b8e37f82fa746a483cc97918c4d9eb, [8 x i8] zeroinitializer }>, align 8, !guid !8

; main::block_on::<main::double::{closure#0}>
; Function Attrs: nonlazybind uwtable
define internal i64 @_RINvCs64DeK2DySwO_4main8block_onNCNvB2_6double0EB2_(ptr align 8 %fut) unnamed_addr #0 personality ptr @rust_eh_personality !guid !14 {
start:
  %0 = alloca [16 x i8], align 8
  %_7 = alloca [16 x i8], align 8
  %cx = alloca [32 x i8], align 8
  %pinned = alloca [16 x i8], align 8
  %fut1 = alloca [8 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %pinned, ptr align 8 %fut, i64 16, i1 false)
; invoke core::pin::pin_new_unchecked_in_helper::<main::double::{closure#0}>
  %1 = invoke align 8 ptr @_RINvNtCsiNekjdl96nZ_4core3pin27pin_new_unchecked_in_helperNCNvCs64DeK2DySwO_4main6double0EBY_(ptr align 8 %pinned)
          to label %bb1 unwind label %cleanup

bb8:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::pin::PinMacroHelper<main::double::{closure#0}>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin14PinMacroHelperNCNvCs64DeK2DySwO_4main6double0EEB17_(ptr align 8 %pinned) #9
          to label %bb9 unwind label %terminate

cleanup:                                          ; preds = %bb3, %bb4, %bb2, %bb1, %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb8

bb1:                                              ; preds = %start
  store ptr %1, ptr %fut1, align 8
; invoke <core::task::wake::Waker>::noop
  %_6 = invoke align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_5Waker4noopCs64DeK2DySwO_4main()
          to label %bb2 unwind label %cleanup

bb2:                                              ; preds = %bb1
; invoke <core::task::wake::Context>::from_waker
  invoke void @_RNvMs0_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_7Context10from_wakerCs64DeK2DySwO_4main(ptr sret([32 x i8]) align 8 %cx, ptr align 8 %_6)
          to label %bb11 unwind label %cleanup

bb11:                                             ; preds = %bb2
  br label %bb3

bb3:                                              ; preds = %bb5, %bb11
; invoke <&mut main::double::{closure#0} as core::ops::deref::DerefMut>::deref_mut
  %pointer.i2 = invoke align 8 ptr @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5derefQNCNvCs64DeK2DySwO_4main6double0NtB5_8DerefMut9deref_mutBH_(ptr align 8 %fut1)
          to label %_RNvMs5_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNCNvCs64DeK2DySwO_4main6double0E6as_mutBJ_.exit unwind label %cleanup

_RNvMs5_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNCNvCs64DeK2DySwO_4main6double0E6as_mutBJ_.exit: ; preds = %bb3
  br label %bb4

bb4:                                              ; preds = %_RNvMs5_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNCNvCs64DeK2DySwO_4main6double0E6as_mutBJ_.exit
; invoke main::double::{closure#0}
  %6 = invoke { i64, i64 } @_RNCNvCs64DeK2DySwO_4main6double0B3_(ptr align 8 %pointer.i2, ptr align 8 %cx)
          to label %bb5 unwind label %cleanup

bb5:                                              ; preds = %bb4
  %7 = extractvalue { i64, i64 } %6, 0
  %8 = extractvalue { i64, i64 } %6, 1
  store i64 %7, ptr %_7, align 8
  %9 = getelementptr inbounds i8, ptr %_7, i64 8
  store i64 %8, ptr %9, align 8
  %_11 = load i64, ptr %_7, align 8
  %10 = getelementptr inbounds i8, ptr %_7, i64 8
  %11 = load i64, ptr %10, align 8
  %12 = trunc nuw i64 %_11 to i1
  br i1 %12, label %bb3, label %bb6

bb6:                                              ; preds = %bb5
  %13 = getelementptr inbounds i8, ptr %_7, i64 8
  %v = load i64, ptr %13, align 8
; call core::ptr::drop_glue::<core::pin::PinMacroHelper<main::double::{closure#0}>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin14PinMacroHelperNCNvCs64DeK2DySwO_4main6double0EEB17_(ptr align 8 %pinned)
  ret i64 %v

bb10:                                             ; No predecessors!
  unreachable

terminate:                                        ; preds = %bb8
  %14 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #10
  unreachable

bb9:                                              ; preds = %bb8
  %15 = load ptr, ptr %0, align 8
  %16 = getelementptr inbounds i8, ptr %0, i64 8
  %17 = load i32, ptr %16, align 8
  %18 = insertvalue { ptr, i32 } poison, ptr %15, 0
  %19 = insertvalue { ptr, i32 } %18, i32 %17, 1
  resume { ptr, i32 } %19
}

; <core::fmt::rt::Argument>::new_display::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayjECs64DeK2DySwO_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #1 !guid !15 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<u64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayyECs64DeK2DySwO_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #1 !guid !16 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<21, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj15_Kj1_ECs64DeK2DySwO_4main(ptr %template, ptr align 8 %args) unnamed_addr #1 !guid !17 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; <core::fmt::Arguments>::new::<4, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj4_Kj1_ECs64DeK2DySwO_4main(ptr %template, ptr align 8 %args) unnamed_addr #1 !guid !18 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs64DeK2DySwO_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #0 !guid !19 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::mem::size_of_val::<main::double::{closure#0}>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core3mem11size_of_valNCNvCs64DeK2DySwO_4main6double0EBI_(ptr align 8 %val) unnamed_addr #1 !guid !20 {
start:
  ret i64 16
}

; core::pin::pin_new_unchecked_in_helper::<main::double::{closure#0}>
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 8 ptr @_RINvNtCsiNekjdl96nZ_4core3pin27pin_new_unchecked_in_helperNCNvCs64DeK2DySwO_4main6double0EBY_(ptr align 8 %pinned) unnamed_addr #1 !guid !21 {
start:
  ret ptr %pinned
}

; core::ptr::drop_glue::<core::pin::PinMacroHelper<main::double::{closure#0}>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin14PinMacroHelperNCNvCs64DeK2DySwO_4main6double0EEB17_(ptr align 8 %_1) unnamed_addr #0 !guid !22 {
start:
; call core::ptr::drop_glue::<main::double::{closure#0}>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCs64DeK2DySwO_4main6double0EBF_(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<main::double::{closure#0}>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCs64DeK2DySwO_4main6double0EBF_(ptr align 8 %_1) unnamed_addr #0 !guid !23 {
start:
  %0 = getelementptr inbounds i8, ptr %_1, i64 8
  %1 = load i8, ptr %0, align 8
  %_7 = zext i8 %1 to i32
  %2 = icmp eq i32 %_7, 0
  br i1 %2, label %bb2, label %bb3

bb2:                                              ; preds = %start
  ret void

bb3:                                              ; preds = %start
  ret void
}

; core::hint::black_box::<u64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxyECs64DeK2DySwO_4main(i64 %dummy) unnamed_addr #1 !guid !24 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !25
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs64DeK2DySwO_4main(ptr %f) unnamed_addr #2 !guid !26 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs64DeK2DySwO_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !25
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs64DeK2DySwO_4main(ptr align 8 %_1) unnamed_addr #1 !guid !27 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs64DeK2DySwO_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs64DeK2DySwO_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; main::double::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNCNvCs64DeK2DySwO_4main6double0B3_(ptr align 8 %_1, ptr align 8 %_2) unnamed_addr #1 personality ptr @rust_eh_personality !guid !28 {
start:
  %0 = alloca [16 x i8], align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %2 = load i8, ptr %1, align 8
  %_6 = zext i8 %2 to i32
  switch i32 %_6, label %bb5 [
    i32 0, label %bb6
    i32 1, label %bb4
    i32 2, label %bb3
  ]

bb5:                                              ; preds = %start
  unreachable

bb6:                                              ; preds = %start
  %x = load i64, ptr %_1, align 8
  %3 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %x, i64 2)
  %_4.0 = extractvalue { i64, i1 } %3, 0
  %_4.1 = extractvalue { i64, i1 } %3, 1
  br i1 %_4.1, label %panic, label %bb1

bb4:                                              ; preds = %bb4, %start
  br i1 false, label %bb4, label %panic1

bb3:                                              ; preds = %bb3, %start
  br i1 false, label %bb3, label %panic2

bb1:                                              ; preds = %bb6
  %4 = getelementptr inbounds i8, ptr %_1, i64 8
  store i8 1, ptr %4, align 8
  %5 = insertvalue { i64, i64 } { i64 0, i64 poison }, i64 %_4.0, 1
  ret { i64, i64 } %5

panic:                                            ; preds = %bb6
; invoke core::panicking::panic_const::panic_const_mul_overflow
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 @alloc_9893aa3e53777b860df8e2deaa7e1d71) #11
          to label %unreachable unwind label %cleanup

bb2:                                              ; preds = %cleanup
  %6 = getelementptr inbounds i8, ptr %_1, i64 8
  store i8 2, ptr %6, align 8
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = insertvalue { ptr, i32 } poison, ptr %7, 0
  %11 = insertvalue { ptr, i32 } %10, i32 %9, 1
  resume { ptr, i32 } %11

cleanup:                                          ; preds = %panic
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  store ptr %13, ptr %0, align 8
  %15 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %14, ptr %15, align 8
  br label %bb2

unreachable:                                      ; preds = %panic
  unreachable

panic1:                                           ; preds = %bb4
; call core::panicking::panic_const::panic_const_async_fn_resumed
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const28panic_const_async_fn_resumed(ptr align 8 @alloc_00f99c0fb11fd20f948c50ad1c15450a) #11
  unreachable

panic2:                                           ; preds = %bb3
; call core::panicking::panic_const::panic_const_async_fn_resumed_panic
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const34panic_const_async_fn_resumed_panic(ptr align 8 @alloc_00f99c0fb11fd20f948c50ad1c15450a) #11
  unreachable
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLE0Cs64DeK2DySwO_4main(ptr %_1, ptr %_2) unnamed_addr #1 !guid !29 {
start:
  ret { ptr, ptr } { ptr @alloc_b1b8e37f82fa746a483cc97918c4d9eb, ptr null }
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#2}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs0_0Cs64DeK2DySwO_4main(ptr %_1, ptr %_2) unnamed_addr #1 !guid !30 {
start:
  ret void
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#3}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs1_0Cs64DeK2DySwO_4main(ptr %_1, ptr %_2) unnamed_addr #1 !guid !31 {
start:
  ret void
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#1}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs_0Cs64DeK2DySwO_4main(ptr %_1, ptr %_2) unnamed_addr #1 !guid !32 {
start:
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs64DeK2DySwO_4main(ptr %_1) unnamed_addr #1 !guid !33 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs64DeK2DySwO_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs64DeK2DySwO_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !34 {
start:
  %0 = alloca [16 x i8], align 8
  %_25 = alloca [1 x i8], align 1
  %_20 = alloca [16 x i8], align 8
  %args1 = alloca [16 x i8], align 8
  %_18 = alloca [16 x i8], align 8
  %_17 = alloca [8 x i8], align 8
  %_10 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %_7 = alloca [8 x i8], align 8
  %fut = alloca [16 x i8], align 8
  store i8 0, ptr %_25, align 1
; call core::hint::black_box::<u64>
  %_2 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxyECs64DeK2DySwO_4main(i64 21)
  store i8 1, ptr %_25, align 1
  call void @double(ptr sret([16 x i8]) align 8 %fut, i64 %_2)
; invoke core::mem::size_of_val::<main::double::{closure#0}>
  %1 = invoke i64 @_RINvNtCsiNekjdl96nZ_4core3mem11size_of_valNCNvCs64DeK2DySwO_4main6double0EBI_(ptr align 8 %fut)
          to label %bb3 unwind label %cleanup

bb13:                                             ; preds = %cleanup
  %2 = load i8, ptr %_25, align 1
  %3 = trunc nuw i8 %2 to i1
  br i1 %3, label %bb12, label %bb11

cleanup:                                          ; preds = %bb9, %bb8, %bb7, %bb6, %bb5, %bb4, %bb3, %start
  %4 = landingpad { ptr, i32 }
          cleanup
  %5 = extractvalue { ptr, i32 } %4, 0
  %6 = extractvalue { ptr, i32 } %4, 1
  store ptr %5, ptr %0, align 8
  %7 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %6, ptr %7, align 8
  br label %bb13

bb3:                                              ; preds = %start
  store i64 %1, ptr %_7, align 8
; invoke <core::fmt::rt::Argument>::new_display::<usize>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayjECs64DeK2DySwO_4main(ptr sret([16 x i8]) align 8 %_10, ptr align 8 %_7)
          to label %bb4 unwind label %cleanup

bb4:                                              ; preds = %bb3
  %8 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %_10, i64 16, i1 false)
; invoke <core::fmt::Arguments>::new::<21, 1>
  %9 = invoke { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj15_Kj1_ECs64DeK2DySwO_4main(ptr @alloc_ea8ffaadca2218fa5bf8ac5507708019, ptr align 8 %args)
          to label %bb5 unwind label %cleanup

bb5:                                              ; preds = %bb4
  %_4.0 = extractvalue { ptr, ptr } %9, 0
  %_4.1 = extractvalue { ptr, ptr } %9, 1
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_4.0, ptr %_4.1)
          to label %bb6 unwind label %cleanup

bb6:                                              ; preds = %bb5
  store i8 0, ptr %_25, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_18, ptr align 8 %fut, i64 16, i1 false)
; invoke main::block_on::<main::double::{closure#0}>
  %10 = invoke i64 @_RINvCs64DeK2DySwO_4main8block_onNCNvB2_6double0EB2_(ptr align 8 %_18)
          to label %bb7 unwind label %cleanup

bb7:                                              ; preds = %bb6
  store i64 %10, ptr %_17, align 8
; invoke <core::fmt::rt::Argument>::new_display::<u64>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayyECs64DeK2DySwO_4main(ptr sret([16 x i8]) align 8 %_20, ptr align 8 %_17)
          to label %bb8 unwind label %cleanup

bb8:                                              ; preds = %bb7
  %11 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %_20, i64 16, i1 false)
; invoke <core::fmt::Arguments>::new::<4, 1>
  %12 = invoke { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj4_Kj1_ECs64DeK2DySwO_4main(ptr @alloc_61247b90e1706a3f65e71312b599d3d1, ptr align 8 %args1)
          to label %bb9 unwind label %cleanup

bb9:                                              ; preds = %bb8
  %_14.0 = extractvalue { ptr, ptr } %12, 0
  %_14.1 = extractvalue { ptr, ptr } %12, 1
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_14.0, ptr %_14.1)
          to label %bb10 unwind label %cleanup

bb10:                                             ; preds = %bb9
  store i8 0, ptr %_25, align 1
  ret void

bb11:                                             ; preds = %bb12, %bb13
  %13 = load ptr, ptr %0, align 8
  %14 = getelementptr inbounds i8, ptr %0, i64 8
  %15 = load i32, ptr %14, align 8
  %16 = insertvalue { ptr, i32 } poison, ptr %13, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17

bb12:                                             ; preds = %bb13
; invoke core::ptr::drop_glue::<main::double::{closure#0}>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCs64DeK2DySwO_4main6double0EBF_(ptr align 8 %fut) #9
          to label %bb11 unwind label %terminate

terminate:                                        ; preds = %bb12
  %18 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #10
  unreachable
}

; <core::task::wake::Context>::from_waker
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMs0_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_7Context10from_wakerCs64DeK2DySwO_4main(ptr sret([32 x i8]) align 8 %_0, ptr align 8 %waker) unnamed_addr #1 !guid !35 {
start:
  store ptr %waker, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %waker, ptr %0, align 8
  %1 = load ptr, ptr @anon.73db3cf0507432f2602e23bc5a614f01.0, align 8
  %2 = load ptr, ptr getelementptr inbounds (i8, ptr @anon.73db3cf0507432f2602e23bc5a614f01.0, i64 8), align 8
  %3 = getelementptr inbounds i8, ptr %_0, i64 16
  store ptr %1, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 8
  store ptr %2, ptr %4, align 8
  ret void
}

; <core::task::wake::Waker>::noop
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_5Waker4noopCs64DeK2DySwO_4main() unnamed_addr #1 !guid !36 {
start:
  ret ptr @alloc_135cda72662f990f11dd8155be9f0067
}

; <&mut main::double::{closure#0} as core::ops::deref::DerefMut>::deref_mut
; Function Attrs: nonlazybind uwtable
define internal align 8 ptr @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5derefQNCNvCs64DeK2DySwO_4main6double0NtB5_8DerefMut9deref_mutBH_(ptr align 8 %self) unnamed_addr #0 !guid !37 {
start:
  %_0 = load ptr, ptr %self, align 8
  ret ptr %_0
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs64DeK2DySwO_4main() unnamed_addr #1 !guid !38 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs64DeK2DySwO_4main(ptr %_1) unnamed_addr #1 !guid !39 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs64DeK2DySwO_4main(ptr %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !40 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs64DeK2DySwO_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <<core::task::wake::RawWaker>::NOOP::VTABLE::{closure#0} as core::ops::function::FnOnce<(*const (),)>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLE0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main(ptr %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !41 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#0}
  %2 = call { ptr, ptr } @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLE0Cs64DeK2DySwO_4main(ptr %_1, ptr %1)
  %_0.0 = extractvalue { ptr, ptr } %2, 0
  %_0.1 = extractvalue { ptr, ptr } %2, 1
  br label %bb1

bb1:                                              ; preds = %start
  %3 = insertvalue { ptr, ptr } poison, ptr %_0.0, 0
  %4 = insertvalue { ptr, ptr } %3, ptr %_0.1, 1
  ret { ptr, ptr } %4

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <<core::task::wake::RawWaker>::NOOP::VTABLE::{closure#2} as core::ops::function::FnOnce<(*const (),)>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs0_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main(ptr %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !42 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#2}
  call void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs0_0Cs64DeK2DySwO_4main(ptr %_1, ptr %1)
  br label %bb1

bb1:                                              ; preds = %start
  ret void

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <<core::task::wake::RawWaker>::NOOP::VTABLE::{closure#3} as core::ops::function::FnOnce<(*const (),)>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs1_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main(ptr %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !43 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#3}
  call void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs1_0Cs64DeK2DySwO_4main(ptr %_1, ptr %1)
  br label %bb1

bb1:                                              ; preds = %start
  ret void

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <<core::task::wake::RawWaker>::NOOP::VTABLE::{closure#1} as core::ops::function::FnOnce<(*const (),)>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCs64DeK2DySwO_4main(ptr %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !44 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#1}
  call void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs_0Cs64DeK2DySwO_4main(ptr %_1, ptr %1)
  br label %bb1

bb1:                                              ; preds = %start
  ret void

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @double(ptr sret([16 x i8]) align 8 %_0, i64 %x) unnamed_addr #2 !guid !45 {
start:
  store i64 %x, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i8 0, ptr %0, align 8
  ret void
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #5

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #0

; <u64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #0

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #6

; core::panicking::panic_const::panic_const_mul_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8) unnamed_addr #7

; core::panicking::panic_const::panic_const_async_fn_resumed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const28panic_const_async_fn_resumed(ptr align 8) unnamed_addr #7

; core::panicking::panic_const::panic_const_async_fn_resumed_panic
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const34panic_const_async_fn_resumed_panic(ptr align 8) unnamed_addr #7

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #0

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #8 !guid !46 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs64DeK2DySwO_4main(ptr @_RNvCs64DeK2DySwO_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nonlazybind "target-cpu"="x86-64" }
attributes #9 = { cold }
attributes #10 = { cold noreturn nounwind }
attributes #11 = { noreturn }

!llvm.module.flags = !{!9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = !{i64 -1914674951339888728}
!1 = !{i64 -7720074323742586566}
!2 = !{i64 -6595248406462698796}
!3 = !{i64 -4267291574513031045}
!4 = !{i64 4854388169164925010}
!5 = !{i64 -3515781459301253616}
!6 = !{i64 -5297110553778549300}
!7 = !{i64 -7182413640442358492}
!8 = !{i64 7830698081686002843}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"PIE Level", i32 2}
!11 = !{i32 2, !"RtLibUseGOT", i32 1}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!14 = !{i64 -673411898445944865}
!15 = !{i64 -2079030345049828034}
!16 = !{i64 7346141197064916858}
!17 = !{i64 7014578614368067721}
!18 = !{i64 4292296945651234858}
!19 = !{i64 8307633516690599332}
!20 = !{i64 7420735419450597843}
!21 = !{i64 3137119187967390840}
!22 = !{i64 6311242241224716589}
!23 = !{i64 7225729843634554559}
!24 = !{i64 -2060662945659557621}
!25 = !{i64 5814114409818053}
!26 = !{i64 -414439754883070431}
!27 = !{i64 4590662480187956813}
!28 = !{i64 7256312996233346488}
!29 = !{i64 -3460172235945660520}
!30 = !{i64 5214276521069328219}
!31 = !{i64 -5756562947127752142}
!32 = !{i64 2791193189885062693}
!33 = !{i64 1262294921777944170}
!34 = !{i64 9169292872137991156}
!35 = !{i64 7294274421723582184}
!36 = !{i64 1737218357475026825}
!37 = !{i64 681886268846340513}
!38 = !{i64 7877924977229055914}
!39 = !{i64 -703111009123983684}
!40 = !{i64 1747391844962240584}
!41 = !{i64 3169790224318224384}
!42 = !{i64 7612604283089862176}
!43 = !{i64 7980958764049879507}
!44 = !{i64 6163168618912592286}
!45 = !{i64 2767365732084600296}
!46 = !{i64 -2624081020897602054}
