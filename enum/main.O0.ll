; ModuleID = '60ol63uiq7fyqqj3otfsovzzj'
source_filename = "60ol63uiq7fyqqj3otfsovzzj"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%Shape = type { i32, [2 x i32] }
%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5a54W6ZDRzs_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5a54W6ZDRzs_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5a54W6ZDRzs_4main }>, align 8, !guid !0
@alloc_f6bcc9f73bde3629cb55cde6f6987e9f = private unnamed_addr constant [12 x i8] c"\07area = \C0\01\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_ed8fff396f01a4a134880898b6656066 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\11\00\00\00\1D\00\00\00" }>, align 8, !guid !3
@alloc_27c27b9f5bb447fd963cf5c040e7e146 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\12\00\00\00\1E\00\00\00" }>, align 8, !guid !4

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs5a54W6ZDRzs_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<12, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKjc_Kj1_ECs5a54W6ZDRzs_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !11 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs5a54W6ZDRzs_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<&main::Shape>
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRNtCs5a54W6ZDRzs_4main5ShapeEBF_(ptr align 4 %dummy) unnamed_addr #0 !guid !13 {
start:
  %_0 = alloca [8 x i8], align 8
  store ptr %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load ptr, ptr %_0, align 8
  ret ptr %0
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs5a54W6ZDRzs_4main(i32 %dummy) unnamed_addr #0 !guid !15 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5a54W6ZDRzs_4main(ptr %f) unnamed_addr #2 !guid !16 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5a54W6ZDRzs_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !14
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5a54W6ZDRzs_4main(ptr align 8 %_1) unnamed_addr #0 !guid !17 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5a54W6ZDRzs_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs5a54W6ZDRzs_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5a54W6ZDRzs_4main(ptr %_1) unnamed_addr #0 !guid !18 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5a54W6ZDRzs_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs5a54W6ZDRzs_4main4main() unnamed_addr #1 !guid !19 {
start:
  %_21 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %_18 = alloca [4 x i8], align 4
  %_10 = alloca [8 x i8], align 8
  %iter = alloca [16 x i8], align 8
  %_5 = alloca [12 x i8], align 4
  %_3 = alloca [12 x i8], align 4
  %_2 = alloca [12 x i8], align 4
  %shapes = alloca [36 x i8], align 4
  store i32 0, ptr %_2, align 4
; call core::hint::black_box::<u32>
  %_4 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs5a54W6ZDRzs_4main(i32 3)
  %0 = getelementptr inbounds i8, ptr %_3, i64 4
  store i32 %_4, ptr %0, align 4
  store i32 1, ptr %_3, align 4
; call core::hint::black_box::<u32>
  %_6 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs5a54W6ZDRzs_4main(i32 4)
  %1 = getelementptr inbounds i8, ptr %_5, i64 4
  store i32 %_6, ptr %1, align 4
  %2 = getelementptr inbounds i8, ptr %_5, i64 8
  store i32 5, ptr %2, align 4
  store i32 2, ptr %_5, align 4
  %3 = getelementptr inbounds nuw %Shape, ptr %shapes, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %3, ptr align 4 %_2, i64 12, i1 false)
  %4 = getelementptr inbounds nuw %Shape, ptr %shapes, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %4, ptr align 4 %_3, i64 12, i1 false)
  %5 = getelementptr inbounds nuw %Shape, ptr %shapes, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %_5, i64 12, i1 false)
; call <&[main::Shape; 3] as core::iter::traits::collect::IntoIterator>::into_iter
  %6 = call { ptr, ptr } @_RNvXsb_NtCsiNekjdl96nZ_4core5arrayRANtCs5a54W6ZDRzs_4main5Shapej3_NtNtNtNtB7_4iter6traits7collect12IntoIterator9into_iterBA_(ptr align 4 %shapes)
  %_7.0 = extractvalue { ptr, ptr } %6, 0
  %_7.1 = extractvalue { ptr, ptr } %6, 1
  store ptr %_7.0, ptr %iter, align 8
  %7 = getelementptr inbounds i8, ptr %iter, i64 8
  store ptr %_7.1, ptr %7, align 8
  br label %bb4

