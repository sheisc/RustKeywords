; ModuleID = '5c2ccffdlvx1ecdkawixl50jq'
source_filename = "5c2ccffdlvx1ecdkawixl50jq"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskS6dLgLv1bj_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskS6dLgLv1bj_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskS6dLgLv1bj_4main }>, align 8, !guid !0
@alloc_d4f9eee8b3859a4cb2c5427791046c70 = private unnamed_addr constant [13 x i8] c"\C0\01 \C0\01 \C0\01 \C0\01\0A\00", align 1, !guid !1
@alloc_37d2e53432a03a1f90b3e7253015eaf9 = private unnamed_addr constant [4 x i8] c"None", align 1, !guid !2
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCskS6dLgLv1bj_4main }>, align 8, !guid !3
@alloc_9535bf4c204f3eb9b19ec2c83e446e52 = private unnamed_addr constant [4 x i8] c"Some", align 1, !guid !4
@alloc_c73d17da7498663a071b898ac2218935 = private unnamed_addr constant [2 x i8] c"Ok", align 1, !guid !5
@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCskS6dLgLv1bj_4main }>, align 8, !guid !6
@alloc_bf301217d548e4f1fd13189dd935c554 = private unnamed_addr constant [3 x i8] c"Err", align 1, !guid !7
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !8
@alloc_541006c15d89bc79f5c69f5dda94c512 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\09\00\00\00\0A\00\00\00" }>, align 8, !guid !9
@alloc_f77e9ac6c9e7425a7fdf6b9ba78c550d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\10\00\00\00$\00\00\00" }>, align 8, !guid !10
@alloc_5ebfe7193cedb4da2c310bf75f8d0494 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\11\00\00\00\08\00\00\00" }>, align 8, !guid !11

; <core::fmt::rt::Argument>::new_debug::<core::option::Option<i32>>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtB7_6option6OptionlEECskS6dLgLv1bj_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !17 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsR_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtB7_3fmt5Debug3fmtCskS6dLgLv1bj_4main, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_debug::<core::result::Result<i32, u32>>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtB7_6result6ResultlmEECskS6dLgLv1bj_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !18 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXst_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlmENtNtB7_3fmt5Debug3fmtCskS6dLgLv1bj_4main, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<13, 4>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKjd_Kj4_ECskS6dLgLv1bj_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !19 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECskS6dLgLv1bj_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !20 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<core::option::Option<i32>>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxINtNtB4_6option6OptionlEECskS6dLgLv1bj_4main(i32 %dummy.0, i32 %dummy.1) unnamed_addr #0 !guid !21 {
start:
  %_0 = alloca [8 x i8], align 4
  store i32 %dummy.0, ptr %_0, align 4
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %dummy.1, ptr %0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !22
  %1 = load i32, ptr %_0, align 4
  %2 = getelementptr inbounds i8, ptr %_0, i64 4
  %3 = load i32, ptr %2, align 4
  %4 = insertvalue { i32, i32 } poison, i32 %1, 0
  %5 = insertvalue { i32, i32 } %4, i32 %3, 1
  ret { i32, i32 } %5
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECskS6dLgLv1bj_4main(i32 %dummy) unnamed_addr #0 !guid !23 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !22
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskS6dLgLv1bj_4main(ptr %f) unnamed_addr #2 !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCskS6dLgLv1bj_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !22
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskS6dLgLv1bj_4main(ptr align 8 %_1) unnamed_addr #0 !guid !25 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskS6dLgLv1bj_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCskS6dLgLv1bj_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskS6dLgLv1bj_4main(ptr %_1) unnamed_addr #0 !guid !26 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCskS6dLgLv1bj_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCskS6dLgLv1bj_4main4main() unnamed_addr #1 !guid !27 {
start:
  %_26 = alloca [16 x i8], align 8
  %_25 = alloca [16 x i8], align 8
  %_24 = alloca [16 x i8], align 8
  %_23 = alloca [16 x i8], align 8
  %args1 = alloca [64 x i8], align 8
  %args = alloca [32 x i8], align 8
  %e = alloca [8 x i8], align 4
  %h = alloca [8 x i8], align 4
  %n = alloca [8 x i8], align 4
  %s = alloca [8 x i8], align 4
