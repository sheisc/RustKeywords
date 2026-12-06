; ModuleID = 'main.f8d071e53c37d569-cgu.0'
source_filename = "main.f8d071e53c37d569-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslmqNX67nV5l_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslmqNX67nV5l_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslmqNX67nV5l_4main }>, align 8, !guid !0
@alloc_3530e1b66f4b59072d709f2d910be33f = private unnamed_addr constant [16 x i8] c"\0Bsum_odds = \C0\01\0A\00", align 1, !guid !1

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECslmqNX67nV5l_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !7 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslmqNX67nV5l_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !8 {
start:
  tail call void %f(), !inline_history !9
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !10
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslmqNX67nV5l_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !11 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslmqNX67nV5l_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslmqNX67nV5l_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !13 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslmqNX67nV5l_4main(ptr noundef nonnull readonly %0), !noalias !14
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCslmqNX67nV5l_4main4main() unnamed_addr #0 !guid !17 {
start:
  %args = alloca [16 x i8], align 8
  %_3 = alloca [16 x i8], align 8
  %r = alloca [4 x i8], align 4
  %data = alloca [28 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %data)
  store i32 1, ptr %data, align 4
  %0 = getelementptr inbounds nuw i8, ptr %data, i64 4
  store i32 2, ptr %0, align 4
  %1 = getelementptr inbounds nuw i8, ptr %data, i64 8
  store i32 3, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %data, i64 12
  store i32 4, ptr %2, align 4
  %3 = getelementptr inbounds nuw i8, ptr %data, i64 16
  store i32 5, ptr %3, align 4
  %4 = getelementptr inbounds nuw i8, ptr %data, i64 20
  store i32 6, ptr %4, align 4
  %5 = getelementptr inbounds nuw i8, ptr %data, i64 24
  store i32 7, ptr %5, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store ptr %data, ptr %_3, align 8
  %6 = getelementptr inbounds nuw i8, ptr %_3, i64 8
  store i64 7, ptr %6, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #8, !srcloc !10
  %7 = load ptr, ptr %_3, align 8, !nonnull !12, !align !18, !noundef !12
  %8 = load i64, ptr %6, align 8, !noundef !12
  %9 = call noundef i32 @sum_odds(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) %7, i64 noundef %8)
  store i32 %9, ptr %r, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_10.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_10.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_3530e1b66f4b59072d709f2d910be33f, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  call void @llvm.lifetime.end.p0(ptr nonnull %data)
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind nonlazybind memory(argmem: read) uwtable
define dso_local noundef i32 @sum_odds(ptr noalias nofree noundef nonnull readonly align 4 captures(address) %xs.0, i64 noundef range(i64 0, 2305843009213693952) %xs.1) unnamed_addr #3 !guid !19 {
start:
  %_11.idx = shl nuw nsw i64 %xs.1, 2
  %_11 = getelementptr inbounds nuw i8, ptr %xs.0, i64 %_11.idx
  %_182 = icmp eq i64 %xs.1, 0
  br i1 %_182, label %bb4, label %bb5.preheader

bb5.preheader:                                    ; preds = %start
  %0 = add nsw i64 %_11.idx, -4
  %1 = lshr exact i64 %0, 2
  %2 = add nuw nsw i64 %1, 1
  %min.iters.check = icmp ult i64 %0, 28
  br i1 %min.iters.check, label %bb5.preheader7, label %vector.ph

