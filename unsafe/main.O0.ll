; ModuleID = 'ck0rrs0ol7a1j3415d66f2beh'
source_filename = "ck0rrs0ol7a1j3415d66f2beh"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs8KKB19q1Gi6_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8KKB19q1Gi6_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8KKB19q1Gi6_4main }>, align 8, !guid !0
@alloc_61247b90e1706a3f65e71312b599d3d1 = private unnamed_addr constant [4 x i8] c"\C0\01\0A\00", align 1, !guid !1
@alloc_3e1ebac14318b612ab4efabc52799932 = private unnamed_addr constant [186 x i8] c"unsafe precondition(s) violated: usize::unchecked_add cannot overflow\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !2
@alloc_00dff8439caad6372988b93e48984c22 = private unnamed_addr constant [79 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/iter/range.rs\00", align 1, !guid !3
@alloc_68af289211a740e148117975afea7a1e = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_00dff8439caad6372988b93e48984c22, [16 x i8] c"N\00\00\00\00\00\00\00$\02\00\00\01\00\00\00" }>, align 8, !guid !4
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !5
@alloc_2da0bd02ddc1d418bd365fcd366e1e3a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\00\1E\00\00\00" }>, align 8, !guid !6
@alloc_1c94792a9f7e8f3bbec77144c5a58864 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\00\1B\00\00\00" }>, align 8, !guid !7
@alloc_75f7981810379ac1883ccd9e0501a7bc = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\00\09\00\00\00" }>, align 8, !guid !8

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs8KKB19q1Gi6_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !14 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<4, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj4_Kj1_ECs8KKB19q1Gi6_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !15 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs8KKB19q1Gi6_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !16 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<[u32; 4]>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxAmj4_ECs8KKB19q1Gi6_4main(ptr sret([16 x i8]) align 4 %_0, ptr align 4 %dummy) unnamed_addr #0 !guid !17 {
start:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %_0, ptr align 4 %dummy, i64 16, i1 false)
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !18
  ret void
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs8KKB19q1Gi6_4main(ptr %f) unnamed_addr #2 !guid !19 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs8KKB19q1Gi6_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !18
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8KKB19q1Gi6_4main(ptr align 8 %_1) unnamed_addr #0 !guid !20 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs8KKB19q1Gi6_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs8KKB19q1Gi6_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs8KKB19q1Gi6_4main(ptr %_1) unnamed_addr #0 !guid !21 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs8KKB19q1Gi6_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs8KKB19q1Gi6_4main4main() unnamed_addr #1 !guid !22 {
start:
  %_15 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %s = alloca [4 x i8], align 4
  %_2 = alloca [16 x i8], align 4
  %v = alloca [16 x i8], align 4
  %0 = getelementptr inbounds nuw i32, ptr %_2, i64 0
  store i32 1, ptr %0, align 4
  %1 = getelementptr inbounds nuw i32, ptr %_2, i64 1
  store i32 2, ptr %1, align 4
  %2 = getelementptr inbounds nuw i32, ptr %_2, i64 2
  store i32 3, ptr %2, align 4
  %3 = getelementptr inbounds nuw i32, ptr %_2, i64 3
  store i32 4, ptr %3, align 4
; call core::hint::black_box::<[u32; 4]>
  call void @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxAmj4_ECs8KKB19q1Gi6_4main(ptr sret([16 x i8]) align 4 %v, ptr align 4 %_2)
  %4 = call i32 @sum_raw(ptr %v, i64 4)
  store i32 %4, ptr %s, align 4
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs8KKB19q1Gi6_4main(ptr sret([16 x i8]) align 8 %_15, ptr align 4 %s)
  %5 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %5, ptr align 8 %_15, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<4, 1>
  %6 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj4_Kj1_ECs8KKB19q1Gi6_4main(ptr @alloc_61247b90e1706a3f65e71312b599d3d1, ptr align 8 %args)
  %_11.0 = extractvalue { ptr, ptr } %6, 0
  %_11.1 = extractvalue { ptr, ptr } %6, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_11.0, ptr %_11.1)
  ret void
}

; <usize>::unchecked_add::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs9_NtCsiNekjdl96nZ_4core3numj13unchecked_add18precondition_checkCs8KKB19q1Gi6_4main(i64 %lhs, i64 %rhs, ptr align 8 %0) unnamed_addr #3 !guid !23 {
start:
  %_7.0 = add i64 %lhs, %rhs
  %_7.1 = icmp ult i64 %_7.0, %lhs
  br i1 %_7.1, label %bb1, label %bb2

bb2:                                              ; preds = %start
  ret void

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_3e1ebac14318b612ab4efabc52799932, ptr inttoptr (i64 373 to ptr), i1 zeroext false, ptr align 8 %0) #10
  unreachable
}

