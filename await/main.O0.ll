; ModuleID = '0tmfai18g7cjqzvmkrkov9sn0'
source_filename = "0tmfai18g7cjqzvmkrkov9sn0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCscSL8ULbSkA1_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscSL8ULbSkA1_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscSL8ULbSkA1_4main }>, align 8, !guid !0
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !1
@alloc_ffb46fc9a04af06acca9590831535b9c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\17\00\00\00)\00\00\00" }>, align 8, !guid !2
@alloc_a3abca32bf0d5af6d3c889ef394fe357 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\1A\00\00\00\05\00\00\00" }>, align 8, !guid !3
@alloc_b1b8e37f82fa746a483cc97918c4d9eb = private unnamed_addr constant <{ ptr, ptr, ptr, ptr }> <{ ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLE0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main, ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main, ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs0_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main, ptr @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs1_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main }>, align 8, !guid !4
@alloc_a238ee59ddf87c47479d2ff22bac5554 = private unnamed_addr constant [19 x i8] c"\C0\07 after \C0\07 polls\0A\00", align 1, !guid !5
@alloc_3aeff6de1c9dcd38a8e0733e41333b9f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00#\00\00\00\09\00\00\00" }>, align 8, !guid !6
@anon.6184b2f9b134721b43ad11a86701aa8e.0 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] zeroinitializer, [8 x i8] undef }>, align 8, !guid !7
@alloc_135cda72662f990f11dd8155be9f0067 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_b1b8e37f82fa746a483cc97918c4d9eb, [8 x i8] zeroinitializer }>, align 8, !guid !8

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECscSL8ULbSkA1_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !14 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECscSL8ULbSkA1_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !15 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<19, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj13_Kj2_ECscSL8ULbSkA1_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !16 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECscSL8ULbSkA1_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !17 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::pin::pin_new_unchecked_in_helper::<main::add_two::{closure#0}>
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RINvNtCsiNekjdl96nZ_4core3pin27pin_new_unchecked_in_helperNCNvCscSL8ULbSkA1_4main7add_two0EBY_(ptr align 4 %pinned) unnamed_addr #0 !guid !18 {
start:
  ret ptr %pinned
}