bb4:                                              ; preds = %bb7, %start
; call <core::slice::iter::Iter<main::Shape> as core::iter::traits::iterator::Iterator>::next
  %8 = call align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterNtCs5a54W6ZDRzs_4main5ShapeENtNtNtNtBa_4iter6traits8iterator8Iterator4nextBR_(ptr align 8 %iter)
  store ptr %8, ptr %_10, align 8
  %9 = load ptr, ptr %_10, align 8
  %10 = ptrtoint ptr %9 to i64
  %11 = icmp eq i64 %10, 0
  %_12 = select i1 %11, i64 0, i64 1
  %12 = trunc nuw i64 %_12 to i1
  br i1 %12, label %bb7, label %bb8

bb7:                                              ; preds = %bb4
  %s = load ptr, ptr %_10, align 8
; call core::hint::black_box::<&main::Shape>
  %_19 = call align 4 ptr @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRNtCs5a54W6ZDRzs_4main5ShapeEBF_(ptr align 4 %s)
  %13 = call i32 @area(ptr align 4 %_19)
  store i32 %13, ptr %_18, align 4
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs5a54W6ZDRzs_4main(ptr sret([16 x i8]) align 8 %_21, ptr align 4 %_18)
  %14 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %14, ptr align 8 %_21, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<12, 1>
  %15 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKjc_Kj1_ECs5a54W6ZDRzs_4main(ptr @alloc_f6bcc9f73bde3629cb55cde6f6987e9f, ptr align 8 %args)
  %_15.0 = extractvalue { ptr, ptr } %15, 0
  %_15.1 = extractvalue { ptr, ptr } %15, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_15.0, ptr %_15.1)
  br label %bb4

bb8:                                              ; preds = %bb4
  ret void

bb6:                                              ; No predecessors!
  unreachable
}

; <core::slice::iter::Iter<main::Shape> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterNtCs5a54W6ZDRzs_4main5ShapeENtNtNtNtBa_4iter6traits8iterator8Iterator4nextBR_(ptr align 8 %self) unnamed_addr #0 !guid !20 {
start:
  %_0 = alloca [8 x i8], align 8
  %ptr = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %end_or_len = load ptr, ptr %0, align 8
  br label %bb4

bb4:                                              ; preds = %start
  %_6 = icmp eq ptr %ptr, %end_or_len
  br i1 %_6, label %bb5, label %bb6

bb6:                                              ; preds = %bb4
  %_16 = getelementptr inbounds nuw %Shape, ptr %ptr, i64 1
  store ptr %_16, ptr %self, align 8
  br label %bb7

bb5:                                              ; preds = %bb4
  store ptr null, ptr %_0, align 8
  br label %bb8

bb7:                                              ; preds = %bb6
  store ptr %ptr, ptr %_0, align 8
  br label %bb9

bb9:                                              ; preds = %bb8, %bb7
  %1 = load ptr, ptr %_0, align 8
  ret ptr %1

bb8:                                              ; preds = %bb5
  br label %bb9

bb1:                                              ; No predecessors!
  unreachable

bb2:                                              ; No predecessors!
  unreachable

bb3:                                              ; No predecessors!
  unreachable

bb10:                                             ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable
}

; <&u32 as core::ops::arith::Mul>::mul
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvXs2t_NtNtCsiNekjdl96nZ_4core3ops5arithRmNtB6_3Mul3mulCs5a54W6ZDRzs_4main(ptr align 4 %self, ptr align 4 %other, ptr align 8 %0) unnamed_addr #0 !guid !21 {
start:
  %self1 = load i32, ptr %self, align 4
  %other2 = load i32, ptr %other, align 4
  %1 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %self1, i32 %other2)
  %_5.0 = extractvalue { i32, i1 } %1, 0
  %_5.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_5.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_5.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_mul_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 %0) #8
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs5a54W6ZDRzs_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <&[main::Shape; 3] as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: nonlazybind uwtable
define internal { ptr, ptr } @_RNvXsb_NtCsiNekjdl96nZ_4core5arrayRANtCs5a54W6ZDRzs_4main5Shapej3_NtNtNtNtB7_4iter6traits7collect12IntoIterator9into_iterBA_(ptr align 4 %self) unnamed_addr #1 !guid !23 {
start:
  %end_or_len = alloca [8 x i8], align 8
  br label %bb2

