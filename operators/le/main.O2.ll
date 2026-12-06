; ModuleID = 'main.ad396c7a140ca990-cgu.0'
source_filename = "main.ad396c7a140ca990-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseS4h1Aydj1c_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseS4h1Aydj1c_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseS4h1Aydj1c_4main }>, align 8, !guid !0
@alloc_c89c640c966fdcc9174a2ef048d96806 = private unnamed_addr constant [14 x i8] c"\C0\04 <= \C0\02: \C0\01\0A\00", align 1, !guid !1
@alloc_ab62c8d5e93c4118a59084c15130e896 = private unnamed_addr constant [33 x i8] c"\0CNaN <= NaN: \C0\0E, 1.0 <= NaN: \C0\01\0A\00", align 1, !guid !2
@alloc_2abd336e1b9182678e547aec1ab10068 = private unnamed_addr constant [13 x i8] c"\08p <= q: \C0\01\0A\00", align 1, !guid !3
@alloc_3f26d0549c2e862a4edf5b94356b888b = private unnamed_addr constant [23 x i8] c"\12(a <= b) == true: \C0\01\0A\00", align 1, !guid !4

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECseS4h1Aydj1c_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !10 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseS4h1Aydj1c_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !11 {
start:
  tail call void %f(), !inline_history !12
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseS4h1Aydj1c_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !14 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !15, !noundef !15
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseS4h1Aydj1c_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCseS4h1Aydj1c_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !16 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !15, !noundef !15
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECseS4h1Aydj1c_4main(ptr noundef nonnull readonly %0), !noalias !17
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCseS4h1Aydj1c_4main4main() unnamed_addr #0 !guid !20 {
start:
  %args3 = alloca [16 x i8], align 8
  %_43 = alloca [1 x i8], align 1
  %args2 = alloca [16 x i8], align 8
  %_34 = alloca [1 x i8], align 1
  %args1 = alloca [32 x i8], align 8
  %_26 = alloca [1 x i8], align 1
  %_24 = alloca [1 x i8], align 1
  %args = alloca [48 x i8], align 8
  %_13 = alloca [1 x i8], align 1
  %_9 = alloca [4 x i8], align 4
  %q = alloca [8 x i8], align 4
  %_7 = alloca [4 x i8], align 4
  %p = alloca [8 x i8], align 4
  %nan = alloca [8 x i8], align 8
  %_4 = alloca [4 x i8], align 4
  %_3 = alloca [4 x i8], align 4
  %b = alloca [4 x i8], align 4
  %a = alloca [4 x i8], align 4
  store i32 1, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #8, !srcloc !13
  store i32 2, ptr %_4, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #8, !srcloc !13
  call void @llvm.lifetime.start.p0(ptr nonnull %a)
  %0 = load i32, ptr %_3, align 4, !noundef !15
  store i32 %0, ptr %a, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %b)
  %1 = load i32, ptr %_4, align 4, !noundef !15
  store i32 %1, ptr %b, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %nan)
  store double +qnan, ptr %nan, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %nan) #8, !srcloc !13
  call void @llvm.lifetime.start.p0(ptr nonnull %p)
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store i32 1, ptr %_7, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_7) #8, !srcloc !13
  %2 = load i32, ptr %_7, align 4, !noundef !15
  store i32 %2, ptr %p, align 4
  %3 = getelementptr inbounds nuw i8, ptr %p, i64 4
  store i32 5, ptr %3, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  call void @llvm.lifetime.start.p0(ptr nonnull %q)
  call void @llvm.lifetime.start.p0(ptr nonnull %_9)
  store i32 7, ptr %_9, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_9) #8, !srcloc !13
  store i32 1, ptr %q, align 4
  %4 = load i32, ptr %_9, align 4, !noundef !15
  %5 = getelementptr inbounds nuw i8, ptr %q, i64 4
  store i32 %4, ptr %5, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_9)
  call void @llvm.lifetime.start.p0(ptr nonnull %_13)
  %6 = load i32, ptr %_3, align 4, !noundef !15
  %7 = load i32, ptr %_4, align 4, !noundef !15
  %8 = call noundef zeroext i1 @le_i32(i32 noundef %6, i32 noundef %7)
  %9 = zext i1 %8 to i8
  store i8 %9, ptr %_13, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %a, ptr %args, align 8
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
  %10 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %b, ptr %10, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_18.sroa.4.0..sroa_idx, align 8
  %11 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %_13, ptr %11, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_19.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_c89c640c966fdcc9174a2ef048d96806, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_13)
  call void @llvm.lifetime.start.p0(ptr nonnull %_24)
  %12 = load double, ptr %nan, align 8, !noundef !15
  %13 = call noundef zeroext i1 @le_f64(double noundef %12, double noundef %12)
  %14 = zext i1 %13 to i8
  store i8 %14, ptr %_24, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %_26)
  %15 = call noundef zeroext i1 @le_f64(double noundef 1.000000e+00, double noundef %12)
  %16 = zext i1 %15 to i8
  store i8 %16, ptr %_26, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %args1)
  store ptr %_24, ptr %args1, align 8
  %_28.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args1, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_28.sroa.4.0..sroa_idx, align 8
  %17 = getelementptr inbounds nuw i8, ptr %args1, i64 16
  store ptr %_26, ptr %17, align 8
  %_29.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args1, i64 24
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_29.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_ab62c8d5e93c4118a59084c15130e896, ptr noundef nonnull %args1)
  call void @llvm.lifetime.end.p0(ptr nonnull %args1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_26)
  call void @llvm.lifetime.end.p0(ptr nonnull %_24)
  call void @llvm.lifetime.start.p0(ptr nonnull %_34)
  %18 = call noundef zeroext i1 @le_point(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(8) %p, ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(8) %q)
  %19 = zext i1 %18 to i8
  store i8 %19, ptr %_34, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %args2)
  store ptr %_34, ptr %args2, align 8
  %_38.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args2, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_38.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_2abd336e1b9182678e547aec1ab10068, ptr noundef nonnull %args2)
  call void @llvm.lifetime.end.p0(ptr nonnull %args2)
  call void @llvm.lifetime.end.p0(ptr nonnull %_34)
  call void @llvm.lifetime.start.p0(ptr nonnull %_43)
  %20 = load i32, ptr %_3, align 4, !noundef !15
  %21 = load i32, ptr %_4, align 4, !noundef !15
  %_44 = icmp sle i32 %20, %21
  %22 = zext i1 %_44 to i8
  store i8 %22, ptr %_43, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %args3)
  store ptr %_43, ptr %args3, align 8
  %_46.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args3, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_46.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_3f26d0549c2e862a4edf5b94356b888b, ptr noundef nonnull %args3)
  call void @llvm.lifetime.end.p0(ptr nonnull %args3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_43)
  call void @llvm.lifetime.end.p0(ptr nonnull %q)
  call void @llvm.lifetime.end.p0(ptr nonnull %p)
  call void @llvm.lifetime.end.p0(ptr nonnull %nan)
  call void @llvm.lifetime.end.p0(ptr nonnull %b)
  call void @llvm.lifetime.end.p0(ptr nonnull %a)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @le_f64(double noundef %a, double noundef %b) unnamed_addr #3 !guid !21 {
