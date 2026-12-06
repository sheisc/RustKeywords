; ModuleID = '4xcvp8njimocpp8z5ja7ohkrb'
source_filename = "4xcvp8njimocpp8z5ja7ohkrb"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCshaphmDFU1wn_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CshaphmDFU1wn_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CshaphmDFU1wn_4main }>, align 8, !guid !0
@alloc_2325a7526b62717996f19be5cdb5a5cb = private unnamed_addr constant [23 x i8] c"\04r = \C0\07, v = (\C0\02, \C0\02)\0A\00", align 1, !guid !1
@alloc_dff838108c59165a1a4997430937afec = private unnamed_addr constant [21 x i8] c"\101 % 0 panicked: \C0\01\0A\00", align 1, !guid !2
@alloc_0625062a5eee489a7813ee965a38d15a = private unnamed_addr constant [198 x i8] c"unsafe precondition(s) violated: Alignment::new_unchecked requires a power of two\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !3
@alloc_8cf3531fd3c828ab298b686071a40c17 = private unnamed_addr constant [259 x i8] c"unsafe precondition(s) violated: Layout::from_size_alignment_unchecked requires that the rounded-up allocation size does not exceed isize::MAX\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !4
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !5
@alloc_cfadfe50189b479c98ba1a525fcca3da = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0D\00\00\00\0B\00\00\00" }>, align 8, !guid !6
@alloc_5c3051534010064020301a98078891b7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0D\00\00\00\19\00\00\00" }>, align 8, !guid !7
@alloc_96fba0c716eb51ad19765b07f7eae685 = private unnamed_addr constant [82 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/mem/alignment.rs\00", align 1, !guid !8
@alloc_36393010b8cf9b5eb6bfd9d184cd4568 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_96fba0c716eb51ad19765b07f7eae685, [16 x i8] c"Q\00\00\00\00\00\00\00\A1\00\00\00\12\00\00\00" }>, align 8, !guid !9
@alloc_bdcb46edc30d2942940ea5a6657fe31a = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/alloc/layout.rs\00", align 1, !guid !10
@alloc_ea0a7407f7811b555b2c623eacc92a18 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_bdcb46edc30d2942940ea5a6657fe31a, [16 x i8] c"P\00\00\00\00\00\00\00\07\01\00\00\12\00\00\00" }>, align 8, !guid !11
@alloc_7baa7fdb834435ebdc9a757966ff9428 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\15\00\00\00\05\00\00\00" }>, align 8, !guid !12

; <core::fmt::rt::Argument>::new_display::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECshaphmDFU1wn_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !18 {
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
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECshaphmDFU1wn_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !19 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<21, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj15_Kj1_ECshaphmDFU1wn_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !20 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; <core::fmt::Arguments>::new::<23, 3>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj17_Kj3_ECshaphmDFU1wn_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !21 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECshaphmDFU1wn_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !22 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; std::panic::catch_unwind::<main::main::{closure#0}, i32>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCs6dJFaLZZr4u_3std5panic12catch_unwindNCNvCshaphmDFU1wn_4main4main0lEBK_(ptr sret([16 x i8]) align 8 %_0) unnamed_addr #1 !guid !23 {
start:
  %data = alloca [16 x i8], align 8
  %_4 = call i1 @__rust_try(ptr @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7do_callNCNvCshaphmDFU1wn_4main4main0lEBY_, ptr %data, ptr @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind8do_catchNCNvCshaphmDFU1wn_4main4main0lEBZ_)
  br i1 %_4, label %bb2, label %bb3

bb3:                                              ; preds = %start
  %slot = load i32, ptr %data, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i32 %slot, ptr %0, align 8
  store ptr null, ptr %_0, align 8
  br label %bb4

bb2:                                              ; preds = %start
  %slot.0 = load ptr, ptr %data, align 8
  %1 = getelementptr inbounds i8, ptr %data, i64 8
  %slot.1 = load ptr, ptr %1, align 8
  store ptr %slot.0, ptr %_0, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %slot.1, ptr %2, align 8
  br label %bb4

bb4:                                              ; preds = %bb2, %bb3
  ret void
}

; core::ptr::drop_glue::<dyn core::any::Any + core::marker::Send>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_ECshaphmDFU1wn_4main(ptr %_1.0, ptr align 8 %_1.1) unnamed_addr #1 !guid !24 {
start:
  %0 = getelementptr inbounds i8, ptr %_1.1, i64 0
  %1 = load ptr, ptr %0, align 8, !invariant.load !25
  %2 = icmp ne ptr %1, null
  br i1 %2, label %is_not_null, label %bb1

is_not_null:                                      ; preds = %start
  call void %1(ptr %_1.0)
  br label %bb1

bb1:                                              ; preds = %is_not_null, %start
  ret void
}