; <core::ops::range::Range<usize> as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_3ops5range5RangejENtB2_12IntoIterator9into_iterCs8KKB19q1Gi6_4main(i64 %self.0, i64 %self.1) unnamed_addr #0 !guid !24 {
start:
  %0 = insertvalue { i64, i64 } poison, i64 %self.0, 0
  %1 = insertvalue { i64, i64 } %0, i64 %self.1, 1
  ret { i64, i64 } %1
}

; <core::ops::range::Range<usize> as core::iter::range::RangeIteratorImpl>::spec_next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvXs3_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range5RangejENtB5_17RangeIteratorImpl9spec_nextCs8KKB19q1Gi6_4main(ptr align 8 %self) unnamed_addr #0 !guid !25 {
start:
  %_0 = alloca [16 x i8], align 8
  %_4 = getelementptr inbounds i8, ptr %self, i64 8
  %_3.i = load i64, ptr %self, align 8
  %_4.i = load i64, ptr %_4, align 8
  %_0.i = icmp ult i64 %_3.i, %_4.i
  br i1 %_0.i, label %bb2, label %bb4

bb4:                                              ; preds = %start
  store i64 0, ptr %_0, align 8
  br label %bb5

bb2:                                              ; preds = %start
  %old = load i64, ptr %self, align 8
; call <usize as core::iter::range::Step>::forward_unchecked
  %_6 = call i64 @_RNvXsL_NtNtCsiNekjdl96nZ_4core4iter5rangejNtB5_4Step17forward_uncheckedCs8KKB19q1Gi6_4main(i64 %old, i64 1)
  store i64 %_6, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %old, ptr %0, align 8
  store i64 1, ptr %_0, align 8
  br label %bb5

bb5:                                              ; preds = %bb2, %bb4
  %1 = load i64, ptr %_0, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = insertvalue { i64, i64 } poison, i64 %1, 0
  %5 = insertvalue { i64, i64 } %4, i64 %3, 1
  ret { i64, i64 } %5
}

; <core::ops::range::Range<usize> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvXs4_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range5RangejENtNtNtB7_6traits8iterator8Iterator4nextCs8KKB19q1Gi6_4main(ptr align 8 %self) unnamed_addr #0 !guid !26 {
start:
; call <core::ops::range::Range<usize> as core::iter::range::RangeIteratorImpl>::spec_next
  %0 = call { i64, i64 } @_RNvXs3_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range5RangejENtB5_17RangeIteratorImpl9spec_nextCs8KKB19q1Gi6_4main(ptr align 8 %self)
  %_0.0 = extractvalue { i64, i64 } %0, 0
  %_0.1 = extractvalue { i64, i64 } %0, 1
  %1 = insertvalue { i64, i64 } poison, i64 %_0.0, 0
  %2 = insertvalue { i64, i64 } %1, i64 %_0.1, 1
  ret { i64, i64 } %2
}

; <usize as core::iter::range::Step>::forward_unchecked
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvXsL_NtNtCsiNekjdl96nZ_4core4iter5rangejNtB5_4Step17forward_uncheckedCs8KKB19q1Gi6_4main(i64 %start1, i64 %n) unnamed_addr #0 !guid !27 {
start:
  br label %bb1

bb1:                                              ; preds = %start
; call <usize>::unchecked_add::precondition_check
  call void @_RNvNvMs9_NtCsiNekjdl96nZ_4core3numj13unchecked_add18precondition_checkCs8KKB19q1Gi6_4main(i64 %start1, i64 %n, ptr align 8 @alloc_68af289211a740e148117975afea7a1e) #11
  br label %bb2

bb2:                                              ; preds = %bb1
  %_0 = add nuw i64 %start1, %n
  ret i64 %_0
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs8KKB19q1Gi6_4main() unnamed_addr #0 !guid !28 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs8KKB19q1Gi6_4main(ptr %_1) unnamed_addr #0 !guid !29 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs8KKB19q1Gi6_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !30 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8KKB19q1Gi6_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @sum_raw(ptr %p, i64 %n) unnamed_addr #2 !guid !31 {
start:
  %_7 = alloca [16 x i8], align 8
  %iter = alloca [16 x i8], align 8
  %total = alloca [4 x i8], align 4
  store i32 0, ptr %total, align 4
; call <core::ops::range::Range<usize> as core::iter::traits::collect::IntoIterator>::into_iter
  %0 = call { i64, i64 } @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_3ops5range5RangejENtB2_12IntoIterator9into_iterCs8KKB19q1Gi6_4main(i64 0, i64 %n)
  %_4.0 = extractvalue { i64, i64 } %0, 0
  %_4.1 = extractvalue { i64, i64 } %0, 1
  store i64 %_4.0, ptr %iter, align 8
  %1 = getelementptr inbounds i8, ptr %iter, i64 8
  store i64 %_4.1, ptr %1, align 8
  br label %bb2

