; ModuleID = '7iricxrdf9uvwbxomnpgr2f05'
source_filename = "7iricxrdf9uvwbxomnpgr2f05"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCs1voUDPdHmzu_4main }>, align 8, !guid !0
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1voUDPdHmzu_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1voUDPdHmzu_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1voUDPdHmzu_4main }>, align 8, !guid !1
@alloc_b507a28608041a9890f93cc07c5610ce = private unnamed_addr constant [17 x i8] c"\04v = \C0\06, m = \C0\01\0A\00", align 1, !guid !2
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !3
@alloc_361915a9124061409035f6a80af33ebb = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\13\00\00\00\09\00\00\00" }>, align 8, !guid !4
@alloc_402b14d13dbcc17f1702f3a8802abba0 = private unnamed_addr constant [6 x i8] c"Meters", align 1, !guid !5
@alloc_1817a389837195d82a4b991a8a502526 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0B\00\00\00\05\00\00\00" }>, align 8, !guid !6

; <core::fmt::rt::Argument>::new_debug::<[i32; 3]>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugAlj3_ECs1voUDPdHmzu_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !12 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsa_NtCsiNekjdl96nZ_4core5arrayAlj3_NtNtB7_3fmt5Debug3fmtCs1voUDPdHmzu_4main, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_debug::<main::Meters>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugNtCs1voUDPdHmzu_4main6MetersEBX_(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !13 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs_Cs1voUDPdHmzu_4mainNtB4_6MetersNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtB4_, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<17, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj2_ECs1voUDPdHmzu_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !14 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; <core::fmt::builders::DebugList>::entries::<&i32, core::slice::iter::Iter<i32>>
; Function Attrs: nonlazybind uwtable
define internal align 8 ptr @_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRlINtNtNtBa_5slice4iter4IterlEECs1voUDPdHmzu_4main(ptr align 8 %self, ptr %entries.0, ptr %entries.1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !15 {
start:
  %entry = alloca [8 x i8], align 8
  %_5 = alloca [8 x i8], align 8
  %iter = alloca [16 x i8], align 8
; call <core::slice::iter::Iter<i32> as core::iter::traits::collect::IntoIterator>::into_iter
  %0 = call { ptr, ptr } @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_5slice4iter4IterlENtB2_12IntoIterator9into_iterCs1voUDPdHmzu_4main(ptr %entries.0, ptr %entries.1)
  %_3.0 = extractvalue { ptr, ptr } %0, 0
  %_3.1 = extractvalue { ptr, ptr } %0, 1
  store ptr %_3.0, ptr %iter, align 8
  %1 = getelementptr inbounds i8, ptr %iter, i64 8
  store ptr %_3.1, ptr %1, align 8
  br label %bb2

bb2:                                              ; preds = %bb8, %start
; call <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::next
  %2 = call align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterlENtNtNtNtBa_4iter6traits8iterator8Iterator4nextCs1voUDPdHmzu_4main(ptr align 8 %iter)
  store ptr %2, ptr %_5, align 8
  br label %bb3

bb3:                                              ; preds = %bb2
  %3 = load ptr, ptr %_5, align 8
  %4 = ptrtoint ptr %3 to i64
  %5 = icmp eq i64 %4, 0
  %_7 = select i1 %5, i64 0, i64 1
  %6 = trunc nuw i64 %_7 to i1
  br i1 %6, label %bb5, label %bb6

bb5:                                              ; preds = %bb3
  %7 = load ptr, ptr %_5, align 8
  store ptr %7, ptr %entry, align 8, !captures !16
; call <core::fmt::builders::DebugList>::entry
  %_9 = call align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr align 8 %self, ptr %entry, ptr align 8 @vtable.0)
  br label %bb7

bb6:                                              ; preds = %bb3
  ret ptr %self

bb7:                                              ; preds = %bb5
  br label %bb8

bb8:                                              ; preds = %bb7
  br label %bb2

bb4:                                              ; No predecessors!
  unreachable

bb10:                                             ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable

bb12:                                             ; No predecessors!
  unreachable
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs1voUDPdHmzu_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !17 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.1, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<main::Meters>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCs1voUDPdHmzu_4main6MetersEBE_(i32 %dummy) unnamed_addr #0 !guid !18 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !19
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; core::hint::black_box::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECs1voUDPdHmzu_4main(i64 %dummy) unnamed_addr #0 !guid !20 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !19
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs1voUDPdHmzu_4main(i32 %dummy) unnamed_addr #0 !guid !21 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !19
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1voUDPdHmzu_4main(ptr %f) unnamed_addr #2 !guid !22 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1voUDPdHmzu_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !19
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1voUDPdHmzu_4main(ptr align 8 %_1) unnamed_addr #0 !guid !23 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1voUDPdHmzu_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs1voUDPdHmzu_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1voUDPdHmzu_4main(ptr %_1) unnamed_addr #0 !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1voUDPdHmzu_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs1voUDPdHmzu_4main4main() unnamed_addr #1 !guid !25 {
start:
  %_19 = alloca [16 x i8], align 8
  %_18 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %m = alloca [4 x i8], align 4
  %v = alloca [12 x i8], align 4
  %0 = getelementptr inbounds nuw i32, ptr %v, i64 0
  store i32 10, ptr %0, align 4
  %1 = getelementptr inbounds nuw i32, ptr %v, i64 1
  store i32 20, ptr %1, align 4
  %2 = getelementptr inbounds nuw i32, ptr %v, i64 2
  store i32 30, ptr %2, align 4
; call core::hint::black_box::<usize>
  %_5 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECs1voUDPdHmzu_4main(i64 1)
; call core::hint::black_box::<i32>
  %_6 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs1voUDPdHmzu_4main(i32 3)
  call void @bump_at(ptr align 4 %v, i64 3, i64 %_5, i32 %_6)
  store i32 7, ptr %m, align 4
; call core::hint::black_box::<main::Meters>
  %_10 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCs1voUDPdHmzu_4main6MetersEBE_(i32 2)
  call void @bump_meters(ptr align 4 %m, i32 %_10)
; call <core::fmt::rt::Argument>::new_debug::<[i32; 3]>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugAlj3_ECs1voUDPdHmzu_4main(ptr sret([16 x i8]) align 8 %_18, ptr align 4 %v)
; call <core::fmt::rt::Argument>::new_debug::<main::Meters>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugNtCs1voUDPdHmzu_4main6MetersEBX_(ptr sret([16 x i8]) align 8 %_19, ptr align 4 %m)
  %3 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %3, ptr align 8 %_18, i64 16, i1 false)
  %4 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %4, ptr align 8 %_19, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<17, 2>
  %5 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj2_ECs1voUDPdHmzu_4main(ptr @alloc_b507a28608041a9890f93cc07c5610ce, ptr align 8 %args)
  %_13.0 = extractvalue { ptr, ptr } %5, 0
  %_13.1 = extractvalue { ptr, ptr } %5, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_13.0, ptr %_13.1)
  ret void
}

