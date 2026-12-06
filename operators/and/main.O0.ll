; ModuleID = 'cxeyzds9e9stjcx6cxe3n7689'
source_filename = "cxeyzds9e9stjcx6cxe3n7689"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiCpoJ8hdUhg_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiCpoJ8hdUhg_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiCpoJ8hdUhg_4main }>, align 8, !guid !0
@alloc_f02df76e8f8471387e8b881246058922 = private unnamed_addr constant [12 x i8] c"\01\00\00\00\00\00\00\00\03\00\00\00", align 4, !guid !1
@alloc_7a4c048937f3667592710e1421bf2ce5 = private unnamed_addr constant [67 x i8] c"\13true && check(4) = \C0\16, false && check(4) = \C0\11, guard(i = 7) = \C0\01\0A\00", align 1, !guid !2
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !3
@alloc_88c7a9655c056dde39916c9fe5b56c68 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\16\00\00\00\14\00\00\00" }>, align 8, !guid !4

; <core::fmt::rt::Argument>::new_display::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsiCpoJ8hdUhg_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<67, 3>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj43_Kj3_ECsiCpoJ8hdUhg_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !11 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsiCpoJ8hdUhg_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<&[u32]>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSmECsiCpoJ8hdUhg_4main(ptr align 4 %dummy.0, i64 %dummy.1) unnamed_addr #0 !guid !13 {
start:
  %_0 = alloca [16 x i8], align 8
  store ptr %dummy.0, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %dummy.1, ptr %0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %1 = load ptr, ptr %_0, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = insertvalue { ptr, i64 } poison, ptr %1, 0
  %5 = insertvalue { ptr, i64 } %4, i64 %3, 1
  ret { ptr, i64 } %5
}

; core::hint::black_box::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECsiCpoJ8hdUhg_4main(i1 zeroext %dummy) unnamed_addr #0 !guid !15 {
start:
  %_0 = alloca [1 x i8], align 1
  %0 = zext i1 %dummy to i8
  store i8 %0, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %1 = load i8, ptr %_0, align 1
  %2 = trunc nuw i8 %1 to i1
  ret i1 %2
}

; core::hint::black_box::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECsiCpoJ8hdUhg_4main(i64 %dummy) unnamed_addr #0 !guid !16 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsiCpoJ8hdUhg_4main(i32 %dummy) unnamed_addr #0 !guid !17 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiCpoJ8hdUhg_4main(ptr %f) unnamed_addr #2 !guid !18 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiCpoJ8hdUhg_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !14
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiCpoJ8hdUhg_4main(ptr align 8 %_1) unnamed_addr #0 !guid !19 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiCpoJ8hdUhg_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsiCpoJ8hdUhg_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiCpoJ8hdUhg_4main(ptr %_1) unnamed_addr #0 !guid !20 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiCpoJ8hdUhg_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsiCpoJ8hdUhg_4main4main() unnamed_addr #1 !guid !21 {
start:
  %_21 = alloca [16 x i8], align 8
  %_20 = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %args1 = alloca [48 x i8], align 8
  %args = alloca [24 x i8], align 8
  %g = alloca [1 x i8], align 1
  %b = alloca [1 x i8], align 1
  %a = alloca [1 x i8], align 1
; call core::hint::black_box::<bool>
  %_2 = call zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECsiCpoJ8hdUhg_4main(i1 zeroext true)
; call core::hint::black_box::<u32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsiCpoJ8hdUhg_4main(i32 4)
  %0 = call zeroext i1 @and_demo(i1 zeroext %_2, i32 %_3)
  %1 = zext i1 %0 to i8
  store i8 %1, ptr %a, align 1
; call core::hint::black_box::<bool>
  %_5 = call zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECsiCpoJ8hdUhg_4main(i1 zeroext false)
; call core::hint::black_box::<u32>
  %_6 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsiCpoJ8hdUhg_4main(i32 4)
  %2 = call zeroext i1 @and_demo(i1 zeroext %_5, i32 %_6)
  %3 = zext i1 %2 to i8
  store i8 %3, ptr %b, align 1