; core::ptr::drop_glue::<core::result::Result<i32, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECshaphmDFU1wn_4main(ptr align 8 %_1) unnamed_addr #1 !guid !26 {
start:
  %0 = load ptr, ptr %_1, align 8
  %1 = ptrtoint ptr %0 to i64
  %2 = icmp eq i64 %1, 0
  %_2 = select i1 %2, i64 0, i64 1
  %3 = icmp eq i64 %_2, 0
  br i1 %3, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECshaphmDFU1wn_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECshaphmDFU1wn_4main(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !27 {
start:
  %0 = alloca [16 x i8], align 8
  %_6.0 = load ptr, ptr %_1, align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %_6.1 = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %_6.1, i64 0
  %3 = load ptr, ptr %2, align 8, !invariant.load !25
  %4 = icmp ne ptr %3, null
  br i1 %4, label %is_not_null, label %bb3

is_not_null:                                      ; preds = %start
  invoke void %3(ptr %_6.0)
          to label %bb3 unwind label %cleanup

bb3:                                              ; preds = %is_not_null, %start
; call <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::ops::drop::Drop>::drop
  call void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCshaphmDFU1wn_4main(ptr align 8 %_1)
  ret void

bb4:                                              ; preds = %cleanup
; invoke <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::ops::drop::Drop>::drop
  invoke void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCshaphmDFU1wn_4main(ptr align 8 %_1) #13
          to label %bb2 unwind label %terminate

cleanup:                                          ; preds = %is_not_null
  %5 = landingpad { ptr, i32 }
          cleanup
  %6 = extractvalue { ptr, i32 } %5, 0
  %7 = extractvalue { ptr, i32 } %5, 1
  store ptr %6, ptr %0, align 8
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %7, ptr %8, align 8
  br label %bb4

terminate:                                        ; preds = %bb4
  %9 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #14
  unreachable

bb2:                                              ; preds = %bb4
  %10 = load ptr, ptr %0, align 8
  %11 = getelementptr inbounds i8, ptr %0, i64 8
  %12 = load i32, ptr %11, align 8
  %13 = insertvalue { ptr, i32 } poison, ptr %10, 0
  %14 = insertvalue { ptr, i32 } %13, i32 %12, 1
  resume { ptr, i32 } %14
}

; core::hint::black_box::<main::V>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCshaphmDFU1wn_4main1VEBE_(i32 %dummy.0, i32 %dummy.1) unnamed_addr #0 !guid !28 {
start:
  %_0 = alloca [8 x i8], align 4
  store i32 %dummy.0, ptr %_0, align 4
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %dummy.1, ptr %0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !29
  %1 = load i32, ptr %_0, align 4
  %2 = getelementptr inbounds i8, ptr %_0, i64 4
  %3 = load i32, ptr %2, align 4
  %4 = insertvalue { i32, i32 } poison, i32 %1, 0
  %5 = insertvalue { i32, i32 } %4, i32 %3, 1
  ret { i32, i32 } %5
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECshaphmDFU1wn_4main(i32 %dummy) unnamed_addr #0 !guid !30 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !29
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECshaphmDFU1wn_4main(ptr %f) unnamed_addr #2 !guid !31 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCshaphmDFU1wn_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !29
  ret void
}