; core::ptr::drop_glue::<core::pin::PinMacroHelper<main::add_two::{closure#0}>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin14PinMacroHelperNCNvCscSL8ULbSkA1_4main7add_two0EEB17_(ptr align 4 %_1) unnamed_addr #1 !guid !19 {
start:
; call core::ptr::drop_glue::<main::add_two::{closure#0}>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCscSL8ULbSkA1_4main7add_two0EBF_(ptr align 4 %_1)
  ret void
}

; core::ptr::drop_glue::<main::add_two::{closure#0}>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCscSL8ULbSkA1_4main7add_two0EBF_(ptr align 4 %_1) unnamed_addr #1 !guid !20 {
start:
  %0 = getelementptr inbounds i8, ptr %_1, i64 16
  %1 = load i8, ptr %0, align 4
  %_46 = zext i8 %1 to i32
  switch i32 %_46, label %bb9 [
    i32 0, label %bb6
    i32 3, label %bb7
    i32 4, label %bb8
  ]

bb9:                                              ; preds = %start
  ret void

bb6:                                              ; preds = %start
  ret void

bb7:                                              ; preds = %start
  br label %bb3

bb8:                                              ; preds = %start
  br label %bb3

bb3:                                              ; preds = %bb8, %bb7
  ret void
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECscSL8ULbSkA1_4main(i32 %dummy) unnamed_addr #0 !guid !21 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !22
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECscSL8ULbSkA1_4main(ptr %f) unnamed_addr #2 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscSL8ULbSkA1_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !22
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscSL8ULbSkA1_4main(ptr align 8 %_1) unnamed_addr #0 !guid !24 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECscSL8ULbSkA1_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCscSL8ULbSkA1_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; main::add_two::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RNCNvCscSL8ULbSkA1_4main7add_two0B3_(ptr align 4 %_1, ptr align 8 %_2) unnamed_addr #0 personality ptr @rust_eh_personality !guid !25 {
start:
  %0 = alloca [16 x i8], align 8
  %_task_context = alloca [8 x i8], align 8
  %_17 = alloca [8 x i8], align 4
  %_6 = alloca [8 x i8], align 4
  %_0 = alloca [8 x i8], align 4
  store ptr %_2, ptr %_task_context, align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 16
  %2 = load i8, ptr %1, align 4
  %_28 = zext i8 %2 to i32
  switch i32 %_28, label %bb5 [
    i32 0, label %bb20
    i32 1, label %bb19
    i32 2, label %bb18
    i32 3, label %bb16
    i32 4, label %bb17
  ]

bb5:                                              ; preds = %start
  unreachable

bb20:                                             ; preds = %start
  %a = load i32, ptr %_1, align 4
  %3 = getelementptr inbounds i8, ptr %_1, i64 8
  %4 = getelementptr inbounds i8, ptr %_1, i64 4
  %5 = load i32, ptr %4, align 4
  store i32 %5, ptr %3, align 4
; invoke <main::YieldOnce as core::future::into_future::IntoFuture>::into_future
  %6 = invoke { i32, i1 } @_RNvXNtNtCsiNekjdl96nZ_4core6future11into_futureNtCscSL8ULbSkA1_4main9YieldOnceNtB2_10IntoFuture11into_futureBL_(i32 %a, i1 zeroext false)
          to label %bb1 unwind label %cleanup

bb19:                                             ; preds = %bb19, %start
  br i1 false, label %bb19, label %panic

bb18:                                             ; preds = %bb18, %start
  br i1 false, label %bb18, label %panic1

bb16:                                             ; preds = %start
  %_13 = load ptr, ptr %_task_context, align 8
  store ptr %_13, ptr %_task_context, align 8
  br label %bb2

bb17:                                             ; preds = %start
  %_24 = load ptr, ptr %_task_context, align 8
  store ptr %_24, ptr %_task_context, align 8
  br label %bb9

bb15:                                             ; preds = %cleanup
  %7 = getelementptr inbounds i8, ptr %_1, i64 16
  store i8 2, ptr %7, align 4
  %8 = load ptr, ptr %0, align 8
  %9 = getelementptr inbounds i8, ptr %0, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = insertvalue { ptr, i32 } poison, ptr %8, 0
  %12 = insertvalue { ptr, i32 } %11, i32 %10, 1
  resume { ptr, i32 } %12

cleanup:                                          ; preds = %panic2, %bb10, %bb7, %bb3, %bb20
  %13 = landingpad { ptr, i32 }
          cleanup
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  store ptr %14, ptr %0, align 8
  %16 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %15, ptr %16, align 8
  br label %bb15

bb1:                                              ; preds = %bb20
  %_4.0 = extractvalue { i32, i1 } %6, 0
  %_4.1 = extractvalue { i32, i1 } %6, 1
  %17 = getelementptr inbounds i8, ptr %_1, i64 20
  store i32 %_4.0, ptr %17, align 4
  %18 = getelementptr inbounds i8, ptr %17, i64 4
  %19 = zext i1 %_4.1 to i8
  store i8 %19, ptr %18, align 4
  br label %bb2

bb2:                                              ; preds = %bb16, %bb1
  %_8 = getelementptr inbounds i8, ptr %_1, i64 20
  br label %bb3

panic:                                            ; preds = %bb19
; call core::panicking::panic_const::panic_const_async_fn_resumed
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const28panic_const_async_fn_resumed(ptr align 8 @alloc_ffb46fc9a04af06acca9590831535b9c) #9
  unreachable

panic1:                                           ; preds = %bb18
; call core::panicking::panic_const::panic_const_async_fn_resumed_panic
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const34panic_const_async_fn_resumed_panic(ptr align 8 @alloc_ffb46fc9a04af06acca9590831535b9c) #9
  unreachable

bb3:                                              ; preds = %bb2
  %_10 = load ptr, ptr %_task_context, align 8
; invoke <main::YieldOnce as core::future::future::Future>::poll
  %20 = invoke { i32, i32 } @_RNvXCscSL8ULbSkA1_4mainNtB2_9YieldOnceNtNtNtCsiNekjdl96nZ_4core6future6future6Future4poll(ptr align 4 %_8, ptr align 8 %_10)
          to label %bb4 unwind label %cleanup

bb4:                                              ; preds = %bb3
  %21 = extractvalue { i32, i32 } %20, 0
  %22 = extractvalue { i32, i32 } %20, 1
  store i32 %21, ptr %_6, align 4
  %23 = getelementptr inbounds i8, ptr %_6, i64 4
  store i32 %22, ptr %23, align 4
  %24 = load i32, ptr %_6, align 4
  %25 = getelementptr inbounds i8, ptr %_6, i64 4
  %26 = load i32, ptr %25, align 4
  %_11 = zext i32 %24 to i64
  %27 = trunc nuw i64 %_11 to i1
  br i1 %27, label %bb6, label %bb7

bb6:                                              ; preds = %bb4
  store i32 1, ptr %_0, align 4
  %28 = getelementptr inbounds i8, ptr %_1, i64 16
  store i8 3, ptr %28, align 4
  %29 = load i32, ptr %_0, align 4
  %30 = getelementptr inbounds i8, ptr %_0, i64 4
  %31 = load i32, ptr %30, align 4
  %32 = insertvalue { i32, i32 } poison, i32 %29, 0
  %33 = insertvalue { i32, i32 } %32, i32 %31, 1
  ret { i32, i32 } %33

bb7:                                              ; preds = %bb4
  %34 = getelementptr inbounds i8, ptr %_6, i64 4
  %result = load i32, ptr %34, align 4
  %35 = getelementptr inbounds i8, ptr %_1, i64 12
  store i32 %result, ptr %35, align 4
  %36 = getelementptr inbounds i8, ptr %_1, i64 8
  %_16 = load i32, ptr %36, align 4
; invoke <main::YieldOnce as core::future::into_future::IntoFuture>::into_future
  %37 = invoke { i32, i1 } @_RNvXNtNtCsiNekjdl96nZ_4core6future11into_futureNtCscSL8ULbSkA1_4main9YieldOnceNtB2_10IntoFuture11into_futureBL_(i32 %_16, i1 zeroext false)
          to label %bb8 unwind label %cleanup

bb8:                                              ; preds = %bb7
  %_14.0 = extractvalue { i32, i1 } %37, 0
  %_14.1 = extractvalue { i32, i1 } %37, 1
  %38 = getelementptr inbounds i8, ptr %_1, i64 20
  store i32 %_14.0, ptr %38, align 4
  %39 = getelementptr inbounds i8, ptr %38, i64 4
  %40 = zext i1 %_14.1 to i8
  store i8 %40, ptr %39, align 4
  br label %bb9

bb9:                                              ; preds = %bb17, %bb8
  %_19 = getelementptr inbounds i8, ptr %_1, i64 20
  br label %bb10

bb10:                                             ; preds = %bb9
  %_21 = load ptr, ptr %_task_context, align 8
; invoke <main::YieldOnce as core::future::future::Future>::poll
  %41 = invoke { i32, i32 } @_RNvXCscSL8ULbSkA1_4mainNtB2_9YieldOnceNtNtNtCsiNekjdl96nZ_4core6future6future6Future4poll(ptr align 4 %_19, ptr align 8 %_21)
          to label %bb11 unwind label %cleanup

bb11:                                             ; preds = %bb10
  %42 = extractvalue { i32, i32 } %41, 0
  %43 = extractvalue { i32, i32 } %41, 1
  store i32 %42, ptr %_17, align 4
  %44 = getelementptr inbounds i8, ptr %_17, i64 4
  store i32 %43, ptr %44, align 4
  %45 = load i32, ptr %_17, align 4
  %46 = getelementptr inbounds i8, ptr %_17, i64 4
  %47 = load i32, ptr %46, align 4
  %_22 = zext i32 %45 to i64
  %48 = trunc nuw i64 %_22 to i1
  br i1 %48, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  store i32 1, ptr %_0, align 4
  %49 = getelementptr inbounds i8, ptr %_1, i64 16
  store i8 4, ptr %49, align 4
  %50 = load i32, ptr %_0, align 4
  %51 = getelementptr inbounds i8, ptr %_0, i64 4
  %52 = load i32, ptr %51, align 4
  %53 = insertvalue { i32, i32 } poison, i32 %50, 0
  %54 = insertvalue { i32, i32 } %53, i32 %52, 1
  ret { i32, i32 } %54

bb13:                                             ; preds = %bb11
  %55 = getelementptr inbounds i8, ptr %_17, i64 4
  %y = load i32, ptr %55, align 4
  %56 = getelementptr inbounds i8, ptr %_1, i64 12
  %_25 = load i32, ptr %56, align 4
  %_26.0 = add i32 %_25, %y
  %_26.1 = icmp ult i32 %_26.0, %_25
  br i1 %_26.1, label %panic2, label %bb14

bb14:                                             ; preds = %bb13
  %57 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %_26.0, ptr %57, align 4
  store i32 0, ptr %_0, align 4
  %58 = getelementptr inbounds i8, ptr %_1, i64 16
  store i8 1, ptr %58, align 4
  %59 = load i32, ptr %_0, align 4
  %60 = getelementptr inbounds i8, ptr %_0, i64 4
  %61 = load i32, ptr %60, align 4
  %62 = insertvalue { i32, i32 } poison, i32 %59, 0
  %63 = insertvalue { i32, i32 } %62, i32 %61, 1
  ret { i32, i32 } %63

panic2:                                           ; preds = %bb13
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_a3abca32bf0d5af6d3c889ef394fe357) #9
          to label %unreachable unwind label %cleanup

unreachable:                                      ; preds = %panic2
  unreachable
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLE0CscSL8ULbSkA1_4main(ptr %_1, ptr %_2) unnamed_addr #0 !guid !26 {
start:
  ret { ptr, ptr } { ptr @alloc_b1b8e37f82fa746a483cc97918c4d9eb, ptr null }
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#2}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs0_0CscSL8ULbSkA1_4main(ptr %_1, ptr %_2) unnamed_addr #0 !guid !27 {
start:
  ret void
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#3}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs1_0CscSL8ULbSkA1_4main(ptr %_1, ptr %_2) unnamed_addr #0 !guid !28 {
start:
  ret void
}