vector.ph:                                        ; preds = %bb5.preheader
  %n.vec = and i64 %2, 9223372036854775800
  %3 = shl i64 %n.vec, 2
  %4 = getelementptr i8, ptr %xs.0, i64 %3
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %vec.phi = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %13, %vector.body ]
  %vec.phi5 = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %14, %vector.body ]
  %5 = shl i64 %index, 2
  %next.gep = getelementptr i8, ptr %xs.0, i64 %5
  %6 = getelementptr i8, ptr %next.gep, i64 16
  %wide.load = load <4 x i32>, ptr %next.gep, align 4
  %wide.load6 = load <4 x i32>, ptr %6, align 4
  %7 = and <4 x i32> %wide.load, splat (i32 1)
  %8 = and <4 x i32> %wide.load6, splat (i32 1)
  %9 = icmp eq <4 x i32> %7, zeroinitializer
  %10 = icmp eq <4 x i32> %8, zeroinitializer
  %11 = select <4 x i1> %9, <4 x i32> zeroinitializer, <4 x i32> %wide.load
  %12 = select <4 x i1> %10, <4 x i32> zeroinitializer, <4 x i32> %wide.load6
  %13 = add <4 x i32> %11, %vec.phi
  %14 = add <4 x i32> %12, %vec.phi5
  %index.next = add nuw i64 %index, 8
  %15 = icmp eq i64 %index.next, %n.vec
  br i1 %15, label %middle.block, label %vector.body, !llvm.loop !20

middle.block:                                     ; preds = %vector.body
  %bin.rdx = add <4 x i32> %14, %13
  %16 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %bin.rdx)
  %cmp.n = icmp eq i64 %2, %n.vec
  br i1 %cmp.n, label %bb4, label %bb5.preheader7

bb5.preheader7:                                   ; preds = %bb5.preheader, %middle.block
  %s.sroa.0.04.ph = phi i32 [ 0, %bb5.preheader ], [ %16, %middle.block ]
  %iter.sroa.0.03.ph = phi ptr [ %xs.0, %bb5.preheader ], [ %4, %middle.block ]
  br label %bb5

bb5:                                              ; preds = %bb5.preheader7, %bb5
  %s.sroa.0.04 = phi i32 [ %spec.select, %bb5 ], [ %s.sroa.0.04.ph, %bb5.preheader7 ]
  %iter.sroa.0.03 = phi ptr [ %_24, %bb5 ], [ %iter.sroa.0.03.ph, %bb5.preheader7 ]
  %_24 = getelementptr inbounds nuw i8, ptr %iter.sroa.0.03, i64 4
  %x = load i32, ptr %iter.sroa.0.03, align 4, !noundef !12
  %_5 = and i32 %x, 1
  %17 = icmp eq i32 %_5, 0
  %18 = select i1 %17, i32 0, i32 %x
  %spec.select = add i32 %18, %s.sroa.0.04
  %_18 = icmp eq ptr %_24, %_11
  br i1 %_18, label %bb4, label %bb5, !llvm.loop !23

bb4:                                              ; preds = %bb5, %middle.block, %start
  %s.sroa.0.0.lcssa = phi i32 [ 0, %start ], [ %16, %middle.block ], [ %spec.select, %bb5 ]
  ret i32 %s.sroa.0.0.lcssa
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !24 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCslmqNX67nV5l_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>) #7

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nofree noinline norecurse nosync nounwind nonlazybind memory(argmem: read) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nounwind }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 7055186313225664439}
!1 = !{i64 -7556629836775874877}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 2580581210774446115}
!8 = !{i64 -1344184117120736430}
!9 = distinct !{null}
!10 = !{i64 1307594203637021}
!11 = !{i64 -2747877368677806409}
!12 = !{}
!13 = !{i64 -720888456273980559}
!14 = !{!15}
!15 = distinct !{!15, !16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslmqNX67nV5l_4main: %_1"}
!16 = distinct !{!16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslmqNX67nV5l_4main"}
!17 = !{i64 2529878331515661686}
!18 = !{i64 4}
!19 = !{i64 7050180705196758443}
!20 = distinct !{!20, !21, !22}
!21 = !{!"llvm.loop.isvectorized", i32 1}
!22 = !{!"llvm.loop.unroll.runtime.disable"}
!23 = distinct !{!23, !22, !21}
!24 = !{i64 -2624081020897602054}