; call core::hint::black_box::<core::option::Option<i32>>
  %0 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxINtNtB4_6option6OptionlEECskS6dLgLv1bj_4main(i32 1, i32 2)
  %_2.0 = extractvalue { i32, i32 } %0, 0
  %_2.1 = extractvalue { i32, i32 } %0, 1
; call core::hint::black_box::<core::option::Option<i32>>
  %1 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxINtNtB4_6option6OptionlEECskS6dLgLv1bj_4main(i32 1, i32 3)
  %_4.0 = extractvalue { i32, i32 } %1, 0
  %_4.1 = extractvalue { i32, i32 } %1, 1
  %2 = call { i32, i32 } @add_opt(i32 %_2.0, i32 %_2.1, i32 %_4.0, i32 %_4.1)
  %3 = extractvalue { i32, i32 } %2, 0
  %4 = extractvalue { i32, i32 } %2, 1
  store i32 %3, ptr %s, align 4
  %5 = getelementptr inbounds i8, ptr %s, i64 4
  store i32 %4, ptr %5, align 4
; call core::hint::black_box::<core::option::Option<i32>>
  %6 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxINtNtB4_6option6OptionlEECskS6dLgLv1bj_4main(i32 1, i32 2)
  %_7.0 = extractvalue { i32, i32 } %6, 0
  %_7.1 = extractvalue { i32, i32 } %6, 1
; call core::hint::black_box::<core::option::Option<i32>>
  %7 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxINtNtB4_6option6OptionlEECskS6dLgLv1bj_4main(i32 0, i32 undef)
  %_9.0 = extractvalue { i32, i32 } %7, 0
  %_9.1 = extractvalue { i32, i32 } %7, 1
  %8 = call { i32, i32 } @add_opt(i32 %_7.0, i32 %_7.1, i32 %_9.0, i32 %_9.1)
  %9 = extractvalue { i32, i32 } %8, 0
  %10 = extractvalue { i32, i32 } %8, 1
  store i32 %9, ptr %n, align 4
  %11 = getelementptr inbounds i8, ptr %n, i64 4
  store i32 %10, ptr %11, align 4
; call core::hint::black_box::<i32>
  %_12 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECskS6dLgLv1bj_4main(i32 10)
  %12 = call { i32, i32 } @checked_half(i32 %_12)
  %13 = extractvalue { i32, i32 } %12, 0
  %14 = extractvalue { i32, i32 } %12, 1
  store i32 %13, ptr %h, align 4
  %15 = getelementptr inbounds i8, ptr %h, i64 4
  store i32 %14, ptr %15, align 4
; call core::hint::black_box::<i32>
  %_14 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECskS6dLgLv1bj_4main(i32 7)
  %16 = call { i32, i32 } @checked_half(i32 %_14)
  %17 = extractvalue { i32, i32 } %16, 0
  %18 = extractvalue { i32, i32 } %16, 1
  store i32 %17, ptr %e, align 4
  %19 = getelementptr inbounds i8, ptr %e, i64 4
  store i32 %18, ptr %19, align 4
  store ptr %s, ptr %args, align 8
  %20 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %n, ptr %20, align 8
  %21 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %h, ptr %21, align 8
  %22 = getelementptr inbounds i8, ptr %args, i64 24
  store ptr %e, ptr %22, align 8
  %_29 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_debug::<core::option::Option<i32>>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtB7_6option6OptionlEECskS6dLgLv1bj_4main(ptr sret([16 x i8]) align 8 %_23, ptr align 4 %_29)
  %23 = getelementptr inbounds i8, ptr %args, i64 8
  %_30 = load ptr, ptr %23, align 8
; call <core::fmt::rt::Argument>::new_debug::<core::option::Option<i32>>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtB7_6option6OptionlEECskS6dLgLv1bj_4main(ptr sret([16 x i8]) align 8 %_24, ptr align 4 %_30)
  %24 = getelementptr inbounds i8, ptr %args, i64 16
  %_31 = load ptr, ptr %24, align 8
; call <core::fmt::rt::Argument>::new_debug::<core::result::Result<i32, u32>>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtB7_6result6ResultlmEECskS6dLgLv1bj_4main(ptr sret([16 x i8]) align 8 %_25, ptr align 4 %_31)
  %25 = getelementptr inbounds i8, ptr %args, i64 24
  %_32 = load ptr, ptr %25, align 8