; <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#1}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs_0CscSL8ULbSkA1_4main(ptr %_1, ptr %_2) unnamed_addr #0 !guid !29 {
start:
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCscSL8ULbSkA1_4main(ptr %_1) unnamed_addr #0 !guid !30 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscSL8ULbSkA1_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCscSL8ULbSkA1_4main4main() unnamed_addr #1 personality ptr @rust_eh_personality !guid !31 {
start:
  %0 = alloca [16 x i8], align 8
  %_25 = alloca [16 x i8], align 8
  %_24 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %_11 = alloca [8 x i8], align 4
  %v = alloca [4 x i8], align 4
  %polls = alloca [4 x i8], align 4
  %cx = alloca [32 x i8], align 8
  %_3 = alloca [28 x i8], align 4
  %pinned = alloca [28 x i8], align 4
  %fut = alloca [8 x i8], align 8
; call core::hint::black_box::<u32>
  %_4 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECscSL8ULbSkA1_4main(i32 2)
; call core::hint::black_box::<u32>
  %_5 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECscSL8ULbSkA1_4main(i32 3)
  call void @add_two(ptr sret([28 x i8]) align 4 %_3, i32 %_4, i32 %_5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %pinned, ptr align 4 %_3, i64 28, i1 false)
; invoke core::pin::pin_new_unchecked_in_helper::<main::add_two::{closure#0}>
  %1 = invoke align 4 ptr @_RINvNtCsiNekjdl96nZ_4core3pin27pin_new_unchecked_in_helperNCNvCscSL8ULbSkA1_4main7add_two0EBY_(ptr align 4 %pinned)
          to label %bb4 unwind label %cleanup

bb18:                                             ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::pin::PinMacroHelper<main::add_two::{closure#0}>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin14PinMacroHelperNCNvCscSL8ULbSkA1_4main7add_two0EEB17_(ptr align 4 %pinned) #10
          to label %bb19 unwind label %terminate

cleanup:                                          ; preds = %bb7, %panic, %bb15, %bb14, %bb13, %bb10, %bb8, %bb5, %bb4, %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb18

bb4:                                              ; preds = %start
  store ptr %1, ptr %fut, align 8
; invoke <core::task::wake::Waker>::noop
  %_8 = invoke align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_5Waker4noopCscSL8ULbSkA1_4main()
          to label %bb5 unwind label %cleanup

bb5:                                              ; preds = %bb4
; invoke <core::task::wake::Context>::from_waker
  invoke void @_RNvMs0_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_7Context10from_wakerCscSL8ULbSkA1_4main(ptr sret([32 x i8]) align 8 %cx, ptr align 8 %_8)
          to label %bb6 unwind label %cleanup

bb6:                                              ; preds = %bb5
  store i32 1, ptr %polls, align 4
  br label %bb7

bb7:                                              ; preds = %bb12, %bb6
; invoke <&mut main::add_two::{closure#0} as core::ops::deref::DerefMut>::deref_mut
  %pointer.i2 = invoke align 4 ptr @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5derefQNCNvCscSL8ULbSkA1_4main7add_two0NtB5_8DerefMut9deref_mutBH_(ptr align 8 %fut)
          to label %_RNvMs5_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNCNvCscSL8ULbSkA1_4main7add_two0E6as_mutBJ_.exit unwind label %cleanup

_RNvMs5_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNCNvCscSL8ULbSkA1_4main7add_two0E6as_mutBJ_.exit: ; preds = %bb7
  br label %bb8

bb8:                                              ; preds = %_RNvMs5_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNCNvCscSL8ULbSkA1_4main7add_two0E6as_mutBJ_.exit
; invoke main::add_two::{closure#0}
  %6 = invoke { i32, i32 } @_RNCNvCscSL8ULbSkA1_4main7add_two0B3_(ptr align 4 %pointer.i2, ptr align 8 %cx)
          to label %bb9 unwind label %cleanup

bb9:                                              ; preds = %bb8
  %7 = extractvalue { i32, i32 } %6, 0
  %8 = extractvalue { i32, i32 } %6, 1
  store i32 %7, ptr %_11, align 4
  %9 = getelementptr inbounds i8, ptr %_11, i64 4
  store i32 %8, ptr %9, align 4
  %10 = load i32, ptr %_11, align 4
  %11 = getelementptr inbounds i8, ptr %_11, i64 4
  %12 = load i32, ptr %11, align 4
  %_15 = zext i32 %10 to i64
  %13 = trunc nuw i64 %_15 to i1
  br i1 %13, label %bb11, label %bb10

bb11:                                             ; preds = %bb9
  %14 = load i32, ptr %polls, align 4
  %15 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %14, i32 1)
  %_17.0 = extractvalue { i32, i1 } %15, 0
  %_17.1 = extractvalue { i32, i1 } %15, 1
  br i1 %_17.1, label %panic, label %bb12

bb10:                                             ; preds = %bb9
  %16 = getelementptr inbounds i8, ptr %_11, i64 4
  %v1 = load i32, ptr %16, align 4
  store i32 %v1, ptr %v, align 4
; invoke <core::fmt::rt::Argument>::new_display::<u32>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECscSL8ULbSkA1_4main(ptr sret([16 x i8]) align 8 %_24, ptr align 4 %v)
          to label %bb13 unwind label %cleanup

bb13:                                             ; preds = %bb10
; invoke <core::fmt::rt::Argument>::new_display::<i32>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECscSL8ULbSkA1_4main(ptr sret([16 x i8]) align 8 %_25, ptr align 4 %polls)
          to label %bb14 unwind label %cleanup

bb14:                                             ; preds = %bb13
  %17 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %17, ptr align 8 %_24, i64 16, i1 false)
  %18 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %18, ptr align 8 %_25, i64 16, i1 false)
; invoke <core::fmt::Arguments>::new::<19, 2>
  %19 = invoke { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj13_Kj2_ECscSL8ULbSkA1_4main(ptr @alloc_a238ee59ddf87c47479d2ff22bac5554, ptr align 8 %args)
          to label %bb15 unwind label %cleanup

bb15:                                             ; preds = %bb14
  %_19.0 = extractvalue { ptr, ptr } %19, 0
  %_19.1 = extractvalue { ptr, ptr } %19, 1
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_19.0, ptr %_19.1)
          to label %bb16 unwind label %cleanup

bb16:                                             ; preds = %bb15
; call core::ptr::drop_glue::<core::pin::PinMacroHelper<main::add_two::{closure#0}>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin14PinMacroHelperNCNvCscSL8ULbSkA1_4main7add_two0EEB17_(ptr align 4 %pinned)
  ret void

bb12:                                             ; preds = %bb11
  store i32 %_17.0, ptr %polls, align 4
  br label %bb7

panic:                                            ; preds = %bb11
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_3aeff6de1c9dcd38a8e0733e41333b9f) #9
          to label %unreachable unwind label %cleanup

unreachable:                                      ; preds = %panic
  unreachable

bb20:                                             ; No predecessors!
  unreachable

terminate:                                        ; preds = %bb18
  %20 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #11
  unreachable

bb19:                                             ; preds = %bb18
  %21 = load ptr, ptr %0, align 8
  %22 = getelementptr inbounds i8, ptr %0, i64 8
  %23 = load i32, ptr %22, align 8
  %24 = insertvalue { ptr, i32 } poison, ptr %21, 0
  %25 = insertvalue { ptr, i32 } %24, i32 %23, 1
  resume { ptr, i32 } %25
}

