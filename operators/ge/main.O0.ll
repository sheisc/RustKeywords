; ModuleID = '50hnzw47ap0zw4ahps347b9vb'
source_filename = "50hnzw47ap0zw4ahps347b9vb"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs9UiQbZWBfh0_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9UiQbZWBfh0_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9UiQbZWBfh0_4main }>, align 8, !guid !0
@alloc_bfc21ef980080322f96a03be87737cde = private unnamed_addr constant [14 x i8] c"\C0\04 >= \C0\02: \C0\01\0A\00", align 1, !guid !1
@alloc_70d2b08008c40d20a50f785ec8738bc4 = private unnamed_addr constant [33 x i8] c"\0CNaN >= NaN: \C0\0E, 1.0 >= NaN: \C0\01\0A\00", align 1, !guid !2
@alloc_787098e2bac781089ffac5eb1ea54b74 = private unnamed_addr constant [13 x i8] c"\08p >= q: \C0\01\0A\00", align 1, !guid !3
@alloc_4369f093c858d74e1bdbb16eb95ab71a = private unnamed_addr constant [23 x i8] c"\12(a >= b) == true: \C0\01\0A\00", align 1, !guid !4

; <core::fmt::rt::Argument>::new_display::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !11 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<23, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj17_Kj1_ECs9UiQbZWBfh0_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !12 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; <core::fmt::Arguments>::new::<33, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj21_Kj2_ECs9UiQbZWBfh0_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !13 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; <core::fmt::Arguments>::new::<13, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKjd_Kj1_ECs9UiQbZWBfh0_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !14 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; <core::fmt::Arguments>::new::<14, 3>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKje_Kj3_ECs9UiQbZWBfh0_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !15 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs9UiQbZWBfh0_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !16 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<f64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal double @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxdECs9UiQbZWBfh0_4main(double %dummy) unnamed_addr #0 !guid !17 {
start:
  %_0 = alloca [8 x i8], align 8
  store double %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !18
  %0 = load double, ptr %_0, align 8
  ret double %0
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs9UiQbZWBfh0_4main(i32 %dummy) unnamed_addr #0 !guid !19 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !18
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9UiQbZWBfh0_4main(ptr %f) unnamed_addr #2 !guid !20 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs9UiQbZWBfh0_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !18
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9UiQbZWBfh0_4main(ptr align 8 %_1) unnamed_addr #0 !guid !21 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9UiQbZWBfh0_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs9UiQbZWBfh0_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs9UiQbZWBfh0_4main(ptr %_1) unnamed_addr #0 !guid !22 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs9UiQbZWBfh0_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs9UiQbZWBfh0_4main4main() unnamed_addr #1 !guid !23 {
start:
  %_54 = alloca [16 x i8], align 8
  %args4 = alloca [16 x i8], align 8
  %_51 = alloca [1 x i8], align 1
  %_44 = alloca [16 x i8], align 8
  %args3 = alloca [16 x i8], align 8
  %_40 = alloca [1 x i8], align 1
  %_33 = alloca [16 x i8], align 8
  %_32 = alloca [16 x i8], align 8
  %args2 = alloca [32 x i8], align 8
  %_30 = alloca [1 x i8], align 1
  %_28 = alloca [1 x i8], align 1
  %_21 = alloca [16 x i8], align 8
  %_20 = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %args1 = alloca [48 x i8], align 8
  %_15 = alloca [1 x i8], align 1
  %args = alloca [24 x i8], align 8
  %q = alloca [8 x i8], align 4
  %p = alloca [8 x i8], align 4
  %b = alloca [4 x i8], align 4
  %a = alloca [4 x i8], align 4
; call core::hint::black_box::<i32>
  %_4 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs9UiQbZWBfh0_4main(i32 1)
; call core::hint::black_box::<i32>
  %_5 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs9UiQbZWBfh0_4main(i32 2)
  store i32 %_4, ptr %a, align 4
  store i32 %_5, ptr %b, align 4
; call core::hint::black_box::<f64>
  %nan = call double @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxdECs9UiQbZWBfh0_4main(double +qnan)
; call core::hint::black_box::<i32>
  %_8 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs9UiQbZWBfh0_4main(i32 1)
  store i32 %_8, ptr %p, align 4
  %0 = getelementptr inbounds i8, ptr %p, i64 4
  store i32 5, ptr %0, align 4
