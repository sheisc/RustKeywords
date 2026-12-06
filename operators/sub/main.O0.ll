; ModuleID = '3qx159texctpw3liq1m9k1kh0'
source_filename = "3qx159texctpw3liq1m9k1kh0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiEr6LKc47VX_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiEr6LKc47VX_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiEr6LKc47VX_4main }>, align 8, !guid !0
@alloc_5883296e6ff176c64ff4e266d81d4452 = private unnamed_addr constant [37 x i8] c"\04r = \C0\0C, wrapped = \C0\07, v = (\C0\02, \C0\02)\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_fd627c14b1f547d9d8f636e167c61cf2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\0B\00\00\00" }>, align 8, !guid !3
@alloc_941a2b537230fc6d207e2a21b31b73d5 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\19\00\00\00" }>, align 8, !guid !4
@alloc_863518b7994660dc8718d145a1586a63 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\14\00\00\00\05\00\00\00" }>, align 8, !guid !5

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsiEr6LKc47VX_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !11 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<37, 4>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj25_Kj4_ECsiEr6LKc47VX_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !12 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsiEr6LKc47VX_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !13 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<main::V>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCsiEr6LKc47VX_4main1VEBE_(i32 %dummy.0, i32 %dummy.1) unnamed_addr #0 !guid !14 {
start:
  %_0 = alloca [8 x i8], align 4
  store i32 %dummy.0, ptr %_0, align 4
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %dummy.1, ptr %0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !15
  %1 = load i32, ptr %_0, align 4
  %2 = getelementptr inbounds i8, ptr %_0, i64 4
  %3 = load i32, ptr %2, align 4
  %4 = insertvalue { i32, i32 } poison, i32 %1, 0
  %5 = insertvalue { i32, i32 } %4, i32 %3, 1
  ret { i32, i32 } %5
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsiEr6LKc47VX_4main(i32 %dummy) unnamed_addr #0 !guid !16 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !15
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiEr6LKc47VX_4main(ptr %f) unnamed_addr #2 !guid !17 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiEr6LKc47VX_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !15
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiEr6LKc47VX_4main(ptr align 8 %_1) unnamed_addr #0 !guid !18 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiEr6LKc47VX_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsiEr6LKc47VX_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiEr6LKc47VX_4main(ptr %_1) unnamed_addr #0 !guid !19 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiEr6LKc47VX_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsiEr6LKc47VX_4main4main() unnamed_addr #1 !guid !20 {
start:
  %_23 = alloca [16 x i8], align 8
  %_22 = alloca [16 x i8], align 8
  %_21 = alloca [16 x i8], align 8
  %_20 = alloca [16 x i8], align 8
  %args1 = alloca [64 x i8], align 8
  %args = alloca [32 x i8], align 8
  %v = alloca [8 x i8], align 4
  %w = alloca [4 x i8], align 4
  %r = alloca [4 x i8], align 4
; call core::hint::black_box::<i32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsiEr6LKc47VX_4main(i32 2)
; call core::hint::black_box::<i32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsiEr6LKc47VX_4main(i32 3)
  %0 = call i32 @sub_i32(i32 %_2, i32 %_3)
  store i32 %0, ptr %r, align 4
; call core::hint::black_box::<i32>
  %_5 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsiEr6LKc47VX_4main(i32 -2147483648)
; call core::hint::black_box::<i32>
  %_6 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECsiEr6LKc47VX_4main(i32 1)
  %1 = call i32 @sub_i32(i32 %_5, i32 %_6)
  store i32 %1, ptr %w, align 4
; call core::hint::black_box::<main::V>
  %2 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCsiEr6LKc47VX_4main1VEBE_(i32 1, i32 2)
  %_8.0 = extractvalue { i32, i32 } %2, 0
  %_8.1 = extractvalue { i32, i32 } %2, 1
; call core::hint::black_box::<main::V>
  %3 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCsiEr6LKc47VX_4main1VEBE_(i32 10, i32 20)
  %_10.0 = extractvalue { i32, i32 } %3, 0
  %_10.1 = extractvalue { i32, i32 } %3, 1
  %4 = call { i32, i32 } @sub_v(i32 %_8.0, i32 %_8.1, i32 %_10.0, i32 %_10.1)
  %5 = extractvalue { i32, i32 } %4, 0
  %6 = extractvalue { i32, i32 } %4, 1
  store i32 %5, ptr %v, align 4
  %7 = getelementptr inbounds i8, ptr %v, i64 4
  store i32 %6, ptr %7, align 4
  %_16 = getelementptr inbounds i8, ptr %v, i64 4
  store ptr %v, ptr %args, align 8
  %8 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %_16, ptr %8, align 8
  %9 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %r, ptr %9, align 8
  %10 = getelementptr inbounds i8, ptr %args, i64 24
  store ptr %w, ptr %10, align 8
  %11 = getelementptr inbounds i8, ptr %args, i64 16
  %_26 = load ptr, ptr %11, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsiEr6LKc47VX_4main(ptr sret([16 x i8]) align 8 %_20, ptr align 4 %_26)
  %12 = getelementptr inbounds i8, ptr %args, i64 24
  %_27 = load ptr, ptr %12, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsiEr6LKc47VX_4main(ptr sret([16 x i8]) align 8 %_21, ptr align 4 %_27)
  %_28 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsiEr6LKc47VX_4main(ptr sret([16 x i8]) align 8 %_22, ptr align 4 %_28)
  %13 = getelementptr inbounds i8, ptr %args, i64 8
  %_29 = load ptr, ptr %13, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsiEr6LKc47VX_4main(ptr sret([16 x i8]) align 8 %_23, ptr align 4 %_29)
  %14 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %14, ptr align 8 %_20, i64 16, i1 false)
  %15 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %15, ptr align 8 %_21, i64 16, i1 false)
  %16 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %16, ptr align 8 %_22, i64 16, i1 false)
  %17 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %17, ptr align 8 %_23, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<37, 4>
  %18 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj25_Kj4_ECsiEr6LKc47VX_4main(ptr @alloc_5883296e6ff176c64ff4e266d81d4452, ptr align 8 %args1)
  %_13.0 = extractvalue { ptr, ptr } %18, 0
  %_13.1 = extractvalue { ptr, ptr } %18, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_13.0, ptr %_13.1)
  ret void
}