; <core::task::wake::Context>::from_waker
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMs0_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_7Context10from_wakerCscSL8ULbSkA1_4main(ptr sret([32 x i8]) align 8 %_0, ptr align 8 %waker) unnamed_addr #0 !guid !32 {
start:
  store ptr %waker, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %waker, ptr %0, align 8
  %1 = load ptr, ptr @anon.6184b2f9b134721b43ad11a86701aa8e.0, align 8
  %2 = load ptr, ptr getelementptr inbounds (i8, ptr @anon.6184b2f9b134721b43ad11a86701aa8e.0, i64 8), align 8
  %3 = getelementptr inbounds i8, ptr %_0, i64 16
  store ptr %1, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 8
  store ptr %2, ptr %4, align 8
  ret void
}

; <core::task::wake::Waker>::noop
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core4task4wakeNtB5_5Waker4noopCscSL8ULbSkA1_4main() unnamed_addr #0 !guid !33 {
start:
  ret ptr @alloc_135cda72662f990f11dd8155be9f0067
}

; <main::YieldOnce as core::future::future::Future>::poll
; Function Attrs: nonlazybind uwtable
define internal { i32, i32 } @_RNvXCscSL8ULbSkA1_4mainNtB2_9YieldOnceNtNtNtCsiNekjdl96nZ_4core6future6future6Future4poll(ptr align 4 %0, ptr align 8 %_2) unnamed_addr #1 !guid !34 {
start:
  %_0 = alloca [8 x i8], align 4
  %self = alloca [8 x i8], align 8
  store ptr %0, ptr %self, align 8
