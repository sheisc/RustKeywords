; ModuleID = 'main.6171de7876459f3c-cgu.0'
source_filename = "main.6171de7876459f3c-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs8mHaUTaG6Ia_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8mHaUTaG6Ia_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8mHaUTaG6Ia_4main }>, align 8, !guid !0
@alloc_a19382ccedd03bde926b3b4ddd333dde = private unnamed_addr constant [3 x i8] c"ann", align 1, !guid !1
@alloc_b1c5ac8978228159294eab6a6868ef5f = private unnamed_addr constant [17 x i8] c"\C0\05 has \C0\07 cents\0A\00", align 1, !guid !2

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs8mHaUTaG6Ia_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !8 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs8mHaUTaG6Ia_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !9 {
start:
  tail call void %f(), !inline_history !10
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !11
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8mHaUTaG6Ia_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !12 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs8mHaUTaG6Ia_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs8mHaUTaG6Ia_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !14 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs8mHaUTaG6Ia_4main(ptr noundef nonnull readonly %0), !noalias !15
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs8mHaUTaG6Ia_4main4main() unnamed_addr #0 !guid !18 {
start:
  %args = alloca [32 x i8], align 8
  %_9 = alloca [8 x i8], align 8
  %_4 = alloca [8 x i8], align 8
  %acc = alloca [24 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %acc)
  store ptr @alloc_a19382ccedd03bde926b3b4ddd333dde, ptr %acc, align 8
  %0 = getelementptr inbounds nuw i8, ptr %acc, i64 8
  store i64 3, ptr %0, align 8
  %1 = getelementptr inbounds nuw i8, ptr %acc, i64 16
  store i64 0, ptr %1, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  store i64 250, ptr %_4, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #8, !srcloc !11
  %2 = load i64, ptr %_4, align 8, !noundef !13
  call void @deposit(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %acc, i64 noundef %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  call void @llvm.lifetime.start.p0(ptr nonnull %_9)
  %3 = load i64, ptr %1, align 8, !noundef !13
  store i64 %3, ptr %_9, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %acc, ptr %args, align 8
  %_11.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCs8mHaUTaG6Ia_4main, ptr %_11.sroa.4.0..sroa_idx, align 8
  %4 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %_9, ptr %4, align 8
  %_12.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt, ptr %_12.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_b1c5ac8978228159294eab6a6868ef5f, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_9)
  call void @llvm.lifetime.end.p0(ptr nonnull %acc)
  ret void
}

; <&str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCs8mHaUTaG6Ia_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(16) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !19 {
start:
  %_3.0 = load ptr, ptr %self, align 8, !nonnull !13, !noundef !13
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %_3.1 = load i64, ptr %0, align 8, !noundef !13
; call <str as core::fmt::Display>::fmt
  %_0 = tail call noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %_3.0, i64 noundef %_3.1, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: readwrite) uwtable
define dso_local void @deposit(ptr noalias nofree noundef align 8 captures(none) dereferenceable(24) %acc, i64 noundef %cents) unnamed_addr #3 !guid !20 {
start:
  %_3 = tail call i64 @llvm.umin.i64(i64 %cents, i64 1000000)
  %0 = getelementptr inbounds nuw i8, ptr %acc, i64 16
  %1 = load i64, ptr %0, align 8, !noundef !13
  %2 = add i64 %1, %_3
  store i64 %2, ptr %0, align 8
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; <u64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsd_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impyNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; <str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #6

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !21 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs8mHaUTaG6Ia_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: readwrite) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind }

!llvm.module.flags = !{!3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = !{i64 -5081869387468695813}
!1 = !{i64 7458035894515952714}
!2 = !{i64 6613175875330173476}
!3 = !{i32 8, !"PIC Level", i32 2}
!4 = !{i32 7, !"PIE Level", i32 2}
!5 = !{i32 2, !"RtLibUseGOT", i32 1}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!8 = !{i64 1867133814856881376}
!9 = !{i64 -3678011259599546442}
!10 = distinct !{null}
!11 = !{i64 4299524257302082}
!12 = !{i64 -6081183749900378778}
!13 = !{}
!14 = !{i64 -415673842546234797}
!15 = !{!16}
!16 = distinct !{!16, !17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8mHaUTaG6Ia_4main: %_1"}
!17 = distinct !{!17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs8mHaUTaG6Ia_4main"}
!18 = !{i64 -7432275882085590483}
!19 = !{i64 297905256678785730}
!20 = !{i64 -6691954747755715073}
!21 = !{i64 -2624081020897602054}