; std::panicking::catch_unwind::do_call::<main::main::{closure#0}, i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7do_callNCNvCshaphmDFU1wn_4main4main0lEBY_(ptr %data) unnamed_addr #0 !guid !32 {
start:
; call main::main::{closure#0}
  %value = call i32 @_RNCNvCshaphmDFU1wn_4main4main0B3_()
  store i32 %value, ptr %data, align 8
  ret void
}

; std::panicking::catch_unwind::do_catch::<main::main::{closure#0}, i32>
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind8do_catchNCNvCshaphmDFU1wn_4main4main0lEBZ_(ptr %data, ptr %payload) unnamed_addr #3 personality ptr @rust_eh_personality !guid !33 {
start:
; invoke std::panicking::catch_unwind::cleanup
  %0 = invoke { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr %payload)
          to label %bb1 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #14
  unreachable

bb1:                                              ; preds = %start
  %obj.0 = extractvalue { ptr, ptr } %0, 0
  %obj.1 = extractvalue { ptr, ptr } %0, 1
  store ptr %obj.0, ptr %data, align 8
  %2 = getelementptr inbounds i8, ptr %data, i64 8
  store ptr %obj.1, ptr %2, align 8
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CshaphmDFU1wn_4main(ptr align 8 %_1) unnamed_addr #0 !guid !34 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECshaphmDFU1wn_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCshaphmDFU1wn_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; main::main::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCNvCshaphmDFU1wn_4main4main0B3_() unnamed_addr #0 !guid !35 {
start:
; call core::hint::black_box::<i32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECshaphmDFU1wn_4main(i32 1)
; call core::hint::black_box::<i32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECshaphmDFU1wn_4main(i32 0)
  %_0 = call i32 @rem_i32(i32 %_2, i32 %_3)
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCshaphmDFU1wn_4main(ptr %_1) unnamed_addr #0 !guid !36 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCshaphmDFU1wn_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCshaphmDFU1wn_4main4main() unnamed_addr #1 personality ptr @rust_eh_personality !guid !37 {
start:
  %0 = alloca [16 x i8], align 8
  %_29 = alloca [16 x i8], align 8
  %args2 = alloca [16 x i8], align 8
  %_26 = alloca [1 x i8], align 1
  %z = alloca [16 x i8], align 8
  %_18 = alloca [16 x i8], align 8
  %_17 = alloca [16 x i8], align 8
  %_16 = alloca [16 x i8], align 8
  %args1 = alloca [48 x i8], align 8
  %args = alloca [24 x i8], align 8
  %v = alloca [8 x i8], align 4
  %r = alloca [4 x i8], align 4
; call core::hint::black_box::<i32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECshaphmDFU1wn_4main(i32 -7)
; call core::hint::black_box::<i32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECshaphmDFU1wn_4main(i32 2)
  %1 = call i32 @rem_i32(i32 %_2, i32 %_3)
  store i32 %1, ptr %r, align 4
; call core::hint::black_box::<main::V>
  %2 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCshaphmDFU1wn_4main1VEBE_(i32 10, i32 20)
  %_5.0 = extractvalue { i32, i32 } %2, 0
  %_5.1 = extractvalue { i32, i32 } %2, 1
; call core::hint::black_box::<main::V>
  %3 = call { i32, i32 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCshaphmDFU1wn_4main1VEBE_(i32 3, i32 -6)
  %_7.0 = extractvalue { i32, i32 } %3, 0
  %_7.1 = extractvalue { i32, i32 } %3, 1
  %4 = call { i32, i32 } @rem_v(i32 %_5.0, i32 %_5.1, i32 %_7.0, i32 %_7.1)
  %5 = extractvalue { i32, i32 } %4, 0
  %6 = extractvalue { i32, i32 } %4, 1
  store i32 %5, ptr %v, align 4
  %7 = getelementptr inbounds i8, ptr %v, i64 4
  store i32 %6, ptr %7, align 4
  %_13 = getelementptr inbounds i8, ptr %v, i64 4
  store ptr %v, ptr %args, align 8
  %8 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %_13, ptr %8, align 8
  %9 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %r, ptr %9, align 8
  %10 = getelementptr inbounds i8, ptr %args, i64 16
  %_32 = load ptr, ptr %10, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECshaphmDFU1wn_4main(ptr sret([16 x i8]) align 8 %_16, ptr align 4 %_32)
  %_33 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECshaphmDFU1wn_4main(ptr sret([16 x i8]) align 8 %_17, ptr align 4 %_33)
  %11 = getelementptr inbounds i8, ptr %args, i64 8
  %_34 = load ptr, ptr %11, align 8
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECshaphmDFU1wn_4main(ptr sret([16 x i8]) align 8 %_18, ptr align 4 %_34)
  %12 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %12, ptr align 8 %_16, i64 16, i1 false)
  %13 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %13, ptr align 8 %_17, i64 16, i1 false)
  %14 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %14, ptr align 8 %_18, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<23, 3>
  %15 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj17_Kj3_ECshaphmDFU1wn_4main(ptr @alloc_2325a7526b62717996f19be5cdb5a5cb, ptr align 8 %args1)
  %_10.0 = extractvalue { ptr, ptr } %15, 0
  %_10.1 = extractvalue { ptr, ptr } %15, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_10.0, ptr %_10.1)