; <main::Meters as core::ops::arith::MulAssign>::mul_assign
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXCs1voUDPdHmzu_4mainNtB2_6MetersNtNtNtCsiNekjdl96nZ_4core3ops5arith9MulAssign10mul_assign(ptr align 4 %self, i32 %rhs) unnamed_addr #1 !guid !26 {
start:
  %0 = load i32, ptr %self, align 4
  %1 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %0, i32 %rhs)
  %_4.0 = extractvalue { i32, i1 } %1, 0
  %_4.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_4.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  store i32 %_4.0, ptr %self, align 4
  ret void

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_mul_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 @alloc_361915a9124061409035f6a80af33ebb) #9
  unreachable
}

; <core::slice::iter::Iter<i32> as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_5slice4iter4IterlENtB2_12IntoIterator9into_iterCs1voUDPdHmzu_4main(ptr %self.0, ptr %self.1) unnamed_addr #0 !guid !27 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %self.0, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %self.1, 1
  ret { ptr, ptr } %1
}

; <&i32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCs1voUDPdHmzu_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !guid !28 {
start:
  %_3 = load ptr, ptr %self, align 8
; call <i32 as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmtCs1voUDPdHmzu_4main(ptr align 4 %_3, ptr align 8 %f)
  ret i1 %_0
}

; <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterlENtNtNtNtBa_4iter6traits8iterator8Iterator4nextCs1voUDPdHmzu_4main(ptr align 8 %self) unnamed_addr #0 !guid !29 {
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

; <i32 as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmtCs1voUDPdHmzu_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !30 {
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

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs1voUDPdHmzu_4main() unnamed_addr #0 !guid !31 {
start:
  ret i8 0
}

; <main::Meters as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXs_Cs1voUDPdHmzu_4mainNtB4_6MetersNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtB4_(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !32 {
start:
  %_6 = alloca [8 x i8], align 8
  store ptr %self, ptr %_6, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %_0 = call zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8 %f, ptr @alloc_402b14d13dbcc17f1702f3a8802abba0, i64 6, ptr %_6, ptr align 8 @vtable.0)
  ret i1 %_0
}

; <[i32; 3] as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXsa_NtCsiNekjdl96nZ_4core5arrayAlj3_NtNtB7_3fmt5Debug3fmtCs1voUDPdHmzu_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #1 !guid !33 {
start:
; call <[i32] as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSlNtB5_5Debug3fmtCs1voUDPdHmzu_4main(ptr align 4 %self, i64 3, ptr align 8 %f)
  ret i1 %_0
}

; <[i32] as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSlNtB5_5Debug3fmtCs1voUDPdHmzu_4main(ptr align 4 %self.0, i64 %self.1, ptr align 8 %f) unnamed_addr #1 !guid !34 {
start:
  %end_or_len = alloca [8 x i8], align 8
  %_5 = alloca [16 x i8], align 8
; call <core::fmt::Formatter>::debug_list
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter10debug_list(ptr sret([16 x i8]) align 8 %_5, ptr align 8 %f)
  br label %bb5

bb5:                                              ; preds = %start
  %_11 = getelementptr inbounds nuw i32, ptr %self.0, i64 %self.1
  store ptr %_11, ptr %end_or_len, align 8
  br label %bb6

