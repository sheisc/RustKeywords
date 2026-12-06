; ModuleID = 'main.7e7ebea24eece05f-cgu.0'
source_filename = "main.7e7ebea24eece05f-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsaRkuaDgDleZ_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsaRkuaDgDleZ_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsaRkuaDgDleZ_4main }>, align 8, !guid !0
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @_RNvXCsaRkuaDgDleZ_4mainNtB2_6SquareNtB2_5Shape4area }>, align 8, !guid !1
@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @_RNvXs_CsaRkuaDgDleZ_4mainNtB4_4RectNtB4_5Shape4area }>, align 8, !guid !2
@alloc_96f9c5a6f0870dd430108f28f1a14687 = private unnamed_addr constant [16 x i8] c"\0Bdescribe = \C0\01\0A\00", align 1, !guid !3

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsaRkuaDgDleZ_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !9 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsaRkuaDgDleZ_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !10 {
start:
  tail call void %f(), !inline_history !11
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !12
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsaRkuaDgDleZ_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !13 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsaRkuaDgDleZ_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsaRkuaDgDleZ_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !15 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsaRkuaDgDleZ_4main(ptr noundef nonnull readonly %0), !noalias !16
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsaRkuaDgDleZ_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !19 {
start:
  %args = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %_18 = alloca [4 x i8], align 4
  %_9 = alloca [4 x i8], align 4
  %_8 = alloca [8 x i8], align 4
  %_5 = alloca [4 x i8], align 4
  %_4 = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i32 3, ptr %_5, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #7, !srcloc !12
  %0 = load i32, ptr %_5, align 4, !noundef !14
  store i32 %0, ptr %_4, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %_9)
  store i32 4, ptr %_9, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_9) #7, !srcloc !12
  %1 = load i32, ptr %_9, align 4, !noundef !14
  store i32 %1, ptr %_8, align 4
  %2 = getelementptr inbounds nuw i8, ptr %_8, i64 4
  store i32 5, ptr %2, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_9)
  %3 = getelementptr inbounds nuw i8, ptr %_19, i64 8
  %_21.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_18)
  call void @llvm.lifetime.start.p0(ptr nonnull %_19)
  store ptr %_4, ptr %_19, align 8
  store ptr @vtable.1, ptr %3, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_19) #7, !srcloc !12
  %4 = load ptr, ptr %_19, align 8, !nonnull !14, !noundef !14
  %5 = load ptr, ptr %3, align 8, !nonnull !14, !align !20, !noundef !14
  %6 = call noundef i32 @describe(ptr noundef nonnull %4, ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(32) %5)
  store i32 %6, ptr %_18, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %_18, ptr %args, align 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_21.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_96f9c5a6f0870dd430108f28f1a14687, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_19)
  call void @llvm.lifetime.end.p0(ptr nonnull %_18)
  call void @llvm.lifetime.start.p0(ptr nonnull %_18)
  call void @llvm.lifetime.start.p0(ptr nonnull %_19)
  store ptr %_8, ptr %_19, align 8
  store ptr @vtable.2, ptr %3, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_19) #7, !srcloc !12
  %7 = load ptr, ptr %_19, align 8, !nonnull !14, !noundef !14
  %8 = load ptr, ptr %3, align 8, !nonnull !14, !align !20, !noundef !14
  %9 = call noundef i32 @describe(ptr noundef nonnull %7, ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(32) %8)
  store i32 %9, ptr %_18, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %_18, ptr %args, align 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_21.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_96f9c5a6f0870dd430108f28f1a14687, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_19)
  call void @llvm.lifetime.end.p0(ptr nonnull %_18)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  ret void
}

; <main::Square as main::Shape>::area
; Function Attrs: mustprogress nofree norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable
define internal noundef i32 @_RNvXCsaRkuaDgDleZ_4mainNtB2_6SquareNtB2_5Shape4area(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(4) %self) unnamed_addr #3 !guid !21 {
start:
  %_2 = load i32, ptr %self, align 4, !noundef !14
  %_0 = mul i32 %_2, %_2
  ret i32 %_0
}

; <main::Rect as main::Shape>::area
; Function Attrs: mustprogress nofree norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable
define internal noundef i32 @_RNvXs_CsaRkuaDgDleZ_4mainNtB4_4RectNtB4_5Shape4area(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %self) unnamed_addr #3 !guid !22 {
start:
  %_2 = load i32, ptr %self, align 4, !noundef !14
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 4
  %_3 = load i32, ptr %0, align 4, !noundef !14
  %_0 = mul i32 %_3, %_2
  ret i32 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local noundef i32 @describe(ptr noundef nonnull %s.0, ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(32) %s.1) unnamed_addr #1 !guid !23 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %s.1, i64 24
  %1 = load ptr, ptr %0, align 8, !invariant.load !14, !nonnull !14
  %_2 = tail call noundef i32 %1(ptr noundef nonnull %s.0)
  %_0 = add i32 %_2, 1
  ret i32 %_0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !24 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsaRkuaDgDleZ_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 -940410567067985235}
!1 = !{i64 -7608837577629764552}
!2 = !{i64 -1508634358924954734}
!3 = !{i64 8256042664203601346}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 7368286842333302894}
!10 = !{i64 4008481379721563223}
!11 = distinct !{null}
!12 = !{i64 1308766729709102}
!13 = !{i64 -3953644050655980414}
!14 = !{}
!15 = !{i64 -240718598083627478}
!16 = !{!17}
!17 = distinct !{!17, !18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsaRkuaDgDleZ_4main: %_1"}
!18 = distinct !{!18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsaRkuaDgDleZ_4main"}
!19 = !{i64 -5461305650646367269}
!20 = !{i64 8}
!21 = !{i64 7326188906231366312}
!22 = !{i64 -4922887697736468889}
!23 = !{i64 -8671669404246534643}
!24 = !{i64 -2624081020897602054}