; call std::panic::catch_unwind::<main::main::{closure#0}, i32>
  call void @_RINvNtCs6dJFaLZZr4u_3std5panic12catch_unwindNCNvCshaphmDFU1wn_4main4main0lEBK_(ptr sret([16 x i8]) align 8 %z)
; invoke <core::result::Result<i32, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>::is_err
  %16 = invoke zeroext i1 @_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6is_errCshaphmDFU1wn_4main(ptr align 8 %z)
          to label %bb13 unwind label %cleanup

bb18:                                             ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::result::Result<i32, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECshaphmDFU1wn_4main(ptr align 8 %z) #13
          to label %bb19 unwind label %terminate

cleanup:                                          ; preds = %bb15, %bb14, %bb13, %start
  %17 = landingpad { ptr, i32 }
          cleanup
  %18 = extractvalue { ptr, i32 } %17, 0
  %19 = extractvalue { ptr, i32 } %17, 1
  store ptr %18, ptr %0, align 8
  %20 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %19, ptr %20, align 8
  br label %bb18

bb13:                                             ; preds = %start
  %21 = zext i1 %16 to i8
  store i8 %21, ptr %_26, align 1
; invoke <core::fmt::rt::Argument>::new_display::<bool>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECshaphmDFU1wn_4main(ptr sret([16 x i8]) align 8 %_29, ptr %_26)
          to label %bb14 unwind label %cleanup

bb14:                                             ; preds = %bb13
  %22 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args2, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %22, ptr align 8 %_29, i64 16, i1 false)
; invoke <core::fmt::Arguments>::new::<21, 1>
  %23 = invoke { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj15_Kj1_ECshaphmDFU1wn_4main(ptr @alloc_dff838108c59165a1a4997430937afec, ptr align 8 %args2)
          to label %bb15 unwind label %cleanup

bb15:                                             ; preds = %bb14
  %_23.0 = extractvalue { ptr, ptr } %23, 0
  %_23.1 = extractvalue { ptr, ptr } %23, 1
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_23.0, ptr %_23.1)
          to label %bb16 unwind label %cleanup

