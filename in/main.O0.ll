; ModuleID = '7di3uqngj8jb8cintvv39pmy0'
source_filename = "7di3uqngj8jb8cintvv39pmy0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsgGItxXvdLWF_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgGItxXvdLWF_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgGItxXvdLWF_4main }>, align 8, !guid !0
@alloc_44a7565ef5796f1fb9dd111dfda45972 = private unnamed_addr constant [26 x i8] c"\15sum_slice([1..=5]) = \C0\01\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_412cf822a3e5e505896fafad95ec9244 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0B\00\00\00\09\00\00\00" }>, align 8, !guid !3

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsgGItxXvdLWF_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !9 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<26, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj1a_Kj1_ECsgGItxXvdLWF_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !10 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsgGItxXvdLWF_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !11 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<&[i32]>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSlECsgGItxXvdLWF_4main(ptr align 4 %dummy.0, i64 %dummy.1) unnamed_addr #0 !guid !12 {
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
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsgGItxXvdLWF_4main(ptr %f) unnamed_addr #2 !guid !14 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgGItxXvdLWF_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgGItxXvdLWF_4main(ptr align 8 %_1) unnamed_addr #0 !guid !15 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsgGItxXvdLWF_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsgGItxXvdLWF_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsgGItxXvdLWF_4main(ptr %_1) unnamed_addr #0 !guid !16 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgGItxXvdLWF_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsgGItxXvdLWF_4main4main() unnamed_addr #1 !guid !17 {
start:
  %_11 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %r = alloca [4 x i8], align 4
  %data = alloca [20 x i8], align 4
  %0 = getelementptr inbounds nuw i32, ptr %data, i64 0
  store i32 1, ptr %0, align 4
  %1 = getelementptr inbounds nuw i32, ptr %data, i64 1
  store i32 2, ptr %1, align 4
  %2 = getelementptr inbounds nuw i32, ptr %data, i64 2
  store i32 3, ptr %2, align 4
  %3 = getelementptr inbounds nuw i32, ptr %data, i64 3
  store i32 4, ptr %3, align 4
  %4 = getelementptr inbounds nuw i32, ptr %data, i64 4
  store i32 5, ptr %4, align 4
; call core::hint::black_box::<&[i32]>
  %5 = call { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSlECsgGItxXvdLWF_4main(ptr align 4 %data, i64 5)
  %_3.0 = extractvalue { ptr, i64 } %5, 0
  %_3.1 = extractvalue { ptr, i64 } %5, 1
  %6 = call i32 @sum_slice(ptr align 4 %_3.0, i64 %_3.1)
  store i32 %6, ptr %r, align 4
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsgGItxXvdLWF_4main(ptr sret([16 x i8]) align 8 %_11, ptr align 4 %r)
  %7 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %7, ptr align 8 %_11, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<26, 1>
  %8 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj1a_Kj1_ECsgGItxXvdLWF_4main(ptr @alloc_44a7565ef5796f1fb9dd111dfda45972, ptr align 8 %args)
  %_7.0 = extractvalue { ptr, ptr } %8, 0
  %_7.1 = extractvalue { ptr, ptr } %8, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_7.0, ptr %_7.1)
  ret void
}

; <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterlENtNtNtNtBa_4iter6traits8iterator8Iterator4nextCsgGItxXvdLWF_4main(ptr align 8 %self) unnamed_addr #0 !guid !18 {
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
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsgGItxXvdLWF_4main() unnamed_addr #0 !guid !19 {
start:
  ret i8 0
}

; <&[i32] as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: nonlazybind uwtable
define internal { ptr, ptr } @_RNvXs_NtNtCsiNekjdl96nZ_4core5slice4iterRSlNtNtNtNtB8_4iter6traits7collect12IntoIterator9into_iterCsgGItxXvdLWF_4main(ptr align 4 %self.0, i64 %self.1) unnamed_addr #1 !guid !20 {
start:
  %end_or_len = alloca [8 x i8], align 8
  br label %bb2

bb2:                                              ; preds = %start
  %_6 = getelementptr inbounds nuw i32, ptr %self.0, i64 %self.1
  store ptr %_6, ptr %end_or_len, align 8
  br label %bb3

