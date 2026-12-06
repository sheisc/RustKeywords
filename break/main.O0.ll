; ModuleID = '9owtyi08g6wnuv8hycz0vcvr9'
source_filename = "9owtyi08g6wnuv8hycz0vcvr9"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1Xab1nmIBrx_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1Xab1nmIBrx_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1Xab1nmIBrx_4main }>, align 8, !guid !0
@alloc_eb14dec6b38dab82c8afd5375dad127f = private unnamed_addr constant [17 x i8] c"\0Cfirst_neg = \C0\01\0A\00", align 1, !guid !1
@alloc_58f064da64534d3f17b17f4a0626805b = private unnamed_addr constant [92 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/iter/adapters/enumerate.rs\00", align 1, !guid !2
@alloc_567a5caf69f647f5ddb50b0c78eb472c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_58f064da64534d3f17b17f4a0626805b, [16 x i8] c"[\00\00\00\00\00\00\00R\00\00\00\09\00\00\00" }>, align 8, !guid !3

; <core::fmt::rt::Argument>::new_display::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayjECs1Xab1nmIBrx_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #0 !guid !9 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<17, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj1_ECs1Xab1nmIBrx_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !10 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs1Xab1nmIBrx_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !11 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<&[i32]>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSlECs1Xab1nmIBrx_4main(ptr align 4 %dummy.0, i64 %dummy.1) unnamed_addr #0 !guid !12 {
start:
  %_0 = alloca [16 x i8], align 8
  store ptr %dummy.0, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %dummy.1, ptr %0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !13
  %1 = load ptr, ptr %_0, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = insertvalue { ptr, i64 } poison, ptr %1, 0
  %5 = insertvalue { ptr, i64 } %4, i64 %3, 1
  ret { ptr, i64 } %5
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1Xab1nmIBrx_4main(ptr %f) unnamed_addr #2 !guid !14 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1Xab1nmIBrx_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1Xab1nmIBrx_4main(ptr align 8 %_1) unnamed_addr #0 !guid !15 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1Xab1nmIBrx_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs1Xab1nmIBrx_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1Xab1nmIBrx_4main(ptr %_1) unnamed_addr #0 !guid !16 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1Xab1nmIBrx_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs1Xab1nmIBrx_4main4main() unnamed_addr #1 !guid !17 {
start:
  %_11 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %r = alloca [8 x i8], align 8
  %data = alloca [20 x i8], align 4
  %0 = getelementptr inbounds nuw i32, ptr %data, i64 0
  store i32 4, ptr %0, align 4
  %1 = getelementptr inbounds nuw i32, ptr %data, i64 1
  store i32 8, ptr %1, align 4
  %2 = getelementptr inbounds nuw i32, ptr %data, i64 2
  store i32 -1, ptr %2, align 4
  %3 = getelementptr inbounds nuw i32, ptr %data, i64 3
  store i32 7, ptr %3, align 4
  %4 = getelementptr inbounds nuw i32, ptr %data, i64 4
  store i32 -3, ptr %4, align 4
; call core::hint::black_box::<&[i32]>
  %5 = call { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSlECs1Xab1nmIBrx_4main(ptr align 4 %data, i64 5)
  %_3.0 = extractvalue { ptr, i64 } %5, 0
  %_3.1 = extractvalue { ptr, i64 } %5, 1
  %6 = call i64 @first_neg(ptr align 4 %_3.0, i64 %_3.1)
  store i64 %6, ptr %r, align 8
; call <core::fmt::rt::Argument>::new_display::<usize>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayjECs1Xab1nmIBrx_4main(ptr sret([16 x i8]) align 8 %_11, ptr align 8 %r)
  %7 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %7, ptr align 8 %_11, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<17, 1>
  %8 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj1_ECs1Xab1nmIBrx_4main(ptr @alloc_eb14dec6b38dab82c8afd5375dad127f, ptr align 8 %args)
  %_7.0 = extractvalue { ptr, ptr } %8, 0
  %_7.1 = extractvalue { ptr, ptr } %8, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_7.0, ptr %_7.1)
  ret void
}

; <[i32]>::iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNvMNtCsiNekjdl96nZ_4core5sliceSl4iterCs1Xab1nmIBrx_4main(ptr align 4 %self.0, i64 %self.1) unnamed_addr #0 !guid !18 {
start:
; call <core::slice::iter::Iter<i32>>::new
  %0 = call { ptr, ptr } @_RNvMs4_NtNtCsiNekjdl96nZ_4core5slice4iterINtB5_4IterlE3newCs1Xab1nmIBrx_4main(ptr align 4 %self.0, i64 %self.1)
  %_0.0 = extractvalue { ptr, ptr } %0, 0
  %_0.1 = extractvalue { ptr, ptr } %0, 1
  %1 = insertvalue { ptr, ptr } poison, ptr %_0.0, 0
  %2 = insertvalue { ptr, ptr } %1, ptr %_0.1, 1
  ret { ptr, ptr } %2
}