; call core::hint::black_box::<i32>
  %_10 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs9UiQbZWBfh0_4main(i32 7)
  store i32 1, ptr %q, align 4
  %1 = getelementptr inbounds i8, ptr %q, i64 4
  store i32 %_10, ptr %1, align 4
  %2 = load i32, ptr %a, align 4
  %3 = load i32, ptr %b, align 4
  %4 = call zeroext i1 @ge_i32(i32 %2, i32 %3)
  %5 = zext i1 %4 to i8
  store i8 %5, ptr %_15, align 1
  store ptr %_15, ptr %args, align 8
  %6 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %a, ptr %6, align 8
  %7 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %b, ptr %7, align 8
  %8 = getelementptr inbounds i8, ptr %args, i64 8
  %_57 = load ptr, ptr %8, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_19, ptr align 4 %_57)
  %9 = getelementptr inbounds i8, ptr %args, i64 16
  %_58 = load ptr, ptr %9, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_20, ptr align 4 %_58)
  %_59 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_21, ptr %_59)
  %10 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 %_19, i64 16, i1 false)
  %11 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %_20, i64 16, i1 false)
  %12 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %12, ptr align 8 %_21, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<14, 3>
  %13 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKje_Kj3_ECs9UiQbZWBfh0_4main(ptr @alloc_bfc21ef980080322f96a03be87737cde, ptr align 8 %args1)
  %_12.0 = extractvalue { ptr, ptr } %13, 0
  %_12.1 = extractvalue { ptr, ptr } %13, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_12.0, ptr %_12.1)
  %14 = call zeroext i1 @ge_f64(double %nan, double %nan)
  %15 = zext i1 %14 to i8
  store i8 %15, ptr %_28, align 1
  %16 = call zeroext i1 @ge_f64(double 1.000000e+00, double %nan)
  %17 = zext i1 %16 to i8
  store i8 %17, ptr %_30, align 1
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_32, ptr %_28)
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_33, ptr %_30)
  %18 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args2, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %18, ptr align 8 %_32, i64 16, i1 false)
  %19 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args2, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %19, ptr align 8 %_33, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<33, 2>
  %20 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj21_Kj2_ECs9UiQbZWBfh0_4main(ptr @alloc_70d2b08008c40d20a50f785ec8738bc4, ptr align 8 %args2)
  %_25.0 = extractvalue { ptr, ptr } %20, 0
  %_25.1 = extractvalue { ptr, ptr } %20, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_25.0, ptr %_25.1)
  %21 = call zeroext i1 @ge_point(ptr align 4 %p, ptr align 4 %q)
  %22 = zext i1 %21 to i8
  store i8 %22, ptr %_40, align 1
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_44, ptr %_40)
  %23 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args3, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %23, ptr align 8 %_44, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<13, 1>
  %24 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKjd_Kj1_ECs9UiQbZWBfh0_4main(ptr @alloc_787098e2bac781089ffac5eb1ea54b74, ptr align 8 %args3)
  %_37.0 = extractvalue { ptr, ptr } %24, 0
  %_37.1 = extractvalue { ptr, ptr } %24, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_37.0, ptr %_37.1)
  %25 = load i32, ptr %a, align 4
  %26 = load i32, ptr %b, align 4
  %_52 = icmp sge i32 %25, %26
  %27 = zext i1 %_52 to i8
  store i8 %27, ptr %_51, align 1
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECs9UiQbZWBfh0_4main(ptr sret([16 x i8]) align 8 %_54, ptr %_51)
  %28 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args4, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %28, ptr align 8 %_54, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<23, 1>
  %29 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj17_Kj1_ECs9UiQbZWBfh0_4main(ptr @alloc_4369f093c858d74e1bdbb16eb95ab71a, ptr align 8 %args4)
  %_48.0 = extractvalue { ptr, ptr } %29, 0
  %_48.1 = extractvalue { ptr, ptr } %29, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_48.0, ptr %_48.1)
  ret void
}

; <main::Point as core::cmp::PartialOrd>::partial_cmp
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXs1_Cs9UiQbZWBfh0_4mainNtB5_5PointNtNtCsiNekjdl96nZ_4core3cmp10PartialOrd11partial_cmpB5_(ptr align 4 %self, ptr align 4 %other) unnamed_addr #0 !guid !24 {
start:
; call <main::Point as core::cmp::Ord>::cmp
  %_3 = call i8 @_RNvXs2_Cs9UiQbZWBfh0_4mainNtB5_5PointNtNtCsiNekjdl96nZ_4core3cmp3Ord3cmpB5_(ptr align 4 %self, ptr align 4 %other)
  ret i8 %_3
}

; <i32 as core::cmp::Ord>::cmp
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXs1d_NtNtCsiNekjdl96nZ_4core3cmp5implslNtB8_3Ord3cmpCs9UiQbZWBfh0_4main(ptr align 4 %self, ptr align 4 %other) unnamed_addr #0 !guid !25 {
start:
  %_3 = load i32, ptr %self, align 4
  %_4 = load i32, ptr %other, align 4
  %_0 = call i8 @llvm.scmp.i8.i32(i32 %_3, i32 %_4)
  ret i8 %_0
}

; <main::Point as core::cmp::Ord>::cmp
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXs2_Cs9UiQbZWBfh0_4mainNtB5_5PointNtNtCsiNekjdl96nZ_4core3cmp3Ord3cmpB5_(ptr align 4 %self, ptr align 4 %other) unnamed_addr #0 !guid !26 {
start:
  %_0 = alloca [1 x i8], align 1
; call <i32 as core::cmp::Ord>::cmp
  %cmp = call i8 @_RNvXs1d_NtNtCsiNekjdl96nZ_4core3cmp5implslNtB8_3Ord3cmpCs9UiQbZWBfh0_4main(ptr align 4 %self, ptr align 4 %other)
  %0 = icmp eq i8 %cmp, 0
  br i1 %0, label %bb3, label %bb2

