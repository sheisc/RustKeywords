; ModuleID = '1stbcym8ykst4bcghz0lglwxk'
source_filename = "1stbcym8ykst4bcghz0lglwxk"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseEUlaadLrgi_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseEUlaadLrgi_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseEUlaadLrgi_4main }>, align 8, !guid !0
@alloc_0a62959d1bbd5ee9574a9c3d95a42e92 = private unnamed_addr constant [50 x i8] c"\04r = \C0\0E, -i32::MIN = \C0\09, -0.0 = \C0\07, v = (\C0\02, \C0\02)\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_cfadfe50189b479c98ba1a525fcca3da = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0D\00\00\00\0B\00\00\00" }>, align 8, !guid !3
@alloc_60eb7a3018e024c8e0b5b3b891631d14 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0D\00\00\00\14\00\00\00" }>, align 8, !guid !4
@alloc_7baa7fdb834435ebdc9a757966ff9428 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\15\00\00\00\05\00\00\00" }>, align 8, !guid !5

; <core::fmt::rt::Argument>::new_display::<f64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaydECseEUlaadLrgi_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #0 !guid !11 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs7_NtNtCsiNekjdl96nZ_4core3fmt5floatdNtB7_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECseEUlaadLrgi_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !12 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<50, 5>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj32_Kj5_ECseEUlaadLrgi_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !13 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECseEUlaadLrgi_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !14 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<main::V>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCseEUlaadLrgi_4main1VEBE_(i32 %dummy.0, i32 %dummy.1) unnamed_addr #0 !guid !15 {
start:
  %_0 = alloca [8 x i8], align 4
  store i32 %dummy.0, ptr %_0, align 4
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %dummy.1, ptr %0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !16
  %1 = load i32, ptr %_0, align 4
  %2 = getelementptr inbounds i8, ptr %_0, i64 4
  %3 = load i32, ptr %2, align 4
  %4 = insertvalue { i32, i32 } poison, i32 %1, 0
  %5 = insertvalue { i32, i32 } %4, i32 %3, 1
  ret { i32, i32 } %5
}

; core::hint::black_box::<f64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal double @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxdECseEUlaadLrgi_4main(double %dummy) unnamed_addr #0 !guid !17 {
start:
  %_0 = alloca [8 x i8], align 8
  store double %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !16
  %0 = load double, ptr %_0, align 8
  ret double %0
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECseEUlaadLrgi_4main(i32 %dummy) unnamed_addr #0 !guid !18 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !16
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseEUlaadLrgi_4main(ptr %f) unnamed_addr #2 !guid !19 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseEUlaadLrgi_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !16
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseEUlaadLrgi_4main(ptr align 8 %_1) unnamed_addr #0 !guid !20 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseEUlaadLrgi_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCseEUlaadLrgi_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseEUlaadLrgi_4main(ptr %_1) unnamed_addr #0 !guid !21 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseEUlaadLrgi_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCseEUlaadLrgi_4main4main() unnamed_addr #1 !guid !22 {
start:
  %_23 = alloca [16 x i8], align 8
  %_22 = alloca [16 x i8], align 8
  %_21 = alloca [16 x i8], align 8
  %_20 = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %args1 = alloca [80 x i8], align 8
  %args = alloca [40 x i8], align 8
  %v = alloca [8 x i8], align 4
  %f = alloca [8 x i8], align 8
  %w = alloca [4 x i8], align 4
  %r = alloca [4 x i8], align 4
; call core::hint::black_box::<i32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECseEUlaadLrgi_4main(i32 5)
  %0 = call i32 @neg_i32(i32 %_2)
  store i32 %0, ptr %r, align 4
; call core::hint::black_box::<i32>
  %_4 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECseEUlaadLrgi_4main(i32 -2147483648)
  %1 = call i32 @neg_i32(i32 %_4)
  store i32 %1, ptr %w, align 4
; call core::hint::black_box::<f64>
  %_6 = call double @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxdECseEUlaadLrgi_4main(double 0.000000e+00)
  %2 = call double @neg_f64(double %_6)
  store double %2, ptr %f, align 8
; call core::hint::black_box::<main::V>
  %3 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCseEUlaadLrgi_4main1VEBE_(i32 1, i32 -2)
  %_8.0 = extractvalue { i32, i32 } %3, 0
  %_8.1 = extractvalue { i32, i32 } %3, 1
  %4 = call { i32, i32 } @neg_v(i32 %_8.0, i32 %_8.1)
  %5 = extractvalue { i32, i32 } %4, 0
  %6 = extractvalue { i32, i32 } %4, 1
  store i32 %5, ptr %v, align 4
  %7 = getelementptr inbounds i8, ptr %v, i64 4
  store i32 %6, ptr %7, align 4
  %_14 = getelementptr inbounds i8, ptr %v, i64 4
  store ptr %v, ptr %args, align 8
  %8 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %_14, ptr %8, align 8
  %9 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %r, ptr %9, align 8
  %10 = getelementptr inbounds i8, ptr %args, i64 24
  store ptr %w, ptr %10, align 8
  %11 = getelementptr inbounds i8, ptr %args, i64 32
  store ptr %f, ptr %11, align 8
  %12 = getelementptr inbounds i8, ptr %args, i64 16
  %_26 = load ptr, ptr %12, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECseEUlaadLrgi_4main(ptr sret([16 x i8]) align 8 %_19, ptr align 4 %_26)
  %13 = getelementptr inbounds i8, ptr %args, i64 24
  %_27 = load ptr, ptr %13, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECseEUlaadLrgi_4main(ptr sret([16 x i8]) align 8 %_20, ptr align 4 %_27)
  %14 = getelementptr inbounds i8, ptr %args, i64 32
  %_28 = load ptr, ptr %14, align 8