; <core::slice::iter::Iter<i32>>::new
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNvMs4_NtNtCsiNekjdl96nZ_4core5slice4iterINtB5_4IterlE3newCs1Xab1nmIBrx_4main(ptr align 4 %slice.0, i64 %slice.1) unnamed_addr #0 !guid !19 {
start:
  %end_or_len = alloca [8 x i8], align 8
  br label %bb2

bb2:                                              ; preds = %start
  %_6 = getelementptr inbounds nuw i32, ptr %slice.0, i64 %slice.1
  store ptr %_6, ptr %end_or_len, align 8
  br label %bb3

bb3:                                              ; preds = %bb2
  %_0.1 = load ptr, ptr %end_or_len, align 8
  %0 = insertvalue { ptr, ptr } poison, ptr %slice.0, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %_0.1, 1
  ret { ptr, ptr } %1

bb1:                                              ; No predecessors!
  unreachable
}

; <core::iter::adapters::enumerate::Enumerate<core::slice::iter::Iter<i32>> as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB6_8adapters9enumerate9EnumerateINtNtNtB8_5slice4iter4IterlEENtB2_12IntoIterator9into_iterCs1Xab1nmIBrx_4main(ptr sret([24 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #0 !guid !20 {
start:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %self, i64 24, i1 false)
  ret void
}

; <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterlENtNtNtNtBa_4iter6traits8iterator8Iterator4nextCs1Xab1nmIBrx_4main(ptr align 8 %self) unnamed_addr #0 !guid !21 {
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
  %_16 = getelementptr inbounds nuw i32, ptr %ptr, i64 1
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

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs1Xab1nmIBrx_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <core::iter::adapters::enumerate::Enumerate<core::slice::iter::Iter<i32>> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, ptr } @_RNvXs_NtNtNtCsiNekjdl96nZ_4core4iter8adapters9enumerateINtB4_9EnumerateINtNtNtBa_5slice4iter4IterlEENtNtNtB8_6traits8iterator8Iterator4nextCs1Xab1nmIBrx_4main(ptr align 8 %self) unnamed_addr #0 personality ptr @rust_eh_personality !guid !23 {
start:
  %self1 = alloca [8 x i8], align 8
  %_3 = alloca [8 x i8], align 8
  %_0 = alloca [16 x i8], align 8
; call <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::next
  %0 = call align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterlENtNtNtNtBa_4iter6traits8iterator8Iterator4nextCs1Xab1nmIBrx_4main(ptr align 8 %self)
  store ptr %0, ptr %self1, align 8
  %1 = load ptr, ptr %self1, align 8
  %2 = ptrtoint ptr %1 to i64
  %3 = icmp eq i64 %2, 0
  %_12 = select i1 %3, i64 0, i64 1
  %4 = trunc nuw i64 %_12 to i1
  br i1 %4, label %bb8, label %bb7

bb8:                                              ; preds = %start
  %v = load ptr, ptr %self1, align 8
  store ptr %v, ptr %_3, align 8
  %val = load ptr, ptr %_3, align 8
  %5 = getelementptr inbounds i8, ptr %self, i64 16
  %i = load i64, ptr %5, align 8
  %6 = getelementptr inbounds i8, ptr %self, i64 16
  %7 = load i64, ptr %6, align 8
  %_9.0 = add i64 %7, 1
  %_9.1 = icmp ult i64 %_9.0, %7
  br i1 %_9.1, label %panic, label %bb3

bb7:                                              ; preds = %start
  %8 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr null, ptr %8, align 8
  br label %bb4

bb4:                                              ; preds = %bb3, %bb7
  %9 = load i64, ptr %_0, align 8
  %10 = getelementptr inbounds i8, ptr %_0, i64 8
  %11 = load ptr, ptr %10, align 8
  %12 = insertvalue { i64, ptr } poison, i64 %9, 0
  %13 = insertvalue { i64, ptr } %12, ptr %11, 1
  ret { i64, ptr } %13

bb3:                                              ; preds = %bb8
  %14 = getelementptr inbounds i8, ptr %self, i64 16
  store i64 %_9.0, ptr %14, align 8
  store i64 %i, ptr %_0, align 8
  %15 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %val, ptr %15, align 8
  br label %bb4

panic:                                            ; preds = %bb8
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_567a5caf69f647f5ddb50b0c78eb472c) #7
  unreachable

bb2:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1Xab1nmIBrx_4main(ptr %_1) unnamed_addr #0 !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::enumerate
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYINtNtNtCsiNekjdl96nZ_4core5slice4iter4IterlENtNtNtNtB9_4iter6traits8iterator8Iterator9enumerateCs1Xab1nmIBrx_4main(ptr sret([24 x i8]) align 8 %_0, ptr %self.0, ptr %self.1) unnamed_addr #0 !guid !25 {
start:
  store ptr %self.0, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %self.1, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %_0, i64 16
  store i64 0, ptr %1, align 8
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1Xab1nmIBrx_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !26 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1Xab1nmIBrx_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i64 @first_neg(ptr align 4 %xs.0, i64 %xs.1) unnamed_addr #2 !guid !27 {
start:
  %_7 = alloca [16 x i8], align 8
  %iter = alloca [24 x i8], align 8
  %_4 = alloca [24 x i8], align 8
  %_3 = alloca [24 x i8], align 8
  %idx = alloca [8 x i8], align 8
  store i64 %xs.1, ptr %idx, align 8