bb16:                                             ; preds = %bb15
; call core::ptr::drop_glue::<core::result::Result<i32, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECshaphmDFU1wn_4main(ptr align 8 %z)
  ret void

terminate:                                        ; preds = %bb18
  %24 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #14
  unreachable

bb19:                                             ; preds = %bb18
  %25 = load ptr, ptr %0, align 8
  %26 = getelementptr inbounds i8, ptr %0, i64 8
  %27 = load i32, ptr %26, align 8
  %28 = insertvalue { ptr, i32 } poison, ptr %25, 0
  %29 = insertvalue { ptr, i32 } %28, i32 %27, 1
  resume { ptr, i32 } %29
}

; <core::result::Result<i32, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>::is_err
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6is_errCshaphmDFU1wn_4main(ptr align 8 %self) unnamed_addr #0 !guid !38 {
start:
  %0 = load ptr, ptr %self, align 8
  %1 = ptrtoint ptr %0 to i64
  %2 = icmp eq i64 %1, 0
  %_3 = select i1 %2, i64 0, i64 1
  %_2 = icmp eq i64 %_3, 0
  %_0 = xor i1 %_2, true
  ret i1 %_0
}

; <core::mem::alignment::Alignment>::new_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCshaphmDFU1wn_4main(i64 %align, ptr align 8 %0) unnamed_addr #3 !guid !39 {
start:
  %1 = call i64 @llvm.ctpop.i64(i64 %align)
  %_6 = trunc i64 %1 to i32
  %_2 = icmp eq i32 %_6, 1
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_0625062a5eee489a7813ee965a38d15a, ptr inttoptr (i64 397 to ptr), i1 zeroext false, ptr align 8 %0) #15
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCshaphmDFU1wn_4main(i64 %size, i64 %alignment, ptr align 8 %0) unnamed_addr #3 !guid !40 {
start:
  %_7 = sub nuw i64 -9223372036854775808, %alignment
  %_3 = icmp ule i64 %size, %_7
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_8cf3531fd3c828ab298b686071a40c17, ptr inttoptr (i64 519 to ptr), i1 zeroext false, ptr align 8 %0) #15
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <main::V as core::ops::arith::Rem>::rem
; Function Attrs: nonlazybind uwtable
define internal { i32, i32 } @_RNvXCshaphmDFU1wn_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Rem3rem(i32 %self.0, i32 %self.1, i32 %o.0, i32 %o.1) unnamed_addr #1 !guid !41 {
start:
  %_6 = icmp eq i32 %o.0, 0
  br i1 %_6, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_7 = icmp eq i32 %o.0, -1
  %_8 = icmp eq i32 %self.0, -2147483648
  %_9 = and i1 %_7, %_8
  br i1 %_9, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_rem_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr align 8 @alloc_cfadfe50189b479c98ba1a525fcca3da) #16
  unreachable

bb2:                                              ; preds = %bb1
  %_3 = srem i32 %self.0, %o.0
  %_13 = icmp eq i32 %o.1, 0
  br i1 %_13, label %panic2, label %bb3

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_rem_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr align 8 @alloc_cfadfe50189b479c98ba1a525fcca3da) #16
  unreachable

bb3:                                              ; preds = %bb2
  %_14 = icmp eq i32 %o.1, -1
  %_15 = icmp eq i32 %self.1, -2147483648
  %_16 = and i1 %_14, %_15
  br i1 %_16, label %panic3, label %bb4

panic2:                                           ; preds = %bb2
; call core::panicking::panic_const::panic_const_rem_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr align 8 @alloc_5c3051534010064020301a98078891b7) #16
  unreachable

bb4:                                              ; preds = %bb3
  %_10 = srem i32 %self.1, %o.1
  %0 = insertvalue { i32, i32 } poison, i32 %_3, 0
  %1 = insertvalue { i32, i32 } %0, i32 %_10, 1
  ret { i32, i32 } %1