; call core::hint::black_box::<&[u32]>
  %4 = call { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSmECsiCpoJ8hdUhg_4main(ptr align 4 @alloc_f02df76e8f8471387e8b881246058922, i64 3)
  %_8.0 = extractvalue { ptr, i64 } %4, 0
  %_8.1 = extractvalue { ptr, i64 } %4, 1
; call core::hint::black_box::<usize>
  %_11 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECsiCpoJ8hdUhg_4main(i64 7)
  %5 = call zeroext i1 @and_guard(ptr align 4 %_8.0, i64 %_8.1, i64 %_11)
  %6 = zext i1 %5 to i8
  store i8 %6, ptr %g, align 1
  store ptr %a, ptr %args, align 8
  %7 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %b, ptr %7, align 8
  %8 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %g, ptr %8, align 8
  %_24 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsiCpoJ8hdUhg_4main(ptr sret([16 x i8]) align 8 %_19, ptr %_24)
  %9 = getelementptr inbounds i8, ptr %args, i64 8
  %_25 = load ptr, ptr %9, align 8
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsiCpoJ8hdUhg_4main(ptr sret([16 x i8]) align 8 %_20, ptr %_25)
  %10 = getelementptr inbounds i8, ptr %args, i64 16
  %_26 = load ptr, ptr %10, align 8
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsiCpoJ8hdUhg_4main(ptr sret([16 x i8]) align 8 %_21, ptr %_26)
  %11 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %_19, i64 16, i1 false)
  %12 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %12, ptr align 8 %_20, i64 16, i1 false)
  %13 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %13, ptr align 8 %_21, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<67, 3>
  %14 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj43_Kj3_ECsiCpoJ8hdUhg_4main(ptr @alloc_7a4c048937f3667592710e1421bf2ce5, ptr align 8 %args1)
  %_13.0 = extractvalue { ptr, ptr } %14, 0
  %_13.1 = extractvalue { ptr, ptr } %14, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_13.0, ptr %_13.1)
  ret void
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsiCpoJ8hdUhg_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiCpoJ8hdUhg_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsiCpoJ8hdUhg_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiCpoJ8hdUhg_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @and_demo(i1 zeroext %a, i32 %x) unnamed_addr #2 !guid !25 {
start:
  %_0 = alloca [1 x i8], align 1
  br i1 %a, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb3

bb1:                                              ; preds = %start
  %0 = call zeroext i1 @check(i32 %x)
  %1 = zext i1 %0 to i8
  store i8 %1, ptr %_0, align 1
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_0, align 1
  %3 = trunc nuw i8 %2 to i1
  ret i1 %3
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @and_guard(ptr align 4 %v.0, i64 %v.1, i64 %i) unnamed_addr #2 !guid !26 {
start:
  %_0 = alloca [1 x i8], align 1
  %_3 = icmp ult i64 %i, %v.1
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb4

bb1:                                              ; preds = %start
  %_7 = icmp ult i64 %i, %v.1
  br i1 %_7, label %bb3, label %panic

bb4:                                              ; preds = %bb3, %bb2
  %0 = load i8, ptr %_0, align 1
  %1 = trunc nuw i8 %0 to i1
  ret i1 %1

bb3:                                              ; preds = %bb1
  %2 = getelementptr inbounds nuw i32, ptr %v.0, i64 %i
  %_5 = load i32, ptr %2, align 4
  %3 = icmp eq i32 %_5, 0
  %4 = zext i1 %3 to i8
  store i8 %4, ptr %_0, align 1
  br label %bb4

panic:                                            ; preds = %bb1
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %i, i64 %v.1, ptr align 8 @alloc_88c7a9655c056dde39916c9fe5b56c68) #7
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @check(i32 %x) unnamed_addr #2 !guid !27 {
start:
  %_2 = urem i32 %x, 2
  %_0 = icmp eq i32 %_2, 0
  ret i1 %_0
}

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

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

; core::panicking::panic_bounds_check
; Function Attrs: cold minsize noinline noreturn nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64, i64, ptr align 8) unnamed_addr #5

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !28 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsiCpoJ8hdUhg_4main(ptr @_RNvCsiCpoJ8hdUhg_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold minsize noinline noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "target-cpu"="x86-64" }
attributes #7 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 -7997707841642218914}
!1 = !{i64 -571710244521390793}
!2 = !{i64 -8180795681745429311}
!3 = !{i64 6962881364165033005}
!4 = !{i64 8697475362433435347}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 -6492634437515845764}
!11 = !{i64 5157302430544294936}
!12 = !{i64 -5970171145740930431}
!13 = !{i64 -3481718730894463970}
!14 = !{i64 1309153276765832}
!15 = !{i64 1599071302845395427}
!16 = !{i64 736832822819198497}
!17 = !{i64 -4169515358864245255}
!18 = !{i64 6491383474238445262}
!19 = !{i64 1286649735805860155}
!20 = !{i64 2094067871113614314}
!21 = !{i64 782929660863477567}
!22 = !{i64 4632791697131080209}
!23 = !{i64 -4070595177126528635}
!24 = !{i64 8933168393135642701}
!25 = !{i64 -1265665481826385925}
!26 = !{i64 8776400146244421554}
!27 = !{i64 -7102839714003835893}
!28 = !{i64 -2624081020897602054}
