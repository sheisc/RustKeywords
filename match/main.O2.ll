; ModuleID = 'main.9e1ce24b3b5e07fd-cgu.0'
source_filename = "main.9e1ce24b3b5e07fd-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsdzD74JUknZp_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdzD74JUknZp_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdzD74JUknZp_4main }>, align 8, !guid !0
@alloc_af5be5ebdf39d0c606d74adf9627765d = private unnamed_addr constant [31 x i8] c"\1Ahttp_class(302, 503, 7) = \C0\01\0A\00", align 1, !guid !1
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCsdzD74JUknZp_4main }>, align 8, !guid !2

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsdzD74JUknZp_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !8 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsdzD74JUknZp_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !9 {
start:
  tail call void %f(), !inline_history !10
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !11
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdzD74JUknZp_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !12 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsdzD74JUknZp_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsdzD74JUknZp_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !14 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsdzD74JUknZp_4main(ptr noundef nonnull readonly %0), !noalias !15
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsdzD74JUknZp_4main4main() unnamed_addr #0 !guid !18 {
start:
  %args = alloca [16 x i8], align 8
  %_7 = alloca [2 x i8], align 2
  %_5 = alloca [2 x i8], align 2
  %_3 = alloca [2 x i8], align 2
  %r = alloca [12 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i16 302, ptr %_3, align 2
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !11
  %0 = load i16, ptr %_3, align 2, !noundef !13
  %_2 = call noundef i32 @http_class(i16 noundef %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i16 503, ptr %_5, align 2
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #7, !srcloc !11
  %1 = load i16, ptr %_5, align 2, !noundef !13
  %_4 = call noundef i32 @http_class(i16 noundef %1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store i16 7, ptr %_7, align 2
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_7) #7, !srcloc !11
  %2 = load i16, ptr %_7, align 2, !noundef !13
  %_6 = call noundef i32 @http_class(i16 noundef %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  store i32 %_2, ptr %r, align 4
  %3 = getelementptr inbounds nuw i8, ptr %r, i64 4
  store i32 %_4, ptr %3, align 4
  %4 = getelementptr inbounds nuw i8, ptr %r, i64 8
  store i32 %_6, ptr %4, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_12.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs1F_NtCsiNekjdl96nZ_4core3fmtTmmmENtB6_5Debug3fmtCsdzD74JUknZp_4main, ptr %_12.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_af5be5ebdf39d0c606d74adf9627765d, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  ret void
}

; <(u32, u32, u32) as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1F_NtCsiNekjdl96nZ_4core3fmtTmmmENtB6_5Debug3fmtCsdzD74JUknZp_4main(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(12) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !19 {
start:
  %T = alloca [8 x i8], align 8
  %U = alloca [8 x i8], align 8
  %V = alloca [8 x i8], align 8
  %builder = alloca [24 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %builder)
; call <core::fmt::Formatter>::debug_tuple
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter11debug_tuple(ptr noalias nofree noundef nonnull sret([24 x i8]) align 8 captures(address) dereferenceable(24) %builder, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) inttoptr (i64 1 to ptr), i64 noundef 0)
  call void @llvm.lifetime.start.p0(ptr nonnull %V)
  store ptr %self, ptr %V, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %U)
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 4
  store ptr %0, ptr %U, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %T)
  %1 = getelementptr inbounds nuw i8, ptr %self, i64 8
  store ptr %1, ptr %T, align 8
; call <core::fmt::builders::DebugTuple>::field
  %_7 = call noundef nonnull align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %builder, ptr noundef nonnull %V, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
; call <core::fmt::builders::DebugTuple>::field
  %_11 = call noundef nonnull align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %builder, ptr noundef nonnull %U, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
; call <core::fmt::builders::DebugTuple>::field
  %_15 = call noundef nonnull align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %builder, ptr noundef nonnull %T, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
; call <core::fmt::builders::DebugTuple>::finish
  %_0 = call noundef zeroext i1 @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple6finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %builder)
  call void @llvm.lifetime.end.p0(ptr nonnull %T)
  call void @llvm.lifetime.end.p0(ptr nonnull %U)
  call void @llvm.lifetime.end.p0(ptr nonnull %V)
  call void @llvm.lifetime.end.p0(ptr nonnull %builder)
  ret i1 %_0
}