panic3:                                           ; preds = %bb3
; call core::panicking::panic_const::panic_const_rem_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr align 8 @alloc_5c3051534010064020301a98078891b7) #16
  unreachable
}

; <alloc::alloc::Global as core::alloc::Allocator>::deallocate
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCshaphmDFU1wn_4main(ptr %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #0 !guid !42 {
start:
  %0 = icmp eq i64 %layout.1, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %bb1, %start
  ret void

bb1:                                              ; preds = %start
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr %ptr, i64 %layout.1, i64 %layout.0) #17
  br label %bb2
}

; <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCshaphmDFU1wn_4main(ptr align 8 %self) unnamed_addr #0 !guid !43 {
start:
  %ptr.0 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %ptr.1 = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %ptr.1, i64 8
  %size = load i64, ptr %1, align 8, !invariant.load !25
  %2 = getelementptr inbounds i8, ptr %ptr.1, i64 16
  %3 = load i64, ptr %2, align 8, !invariant.load !25
  %4 = getelementptr inbounds i8, ptr %ptr.1, i64 8
  %5 = load i64, ptr %4, align 8, !invariant.load !25
  %6 = getelementptr inbounds i8, ptr %ptr.1, i64 16
  %align = load i64, ptr %6, align 8, !invariant.load !25
  br label %bb6

bb6:                                              ; preds = %start
; call <core::mem::alignment::Alignment>::new_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCshaphmDFU1wn_4main(i64 %align, ptr align 8 @alloc_36393010b8cf9b5eb6bfd9d184cd4568) #17
  br label %bb7

bb7:                                              ; preds = %bb6
  br label %bb8

bb8:                                              ; preds = %bb7
; call <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCshaphmDFU1wn_4main(i64 %size, i64 %align, ptr align 8 @alloc_ea0a7407f7811b555b2c623eacc92a18) #17
  br label %bb9

bb9:                                              ; preds = %bb8
  %7 = icmp eq i64 %size, 0
  br i1 %7, label %bb3, label %bb1

bb3:                                              ; preds = %bb1, %bb9
  ret void

bb1:                                              ; preds = %bb9
  %_7 = getelementptr inbounds i8, ptr %self, i64 16
; call <alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCshaphmDFU1wn_4main(ptr %_7, ptr %ptr.0, i64 %align, i64 %size)
  br label %bb3
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCshaphmDFU1wn_4main() unnamed_addr #0 !guid !44 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCshaphmDFU1wn_4main(ptr %_1) unnamed_addr #0 !guid !45 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCshaphmDFU1wn_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !46 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CshaphmDFU1wn_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @rem_i32(i32 %a, i32 %b) unnamed_addr #2 !guid !47 {
start:
  %_3 = icmp eq i32 %b, 0
  br i1 %_3, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp eq i32 %b, -1
  %_5 = icmp eq i32 %a, -2147483648
  %_6 = and i1 %_4, %_5
  br i1 %_6, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_rem_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr align 8 @alloc_7baa7fdb834435ebdc9a757966ff9428) #16
  unreachable

bb2:                                              ; preds = %bb1
  %_0 = srem i32 %a, %b
  ret i32 %_0

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_rem_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr align 8 @alloc_7baa7fdb834435ebdc9a757966ff9428) #16
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { i32, i32 } @rem_v(i32 %p.0, i32 %p.1, i32 %q.0, i32 %q.1) unnamed_addr #2 !guid !48 {
start:
; call <main::V as core::ops::arith::Rem>::rem
  %0 = call { i32, i32 } @_RNvXCshaphmDFU1wn_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Rem3rem(i32 %p.0, i32 %p.1, i32 %q.0, i32 %q.1)
  %_0.0 = extractvalue { i32, i32 } %0, 0
  %_0.1 = extractvalue { i32, i32 } %0, 1
  %1 = insertvalue { i32, i32 } poison, i32 %_0.0, 0
  %2 = insertvalue { i32, i32 } %1, i32 %_0.1, 1
  ret { i32, i32 } %2
}

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind
define internal zeroext i1 @__rust_try(ptr %0, ptr %1, ptr %2) unnamed_addr #5 personality ptr @rust_eh_personality !guid !49 {
entry-block:
  invoke void %0(ptr %1)
          to label %then unwind label %catch