bb3:                                              ; preds = %bb2
  %_0.1 = load ptr, ptr %end_or_len, align 8
  %0 = insertvalue { ptr, ptr } poison, ptr %self.0, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %_0.1, 1
  ret { ptr, ptr } %1

bb1:                                              ; No predecessors!
  unreachable
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgGItxXvdLWF_4main(ptr %_1) unnamed_addr #0 !guid !21 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgGItxXvdLWF_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !22 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgGItxXvdLWF_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @sum_slice(ptr align 4 %xs.0, i64 %xs.1) unnamed_addr #2 !guid !23 {
start:
  %_5 = alloca [8 x i8], align 8
  %iter = alloca [16 x i8], align 8
  %s = alloca [4 x i8], align 4
  store i32 0, ptr %s, align 4
; call <&[i32] as core::iter::traits::collect::IntoIterator>::into_iter
  %0 = call { ptr, ptr } @_RNvXs_NtNtCsiNekjdl96nZ_4core5slice4iterRSlNtNtNtNtB8_4iter6traits7collect12IntoIterator9into_iterCsgGItxXvdLWF_4main(ptr align 4 %xs.0, i64 %xs.1)
  %_3.0 = extractvalue { ptr, ptr } %0, 0
  %_3.1 = extractvalue { ptr, ptr } %0, 1
  store ptr %_3.0, ptr %iter, align 8
  %1 = getelementptr inbounds i8, ptr %iter, i64 8
  store ptr %_3.1, ptr %1, align 8
  br label %bb2

bb2:                                              ; preds = %bb7, %start
; call <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::next
  %2 = call align 4 ptr @_RNvXs2J_NtNtCsiNekjdl96nZ_4core5slice4iterINtB6_4IterlENtNtNtNtBa_4iter6traits8iterator8Iterator4nextCsgGItxXvdLWF_4main(ptr align 8 %iter)
  store ptr %2, ptr %_5, align 8
  %3 = load ptr, ptr %_5, align 8
  %4 = ptrtoint ptr %3 to i64
  %5 = icmp eq i64 %4, 0
  %_7 = select i1 %5, i64 0, i64 1
  %6 = trunc nuw i64 %_7 to i1
  br i1 %6, label %bb5, label %bb6

bb5:                                              ; preds = %bb2
  %_10 = load ptr, ptr %_5, align 8
  %x = load i32, ptr %_10, align 4
  %7 = load i32, ptr %s, align 4
  %8 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %7, i32 %x)
  %_9.0 = extractvalue { i32, i1 } %8, 0
  %_9.1 = extractvalue { i32, i1 } %8, 1
  br i1 %_9.1, label %panic, label %bb7

bb6:                                              ; preds = %bb2
  %_0 = load i32, ptr %s, align 4
  ret i32 %_0

bb7:                                              ; preds = %bb5
  store i32 %_9.0, ptr %s, align 4
  br label %bb2

panic:                                            ; preds = %bb5
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_412cf822a3e5e505896fafad95ec9244) #8
  unreachable

bb4:                                              ; No predecessors!
  unreachable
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

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #5

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !24 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsgGItxXvdLWF_4main(ptr @_RNvCsgGItxXvdLWF_4main4main, i64 %2, ptr %1, i8 0)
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

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 -5533304716252080278}
!1 = !{i64 3611869047795449068}
!2 = !{i64 5463824138402500492}
!3 = !{i64 764263376543815728}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 -4160646916515007313}
!10 = !{i64 -5109798453161949126}
!11 = !{i64 -1158528254354244936}
!12 = !{i64 4202145206657129694}
!13 = !{i64 1307482534487299}
!14 = !{i64 -7198094420556961772}
!15 = !{i64 3794718984453127023}
!16 = !{i64 -2439842212855872003}
!17 = !{i64 4375016994683181866}
!18 = !{i64 -3912242018130148085}
!19 = !{i64 9083539818865722710}
!20 = !{i64 1921651819454338474}
!21 = !{i64 6474648700680722330}
!22 = !{i64 -1750966571432361785}
!23 = !{i64 5621435759321980765}
!24 = !{i64 -2624081020897602054}