; call <core::fmt::rt::Argument>::new_debug::<core::result::Result<i32, u32>>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtB7_6result6ResultlmEECskS6dLgLv1bj_4main(ptr sret([16 x i8]) align 8 %_26, ptr align 4 %_32)
  %26 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %26, ptr align 8 %_23, i64 16, i1 false)
  %27 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %27, ptr align 8 %_24, i64 16, i1 false)
  %28 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %28, ptr align 8 %_25, i64 16, i1 false)
  %29 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %29, ptr align 8 %_26, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<13, 4>
  %30 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKjd_Kj4_ECskS6dLgLv1bj_4main(ptr @alloc_d4f9eee8b3859a4cb2c5427791046c70, ptr align 8 %args1)
  %_16.0 = extractvalue { ptr, ptr } %30, 0
  %_16.1 = extractvalue { ptr, ptr } %30, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_16.0, ptr %_16.1)
  ret void
}

; <&i32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCskS6dLgLv1bj_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !guid !28 {
start:
  %_3 = load ptr, ptr %self, align 8
; call <i32 as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmtCskS6dLgLv1bj_4main(ptr align 4 %_3, ptr align 8 %f)
  ret i1 %_0
}

; <&u32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCskS6dLgLv1bj_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !guid !29 {
start:
  %_3 = load ptr, ptr %self, align 8
; call <u32 as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmtCskS6dLgLv1bj_4main(ptr align 4 %_3, ptr align 8 %f)
  ret i1 %_0
}

; <core::option::Option<i32> as core::ops::try_trait::Try>::branch
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RNvXsJ_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtNtB7_3ops9try_trait3Try6branchCskS6dLgLv1bj_4main(i32 %0, i32 %1) unnamed_addr #0 !guid !30 {
start:
  %_0 = alloca [8 x i8], align 4
  %self = alloca [8 x i8], align 4
  store i32 %0, ptr %self, align 4
  %2 = getelementptr inbounds i8, ptr %self, i64 4
  store i32 %1, ptr %2, align 4
  %3 = load i32, ptr %self, align 4
  %4 = getelementptr inbounds i8, ptr %self, i64 4
  %5 = load i32, ptr %4, align 4
  %_2 = zext i32 %3 to i64
  %6 = trunc nuw i64 %_2 to i1
  br i1 %6, label %bb3, label %bb2

bb3:                                              ; preds = %start
  %7 = getelementptr inbounds i8, ptr %self, i64 4
  %v = load i32, ptr %7, align 4
  %8 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %v, ptr %8, align 4
  store i32 0, ptr %_0, align 4
  br label %bb4

bb2:                                              ; preds = %start
  store i32 1, ptr %_0, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %9 = load i32, ptr %_0, align 4
  %10 = getelementptr inbounds i8, ptr %_0, i64 4
  %11 = load i32, ptr %10, align 4
  %12 = insertvalue { i32, i32 } poison, i32 %9, 0
  %13 = insertvalue { i32, i32 } %12, i32 %11, 1
  ret { i32, i32 } %13

bb1:                                              ; No predecessors!
  unreachable
}

; <core::option::Option<i32> as core::ops::try_trait::FromResidual<core::option::Option<!>>>::from_residual
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RNvXsK_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlEINtNtNtB7_3ops9try_trait12FromResidualIBy_zEE13from_residualCskS6dLgLv1bj_4main() unnamed_addr #0 !guid !31 {
start:
  ret { i32, i32 } { i32 0, i32 undef }
}