; call <[i32]>::iter
  %0 = call { ptr, ptr } @_RNvMNtCsiNekjdl96nZ_4core5sliceSl4iterCs1Xab1nmIBrx_4main(ptr align 4 %xs.0, i64 %xs.1)
  %_5.0 = extractvalue { ptr, ptr } %0, 0
  %_5.1 = extractvalue { ptr, ptr } %0, 1
; call <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::enumerate
  call void @_RNvYINtNtNtCsiNekjdl96nZ_4core5slice4iter4IterlENtNtNtNtB9_4iter6traits8iterator8Iterator9enumerateCs1Xab1nmIBrx_4main(ptr sret([24 x i8]) align 8 %_4, ptr %_5.0, ptr %_5.1)
; call <core::iter::adapters::enumerate::Enumerate<core::slice::iter::Iter<i32>> as core::iter::traits::collect::IntoIterator>::into_iter
  call void @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB6_8adapters9enumerate9EnumerateINtNtNtB8_5slice4iter4IterlEENtB2_12IntoIterator9into_iterCs1Xab1nmIBrx_4main(ptr sret([24 x i8]) align 8 %_3, ptr align 8 %_4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %iter, ptr align 8 %_3, i64 24, i1 false)
  br label %bb4

bb4:                                              ; preds = %bb7, %start
; call <core::iter::adapters::enumerate::Enumerate<core::slice::iter::Iter<i32>> as core::iter::traits::iterator::Iterator>::next
  %1 = call { i64, ptr } @_RNvXs_NtNtNtCsiNekjdl96nZ_4core4iter8adapters9enumerateINtB4_9EnumerateINtNtNtBa_5slice4iter4IterlEENtNtNtB8_6traits8iterator8Iterator4nextCs1Xab1nmIBrx_4main(ptr align 8 %iter)
  %2 = extractvalue { i64, ptr } %1, 0
  %3 = extractvalue { i64, ptr } %1, 1
  store i64 %2, ptr %_7, align 8
  %4 = getelementptr inbounds i8, ptr %_7, i64 8
  store ptr %3, ptr %4, align 8
  %5 = load i64, ptr %_7, align 8
  %6 = getelementptr inbounds i8, ptr %_7, i64 8
  %7 = load ptr, ptr %6, align 8
  %8 = ptrtoint ptr %7 to i64
  %9 = icmp eq i64 %8, 0
  %_9 = select i1 %9, i64 0, i64 1
  %10 = trunc nuw i64 %_9 to i1
  br i1 %10, label %bb7, label %bb9

bb7:                                              ; preds = %bb4
  %i = load i64, ptr %_7, align 8
  %11 = getelementptr inbounds i8, ptr %_7, i64 8
  %_13 = load ptr, ptr %11, align 8
  %x = load i32, ptr %_13, align 4
  %_12 = icmp slt i32 %x, 0
  br i1 %_12, label %bb8, label %bb4

bb9:                                              ; preds = %bb8, %bb4
  %_0 = load i64, ptr %idx, align 8
  ret i64 %_0

bb8:                                              ; preds = %bb7
  store i64 %i, ptr %idx, align 8
  br label %bb9

bb6:                                              ; No predecessors!
  unreachable
}

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #1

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
define i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !28 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs1Xab1nmIBrx_4main(ptr @_RNvCs1Xab1nmIBrx_4main4main, i64 %2, ptr %1, i8 0)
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

!0 = !{i64 -5403657539309969997}
!1 = !{i64 -8954040948450087467}
!2 = !{i64 -1302803862906361529}
!3 = !{i64 648937195903613841}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 -5397700708485341237}
!10 = !{i64 3998670085420460891}
!11 = !{i64 157373010750039229}
!12 = !{i64 7567282204626582386}
!13 = !{i64 1307778887230792}
!14 = !{i64 1072751431571424781}
!15 = !{i64 -7940239087404037371}
!16 = !{i64 7139562598952640141}
!17 = !{i64 -1628040753359234998}
!18 = !{i64 5361340647154968635}
!19 = !{i64 7826949277305056959}
!20 = !{i64 -7273404692081778739}
!21 = !{i64 -4069288283042944937}
!22 = !{i64 2668913450718169493}
!23 = !{i64 -5281661664870196883}
!24 = !{i64 4362614571145057205}
!25 = !{i64 -1103996355596937060}
!26 = !{i64 5774966357438963307}
!27 = !{i64 5142885127050234617}
!28 = !{i64 -2624081020897602054}