bb6:                                              ; preds = %bb5
  %_6.1 = load ptr, ptr %end_or_len, align 8
; call <core::fmt::builders::DebugList>::entries::<&i32, core::slice::iter::Iter<i32>>
  %_3 = call align 8 ptr @_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRlINtNtNtBa_5slice4iter4IterlEECs1voUDPdHmzu_4main(ptr align 8 %_5, ptr %self.0, ptr %_6.1)
; call <core::fmt::builders::DebugList>::finish
  %_0 = call zeroext i1 @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList6finish(ptr align 8 %_3)
  ret i1 %_0

bb4:                                              ; No predecessors!
  unreachable
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1voUDPdHmzu_4main(ptr %_1) unnamed_addr #0 !guid !35 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs1voUDPdHmzu_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !36 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1voUDPdHmzu_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @bump_at(ptr align 4 %v.0, i64 %v.1, i64 %i, i32 %x) unnamed_addr #2 !guid !37 {
start:
  %_6 = icmp ult i64 %i, %v.1
  br i1 %_6, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw i32, ptr %v.0, i64 %i
  %1 = load i32, ptr %0, align 4
  %2 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %1, i32 %x)
  %_7.0 = extractvalue { i32, i1 } %2, 0
  %_7.1 = extractvalue { i32, i1 } %2, 1
  br i1 %_7.1, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %i, i64 %v.1, ptr align 8 @alloc_1817a389837195d82a4b991a8a502526) #9
  unreachable

bb2:                                              ; preds = %bb1
  %3 = getelementptr inbounds nuw i32, ptr %v.0, i64 %i
  store i32 %_7.0, ptr %3, align 4
  ret void

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_mul_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 @alloc_1817a389837195d82a4b991a8a502526) #9
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @bump_meters(ptr align 4 %a, i32 %b) unnamed_addr #2 !guid !38 {
start:
; call <main::Meters as core::ops::arith::MulAssign>::mul_assign
  call void @_RNvXCs1voUDPdHmzu_4mainNtB2_6MetersNtNtNtCsiNekjdl96nZ_4core3ops5arith9MulAssign10mul_assign(ptr align 4 %a, i32 %b)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; <core::fmt::builders::DebugList>::entry
; Function Attrs: nonlazybind uwtable
declare align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr align 8, ptr, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.smul.with.overflow.i32(i32, i32) #5

; core::panicking::panic_const::panic_const_mul_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8) unnamed_addr #6

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <i32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <i32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr align 8, ptr, i64, ptr, ptr align 8) unnamed_addr #1

; <core::fmt::Formatter>::debug_list
; Function Attrs: nonlazybind uwtable
declare void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter10debug_list(ptr sret([16 x i8]) align 8, ptr align 8) unnamed_addr #1

; <core::fmt::builders::DebugList>::finish
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList6finish(ptr align 8) unnamed_addr #1

; core::panicking::panic_bounds_check
; Function Attrs: cold minsize noinline noreturn nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64, i64, ptr align 8) unnamed_addr #7

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #8 !guid !39 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs1voUDPdHmzu_4main(ptr @_RNvCs1voUDPdHmzu_4main4main, i64 %2, ptr %1, i8 0)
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
attributes #7 = { cold minsize noinline noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nonlazybind "target-cpu"="x86-64" }
attributes #9 = { noreturn }

!llvm.module.flags = !{!7, !8, !9, !10}
!llvm.ident = !{!11}

!0 = !{i64 4763268856213981056}
!1 = !{i64 4723431169988547850}
!2 = !{i64 -6859043610013221159}
!3 = !{i64 2753817284141488472}
!4 = !{i64 4561867474047863433}
!5 = !{i64 -1874517362967491480}
!6 = !{i64 6271119126819517857}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"PIE Level", i32 2}
!9 = !{i32 2, !"RtLibUseGOT", i32 1}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!12 = !{i64 8275423125544218272}
!13 = !{i64 8436999813133400881}
!14 = !{i64 -2471299711919479743}
!15 = !{i64 -5012841585740706544}
!16 = !{!"address", !"read_provenance"}
!17 = !{i64 1578705755623302978}
!18 = !{i64 2323909739856372399}
!19 = !{i64 1309630018135799}
!20 = !{i64 -5904459456907628180}
!21 = !{i64 -4154152593760395878}
!22 = !{i64 7730764516218982091}
!23 = !{i64 -356547810512801563}
!24 = !{i64 -2997098271922200762}
!25 = !{i64 -2539150901767606580}
!26 = !{i64 -6988154114081390205}
!27 = !{i64 -2559804696045392813}
!28 = !{i64 8048358027818943096}
!29 = !{i64 -4650293925686967735}
!30 = !{i64 2064438938873083248}
!31 = !{i64 271017608800133765}
!32 = !{i64 3124821141764963045}
!33 = !{i64 -9069332325339502940}
!34 = !{i64 -3021829775840193434}
!35 = !{i64 -989313187001061112}
!36 = !{i64 -4657660151872645854}
!37 = !{i64 -3205505074052744111}
!38 = !{i64 -6218937872521179913}
!39 = !{i64 -2624081020897602054}
