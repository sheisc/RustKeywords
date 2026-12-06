; ModuleID = 'main.987b2836dbdab55e-cgu.0'
source_filename = "main.987b2836dbdab55e-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsd5EuZrOPovi_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csd5EuZrOPovi_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csd5EuZrOPovi_4main }>, align 8, !guid !0
@alloc_b1b3cecaa6a7183967abcfd14f99ae78 = private unnamed_addr constant [7 x i8] c"\C0\01 \C0\01\0A\00", align 1, !guid !1

; main::sum3::<f64>
; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define internal fastcc noundef double @_RINvCsd5EuZrOPovi_4main4sum3dEB2_(double noundef %a) unnamed_addr #0 !guid !7 {
start:
  %_0.i = fadd double %a, 2.000000e+00
  %_0.i1 = fadd double %_0.i, 3.000000e+00
  ret double %_0.i1
}

; main::sum3::<u32>
; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define internal fastcc noundef i32 @_RINvCsd5EuZrOPovi_4main4sum3mEB2_(i32 noundef %a) unnamed_addr #0 !guid !8 {
start:
  %_3.0.i1 = add i32 %a, 5
  ret i32 %_3.0.i1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsd5EuZrOPovi_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #1 !guid !9 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsd5EuZrOPovi_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #2 !guid !10 {
start:
  tail call void %f(), !inline_history !11
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !12
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csd5EuZrOPovi_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #3 !guid !13 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsd5EuZrOPovi_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsd5EuZrOPovi_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #3 personality ptr @rust_eh_personality !guid !15 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsd5EuZrOPovi_4main(ptr noundef nonnull readonly %0), !noalias !16
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsd5EuZrOPovi_4main4main() unnamed_addr #1 !guid !19 {
start:
  %args = alloca [32 x i8], align 8
  %_4 = alloca [8 x i8], align 8
  %y = alloca [8 x i8], align 8
  %_2 = alloca [4 x i8], align 4
  %x = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %x)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i32 1, ptr %_2, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #7, !srcloc !12
  %0 = load i32, ptr %_2, align 4, !noundef !14
; call main::sum3::<u32>
  %1 = call fastcc noundef i32 @_RINvCsd5EuZrOPovi_4main4sum3mEB2_(i32 noundef %0)
  store i32 %1, ptr %x, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %y)
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  store double 1.500000e+00, ptr %_4, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #7, !srcloc !12
  %2 = load double, ptr %_4, align 8, !noundef !14
; call main::sum3::<f64>
  %3 = call fastcc noundef double @_RINvCsd5EuZrOPovi_4main4sum3dEB2_(double noundef %2)
  store double %3, ptr %y, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %x, ptr %args, align 8
  %_10.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_10.sroa.4.0..sroa_idx, align 8
  %4 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %y, ptr %4, align 8
  %_11.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs7_NtNtCsiNekjdl96nZ_4core3fmt5floatdNtB7_7Display3fmt, ptr %_11.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_b1b3cecaa6a7183967abcfd14f99ae78, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %y)
  call void @llvm.lifetime.end.p0(ptr nonnull %x)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #1

; <f64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs7_NtNtCsiNekjdl96nZ_4core3fmt5floatdNtB7_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !20 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsd5EuZrOPovi_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 -1402437704293716753}
!1 = !{i64 3347474918660649588}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 -2503297671731600067}
!8 = !{i64 -7962003877591275273}
!9 = !{i64 9117930331121992941}
!10 = !{i64 2251420157929350151}
!11 = distinct !{null}
!12 = !{i64 1307877671478623}
!13 = !{i64 -818319896270976795}
!14 = !{}
!15 = !{i64 7698716217677408209}
!16 = !{!17}
!17 = distinct !{!17, !18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csd5EuZrOPovi_4main: %_1"}
!18 = distinct !{!18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csd5EuZrOPovi_4main"}
!19 = !{i64 -448138091531670051}
!20 = !{i64 -2624081020897602054}