; call <core::fmt::rt::Argument>::new_display::<f64>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaydECseEUlaadLrgi_4main(ptr sret([16 x i8]) align 8 %_21, ptr align 8 %_28)
  %_29 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECseEUlaadLrgi_4main(ptr sret([16 x i8]) align 8 %_22, ptr align 4 %_29)
  %15 = getelementptr inbounds i8, ptr %args, i64 8
  %_30 = load ptr, ptr %15, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECseEUlaadLrgi_4main(ptr sret([16 x i8]) align 8 %_23, ptr align 4 %_30)
  %16 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %16, ptr align 8 %_19, i64 16, i1 false)
  %17 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %17, ptr align 8 %_20, i64 16, i1 false)
  %18 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %18, ptr align 8 %_21, i64 16, i1 false)
  %19 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %19, ptr align 8 %_22, i64 16, i1 false)
  %20 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %20, ptr align 8 %_23, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<50, 5>
  %21 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj32_Kj5_ECseEUlaadLrgi_4main(ptr @alloc_0a62959d1bbd5ee9574a9c3d95a42e92, ptr align 8 %args1)
  %_11.0 = extractvalue { ptr, ptr } %21, 0
  %_11.1 = extractvalue { ptr, ptr } %21, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_11.0, ptr %_11.1)
  ret void
}

; <main::V as core::ops::arith::Neg>::neg
; Function Attrs: nonlazybind uwtable
define internal { i32, i32 } @_RNvXCseEUlaadLrgi_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Neg3neg(i32 %self.0, i32 %self.1) unnamed_addr #1 !guid !23 {
start:
  %_4 = icmp eq i32 %self.0, -2147483648
  br i1 %_4, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_2 = sub i32 0, %self.0
  %_7 = icmp eq i32 %self.1, -2147483648
  br i1 %_7, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_neg_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_neg_overflow(ptr align 8 @alloc_cfadfe50189b479c98ba1a525fcca3da) #7
  unreachable

bb2:                                              ; preds = %bb1
  %_5 = sub i32 0, %self.1
  %0 = insertvalue { i32, i32 } poison, i32 %_2, 0
  %1 = insertvalue { i32, i32 } %0, i32 %_5, 1
  ret { i32, i32 } %1

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_neg_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_neg_overflow(ptr align 8 @alloc_60eb7a3018e024c8e0b5b3b891631d14) #7
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCseEUlaadLrgi_4main() unnamed_addr #0 !guid !24 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseEUlaadLrgi_4main(ptr %_1) unnamed_addr #0 !guid !25 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCseEUlaadLrgi_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !26 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseEUlaadLrgi_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local double @neg_f64(double %x) unnamed_addr #2 !guid !27 {
start:
  %_0 = fneg double %x
  ret double %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @neg_i32(i32 %a) unnamed_addr #2 !guid !28 {
start:
  %_2 = icmp eq i32 %a, -2147483648
  br i1 %_2, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_0 = sub i32 0, %a
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_neg_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_neg_overflow(ptr align 8 @alloc_7baa7fdb834435ebdc9a757966ff9428) #7
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { i32, i32 } @neg_v(i32 %p.0, i32 %p.1) unnamed_addr #2 !guid !29 {
start:
; call <main::V as core::ops::arith::Neg>::neg
  %0 = call { i32, i32 } @_RNvXCseEUlaadLrgi_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Neg3neg(i32 %p.0, i32 %p.1)
  %_0.0 = extractvalue { i32, i32 } %0, 0
  %_0.1 = extractvalue { i32, i32 } %0, 1
  %1 = insertvalue { i32, i32 } poison, i32 %_0.0, 0
  %2 = insertvalue { i32, i32 } %1, i32 %_0.1, 1
  ret { i32, i32 } %2
}

; <f64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs7_NtNtCsiNekjdl96nZ_4core3fmt5floatdNtB7_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #1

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

; core::panicking::panic_const::panic_const_neg_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_neg_overflow(ptr align 8) unnamed_addr #4

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !30 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECseEUlaadLrgi_4main(ptr @_RNvCseEUlaadLrgi_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "target-cpu"="x86-64" }
attributes #7 = { noreturn }

!llvm.module.flags = !{!6, !7, !8, !9}
!llvm.ident = !{!10}

!0 = !{i64 -3559704458463715558}
!1 = !{i64 -4988489775737045244}
!2 = !{i64 6421011431367189696}
!3 = !{i64 261502535490885564}
!4 = !{i64 -2705110066985210888}
!5 = !{i64 5578236602106349004}
!6 = !{i32 8, !"PIC Level", i32 2}
!7 = !{i32 7, !"PIE Level", i32 2}
!8 = !{i32 2, !"RtLibUseGOT", i32 1}
!9 = !{i32 7, !"uwtable", i32 2}
!10 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!11 = !{i64 2157569772156677473}
!12 = !{i64 -5498407213176114667}
!13 = !{i64 -4684661405406367279}
!14 = !{i64 -6270226656763716404}
!15 = !{i64 8503178961645504830}
!16 = !{i64 1310321507870616}
!17 = !{i64 4381219366466026362}
!18 = !{i64 -1818694089305373807}
!19 = !{i64 4730714351592761428}
!20 = !{i64 4227849260304956370}
!21 = !{i64 4620740706918992828}
!22 = !{i64 -8728512312115951841}
!23 = !{i64 -8454342051914425398}
!24 = !{i64 -1130568871437176624}
!25 = !{i64 -5789191580613266135}
!26 = !{i64 -5206249898219379032}
!27 = !{i64 1740665820442946198}
!28 = !{i64 2029918177342316053}
!29 = !{i64 -4086616394348587535}
!30 = !{i64 -2624081020897602054}