; <i32 as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmtCskS6dLgLv1bj_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !32 {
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

; <core::option::Option<i32> as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsR_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtB7_3fmt5Debug3fmtCskS6dLgLv1bj_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !33 {
start:
  %__self_0 = alloca [8 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %0 = load i32, ptr %self, align 4
  %1 = getelementptr inbounds i8, ptr %self, i64 4
  %2 = load i32, ptr %1, align 4
  %_3 = zext i32 %0 to i64
  %3 = trunc nuw i64 %_3 to i1
  br i1 %3, label %bb2, label %bb3

bb2:                                              ; preds = %start
  %4 = getelementptr inbounds i8, ptr %self, i64 4
  store ptr %4, ptr %__self_0, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %5 = call zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8 %f, ptr @alloc_9535bf4c204f3eb9b19ec2c83e446e52, i64 4, ptr %__self_0, ptr align 8 @vtable.1)
  %6 = zext i1 %5 to i8
  store i8 %6, ptr %_0, align 1
  br label %bb5

bb3:                                              ; preds = %start
; call <core::fmt::Formatter>::write_str
  %7 = call zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9write_str(ptr align 8 %f, ptr @alloc_37d2e53432a03a1f90b3e7253015eaf9, i64 4)
  %8 = zext i1 %7 to i8
  store i8 %8, ptr %_0, align 1
  br label %bb5

bb5:                                              ; preds = %bb2, %bb3
  %9 = load i8, ptr %_0, align 1
  %10 = trunc nuw i8 %9 to i1
  ret i1 %10

bb1:                                              ; No predecessors!
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCskS6dLgLv1bj_4main() unnamed_addr #0 !guid !34 {
start:
  ret i8 0
}

; <u32 as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmtCskS6dLgLv1bj_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !35 {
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
; call <u32 as core::fmt::LowerHex>::fmt
  %2 = call zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr align 4 %self, ptr align 8 %f)
  %3 = zext i1 %2 to i8
  store i8 %3, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %bb2
; call <u32 as core::fmt::Display>::fmt
  %4 = call zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4 %self, ptr align 8 %f)
  %5 = zext i1 %4 to i8
  store i8 %5, ptr %_0, align 1
  br label %bb5

bb3:                                              ; preds = %bb2
; call <u32 as core::fmt::UpperHex>::fmt
  %6 = call zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr align 4 %self, ptr align 8 %f)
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

; <core::result::Result<i32, u8> as core::ops::try_trait::Try>::branch
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvXsp_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlhENtNtNtB7_3ops9try_trait3Try6branchCskS6dLgLv1bj_4main(i64 %0) unnamed_addr #0 !guid !36 {
start:
  %_0 = alloca [8 x i8], align 4
  %1 = alloca [8 x i8], align 8
  %self = alloca [8 x i8], align 4
  store i64 %0, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %self, ptr align 8 %1, i64 8, i1 false)
  %2 = load i8, ptr %self, align 4
  %3 = trunc nuw i8 %2 to i1
  %_2 = zext i1 %3 to i64
  %4 = trunc nuw i64 %_2 to i1
  br i1 %4, label %bb2, label %bb3

bb2:                                              ; preds = %start
  %5 = getelementptr inbounds i8, ptr %self, i64 1
  %e = load i8, ptr %5, align 1
  %6 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 %e, ptr %6, align 1
  store i8 1, ptr %_0, align 4
  br label %bb4

bb3:                                              ; preds = %start
  %7 = getelementptr inbounds i8, ptr %self, i64 4
  %v = load i32, ptr %7, align 4
  %8 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %v, ptr %8, align 4
  store i8 0, ptr %_0, align 4
  br label %bb4

bb4:                                              ; preds = %bb2, %bb3
  %9 = load i64, ptr %_0, align 4
  ret i64 %9

bb1:                                              ; No predecessors!
  unreachable
}

; <core::result::Result<i32, u32> as core::ops::try_trait::FromResidual<core::result::Result<!, u8>>>::from_residual
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RNvXsq_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlmEINtNtNtB7_3ops9try_trait12FromResidualIBy_zhEE13from_residualCskS6dLgLv1bj_4main(i8 %residual, ptr align 8 %0) unnamed_addr #0 !guid !37 {
start:
  %_0.i = zext i8 %residual to i32
  %1 = insertvalue { i32, i32 } { i32 1, i32 poison }, i32 %_0.i, 1
  ret { i32, i32 } %1
}

