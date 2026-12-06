; ModuleID = 'main.121f2e252ea476f1-cgu.0'
source_filename = "main.121f2e252ea476f1-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1ysDyR4aiOX_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1ysDyR4aiOX_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1ysDyR4aiOX_4main }>, align 8, !guid !0
@alloc_18803cc53df7f6ad7182b4e76f48804b = private unnamed_addr constant [36 x i8] c"\06p.x = \C0\0A, get_y = \C0\0B, second = \C0\01\0A\00", align 1, !guid !1

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs1ysDyR4aiOX_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !7 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1ysDyR4aiOX_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !8 {
start:
  tail call void %f(), !inline_history !9
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !10
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1ysDyR4aiOX_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !11 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1ysDyR4aiOX_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs1ysDyR4aiOX_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !13 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs1ysDyR4aiOX_4main(ptr noundef nonnull readonly %0), !noalias !14
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs1ysDyR4aiOX_4main4main() unnamed_addr #0 !guid !17 {
start:
  %args = alloca [48 x i8], align 8
  %_11 = alloca [8 x i8], align 8
  %s = alloca [8 x i8], align 8
  %y = alloca [4 x i8], align 4
  %_6 = alloca [8 x i8], align 8
  %_5 = alloca [8 x i8], align 8
  %t = alloca [16 x i8], align 8
  %_3 = alloca [4 x i8], align 4
  %_2 = alloca [4 x i8], align 4
  %p = alloca [8 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %p)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i32 1, ptr %_2, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #8, !srcloc !10
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 2, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #8, !srcloc !10
  %0 = load i32, ptr %_2, align 4, !noundef !12
  store i32 %0, ptr %p, align 4
  %1 = load i32, ptr %_3, align 4, !noundef !12
  %2 = getelementptr inbounds nuw i8, ptr %p, i64 4
  store i32 %1, ptr %2, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %t)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i64 3, ptr %_5, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #8, !srcloc !10
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i64 4, ptr %_6, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #8, !srcloc !10
  %3 = load i64, ptr %_5, align 8, !noundef !12
  store i64 %3, ptr %t, align 8
  %4 = load i64, ptr %_6, align 8, !noundef !12
  %5 = getelementptr inbounds nuw i8, ptr %t, i64 8
  store i64 %4, ptr %5, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %y)
  %6 = call noundef i32 @get_y(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(8) %p)
  store i32 %6, ptr %y, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %s)
  call void @llvm.lifetime.start.p0(ptr nonnull %_11)
  store ptr %t, ptr %_11, align 8
  %7 = call noundef i64 @second(ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(8) %_11)
  store i64 %7, ptr %s, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %_11)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %p, ptr %args, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_18.sroa.4.0..sroa_idx, align 8
  %8 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %y, ptr %8, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_19.sroa.4.0..sroa_idx, align 8
  %9 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %s, ptr %9, align 8
  %_20.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXse_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impxNtB9_7Display3fmt, ptr %_20.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_18803cc53df7f6ad7182b4e76f48804b, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %s)
  call void @llvm.lifetime.end.p0(ptr nonnull %y)
  call void @llvm.lifetime.end.p0(ptr nonnull %t)
  call void @llvm.lifetime.end.p0(ptr nonnull %p)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @get_y(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %p) unnamed_addr #3 !guid !18 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %p, i64 4
  %_0 = load i32, ptr %0, align 4, !noundef !12
  ret i32 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(read, inaccessiblemem: none, target_mem: none) uwtable
define dso_local noundef i64 @second(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %t) unnamed_addr #4 !guid !19 {
start:
  %_2 = load ptr, ptr %t, align 8, !nonnull !12, !align !20, !noundef !12
  %0 = getelementptr inbounds nuw i8, ptr %_2, i64 8
  %_0 = load i64, ptr %0, align 8, !noundef !12
  ret i64 %_0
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

; <i64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXse_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impxNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #6

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !21 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs1ysDyR4aiOX_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(read, inaccessiblemem: none, target_mem: none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 -5477320025643227406}
!1 = !{i64 3954838792785422742}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 4640823143395549881}
!8 = !{i64 1486941426354686973}
!9 = distinct !{null}
!10 = !{i64 1308736664938023}
!11 = !{i64 4722953454080039088}
!12 = !{}
!13 = !{i64 3247086522677755602}
!14 = !{!15}
!15 = distinct !{!15, !16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1ysDyR4aiOX_4main: %_1"}
!16 = distinct !{!16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs1ysDyR4aiOX_4main"}
!17 = !{i64 -5020609136700299849}
!18 = !{i64 4273700314598118918}
!19 = !{i64 -6159097919373381463}
!20 = !{i64 8}
!21 = !{i64 -2624081020897602054}
