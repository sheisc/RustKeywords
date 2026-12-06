; ModuleID = '3z80ilkemv9iibvbabekjysi9'
source_filename = "3z80ilkemv9iibvbabekjysi9"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsjV50LHYuiQy_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjV50LHYuiQy_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjV50LHYuiQy_4main }>, align 8, !guid !0
@alloc_8821998f047ca62cad40e6bc4e4d87c4 = private unnamed_addr constant [1 x i8] c"\01", align 1, !guid !1
@alloc_95ba7ee6dbfba0bdc7d431929cd3c356 = private unnamed_addr constant [37 x i8] c"\0Fis_adult(20) = \C0\0F, true as u8 = \C0\01\0A\00", align 1, !guid !2

; <core::fmt::rt::Argument>::new_display::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsjV50LHYuiQy_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !8 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayhECsjV50LHYuiQy_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !9 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<37, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj25_Kj2_ECsjV50LHYuiQy_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !10 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsjV50LHYuiQy_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !11 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsjV50LHYuiQy_4main(i32 %dummy) unnamed_addr #0 !guid !12 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !13
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsjV50LHYuiQy_4main(ptr %f) unnamed_addr #2 !guid !14 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsjV50LHYuiQy_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjV50LHYuiQy_4main(ptr align 8 %_1) unnamed_addr #0 !guid !15 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsjV50LHYuiQy_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsjV50LHYuiQy_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsjV50LHYuiQy_4main(ptr %_1) unnamed_addr #0 !guid !16 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsjV50LHYuiQy_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsjV50LHYuiQy_4main4main() unnamed_addr #1 !guid !17 {
start:
  %_10 = alloca [16 x i8], align 8
  %_9 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %a = alloca [1 x i8], align 1
; call core::hint::black_box::<u32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsjV50LHYuiQy_4main(i32 20)
  %0 = call zeroext i1 @is_adult(i32 %_2)
  %1 = zext i1 %0 to i8
  store i8 %1, ptr %a, align 1
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsjV50LHYuiQy_4main(ptr sret([16 x i8]) align 8 %_9, ptr %a)
; call <core::fmt::rt::Argument>::new_display::<u8>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayhECsjV50LHYuiQy_4main(ptr sret([16 x i8]) align 8 %_10, ptr @alloc_8821998f047ca62cad40e6bc4e4d87c4)
  %2 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %2, ptr align 8 %_9, i64 16, i1 false)
  %3 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %3, ptr align 8 %_10, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<37, 2>
  %4 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj25_Kj2_ECsjV50LHYuiQy_4main(ptr @alloc_95ba7ee6dbfba0bdc7d431929cd3c356, ptr align 8 %args)
  %_4.0 = extractvalue { ptr, ptr } %4, 0
  %_4.1 = extractvalue { ptr, ptr } %4, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_4.0, ptr %_4.1)
  ret void
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsjV50LHYuiQy_4main() unnamed_addr #0 !guid !18 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsjV50LHYuiQy_4main(ptr %_1) unnamed_addr #0 !guid !19 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsjV50LHYuiQy_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !20 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjV50LHYuiQy_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @is_adult(i32 %age) unnamed_addr #2 !guid !21 {
start:
  %_0 = alloca [1 x i8], align 1
  %_2 = icmp uge i32 %age, 18
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb3

bb1:                                              ; preds = %start
  store i8 1, ptr %_0, align 1
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %0 = load i8, ptr %_0, align 1
  %1 = trunc nuw i8 %0 to i1
  ret i1 %1
}

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <u8 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #5 !guid !22 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsjV50LHYuiQy_4main(ptr @_RNvCsjV50LHYuiQy_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nonlazybind "target-cpu"="x86-64" }

!llvm.module.flags = !{!3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = !{i64 4096399110478908179}
!1 = !{i64 2208340253873376623}
!2 = !{i64 3446349271927647087}
!3 = !{i32 8, !"PIC Level", i32 2}
!4 = !{i32 7, !"PIE Level", i32 2}
!5 = !{i32 2, !"RtLibUseGOT", i32 1}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!8 = !{i64 -6427411186797193623}
!9 = !{i64 -1066711232832235796}
!10 = !{i64 -6336647079272482520}
!11 = !{i64 6948307465490967782}
!12 = !{i64 -1780305349069493478}
!13 = !{i64 1306932778673283}
!14 = !{i64 -887461694682098217}
!15 = !{i64 2264713033799840048}
!16 = !{i64 7296340411355560916}
!17 = !{i64 -3918432167489585634}
!18 = !{i64 3007640006391365252}
!19 = !{i64 -1840831479933111010}
!20 = !{i64 8877128210432018629}
!21 = !{i64 7547520254971427407}
!22 = !{i64 -2624081020897602054}