bb2:                                              ; preds = %bb8, %start
; call <core::ops::range::Range<usize> as core::iter::traits::iterator::Iterator>::next
  %2 = call { i64, i64 } @_RNvXs4_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range5RangejENtNtNtB7_6traits8iterator8Iterator4nextCs8KKB19q1Gi6_4main(ptr align 8 %iter)
  %3 = extractvalue { i64, i64 } %2, 0
  %4 = extractvalue { i64, i64 } %2, 1
  store i64 %3, ptr %_7, align 8
  %5 = getelementptr inbounds i8, ptr %_7, i64 8
  store i64 %4, ptr %5, align 8
  %_9 = load i64, ptr %_7, align 8
  %6 = getelementptr inbounds i8, ptr %_7, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = trunc nuw i64 %_9 to i1
  br i1 %8, label %bb5, label %bb6

bb5:                                              ; preds = %bb2
  %9 = getelementptr inbounds i8, ptr %_7, i64 8
  %i = load i64, ptr %9, align 8
  %_0.i = getelementptr inbounds nuw i32, ptr %p, i64 %i
  %_15 = ptrtoint ptr %_0.i to i64
  %_17 = and i64 %_15, 3
  %_18 = icmp eq i64 %_17, 0
  br i1 %_18, label %bb9, label %panic

bb6:                                              ; preds = %bb2
  %_0 = load i32, ptr %total, align 4
  ret i32 %_0

bb9:                                              ; preds = %bb5
  %_20 = ptrtoint ptr %_0.i to i64
  %_22 = icmp eq i64 %_20, 0
  %_23 = and i1 %_22, true
  %_24 = xor i1 %_23, true
  br i1 %_24, label %bb10, label %panic1

panic:                                            ; preds = %bb5
; call core::panicking::panic_misaligned_pointer_dereference
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking36panic_misaligned_pointer_dereference(i64 4, i64 %_15, ptr align 8 @alloc_1c94792a9f7e8f3bbec77144c5a58864) #10
  unreachable

bb10:                                             ; preds = %bb9
  %_11 = load i32, ptr %_0.i, align 4
  %10 = load i32, ptr %total, align 4
  %_13.0 = add i32 %10, %_11
  %_13.1 = icmp ult i32 %_13.0, %10
  br i1 %_13.1, label %panic2, label %bb8

panic1:                                           ; preds = %bb9
; call core::panicking::panic_null_pointer_dereference
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking30panic_null_pointer_dereference(ptr align 8 @alloc_1c94792a9f7e8f3bbec77144c5a58864) #10
  unreachable

bb8:                                              ; preds = %bb10
  store i32 %_13.0, ptr %total, align 4
  br label %bb2

panic2:                                           ; preds = %bb10
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_75f7981810379ac1883ccd9e0501a7bc) #12
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #5

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #6

; core::panicking::panic_misaligned_pointer_dereference
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking36panic_misaligned_pointer_dereference(i64, i64, ptr align 8) unnamed_addr #7

; core::panicking::panic_null_pointer_dereference
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking30panic_null_pointer_dereference(ptr align 8) unnamed_addr #7

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #8

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 !guid !32 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs8KKB19q1Gi6_4main(ptr @_RNvCs8KKB19q1Gi6_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nonlazybind "target-cpu"="x86-64" }
attributes #10 = { noreturn nounwind }
attributes #11 = { nounwind }
attributes #12 = { noreturn }

!llvm.module.flags = !{!9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = !{i64 -3533464872001360011}
!1 = !{i64 -8827034497636707927}
!2 = !{i64 -4355246069102789898}
!3 = !{i64 1844680412876901422}
!4 = !{i64 3409304235428242337}
!5 = !{i64 -223653300675721245}
!6 = !{i64 -4385622325469231218}
!7 = !{i64 -6190943604401794055}
!8 = !{i64 -4545694867432373588}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"PIE Level", i32 2}
!11 = !{i32 2, !"RtLibUseGOT", i32 1}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!14 = !{i64 -3666588546650831230}
!15 = !{i64 5878276768453641101}
!16 = !{i64 -5711747549313963744}
!17 = !{i64 -2147863342914580297}
!18 = !{i64 4298476285281614}
!19 = !{i64 -8208277551464931665}
!20 = !{i64 -5196690042561052504}
!21 = !{i64 5743915476443144773}
!22 = !{i64 1899066668840862166}
!23 = !{i64 3156510315065560754}
!24 = !{i64 6683924447173022591}
!25 = !{i64 -2062267060961881326}
!26 = !{i64 309172682690942299}
!27 = !{i64 2148698599308548570}
!28 = !{i64 -5980942179639255654}
!29 = !{i64 8867046275986942283}
!30 = !{i64 -5497438676563488558}
!31 = !{i64 -485586871216000188}
!32 = !{i64 -2624081020897602054}
