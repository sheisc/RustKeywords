; ModuleID = 'main.2701f6cbe323ef7e-cgu.0'
source_filename = "main.2701f6cbe323ef7e-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs3lDukBvTwe0_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3lDukBvTwe0_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3lDukBvTwe0_4main }>, align 8, !guid !0
@alloc_5883296e6ff176c64ff4e266d81d4452 = private unnamed_addr constant [37 x i8] c"\04r = \C0\0C, wrapped = \C0\07, v = (\C0\02, \C0\02)\0A\00", align 1, !guid !1

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs3lDukBvTwe0_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !7 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3lDukBvTwe0_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !8 {
start:
  tail call void %f(), !inline_history !9
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !10
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3lDukBvTwe0_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !11 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3lDukBvTwe0_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs3lDukBvTwe0_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !13 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3lDukBvTwe0_4main(ptr noundef nonnull readonly %0), !noalias !14
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs3lDukBvTwe0_4main4main() unnamed_addr #0 !guid !17 {
start:
  %args = alloca [64 x i8], align 8
  %_9 = alloca [8 x i8], align 4
  %_8 = alloca [8 x i8], align 4
  %v = alloca [8 x i8], align 4
  %_6 = alloca [4 x i8], align 4
  %_5 = alloca [4 x i8], align 4
  %w = alloca [4 x i8], align 4
  %_3 = alloca [4 x i8], align 4
  %_2 = alloca [4 x i8], align 4
  %r = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i32 2, ptr %_2, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #7, !srcloc !10
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 3, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !10
  %0 = load i32, ptr %_2, align 4, !noundef !12
  %1 = load i32, ptr %_3, align 4, !noundef !12
  %2 = call noundef i32 @sub_i32(i32 noundef %0, i32 noundef %1)
  store i32 %2, ptr %r, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %w)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i32 -2147483648, ptr %_5, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #7, !srcloc !10
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 1, ptr %_6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #7, !srcloc !10
  %3 = load i32, ptr %_5, align 4, !noundef !12
  %4 = load i32, ptr %_6, align 4, !noundef !12
  %5 = call noundef i32 @sub_i32(i32 noundef %3, i32 noundef %4)
  store i32 %5, ptr %w, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %v)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  store i32 1, ptr %_8, align 4
  %6 = getelementptr inbounds nuw i8, ptr %_8, i64 4
  store i32 2, ptr %6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #7, !srcloc !10
  call void @llvm.lifetime.start.p0(ptr nonnull %_9)
  store i32 10, ptr %_9, align 4
  %7 = getelementptr inbounds nuw i8, ptr %_9, i64 4
  store i32 20, ptr %7, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_9) #7, !srcloc !10
  %8 = load i32, ptr %_8, align 4, !noundef !12
  %9 = load i32, ptr %6, align 4, !noundef !12
  %10 = load i32, ptr %_9, align 4, !noundef !12
  %11 = load i32, ptr %7, align 4, !noundef !12
  %12 = call { i32, i32 } @sub_v(i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11)
  %13 = extractvalue { i32, i32 } %12, 0
  %14 = extractvalue { i32, i32 } %12, 1
  store i32 %13, ptr %v, align 4
  %15 = getelementptr inbounds nuw i8, ptr %v, i64 4
  store i32 %14, ptr %15, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_9)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
  %16 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %w, ptr %16, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_18.sroa.4.0..sroa_idx, align 8
  %17 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %v, ptr %17, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_19.sroa.4.0..sroa_idx, align 8
  %18 = getelementptr inbounds nuw i8, ptr %args, i64 48
  store ptr %15, ptr %18, align 8
  %_20.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 56
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_20.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_5883296e6ff176c64ff4e266d81d4452, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %v)
  call void @llvm.lifetime.end.p0(ptr nonnull %w)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef i32 @sub_i32(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %_0 = sub i32 %a, %b
  ret i32 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local { i32, i32 } @sub_v(i32 noundef %p.0, i32 noundef %p.1, i32 noundef %q.0, i32 noundef %q.1) unnamed_addr #3 !guid !19 {
start:
  %_3 = sub i32 %p.0, %q.0
  %_4 = sub i32 %p.1, %q.1
  %0 = insertvalue { i32, i32 } poison, i32 %_3, 0
  %1 = insertvalue { i32, i32 } %0, i32 %_4, 1
  ret { i32, i32 } %1
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !20 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs3lDukBvTwe0_4main4main, ptr %_7.i, align 8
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
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 7760373442091040222}
!1 = !{i64 -1306461998971130778}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 -7463710053580807537}
!8 = !{i64 1699018773294163728}
!9 = distinct !{null}
!10 = !{i64 1309840471533352}
!11 = !{i64 -1983020139673563387}
!12 = !{}
!13 = !{i64 -4839708956362121975}
!14 = !{!15}
!15 = distinct !{!15, !16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3lDukBvTwe0_4main: %_1"}
!16 = distinct !{!16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3lDukBvTwe0_4main"}
!17 = !{i64 5842348187604712155}
!18 = !{i64 -1862952146908541916}
!19 = !{i64 -7144642122148058607}
!20 = !{i64 -2624081020897602054}