; <main::V as core::ops::arith::Sub>::sub
; Function Attrs: nonlazybind uwtable
define internal { i32, i32 } @_RNvXCsiEr6LKc47VX_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Sub3sub(i32 %self.0, i32 %self.1, i32 %o.0, i32 %o.1) unnamed_addr #1 !guid !21 {
start:
  %0 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %self.0, i32 %o.0)
  %_6.0 = extractvalue { i32, i1 } %0, 0
  %_6.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_6.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  %1 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %self.1, i32 %o.1)
  %_10.0 = extractvalue { i32, i1 } %1, 0
  %_10.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_10.1, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_sub_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_sub_overflow(ptr align 8 @alloc_fd627c14b1f547d9d8f636e167c61cf2) #8
  unreachable

bb2:                                              ; preds = %bb1
  %2 = insertvalue { i32, i32 } poison, i32 %_6.0, 0
  %3 = insertvalue { i32, i32 } %2, i32 %_10.0, 1
  ret { i32, i32 } %3

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_sub_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_sub_overflow(ptr align 8 @alloc_941a2b537230fc6d207e2a21b31b73d5) #8
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsiEr6LKc47VX_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiEr6LKc47VX_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiEr6LKc47VX_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiEr6LKc47VX_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @sub_i32(i32 %a, i32 %b) unnamed_addr #2 !guid !25 {
start:
  %0 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %a, i32 %b)
  %_3.0 = extractvalue { i32, i1 } %0, 0
  %_3.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_3.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_3.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_sub_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_sub_overflow(ptr align 8 @alloc_863518b7994660dc8718d145a1586a63) #8
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { i32, i32 } @sub_v(i32 %p.0, i32 %p.1, i32 %q.0, i32 %q.1) unnamed_addr #2 !guid !26 {
start:
; call <main::V as core::ops::arith::Sub>::sub
  %0 = call { i32, i32 } @_RNvXCsiEr6LKc47VX_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Sub3sub(i32 %p.0, i32 %p.1, i32 %q.0, i32 %q.1)
  %_0.0 = extractvalue { i32, i32 } %0, 0
  %_0.1 = extractvalue { i32, i32 } %0, 1
  %1 = insertvalue { i32, i32 } poison, i32 %_0.0, 0
  %2 = insertvalue { i32, i32 } %1, i32 %_0.1, 1
  ret { i32, i32 } %2
}

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.ssub.with.overflow.i32(i32, i32) #4

; core::panicking::panic_const::panic_const_sub_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_sub_overflow(ptr align 8) unnamed_addr #5

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !27 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsiEr6LKc47VX_4main(ptr @_RNvCsiEr6LKc47VX_4main4main, i64 %2, ptr %1, i8 0)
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

!llvm.module.flags = !{!6, !7, !8, !9}
!llvm.ident = !{!10}

!0 = !{i64 925212320912662525}
!1 = !{i64 -2304757761575034456}
!2 = !{i64 6050929764909083584}
!3 = !{i64 -1916853446687792681}
!4 = !{i64 320751498515146835}
!5 = !{i64 -8974037526049563064}
!6 = !{i32 8, !"PIC Level", i32 2}
!7 = !{i32 7, !"PIE Level", i32 2}
!8 = !{i32 2, !"RtLibUseGOT", i32 1}
!9 = !{i32 7, !"uwtable", i32 2}
!10 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!11 = !{i64 2476358848589811503}
!12 = !{i64 8721527773296954994}
!13 = !{i64 -188806525184223936}
!14 = !{i64 9118086032271203540}
!15 = !{i64 1309840471533352}
!16 = !{i64 1708485011716533543}
!17 = !{i64 8109082210537695536}
!18 = !{i64 -2133242630407279542}
!19 = !{i64 4721430792534708789}
!20 = !{i64 7034302095859053594}
!21 = !{i64 -340063367591805427}
!22 = !{i64 2501493812817042007}
!23 = !{i64 -838335975873695631}
!24 = !{i64 5603703018288270782}
!25 = !{i64 -1862952146908541916}
!26 = !{i64 -7144642122148058607}
!27 = !{i64 -2624081020897602054}