; <&u32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCsdzD74JUknZp_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !20 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !13, !align !21, !noundef !13
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !22, !noalias !25, !noundef !13
  %_5.i = and i32 %_6.i, 33554432
  %_3.not.i = icmp eq i32 %_5.i, 0
  br i1 %_3.not.i, label %bb2.i, label %bb1.i

bb2.i:                                            ; preds = %start
  %_7.i = and i32 %_6.i, 67108864
  %_4.not.i = icmp eq i32 %_7.i, 0
  br i1 %_4.not.i, label %bb4.i, label %bb3.i

bb1.i:                                            ; preds = %start
; call <u32 as core::fmt::LowerHex>::fmt
  %1 = tail call noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit

bb4.i:                                            ; preds = %bb2.i
; call <u32 as core::fmt::Display>::fmt
  %2 = tail call noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit

bb3.i:                                            ; preds = %bb2.i
; call <u32 as core::fmt::UpperHex>::fmt
  %3 = tail call noundef zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit

_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit: ; preds = %bb1.i, %bb4.i, %bb3.i
  %_0.sroa.0.0.in.i = phi i1 [ %1, %bb1.i ], [ %3, %bb3.i ], [ %2, %bb4.i ]
  ret i1 %_0.sroa.0.0.in.i
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 5) i32 @http_class(i16 noundef %code) unnamed_addr #3 !guid !27 {
start:
  switch i16 %code, label %bb2 [
    i16 200, label %bb8
    i16 301, label %bb6
    i16 302, label %bb6
    i16 404, label %bb5
  ]

bb2:                                              ; preds = %start
  %0 = add i16 %code, -500
  %or.cond = icmp ult i16 %0, 100
  %. = select i1 %or.cond, i32 4, i32 0
  br label %bb8

bb6:                                              ; preds = %start, %start
  br label %bb8

bb5:                                              ; preds = %start
  br label %bb8

bb8:                                              ; preds = %start, %bb2, %bb5, %bb6
  %_0.sroa.0.0 = phi i32 [ 3, %bb5 ], [ 1, %start ], [ %., %bb2 ], [ 2, %bb6 ]
  ret i32 %_0.sroa.0.0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; <core::fmt::Formatter>::debug_tuple
; Function Attrs: nonlazybind uwtable
declare void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter11debug_tuple(ptr dead_on_unwind noalias nofree noundef writable sret([24 x i8]) align 8 captures(address) dereferenceable(24), ptr noalias nofree noundef align 8 dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef) unnamed_addr #0

; <core::fmt::builders::DebugTuple>::field
; Function Attrs: nonlazybind uwtable
declare noundef nonnull align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr noalias nofree noundef align 8 dereferenceable(24), ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32)) unnamed_addr #0

; <core::fmt::builders::DebugTuple>::finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple6finish(ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !28 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsdzD74JUknZp_4main4main, ptr %_7.i, align 8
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

!llvm.module.flags = !{!3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = !{i64 -7436995810577959858}
!1 = !{i64 -7366712900902448198}
!2 = !{i64 464607725586844695}
!3 = !{i32 8, !"PIC Level", i32 2}
!4 = !{i32 7, !"PIE Level", i32 2}
!5 = !{i32 2, !"RtLibUseGOT", i32 1}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!8 = !{i64 -2311834534213401075}
!9 = !{i64 -2528965653304741951}
!10 = distinct !{null}
!11 = !{i64 1308302873241026}
!12 = !{i64 5858674653501202620}
!13 = !{}
!14 = !{i64 -865275587917160600}
!15 = !{!16}
!16 = distinct !{!16, !17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdzD74JUknZp_4main: %_1"}
!17 = distinct !{!17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdzD74JUknZp_4main"}
!18 = !{i64 -2076971275296453134}
!19 = !{i64 2727502064947744940}
!20 = !{i64 -9050541441848596680}
!21 = !{i64 4}
!22 = !{!23}
!23 = distinct !{!23, !24, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %f"}
!24 = distinct !{!24, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt"}
!25 = !{!26}
!26 = distinct !{!26, !24, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %self"}
!27 = !{i64 -4810086244112461410}
!28 = !{i64 -2624081020897602054}