then:                                             ; preds = %entry-block
  ret i1 false

catch:                                            ; preds = %entry-block
  %3 = landingpad { ptr, i32 }
          catch ptr null
  %4 = extractvalue { ptr, i32 } %3, 0
  call void %2(ptr %1, ptr %4)
  ret i1 true
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #6

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #7

; std::panicking::catch_unwind::cleanup
; Function Attrs: cold minsize nonlazybind optsize uwtable
declare { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr) unnamed_addr #8

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() unnamed_addr #7

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #9

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #10

; core::panicking::panic_const::panic_const_rem_by_zero
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr align 8) unnamed_addr #11

; core::panicking::panic_const::panic_const_rem_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr align 8) unnamed_addr #11

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr captures(address), i64, i64) unnamed_addr #12

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #5 !guid !50 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECshaphmDFU1wn_4main(ptr @_RNvCshaphmDFU1wn_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nonlazybind "target-cpu"="x86-64" }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { cold minsize nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #13 = { cold }
attributes #14 = { cold noreturn nounwind }
attributes #15 = { noreturn nounwind }
attributes #16 = { noreturn }
attributes #17 = { nounwind }

!llvm.module.flags = !{!13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = !{i64 -7519294228736479471}
!1 = !{i64 -6583507954160705766}
!2 = !{i64 -1858197027838476253}
!3 = !{i64 -7872081334134736626}
!4 = !{i64 -558051416124064380}
!5 = !{i64 5615520106424522243}
!6 = !{i64 2143618121361535507}
!7 = !{i64 6913693048219742951}
!8 = !{i64 -9105639467796832032}
!9 = !{i64 4325178693259299923}
!10 = !{i64 4611345045444871021}
!11 = !{i64 2620387938362941204}
!12 = !{i64 -5549604844756758318}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"PIE Level", i32 2}
!15 = !{i32 2, !"RtLibUseGOT", i32 1}
!16 = !{i32 7, !"uwtable", i32 2}
!17 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!18 = !{i64 6940052368646894086}
!19 = !{i64 595751649868674435}
!20 = !{i64 5437709813063473410}
!21 = !{i64 -6490191732207282223}
!22 = !{i64 8824798678226208014}
!23 = !{i64 5495719696153213669}
!24 = !{i64 -6792637964264057806}
!25 = !{}
!26 = !{i64 7288382995236762432}
!27 = !{i64 7089058409352962388}
!28 = !{i64 -9050666450927370393}
!29 = !{i64 1310085284669281}
!30 = !{i64 -2452591837355070445}
!31 = !{i64 -3106143352418261660}
!32 = !{i64 9034966659143997892}
!33 = !{i64 -4748436617020012092}
!34 = !{i64 -7116652143084612197}
!35 = !{i64 6527446151218825186}
!36 = !{i64 -9154294895216962039}
!37 = !{i64 3938329081985798455}
!38 = !{i64 510544999125320826}
!39 = !{i64 -6163414267297446430}
!40 = !{i64 5278968433415091369}
!41 = !{i64 -5760134018705520570}
!42 = !{i64 -3807842537354798217}
!43 = !{i64 -8692815232389701615}
!44 = !{i64 3730753186482641443}
!45 = !{i64 -2449007528972440359}
!46 = !{i64 -3745137662210802863}
!47 = !{i64 117407530350386968}
!48 = !{i64 8678353725009498687}
!49 = !{i64 -2142749474200233413}
!50 = !{i64 -2624081020897602054}