start:
  %_0 = fcmp ole double %a, %b
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @le_i32(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !22 {
start:
  %_0 = icmp sle i32 %a, %b
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @le_point(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %a, ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %b) unnamed_addr #4 !guid !23 {
start:
  %_8 = load i32, ptr %a, align 4, !noundef !15
  %_9 = load i32, ptr %b, align 4, !noundef !15
  %0 = icmp eq i32 %_8, %_9
  %1 = icmp sle i32 %_8, %_9
  %2 = getelementptr inbounds nuw i8, ptr %a, i64 4
  %_10 = load i32, ptr %2, align 4
  %3 = getelementptr inbounds nuw i8, ptr %b, i64 4
  %_11 = load i32, ptr %3, align 4
  %4 = icmp sle i32 %_10, %_11
  %_6.sroa.0.0 = select i1 %0, i1 %4, i1 %1
  ret i1 %_6.sroa.0.0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #6

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !24 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCseS4h1Aydj1c_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 -7930237891691557909}
!1 = !{i64 3412116016037583901}
!2 = !{i64 2188299919542385559}
!3 = !{i64 -1329055392674893377}
!4 = !{i64 -7349115216244942216}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 5092381508988341693}
!11 = !{i64 -8752577733268965672}
!12 = distinct !{null}
!13 = !{i64 1311103191918670}
!14 = !{i64 7267500293756004937}
!15 = !{}
!16 = !{i64 7692034329403400135}
!17 = !{!18}
!18 = distinct !{!18, !19, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseS4h1Aydj1c_4main: %_1"}
!19 = distinct !{!19, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CseS4h1Aydj1c_4main"}
!20 = !{i64 -2415807570939742549}
!21 = !{i64 -6841895539633538270}
!22 = !{i64 -7898940597695843398}
!23 = !{i64 1622574917623535796}
!24 = !{i64 -2624081020897602054}