; call <core::pin::Pin<&mut main::YieldOnce> as core::ops::deref::Deref>::deref
  %_4 = call align 4 ptr @_RNvXsb_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNtCscSL8ULbSkA1_4main9YieldOnceENtNtNtB7_3ops5deref5Deref5derefBH_(ptr align 8 %self)
  %1 = getelementptr inbounds i8, ptr %_4, i64 4
  %2 = load i8, ptr %1, align 4
  %_3 = trunc nuw i8 %2 to i1
  br i1 %_3, label %bb2, label %bb4

bb4:                                              ; preds = %start
; call <core::pin::Pin<&mut main::YieldOnce> as core::ops::deref::DerefMut>::deref_mut
  %_9 = call align 4 ptr @_RNvXsc_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNtCscSL8ULbSkA1_4main9YieldOnceENtNtNtB7_3ops5deref8DerefMut9deref_mutBH_(ptr align 8 %self)
  %3 = getelementptr inbounds i8, ptr %_9, i64 4
  store i8 1, ptr %3, align 4
  store i32 1, ptr %_0, align 4
  br label %bb6

bb2:                                              ; preds = %start
; call <core::pin::Pin<&mut main::YieldOnce> as core::ops::deref::Deref>::deref
  %_7 = call align 4 ptr @_RNvXsb_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNtCscSL8ULbSkA1_4main9YieldOnceENtNtNtB7_3ops5deref5Deref5derefBH_(ptr align 8 %self)
  %_6 = load i32, ptr %_7, align 4
  %4 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %_6, ptr %4, align 4
  store i32 0, ptr %_0, align 4
  br label %bb6

