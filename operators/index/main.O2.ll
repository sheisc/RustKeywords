; ModuleID = 'main.82f31f692e1f6930-cgu.0'
source_filename = "main.82f31f692e1f6930-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsbf2C6hcPtSu_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csbf2C6hcPtSu_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csbf2C6hcPtSu_4main }>, align 8, !guid !0
@alloc_e839ae718e27a893f665c82e223dec64 = private unnamed_addr constant [26 x i8] c"\06get = \C0\0D, grid_get = \C0\01\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_9019da78d8b73a6ff9f6d43bc7bee5a1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0A\00\00\00\05\00\00\00" }>, align 8, !guid !3
@alloc_9214ede5b69892cad00034005a98370d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\1C\00\00\00\06\00\00\00" }>, align 8, !guid !4

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsbf2C6hcPtSu_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !10 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsbf2C6hcPtSu_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !11 {
start:
  tail call void %f(), !inline_history !12
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csbf2C6hcPtSu_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !14 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !15, !noundef !15
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsbf2C6hcPtSu_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsbf2C6hcPtSu_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !16 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !15, !noundef !15
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsbf2C6hcPtSu_4main(ptr noundef nonnull readonly %0), !noalias !17
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsbf2C6hcPtSu_4main4main() unnamed_addr #0 !guid !20 {
start:
  %args = alloca [32 x i8], align 8
  %_13 = alloca [8 x i8], align 8
  %_12 = alloca [8 x i8], align 8
  %_10 = alloca [8 x i8], align 8
  %b = alloca [4 x i8], align 4
  %g = alloca [16 x i8], align 4
  %_6 = alloca [8 x i8], align 8
  %_3 = alloca [16 x i8], align 8
  %a = alloca [4 x i8], align 4
  %v = alloca [12 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %v)
  store i32 10, ptr %v, align 4
  %0 = getelementptr inbounds nuw i8, ptr %v, i64 4
  store i32 20, ptr %0, align 4
  %1 = getelementptr inbounds nuw i8, ptr %v, i64 8
  store i32 30, ptr %1, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %a)
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store ptr %v, ptr %_3, align 8
  %2 = getelementptr inbounds nuw i8, ptr %_3, i64 8
  store i64 3, ptr %2, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !13
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i64 2, ptr %_6, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #7, !srcloc !13
  %3 = load ptr, ptr %_3, align 8, !nonnull !15, !align !21, !noundef !15
  %4 = load i64, ptr %2, align 8, !noundef !15
  %5 = load i64, ptr %_6, align 8, !noundef !15
  %6 = call noundef i32 @get(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) %3, i64 noundef %4, i64 noundef %5)
  store i32 %6, ptr %a, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.start.p0(ptr nonnull %g)
  store i32 1, ptr %g, align 4
  %_8.sroa.4.0.g.sroa_idx = getelementptr inbounds nuw i8, ptr %g, i64 4
  store i32 2, ptr %_8.sroa.4.0.g.sroa_idx, align 4
  %_8.sroa.5.0.g.sroa_idx = getelementptr inbounds nuw i8, ptr %g, i64 8
  store i32 3, ptr %_8.sroa.5.0.g.sroa_idx, align 4
  %_8.sroa.6.0.g.sroa_idx = getelementptr inbounds nuw i8, ptr %g, i64 12
  store i32 4, ptr %_8.sroa.6.0.g.sroa_idx, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %b)
  call void @llvm.lifetime.start.p0(ptr nonnull %_10)
  store ptr %g, ptr %_10, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_10) #7, !srcloc !13
  call void @llvm.lifetime.start.p0(ptr nonnull %_12)
  store i64 1, ptr %_12, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_12) #7, !srcloc !13
  call void @llvm.lifetime.start.p0(ptr nonnull %_13)
  store i64 0, ptr %_13, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_13) #7, !srcloc !13
  %7 = load ptr, ptr %_10, align 8, !nonnull !15, !align !21, !noundef !15
  %8 = load i64, ptr %_12, align 8, !noundef !15
  %9 = load i64, ptr %_13, align 8, !noundef !15
  %10 = call noundef i32 @grid_get(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(16) %7, i64 noundef %8, i64 noundef %9)
  store i32 %10, ptr %b, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_13)
  call void @llvm.lifetime.end.p0(ptr nonnull %_12)
  call void @llvm.lifetime.end.p0(ptr nonnull %_10)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %a, ptr %args, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_19.sroa.4.0..sroa_idx, align 8
  %11 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %b, ptr %11, align 8
  %_20.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_20.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_e839ae718e27a893f665c82e223dec64, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %b)
  call void @llvm.lifetime.end.p0(ptr nonnull %g)
  call void @llvm.lifetime.end.p0(ptr nonnull %a)
  call void @llvm.lifetime.end.p0(ptr nonnull %v)
  ret void
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local noundef i32 @get(ptr noalias nofree noundef nonnull readonly align 4 captures(none) %s.0, i64 noundef range(i64 0, 2305843009213693952) %s.1, i64 noundef %i) unnamed_addr #1 !guid !22 {
start:
  %_4 = icmp ult i64 %i, %s.1
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %s.0, i64 %i
  %_0 = load i32, ptr %0, align 4, !noundef !15
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 noundef %i, i64 noundef %s.1, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #8
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local noundef i32 @grid_get(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(16) %g, i64 noundef %r, i64 noundef %c) unnamed_addr #1 !guid !23 {
start:
  %_5 = shl i64 %r, 1
  %_4 = add i64 %_5, %c
  %_6 = icmp ult i64 %_4, 4
  br i1 %_6, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %g, i64 %_4
  %_0 = load i32, ptr %0, align 4, !noundef !15
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 noundef %_4, i64 noundef 4, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_9214ede5b69892cad00034005a98370d) #8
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

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #4

; core::panicking::panic_bounds_check
; Function Attrs: cold minsize noinline noreturn nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 noundef, i64 noundef, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !24 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsbf2C6hcPtSu_4main4main, ptr %_7.i, align 8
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
attributes #5 = { cold minsize noinline noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }
attributes #8 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 351539332094559003}
!1 = !{i64 3111128497223490896}
!2 = !{i64 -8679066945852877653}
!3 = !{i64 7860854186364310627}
!4 = !{i64 -2818631399530203838}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 -9126724824342914768}
!11 = !{i64 6178502162877620411}
!12 = distinct !{null}
!13 = !{i64 1310059514865499}
!14 = !{i64 -371016811736654951}
!15 = !{}
!16 = !{i64 4612745672343054256}
!17 = !{!18}
!18 = distinct !{!18, !19, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csbf2C6hcPtSu_4main: %_1"}
!19 = distinct !{!19, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csbf2C6hcPtSu_4main"}
!20 = !{i64 3996818494374976694}
!21 = !{i64 4}
!22 = !{i64 4801778683895410101}
!23 = !{i64 1478877322027869059}
!24 = !{i64 -2624081020897602054}