; <core::result::Result<i32, u32> as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXst_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlmENtNtB7_3fmt5Debug3fmtCskS6dLgLv1bj_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !38 {
start:
  %__self_01 = alloca [8 x i8], align 8
  %__self_0 = alloca [8 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %0 = load i32, ptr %self, align 4
  %1 = getelementptr inbounds i8, ptr %self, i64 4
  %2 = load i32, ptr %1, align 4
  %_3 = zext i32 %0 to i64
  %3 = trunc nuw i64 %_3 to i1
  br i1 %3, label %bb2, label %bb3

bb2:                                              ; preds = %start
  %4 = getelementptr inbounds i8, ptr %self, i64 4
  store ptr %4, ptr %__self_01, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %5 = call zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8 %f, ptr @alloc_bf301217d548e4f1fd13189dd935c554, i64 3, ptr %__self_01, ptr align 8 @vtable.2)
  %6 = zext i1 %5 to i8
  store i8 %6, ptr %_0, align 1
  br label %bb6

bb3:                                              ; preds = %start
  %7 = getelementptr inbounds i8, ptr %self, i64 4
  store ptr %7, ptr %__self_0, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %8 = call zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8 %f, ptr @alloc_c73d17da7498663a071b898ac2218935, i64 2, ptr %__self_0, ptr align 8 @vtable.1)
  %9 = zext i1 %8 to i8
  store i8 %9, ptr %_0, align 1
  br label %bb6

bb6:                                              ; preds = %bb2, %bb3
  %10 = load i8, ptr %_0, align 1
  %11 = trunc nuw i8 %10 to i1
  ret i1 %11

bb1:                                              ; No predecessors!
  unreachable
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCskS6dLgLv1bj_4main(ptr %_1) unnamed_addr #0 !guid !39 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCskS6dLgLv1bj_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !40 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskS6dLgLv1bj_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { i32, i32 } @add_opt(i32 %a.0, i32 %a.1, i32 %b.0, i32 %b.1) unnamed_addr #2 !guid !41 {
start:
  %_7 = alloca [8 x i8], align 4
  %_4 = alloca [8 x i8], align 4
  %_0 = alloca [8 x i8], align 4
; call <core::option::Option<i32> as core::ops::try_trait::Try>::branch
  %0 = call { i32, i32 } @_RNvXsJ_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtNtB7_3ops9try_trait3Try6branchCskS6dLgLv1bj_4main(i32 %a.0, i32 %a.1)
  %1 = extractvalue { i32, i32 } %0, 0
  %2 = extractvalue { i32, i32 } %0, 1
  store i32 %1, ptr %_4, align 4
  %3 = getelementptr inbounds i8, ptr %_4, i64 4
  store i32 %2, ptr %3, align 4
  %4 = load i32, ptr %_4, align 4
  %5 = getelementptr inbounds i8, ptr %_4, i64 4
  %6 = load i32, ptr %5, align 4
  %_5 = zext i32 %4 to i64
  %7 = trunc nuw i64 %_5 to i1
  br i1 %7, label %bb4, label %bb3

bb4:                                              ; preds = %start
; call <core::option::Option<i32> as core::ops::try_trait::FromResidual<core::option::Option<!>>>::from_residual
  %8 = call { i32, i32 } @_RNvXsK_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlEINtNtNtB7_3ops9try_trait12FromResidualIBy_zEE13from_residualCskS6dLgLv1bj_4main()
  %9 = extractvalue { i32, i32 } %8, 0
  %10 = extractvalue { i32, i32 } %8, 1
  store i32 %9, ptr %_0, align 4
  %11 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %10, ptr %11, align 4
  br label %bb9

bb3:                                              ; preds = %start
  %12 = getelementptr inbounds i8, ptr %_4, i64 4
  %val = load i32, ptr %12, align 4
; call <core::option::Option<i32> as core::ops::try_trait::Try>::branch
  %13 = call { i32, i32 } @_RNvXsJ_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtNtB7_3ops9try_trait3Try6branchCskS6dLgLv1bj_4main(i32 %b.0, i32 %b.1)
  %14 = extractvalue { i32, i32 } %13, 0
  %15 = extractvalue { i32, i32 } %13, 1
  store i32 %14, ptr %_7, align 4
  %16 = getelementptr inbounds i8, ptr %_7, i64 4
  store i32 %15, ptr %16, align 4
  %17 = load i32, ptr %_7, align 4
  %18 = getelementptr inbounds i8, ptr %_7, i64 4
  %19 = load i32, ptr %18, align 4
  %_8 = zext i32 %17 to i64
  %20 = trunc nuw i64 %_8 to i1
  br i1 %20, label %bb7, label %bb6

