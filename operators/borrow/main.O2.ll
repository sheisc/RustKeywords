; ModuleID = 'main.e43785a0a1a36325-cgu.0'
source_filename = "main.e43785a0a1a36325-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsjANaIJr3gsz_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjANaIJr3gsz_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjANaIJr3gsz_4main }>, align 8, !guid !0
@alloc_b23a24436107864b17b5eff7b2a9db72 = private unnamed_addr constant [31 x i8] c"\0Bsum_refs = \C0\0D, twice(4) = \C0\01\0A\00", align 1, !guid !1

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsjANaIJr3gsz_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !7 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsjANaIJr3gsz_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !8 {
start:
  tail call void %f(), !inline_history !9
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !10
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjANaIJr3gsz_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !11 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsjANaIJr3gsz_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsjANaIJr3gsz_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !13 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsjANaIJr3gsz_4main(ptr noundef nonnull readonly %0), !noalias !14
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsjANaIJr3gsz_4main4main() unnamed_addr #0 !guid !17 {
start:
  %args = alloca [32 x i8], align 8
  %_7 = alloca [4 x i8], align 4
  %t = alloca [4 x i8], align 4
  %s = alloca [4 x i8], align 4
  %y = alloca [4 x i8], align 4
  %x = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %x)
  store i32 21, ptr %x, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %x) #8, !srcloc !10
  call void @llvm.lifetime.start.p0(ptr nonnull %y)
  store i32 1, ptr %y, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %y) #8, !srcloc !10
  call void @llvm.lifetime.start.p0(ptr nonnull %s)
  %0 = call noundef i32 @sum_refs(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %x, ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %y)
  store i32 %0, ptr %s, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %t)
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store i32 4, ptr %_7, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_7) #8, !srcloc !10
  %1 = load i32, ptr %_7, align 4, !noundef !12
  %2 = call noundef i32 @twice(i32 noundef %1)
  store i32 %2, ptr %t, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %s, ptr %args, align 8
  %_13.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_13.sroa.4.0..sroa_idx, align 8
  %3 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %t, ptr %3, align 8
  %_14.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_14.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_b23a24436107864b17b5eff7b2a9db72, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %t)
  call void @llvm.lifetime.end.p0(ptr nonnull %s)
  call void @llvm.lifetime.end.p0(ptr nonnull %y)
  call void @llvm.lifetime.end.p0(ptr nonnull %x)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @sum_refs(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(4) %a, ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(4) %b) unnamed_addr #3 !guid !18 {
start:
  %_3 = load i32, ptr %a, align 4, !noundef !12
  %_4 = load i32, ptr %b, align 4, !noundef !12
  %_0 = add i32 %_4, %_3
  ret i32 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef i32 @twice(i32 noundef %0) unnamed_addr #4 !guid !19 {
start:
  %x = alloca [4 x i8], align 4
  store i32 %0, ptr %x, align 4
  %_0 = call noundef i32 @sum_refs(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %x, ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %x)
  ret i32 %_0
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

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #6

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !20 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsjANaIJr3gsz_4main4main, ptr %_7.i, align 8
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
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 4864060466899009636}
!1 = !{i64 -1524648643417458476}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 -180240418449982703}
!8 = !{i64 6552725700145029205}
!9 = distinct !{null}
!10 = !{i64 1308590636049925}
!11 = !{i64 -6560179499065186620}
!12 = !{}
!13 = !{i64 1392067936651251179}
!14 = !{!15}
!15 = distinct !{!15, !16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjANaIJr3gsz_4main: %_1"}
!16 = distinct !{!16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsjANaIJr3gsz_4main"}
!17 = !{i64 -8995102537731560646}
!18 = !{i64 8949555259267357619}
!19 = !{i64 -4929062420463572052}
!20 = !{i64 -2624081020897602054}
