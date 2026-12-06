; ModuleID = '4etm8dmgkrr8ntp15kfq23z66'
source_filename = "4etm8dmgkrr8ntp15kfq23z66"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsa7l8fdbySeS_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa7l8fdbySeS_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa7l8fdbySeS_4main }>, align 8, !guid !0
@alloc_a19382ccedd03bde926b3b4ddd333dde = private unnamed_addr constant [3 x i8] c"ann", align 1, !guid !1
@alloc_b1c5ac8978228159294eab6a6868ef5f = private unnamed_addr constant [17 x i8] c"\C0\05 has \C0\07 cents\0A\00", align 1, !guid !2
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !3
@alloc_c7d158eda535e17215829019b0f110c7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\16\00\00\00\09\00\00\00" }>, align 8, !guid !4

; <core::fmt::rt::Argument>::new_display::<&str>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayReECsa7l8fdbySeS_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCsf3RRM65UiN6_14rustc_demangle, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<u64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayyECsa7l8fdbySeS_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #0 !guid !11 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<17, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj2_ECsa7l8fdbySeS_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !12 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsa7l8fdbySeS_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !13 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<u64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxyECsa7l8fdbySeS_4main(i64 %dummy) unnamed_addr #0 !guid !14 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !15
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsa7l8fdbySeS_4main(ptr %f) unnamed_addr #2 !guid !16 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsa7l8fdbySeS_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !15
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa7l8fdbySeS_4main(ptr align 8 %_1) unnamed_addr #0 !guid !17 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsa7l8fdbySeS_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsa7l8fdbySeS_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsa7l8fdbySeS_4main(ptr %_1) unnamed_addr #0 !guid !18 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsa7l8fdbySeS_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsa7l8fdbySeS_4main4main() unnamed_addr #1 !guid !19 {
start:
  %_14 = alloca [16 x i8], align 8
  %_13 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %_10 = alloca [8 x i8], align 8
  %acc = alloca [24 x i8], align 8
; call <main::bank::Account>::new
  call void @_RNvMNtCsa7l8fdbySeS_4main4bankNtB2_7Account3new(ptr sret([24 x i8]) align 8 %acc, ptr @alloc_a19382ccedd03bde926b3b4ddd333dde, i64 3)
; call core::hint::black_box::<u64>
  %_4 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxyECsa7l8fdbySeS_4main(i64 250)
  call void @deposit(ptr align 8 %acc, i64 %_4)
; call <main::bank::Account>::balance
  %0 = call i64 @_RNvMNtCsa7l8fdbySeS_4main4bankNtB2_7Account7balance(ptr align 8 %acc)
  store i64 %0, ptr %_10, align 8
; call <core::fmt::rt::Argument>::new_display::<&str>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayReECsa7l8fdbySeS_4main(ptr sret([16 x i8]) align 8 %_13, ptr align 8 %acc)
; call <core::fmt::rt::Argument>::new_display::<u64>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayyECsa7l8fdbySeS_4main(ptr sret([16 x i8]) align 8 %_14, ptr align 8 %_10)
  %1 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %_13, i64 16, i1 false)
  %2 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %2, ptr align 8 %_14, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<17, 2>
  %3 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj2_ECsa7l8fdbySeS_4main(ptr @alloc_b1c5ac8978228159294eab6a6868ef5f, ptr align 8 %args)
  %_6.0 = extractvalue { ptr, ptr } %3, 0
  %_6.1 = extractvalue { ptr, ptr } %3, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_6.0, ptr %_6.1)
  ret void
}

; <main::bank::Account>::new
; Function Attrs: nonlazybind uwtable
define internal void @_RNvMNtCsa7l8fdbySeS_4main4bankNtB2_7Account3new(ptr sret([24 x i8]) align 8 %_0, ptr %owner.0, i64 %owner.1) unnamed_addr #1 !guid !20 {
start:
  store ptr %owner.0, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %owner.1, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %_0, i64 16
  store i64 0, ptr %1, align 8
  ret void
}

; <main::bank::Account>::balance
; Function Attrs: nonlazybind uwtable
define internal i64 @_RNvMNtCsa7l8fdbySeS_4main4bankNtB2_7Account7balance(ptr align 8 %self) unnamed_addr #1 !guid !21 {
start:
  %0 = getelementptr inbounds i8, ptr %self, i64 16
  %_0 = load i64, ptr %0, align 8
  ret i64 %_0
}

; main::bank::checked
; Function Attrs: nonlazybind uwtable
define internal i64 @_RNvNtCsa7l8fdbySeS_4main4bank7checked(i64 %c) unnamed_addr #1 !guid !22 {
start:
; call <u64 as core::cmp::Ord>::min
  %_0 = call i64 @_RNvXs13_NtNtCsiNekjdl96nZ_4core3cmp5implsyNtB8_3Ord3minCsa7l8fdbySeS_4main(i64 %c, i64 1000000)
  ret i64 %_0
}

; <u64 as core::cmp::Ord>::min
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvXs13_NtNtCsiNekjdl96nZ_4core3cmp5implsyNtB8_3Ord3minCsa7l8fdbySeS_4main(i64 %self, i64 %other) unnamed_addr #0 !guid !23 {
start:
  %_0 = call i64 @llvm.umin.i64(i64 %self, i64 %other)
  ret i64 %_0
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsa7l8fdbySeS_4main() unnamed_addr #0 !guid !24 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsa7l8fdbySeS_4main(ptr %_1) unnamed_addr #0 !guid !25 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsa7l8fdbySeS_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !26 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa7l8fdbySeS_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @deposit(ptr align 8 %acc, i64 %cents) unnamed_addr #2 !guid !27 {
start:
; call main::bank::checked
  %_3 = call i64 @_RNvNtCsa7l8fdbySeS_4main4bank7checked(i64 %cents)
  %0 = getelementptr inbounds i8, ptr %acc, i64 16
  %1 = load i64, ptr %0, align 8
  %_4.0 = add i64 %1, %_3
  %_4.1 = icmp ult i64 %_4.0, %1
  br i1 %_4.1, label %panic, label %bb2

bb2:                                              ; preds = %start
  %2 = getelementptr inbounds i8, ptr %acc, i64 16
  store i64 %_4.0, ptr %2, align 8
  ret void

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_c7d158eda535e17215829019b0f110c7) #8
  unreachable
}

; <&str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCsf3RRM65UiN6_14rustc_demangle(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <u64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #4

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !28 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsa7l8fdbySeS_4main(ptr @_RNvCsa7l8fdbySeS_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 1536090056409312812}
!1 = !{i64 8617056757291905483}
!2 = !{i64 -3635756660296592357}
!3 = !{i64 -6395558276324848282}
!4 = !{i64 -126449589294710686}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 -8800990542540629033}
!11 = !{i64 6368529415100646470}
!12 = !{i64 -1439477419578657790}
!13 = !{i64 7597405541483541101}
!14 = !{i64 2217104238794799736}
!15 = !{i64 4299524257302082}
!16 = !{i64 6125773321914417113}
!17 = !{i64 8638699112554754422}
!18 = !{i64 -6049632018232453816}
!19 = !{i64 2768150639705082472}
!20 = !{i64 6531685149409091269}
!21 = !{i64 8037293368628608134}
!22 = !{i64 8366501978285015968}
!23 = !{i64 -6459532912770245441}
!24 = !{i64 8713361152757443148}
!25 = !{i64 1363658485573486404}
!26 = !{i64 1473442365445468741}
!27 = !{i64 -6691954747755715073}
!28 = !{i64 -2624081020897602054}
