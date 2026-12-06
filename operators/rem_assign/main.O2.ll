; ModuleID = 'main.a801376267b7043f-cgu.0'
source_filename = "main.a801376267b7043f-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseqhGSHBVTbf_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseqhGSHBVTbf_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseqhGSHBVTbf_4main }>, align 8, !guid !0
@alloc_f57a76c57928dc535f395bac865629af = private unnamed_addr constant [17 x i8] c"\04x = \C0\06, m = \C0\01\0A\00", align 1, !guid !1
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCseqhGSHBVTbf_4main }>, align 8, !guid !2
@alloc_402b14d13dbcc17f1702f3a8802abba0 = private unnamed_addr constant [6 x i8] c"Meters", align 1, !guid !3
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !4
@alloc_9019da78d8b73a6ff9f6d43bc7bee5a1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0A\00\00\00\05\00\00\00" }>, align 8, !guid !5
@alloc_bb1ce3096d63210faa3a97c338e6f451 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\12\00\00\00\09\00\00\00" }>, align 8, !guid !6

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECseqhGSHBVTbf_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  ret i64 %_0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseqhGSHBVTbf_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !13 {
start:
  tail call void %f(), !inline_history !14
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !15
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseqhGSHBVTbf_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !16 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !17, !noundef !17
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseqhGSHBVTbf_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseqhGSHBVTbf_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !18 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !17, !noundef !17
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseqhGSHBVTbf_4main(ptr noundef nonnull readonly %0), !noalias !19
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCseqhGSHBVTbf_4main4main() unnamed_addr #0 !guid !22 {
start:
  %args = alloca [32 x i8], align 8
  %_8 = alloca [4 x i8], align 4
  %m = alloca [4 x i8], align 4
  %_4 = alloca [4 x i8], align 4
  %x = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %x)
  store i32 -17, ptr %x, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  store i32 5, ptr %_4, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #7, !srcloc !15
  %0 = load i32, ptr %_4, align 4, !noundef !17
  call void @rem_assign_int(ptr noalias nofree noundef nonnull align 4 dereferenceable(4) %x, i32 noundef %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  call void @llvm.lifetime.start.p0(ptr nonnull %m)
  store i32 17, ptr %m, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  store i32 5, ptr %_8, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #7, !srcloc !15
  %1 = load i32, ptr %_8, align 4, !noundef !17
  call void @rem_assign_meters(ptr noalias nofree noundef nonnull align 4 dereferenceable(4) %m, i32 noundef %1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %x, ptr %args, align 8
  %_14.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_14.sroa.4.0..sroa_idx, align 8
  %2 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %m, ptr %2, align 8
  %_15.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs_CseqhGSHBVTbf_4mainNtB4_6MetersNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmt, ptr %_15.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_f57a76c57928dc535f395bac865629af, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %m)
  call void @llvm.lifetime.end.p0(ptr nonnull %x)
  ret void
}

; <&i32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCseqhGSHBVTbf_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !23 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !17, !align !24, !noundef !17
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !25, !noalias !28, !noundef !17
  %_5.i = and i32 %_6.i, 33554432
  %_3.not.i = icmp eq i32 %_5.i, 0
  br i1 %_3.not.i, label %bb2.i, label %bb1.i

bb2.i:                                            ; preds = %start
  %_7.i = and i32 %_6.i, 67108864
  %_4.not.i = icmp eq i32 %_7.i, 0
  br i1 %_4.not.i, label %bb4.i, label %bb3.i

bb1.i:                                            ; preds = %start
; call <i32 as core::fmt::LowerHex>::fmt
  %1 = tail call noundef zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit

bb4.i:                                            ; preds = %bb2.i
; call <i32 as core::fmt::Display>::fmt
  %2 = tail call noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit

bb3.i:                                            ; preds = %bb2.i
; call <i32 as core::fmt::UpperHex>::fmt
  %3 = tail call noundef zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit

_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit: ; preds = %bb1.i, %bb4.i, %bb3.i
  %_0.sroa.0.0.in.i = phi i1 [ %1, %bb1.i ], [ %3, %bb3.i ], [ %2, %bb4.i ]
  ret i1 %_0.sroa.0.0.in.i
}

; <main::Meters as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs_CseqhGSHBVTbf_4mainNtB4_6MetersNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !30 {
start:
  %_5 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store ptr %self, ptr %_5, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %_0 = call noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_402b14d13dbcc17f1702f3a8802abba0, i64 noundef 6, ptr noundef nonnull %_5, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  ret i1 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @rem_assign_int(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %x, i32 noundef %y) unnamed_addr #1 !guid !31 {
start:
  %_3 = icmp eq i32 %y, 0
  br i1 %_3, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp eq i32 %y, -1
  %0 = load i32, ptr %x, align 4, !noundef !17
  %_5 = icmp eq i32 %0, -2147483648
  %_6 = and i1 %_4, %_5
  br i1 %_6, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_rem_by_zero
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #8
  unreachable

bb2:                                              ; preds = %bb1
  %1 = srem i32 %0, %y
  store i32 %1, ptr %x, align 4
  ret void

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_rem_overflow
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #8
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @rem_assign_meters(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %a, i32 noundef %b) unnamed_addr #1 !guid !32 {
start:
  %_3 = icmp eq i32 %b, 0
  br i1 %_3, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp eq i32 %b, -1
  %0 = load i32, ptr %a, align 4, !noundef !17
  %_5 = icmp eq i32 %0, -2147483648
  %_6 = and i1 %_4, %_5
  br i1 %_6, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_rem_by_zero
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_bb1ce3096d63210faa3a97c338e6f451) #8
  unreachable

bb2:                                              ; preds = %bb1
  %1 = srem i32 %0, %b
  store i32 %1, ptr %a, align 4
  ret void

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_rem_overflow
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_bb1ce3096d63210faa3a97c338e6f451) #8
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; <i32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <i32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef align 8 dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32)) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #4

; core::panicking::panic_const::panic_const_rem_by_zero
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #5

; core::panicking::panic_const::panic_const_rem_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !33 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCseqhGSHBVTbf_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }
attributes #8 = { noreturn }

!llvm.module.flags = !{!7, !8, !9, !10}
!llvm.ident = !{!11}

!0 = !{i64 -2969291806040678368}
!1 = !{i64 -2607731099123546039}
!2 = !{i64 4390912081520568014}
!3 = !{i64 6940167793027887863}
!4 = !{i64 4329221135810093568}
!5 = !{i64 3168048917545641330}
!6 = !{i64 -4209562635397832245}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"PIE Level", i32 2}
!9 = !{i32 2, !"RtLibUseGOT", i32 1}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!12 = !{i64 -2317514608795847988}
!13 = !{i64 5706552728159943542}
!14 = distinct !{null}
!15 = !{i64 1309359435196088}
!16 = !{i64 -2630427164458121728}
!17 = !{}
!18 = !{i64 1236084501026906491}
!19 = !{!20}
!20 = distinct !{!20, !21, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseqhGSHBVTbf_4main: %_1"}
!21 = distinct !{!21, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseqhGSHBVTbf_4main"}
!22 = !{i64 7059321992151717726}
!23 = !{i64 -9096281126818019890}
!24 = !{i64 4}
!25 = !{!26}
!26 = distinct !{!26, !27, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %f"}
!27 = distinct !{!27, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt"}
!28 = !{!29}
!29 = distinct !{!29, !27, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %self"}
!30 = !{i64 -437417177433240459}
!31 = !{i64 -6779772760333088581}
!32 = !{i64 -3582522848103650624}
!33 = !{i64 -2624081020897602054}