bb7:                                              ; preds = %bb3
; call <core::option::Option<i32> as core::ops::try_trait::FromResidual<core::option::Option<!>>>::from_residual
  %21 = call { i32, i32 } @_RNvXsK_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlEINtNtNtB7_3ops9try_trait12FromResidualIBy_zEE13from_residualCskS6dLgLv1bj_4main()
  %22 = extractvalue { i32, i32 } %21, 0
  %23 = extractvalue { i32, i32 } %21, 1
  store i32 %22, ptr %_0, align 4
  %24 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %23, ptr %24, align 4
  br label %bb9

bb6:                                              ; preds = %bb3
  %25 = getelementptr inbounds i8, ptr %_7, i64 4
  %val1 = load i32, ptr %25, align 4
  %26 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %val, i32 %val1)
  %_10.0 = extractvalue { i32, i1 } %26, 0
  %_10.1 = extractvalue { i32, i1 } %26, 1
  br i1 %_10.1, label %panic, label %bb8

bb8:                                              ; preds = %bb6
  %27 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %_10.0, ptr %27, align 4
  store i32 1, ptr %_0, align 4
  br label %bb9

panic:                                            ; preds = %bb6
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_541006c15d89bc79f5c69f5dda94c512) #8
  unreachable

bb9:                                              ; preds = %bb4, %bb7, %bb8
  %28 = load i32, ptr %_0, align 4
  %29 = getelementptr inbounds i8, ptr %_0, i64 4
  %30 = load i32, ptr %29, align 4
  %31 = insertvalue { i32, i32 } poison, i32 %28, 0
  %32 = insertvalue { i32, i32 } %31, i32 %30, 1
  ret { i32, i32 } %32

bb2:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { i32, i32 } @checked_half(i32 %x) unnamed_addr #2 !guid !42 {
start:
  %0 = alloca [8 x i8], align 8
  %1 = alloca [8 x i8], align 8
  %_11 = alloca [8 x i8], align 4
  %_10 = alloca [8 x i8], align 4
  %even = alloca [8 x i8], align 4
  %_0 = alloca [8 x i8], align 4
  %_7 = icmp eq i32 %x, -2147483648
  %_8 = and i1 false, %_7
  br i1 %_8, label %panic, label %bb2

bb2:                                              ; preds = %start
  %_4 = srem i32 %x, 2
  %_3 = icmp eq i32 %_4, 0
  br i1 %_3, label %bb3, label %bb4

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_rem_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr align 8 @alloc_f77e9ac6c9e7425a7fdf6b9ba78c550d) #8
  unreachable

bb4:                                              ; preds = %bb2
  %2 = getelementptr inbounds i8, ptr %even, i64 1
  store i8 1, ptr %2, align 1
  store i8 1, ptr %even, align 4
  br label %bb5

bb3:                                              ; preds = %bb2
  %3 = getelementptr inbounds i8, ptr %even, i64 4
  store i32 %x, ptr %3, align 4
  store i8 0, ptr %even, align 4
  br label %bb5

bb5:                                              ; preds = %bb3, %bb4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %_11, ptr align 4 %even, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 4 %_11, i64 8, i1 false)
  %4 = load i64, ptr %1, align 8
; call <core::result::Result<i32, u8> as core::ops::try_trait::Try>::branch
  %5 = call i64 @_RNvXsp_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlhENtNtNtB7_3ops9try_trait3Try6branchCskS6dLgLv1bj_4main(i64 %4)
  store i64 %5, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %_10, ptr align 8 %0, i64 8, i1 false)
  %6 = load i8, ptr %_10, align 4
  %7 = trunc nuw i8 %6 to i1
  %_12 = zext i1 %7 to i64
  %8 = trunc nuw i64 %_12 to i1
  br i1 %8, label %bb9, label %bb8

bb9:                                              ; preds = %bb5
  %9 = getelementptr inbounds i8, ptr %_10, i64 1
  %residual = load i8, ptr %9, align 1
; call <core::result::Result<i32, u32> as core::ops::try_trait::FromResidual<core::result::Result<!, u8>>>::from_residual
  %10 = call { i32, i32 } @_RNvXsq_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlmEINtNtNtB7_3ops9try_trait12FromResidualIBy_zhEE13from_residualCskS6dLgLv1bj_4main(i8 %residual, ptr align 8 @alloc_5ebfe7193cedb4da2c310bf75f8d0494)
  %11 = extractvalue { i32, i32 } %10, 0
  %12 = extractvalue { i32, i32 } %10, 1
  store i32 %11, ptr %_0, align 4
  %13 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %12, ptr %13, align 4
  br label %bb12