bb6:                                              ; preds = %bb2, %bb4
  %5 = load i32, ptr %_0, align 4
  %6 = getelementptr inbounds i8, ptr %_0, i64 4
  %7 = load i32, ptr %6, align 4
  %8 = insertvalue { i32, i32 } poison, i32 %5, 0
  %9 = insertvalue { i32, i32 } %8, i32 %7, 1
  ret { i32, i32 } %9
}

; <main::YieldOnce as core::future::into_future::IntoFuture>::into_future
; Function Attrs: nonlazybind uwtable
define internal { i32, i1 } @_RNvXNtNtCsiNekjdl96nZ_4core6future11into_futureNtCscSL8ULbSkA1_4main9YieldOnceNtB2_10IntoFuture11into_futureBL_(i32 %self.0, i1 zeroext %self.1) unnamed_addr #1 !guid !35 {
start:
  %0 = insertvalue { i32, i1 } poison, i32 %self.0, 0
  %1 = insertvalue { i32, i1 } %0, i1 %self.1, 1
  ret { i32, i1 } %1
}

; <&mut main::YieldOnce as core::ops::deref::Deref>::deref
; Function Attrs: nonlazybind uwtable
define internal align 4 ptr @_RNvXs0_NtNtCsiNekjdl96nZ_4core3ops5derefQNtCscSL8ULbSkA1_4main9YieldOnceNtB5_5Deref5derefBF_(ptr align 8 %self) unnamed_addr #1 !guid !36 {
start:
  %_2 = load ptr, ptr %self, align 8
  ret ptr %_2
}