bb2:                                              ; preds = %start
  %_6 = getelementptr inbounds nuw %Shape, ptr %self, i64 3
  store ptr %_6, ptr %end_or_len, align 8
  br label %bb3

bb3:                                              ; preds = %bb2
  %_0.1 = load ptr, ptr %end_or_len, align 8
  %0 = insertvalue { ptr, ptr } poison, ptr %self, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %_0.1, 1
  ret { ptr, ptr } %1

bb1:                                              ; No predecessors!
  unreachable
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5a54W6ZDRzs_4main(ptr %_1) unnamed_addr #0 !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5a54W6ZDRzs_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !25 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5a54W6ZDRzs_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @area(ptr align 4 %s) unnamed_addr #2 !guid !26 {
start:
  %_0 = alloca [4 x i8], align 4
  %0 = load i32, ptr %s, align 4
  %_2 = zext i32 %0 to i64
  switch i64 %_2, label %bb1 [
    i64 0, label %bb4
    i64 1, label %bb3
    i64 2, label %bb2
  ]

bb1:                                              ; preds = %start
  unreachable

bb4:                                              ; preds = %start
  store i32 0, ptr %_0, align 4
  br label %bb5

bb3:                                              ; preds = %start
  %a = getelementptr inbounds i8, ptr %s, i64 4
; call <&u32 as core::ops::arith::Mul>::mul
  %1 = call i32 @_RNvXs2t_NtNtCsiNekjdl96nZ_4core3ops5arithRmNtB6_3Mul3mulCs5a54W6ZDRzs_4main(ptr align 4 %a, ptr align 4 %a, ptr align 8 @alloc_ed8fff396f01a4a134880898b6656066)
  store i32 %1, ptr %_0, align 4
  br label %bb5

bb2:                                              ; preds = %start
  %w = getelementptr inbounds i8, ptr %s, i64 4
  %h = getelementptr inbounds i8, ptr %s, i64 8
; call <&u32 as core::ops::arith::Mul>::mul
  %2 = call i32 @_RNvXs2t_NtNtCsiNekjdl96nZ_4core3ops5arithRmNtB6_3Mul3mulCs5a54W6ZDRzs_4main(ptr align 4 %w, ptr align 4 %h, ptr align 8 @alloc_27c27b9f5bb447fd963cf5c040e7e146)
  store i32 %2, ptr %_0, align 4
  br label %bb5

bb5:                                              ; preds = %bb2, %bb3, %bb4
  %3 = load i32, ptr %_0, align 4
  ret i32 %3
}

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32) #4

; core::panicking::panic_const::panic_const_mul_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8) unnamed_addr #5

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !27 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs5a54W6ZDRzs_4main(ptr @_RNvCs5a54W6ZDRzs_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 -6066165142410375092}
!1 = !{i64 -4176759229849043095}
!2 = !{i64 8859418377386785991}
!3 = !{i64 -7506939481333290279}
!4 = !{i64 -7651346286208847655}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 7849478430750442293}
!11 = !{i64 1533835675791459938}
!12 = !{i64 3698567610689559533}
!13 = !{i64 -6966275624816712071}
!14 = !{i64 1308182614156710}
!15 = !{i64 -9219781678476216113}
!16 = !{i64 3221981204324779338}
!17 = !{i64 -2228225147602922753}
!18 = !{i64 4634202871251072233}
!19 = !{i64 2662230111202504804}
!20 = !{i64 -7925237896840585880}
!21 = !{i64 -7303440168584510840}
!22 = !{i64 -1993154324986121390}
!23 = !{i64 4576940859191387608}
!24 = !{i64 6639823059943856505}
!25 = !{i64 7879570909075078781}
!26 = !{i64 -2375626347278532021}
!27 = !{i64 -2624081020897602054}