bb3:                                              ; preds = %start
  %_7 = getelementptr inbounds i8, ptr %self, i64 4
  %_8 = getelementptr inbounds i8, ptr %other, i64 4
; call <i32 as core::cmp::Ord>::cmp
  %1 = call i8 @_RNvXs1d_NtNtCsiNekjdl96nZ_4core3cmp5implslNtB8_3Ord3cmpCs9UiQbZWBfh0_4main(ptr align 4 %_7, ptr align 4 %_8)
  store i8 %1, ptr %_0, align 1
  br label %bb4

bb2:                                              ; preds = %start
  store i8 %cmp, ptr %_0, align 1
  br label %bb4

bb4:                                              ; preds = %bb2, %bb3
  %2 = load i8, ptr %_0, align 1
  ret i8 %2
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs9UiQbZWBfh0_4main() unnamed_addr #0 !guid !27 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs9UiQbZWBfh0_4main(ptr %_1) unnamed_addr #0 !guid !28 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs9UiQbZWBfh0_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !29 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9UiQbZWBfh0_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <main::Point as core::cmp::PartialOrd>::ge
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvYNtCs9UiQbZWBfh0_4main5PointNtNtCsiNekjdl96nZ_4core3cmp10PartialOrd2geB4_(ptr align 4 %self, ptr align 4 %other) unnamed_addr #0 !guid !30 {
start:
  %self1 = alloca [1 x i8], align 1
  %_0 = alloca [1 x i8], align 1
; call <main::Point as core::cmp::PartialOrd>::partial_cmp
  %0 = call i8 @_RNvXs1_Cs9UiQbZWBfh0_4mainNtB5_5PointNtNtCsiNekjdl96nZ_4core3cmp10PartialOrd11partial_cmpB5_(ptr align 4 %self, ptr align 4 %other)
  store i8 %0, ptr %self1, align 1
  %1 = load i8, ptr %self1, align 1
  %2 = icmp eq i8 %1, -2
  %_4 = select i1 %2, i64 0, i64 1
  %3 = trunc nuw i64 %_4 to i1
  br i1 %3, label %bb4, label %bb5

bb4:                                              ; preds = %start
  %x = load i8, ptr %self1, align 1
  %4 = icmp sge i8 %x, 0
  %5 = zext i1 %4 to i8
  store i8 %5, ptr %_0, align 1
  br label %bb2

bb5:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb2

bb2:                                              ; preds = %bb4, %bb5
  %6 = load i8, ptr %_0, align 1
  %7 = trunc nuw i8 %6 to i1
  ret i1 %7

bb3:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @ge_f64(double %a, double %b) unnamed_addr #2 !guid !31 {
start:
  %_0 = fcmp oge double %a, %b
  ret i1 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @ge_i32(i32 %a, i32 %b) unnamed_addr #2 !guid !32 {
start:
  %_0 = icmp sge i32 %a, %b
  ret i1 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @ge_point(ptr align 4 %a, ptr align 4 %b) unnamed_addr #2 !guid !33 {
start:
; call <main::Point as core::cmp::PartialOrd>::ge
  %_0 = call zeroext i1 @_RNvYNtCs9UiQbZWBfh0_4main5PointNtNtCsiNekjdl96nZ_4core3cmp10PartialOrd2geB4_(ptr align 4 %a, ptr align 4 %b)
  ret i1 %_0
}

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i8 -1, 2) i8 @llvm.scmp.i8.i32(i32, i32) #4

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !34 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs9UiQbZWBfh0_4main(ptr @_RNvCs9UiQbZWBfh0_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "target-cpu"="x86-64" }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 4101275294066583439}
!1 = !{i64 7335532350693406778}
!2 = !{i64 -7409909297224795414}
!3 = !{i64 7918071006898894956}
!4 = !{i64 6449894354521096119}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 -2697368633830660418}
!11 = !{i64 -5248312133902100594}
!12 = !{i64 7726105036783011118}
!13 = !{i64 -5448865001162308488}
!14 = !{i64 -2889827991264187751}
!15 = !{i64 8928582771848931229}
!16 = !{i64 -8306853473532313761}
!17 = !{i64 -168642642287475914}
!18 = !{i64 1311103191918670}
!19 = !{i64 -5171697142479967492}
!20 = !{i64 -8853580151638177522}
!21 = !{i64 3744080851298807696}
!22 = !{i64 -172108109842210667}
!23 = !{i64 3669833664608275859}
!24 = !{i64 5114646399912688766}
!25 = !{i64 1541834674414003420}
!26 = !{i64 963631031159233443}
!27 = !{i64 3511286339045348649}
!28 = !{i64 -7731731319079396760}
!29 = !{i64 5772130369229996920}
!30 = !{i64 4800385027550194796}
!31 = !{i64 -866747324405231264}
!32 = !{i64 5448923371797412893}
!33 = !{i64 -5789391744420316998}
!34 = !{i64 -2624081020897602054}