; <&mut main::add_two::{closure#0} as core::ops::deref::DerefMut>::deref_mut
; Function Attrs: nonlazybind uwtable
define internal align 4 ptr @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5derefQNCNvCscSL8ULbSkA1_4main7add_two0NtB5_8DerefMut9deref_mutBH_(ptr align 8 %self) unnamed_addr #1 !guid !37 {
start:
  %_0 = load ptr, ptr %self, align 8
  ret ptr %_0
}

; <&mut main::YieldOnce as core::ops::deref::DerefMut>::deref_mut
; Function Attrs: nonlazybind uwtable
define internal align 4 ptr @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5derefQNtCscSL8ULbSkA1_4main9YieldOnceNtB5_8DerefMut9deref_mutBF_(ptr align 8 %self) unnamed_addr #1 !guid !38 {
start:
  %_0 = load ptr, ptr %self, align 8
  ret ptr %_0
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCscSL8ULbSkA1_4main() unnamed_addr #0 !guid !39 {
start:
  ret i8 0
}

; <core::pin::Pin<&mut main::YieldOnce> as core::ops::deref::Deref>::deref
; Function Attrs: nonlazybind uwtable
define internal align 4 ptr @_RNvXsb_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNtCscSL8ULbSkA1_4main9YieldOnceENtNtNtB7_3ops5deref5Deref5derefBH_(ptr align 8 %self) unnamed_addr #1 !guid !40 {
start:
; call <&mut main::YieldOnce as core::ops::deref::Deref>::deref
  %pointer = call align 4 ptr @_RNvXs0_NtNtCsiNekjdl96nZ_4core3ops5derefQNtCscSL8ULbSkA1_4main9YieldOnceNtB5_5Deref5derefBF_(ptr align 8 %self)
  ret ptr %pointer
}

