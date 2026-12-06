; ModuleID = 'main.ef762fb483401ad4-cgu.0'
source_filename = "main.ef762fb483401ad4-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskyEe5q4NRGq_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskyEe5q4NRGq_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskyEe5q4NRGq_4main }>, align 8, !guid !0
@alloc_eb14dec6b38dab82c8afd5375dad127f = private unnamed_addr constant [17 x i8] c"\0Cfirst_neg = \C0\01\0A\00", align 1, !guid !1

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECskyEe5q4NRGq_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !7 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskyEe5q4NRGq_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !8 {
start:
  tail call void %f(), !inline_history !9
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !10
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskyEe5q4NRGq_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !11 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskyEe5q4NRGq_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskyEe5q4NRGq_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !13 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskyEe5q4NRGq_4main(ptr noundef nonnull readonly %0), !noalias !14
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCskyEe5q4NRGq_4main4main() unnamed_addr #0 !guid !17 {
start:
  %args = alloca [16 x i8], align 8
  %_3 = alloca [16 x i8], align 8
  %r = alloca [8 x i8], align 8
  %data = alloca [20 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %data)
  store i32 4, ptr %data, align 4
  %0 = getelementptr inbounds nuw i8, ptr %data, i64 4
  store i32 8, ptr %0, align 4
  %1 = getelementptr inbounds nuw i8, ptr %data, i64 8
  store i32 -1, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %data, i64 12
  store i32 7, ptr %2, align 4
  %3 = getelementptr inbounds nuw i8, ptr %data, i64 16
  store i32 -3, ptr %3, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store ptr %data, ptr %_3, align 8
  %4 = getelementptr inbounds nuw i8, ptr %_3, i64 8
  store i64 5, ptr %4, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !10
  %5 = load ptr, ptr %_3, align 8, !nonnull !12, !align !18, !noundef !12
  %6 = load i64, ptr %4, align 8, !noundef !12
  %7 = call noundef i64 @first_neg(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) %5, i64 noundef %6)
  store i64 %7, ptr %r, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_10.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %_10.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_eb14dec6b38dab82c8afd5375dad127f, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  call void @llvm.lifetime.end.p0(ptr nonnull %data)
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind nonlazybind memory(argmem: read) uwtable
define dso_local noundef i64 @first_neg(ptr noalias nofree noundef nonnull readonly align 4 captures(address) %xs.0, i64 noundef range(i64 0, 2305843009213693952) %xs.1) unnamed_addr #3 personality ptr @rust_eh_personality !guid !19 {
start:
  %_16.idx = shl nuw nsw i64 %xs.1, 2
  %_16 = getelementptr inbounds nuw i8, ptr %xs.0, i64 %_16.idx
  %_6.i.i7 = icmp eq i64 %xs.1, 0
  br i1 %_6.i.i7, label %bb7, label %bb4

bb1:                                              ; preds = %bb4
  %_16.i.i = getelementptr inbounds nuw i8, ptr %iter.sroa.0.09, i64 4
  %_9.0.i = add nuw nsw i64 %iter.sroa.7.08, 1
  %_6.i.i = icmp eq ptr %_16.i.i, %_16
  br i1 %_6.i.i, label %bb7, label %bb4

bb4:                                              ; preds = %start, %bb1
  %iter.sroa.0.09 = phi ptr [ %_16.i.i, %bb1 ], [ %xs.0, %start ]
  %iter.sroa.7.08 = phi i64 [ %_9.0.i, %bb1 ], [ 0, %start ]
  %x = load i32, ptr %iter.sroa.0.09, align 4, !noundef !12
  %_10 = icmp slt i32 %x, 0
  br i1 %_10, label %bb7, label %bb1

bb7:                                              ; preds = %bb4, %bb1, %start
  %idx.sroa.0.0 = phi i64 [ %xs.1, %start ], [ %iter.sroa.7.08, %bb4 ], [ %xs.1, %bb1 ]
  ret i64 %idx.sroa.0.0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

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
  store ptr @_RNvCskyEe5q4NRGq_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nofree noinline norecurse nosync nounwind nonlazybind memory(argmem: read) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 -3461646783009239577}
!1 = !{i64 -628553016098013225}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 -3881879114728627851}
!8 = !{i64 -3386435615839018028}
!9 = distinct !{null}
!10 = !{i64 1307778887230792}
!11 = !{i64 -555857781065157663}
!12 = !{}
!13 = !{i64 -1446767879961604136}
!14 = !{!15}
!15 = distinct !{!15, !16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskyEe5q4NRGq_4main: %_1"}
!16 = distinct !{!16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskyEe5q4NRGq_4main"}
!17 = !{i64 -8110236136679205727}
!18 = !{i64 4}
!19 = !{i64 5142885127050234617}
!20 = !{i64 -2624081020897602054}