bb8:                                              ; preds = %bb5
  %14 = getelementptr inbounds i8, ptr %_10, i64 4
  %val = load i32, ptr %14, align 4
  %_17 = icmp eq i32 %val, -2147483648
  %_18 = and i1 false, %_17
  br i1 %_18, label %panic1, label %bb11

bb11:                                             ; preds = %bb8
  %_9 = sdiv i32 %val, 2
  %15 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %_9, ptr %15, align 4
  store i32 0, ptr %_0, align 4
  br label %bb12

panic1:                                           ; preds = %bb8
; call core::panicking::panic_const::panic_const_div_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_div_overflow(ptr align 8 @alloc_5ebfe7193cedb4da2c310bf75f8d0494) #8
  unreachable

bb12:                                             ; preds = %bb9, %bb11
  %16 = load i32, ptr %_0, align 4
  %17 = getelementptr inbounds i8, ptr %_0, i64 4
  %18 = load i32, ptr %17, align 4
  %19 = insertvalue { i32, i32 } poison, i32 %16, 0
  %20 = insertvalue { i32, i32 } %19, i32 %18, 1
  ret { i32, i32 } %20

bb7:                                              ; No predecessors!
  unreachable
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <i32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <i32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <core::fmt::Formatter>::write_str
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9write_str(ptr align 8, ptr, i64) unnamed_addr #1

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8, ptr, i64, ptr, ptr align 8) unnamed_addr #1

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <u32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <u32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #5

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #6

; core::panicking::panic_const::panic_const_rem_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr align 8) unnamed_addr #6

; core::panicking::panic_const::panic_const_div_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_div_overflow(ptr align 8) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !43 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECskS6dLgLv1bj_4main(ptr @_RNvCskS6dLgLv1bj_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn }

!llvm.module.flags = !{!12, !13, !14, !15}
!llvm.ident = !{!16}

!0 = !{i64 -8161524047313173860}
!1 = !{i64 -7724971969230155105}
!2 = !{i64 2280836062174062163}
!3 = !{i64 -1779594656928222091}
!4 = !{i64 -982039732437131187}
!5 = !{i64 3154473838278544945}
!6 = !{i64 4550871427986643812}
!7 = !{i64 -3561954665357068231}
!8 = !{i64 6260249858561762764}
!9 = !{i64 -8866472398068703495}
!10 = !{i64 -6821981863031197316}
!11 = !{i64 -4017733740984127757}
!12 = !{i32 8, !"PIC Level", i32 2}
!13 = !{i32 7, !"PIE Level", i32 2}
!14 = !{i32 2, !"RtLibUseGOT", i32 1}
!15 = !{i32 7, !"uwtable", i32 2}
!16 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!17 = !{i64 6306696148432593542}
!18 = !{i64 -219034399272094629}
!19 = !{i64 -6579069405863205686}
!20 = !{i64 -338754865064697539}
!21 = !{i64 7649320932171570310}
!22 = !{i64 1309209111340693}
!23 = !{i64 -8572663073678993131}
!24 = !{i64 -6758343172552187982}
!25 = !{i64 7919023979109588942}
!26 = !{i64 7024126279362550397}
!27 = !{i64 5401176725739409109}
!28 = !{i64 4406686876682184320}
!29 = !{i64 6092526632700959130}
!30 = !{i64 6313361303747965764}
!31 = !{i64 -6057074248059416547}
!32 = !{i64 -4629737466255724712}
!33 = !{i64 6893296807919708173}
!34 = !{i64 -3711448755594545536}
!35 = !{i64 8676825048288284136}
!36 = !{i64 8490178114204796758}
!37 = !{i64 7256791539919954414}
!38 = !{i64 4486721425481815929}
!39 = !{i64 7170587616316514145}
!40 = !{i64 1490448531615452475}
!41 = !{i64 4596440656135779635}
!42 = !{i64 8520601204571423985}
!43 = !{i64 -2624081020897602054}