; <core::pin::Pin<&mut main::YieldOnce> as core::ops::deref::DerefMut>::deref_mut
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RNvXsc_NtCsiNekjdl96nZ_4core3pinINtB5_3PinQNtCscSL8ULbSkA1_4main9YieldOnceENtNtNtB7_3ops5deref8DerefMut9deref_mutBH_(ptr align 8 %self) unnamed_addr #0 !guid !41 {
start:
; call <&mut main::YieldOnce as core::ops::deref::DerefMut>::deref_mut
  %_0.i = call align 4 ptr @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5derefQNtCscSL8ULbSkA1_4main9YieldOnceNtB5_8DerefMut9deref_mutBF_(ptr align 8 %self)
  ret ptr %_0.i
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscSL8ULbSkA1_4main(ptr %_1) unnamed_addr #0 !guid !42 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCscSL8ULbSkA1_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !43 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CscSL8ULbSkA1_4main(ptr align 8 %_1)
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
define internal { ptr, ptr } @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLE0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !44 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#0}
  %2 = call { ptr, ptr } @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLE0CscSL8ULbSkA1_4main(ptr %_1, ptr %1)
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
define internal void @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs0_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !45 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#2}
  call void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs0_0CscSL8ULbSkA1_4main(ptr %_1, ptr %1)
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
define internal void @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs1_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !46 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#3}
  call void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs1_0CscSL8ULbSkA1_4main(ptr %_1, ptr %1)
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
define internal void @_RNvYNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB9_8RawWaker4NOOP6VTABLEs_0INtNtNtBd_3ops8function6FnOnceTPuEE9call_onceCscSL8ULbSkA1_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !47 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <core::task::wake::RawWaker>::NOOP::VTABLE::{closure#1}
  call void @_RNCNvNvMNtNtCsiNekjdl96nZ_4core4task4wakeNtB6_8RawWaker4NOOP6VTABLEs_0CscSL8ULbSkA1_4main(ptr %_1, ptr %1)
  br label %bb1

bb1:                                              ; preds = %start
  ret void

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @add_two(ptr sret([28 x i8]) align 4 %_0, i32 %a, i32 %b) unnamed_addr #2 !guid !48 {
start:
  store i32 %a, ptr %_0, align 4
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %b, ptr %0, align 4
  %1 = getelementptr inbounds i8, ptr %_0, i64 16
  store i8 0, ptr %1, align 4
  ret void
}

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; core::panicking::panic_const::panic_const_async_fn_resumed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const28panic_const_async_fn_resumed(ptr align 8) unnamed_addr #5

; core::panicking::panic_const::panic_const_async_fn_resumed_panic
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const34panic_const_async_fn_resumed_panic(ptr align 8) unnamed_addr #5

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #5

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #6

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #7

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #8 !guid !49 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECscSL8ULbSkA1_4main(ptr @_RNvCscSL8ULbSkA1_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nonlazybind "target-cpu"="x86-64" }
attributes #9 = { noreturn }
attributes #10 = { cold }
attributes #11 = { cold noreturn nounwind }

!llvm.module.flags = !{!9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = !{i64 -650913309626188815}
!1 = !{i64 4689701960503186788}
!2 = !{i64 -4033191430457718650}
!3 = !{i64 -2457686828491289436}
!4 = !{i64 5986310625696872479}
!5 = !{i64 -9009130181985483229}
!6 = !{i64 -7649221920389269989}
!7 = !{i64 8258022532513452067}
!8 = !{i64 1827467655422063904}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"PIE Level", i32 2}
!11 = !{i32 2, !"RtLibUseGOT", i32 1}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!14 = !{i64 -322062023545039721}
!15 = !{i64 -1522567968123439088}
!16 = !{i64 -2059500958519764540}
!17 = !{i64 -4619007392264292160}
!18 = !{i64 6636182022355325509}
!19 = !{i64 -4262292942162870657}
!20 = !{i64 -8488643623050593528}
!21 = !{i64 -5398880275023315129}
!22 = !{i64 5815785152096586}
!23 = !{i64 6983453271805970775}
!24 = !{i64 -6961421233138241326}
!25 = !{i64 -6664576316005575013}
!26 = !{i64 -2046217459382564920}
!27 = !{i64 -915796446711703089}
!28 = !{i64 -4958245039262956827}
!29 = !{i64 787679064939404828}
!30 = !{i64 -6901701220544895775}
!31 = !{i64 2439038515028629097}
!32 = !{i64 2800460429984068599}
!33 = !{i64 -809692122003986711}
!34 = !{i64 8091892695213572300}
!35 = !{i64 6907286288203829962}
!36 = !{i64 7210647940969701496}
!37 = !{i64 5124443292243254673}
!38 = !{i64 -6896749085820562348}
!39 = !{i64 -5501901835761493355}
!40 = !{i64 -7287484692186720412}
!41 = !{i64 -4968082926344333369}
!42 = !{i64 3209363517833803715}
!43 = !{i64 -6137553888966136409}
!44 = !{i64 -3404643634620896802}
!45 = !{i64 1159111483281684807}
!46 = !{i64 4757891563348710223}
!47 = !{i64 -3439321507471170645}
!48 = !{i64 1416643791049542043}
!49 = !{i64 -2624081020897602054}
