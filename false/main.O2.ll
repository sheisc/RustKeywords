; ModuleID = 'main.b0b577a19c50e631-cgu.0'
source_filename = "main.b0b577a19c50e631-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsfaCg7DRyNu7_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfaCg7DRyNu7_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfaCg7DRyNu7_4main }>, align 8, !guid !0
@alloc_c95ed5ed9e7b83ede15f38bb3c32f002 = private unnamed_addr constant [12 x i8] c"\03\00\00\00\01\00\00\00\04\00\00\00", align 4, !guid !1
@alloc_914b2c69d7eca30497b9feaf15ac92f1 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !guid !2
@alloc_5b5f8c81df824b798028c8d433ee9129 = private unnamed_addr constant [43 x i8] c"\14has_zero([3,1,4]) = \C0\10, false as u8 = \C0\01\0A\00", align 1, !guid !3

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsfaCg7DRyNu7_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !9 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfaCg7DRyNu7_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !10 {
start:
  tail call void %f(), !inline_history !11
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !12
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfaCg7DRyNu7_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !13 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfaCg7DRyNu7_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsfaCg7DRyNu7_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !15 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfaCg7DRyNu7_4main(ptr noundef nonnull readonly %0), !noalias !16
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsfaCg7DRyNu7_4main4main() unnamed_addr #0 !guid !19 {
start:
  %args = alloca [32 x i8], align 8
  %_2 = alloca [16 x i8], align 8
  %r = alloca [1 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store ptr @alloc_c95ed5ed9e7b83ede15f38bb3c32f002, ptr %_2, align 8
  %0 = getelementptr inbounds nuw i8, ptr %_2, i64 8
  store i64 3, ptr %0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #7, !srcloc !12
  %1 = load ptr, ptr %_2, align 8, !nonnull !14, !align !20, !noundef !14
  %2 = load i64, ptr %0, align 8, !noundef !14
  %3 = call noundef zeroext i1 @has_zero(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) %1, i64 noundef %2)
  %4 = zext i1 %3 to i8
  store i8 %4, ptr %r, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_8.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_8.sroa.4.0..sroa_idx, align 8
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr @alloc_914b2c69d7eca30497b9feaf15ac92f1, ptr %5, align 8
  %_9.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt, ptr %_9.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_5b5f8c81df824b798028c8d433ee9129, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind nonlazybind memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @has_zero(ptr noalias nofree noundef nonnull readonly align 4 captures(address) %xs.0, i64 noundef range(i64 0, 2305843009213693952) %xs.1) unnamed_addr #3 !guid !21 {
start:
  %_10.idx = shl nuw nsw i64 %xs.1, 2
  %_10 = getelementptr inbounds nuw i8, ptr %xs.0, i64 %_10.idx
  %_171 = icmp eq i64 %xs.1, 0
  br i1 %_171, label %bb4, label %bb5.preheader

bb5.preheader:                                    ; preds = %start
  %0 = add nsw i64 %_10.idx, -4
  %1 = lshr exact i64 %0, 2
  %2 = add nuw nsw i64 %1, 1
  %min.iters.check = icmp ult i64 %0, 28
  br i1 %min.iters.check, label %bb5.preheader6, label %vector.ph

vector.ph:                                        ; preds = %bb5.preheader
  %n.vec = and i64 %2, 9223372036854775800
  %3 = shl i64 %n.vec, 2
  %4 = getelementptr i8, ptr %xs.0, i64 %3
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %vec.phi = phi <4 x i1> [ zeroinitializer, %vector.ph ], [ %9, %vector.body ]
  %vec.phi4 = phi <4 x i1> [ zeroinitializer, %vector.ph ], [ %10, %vector.body ]
  %5 = shl i64 %index, 2
  %next.gep = getelementptr i8, ptr %xs.0, i64 %5
  %6 = getelementptr i8, ptr %next.gep, i64 16
  %wide.load = load <4 x i32>, ptr %next.gep, align 4
  %wide.load5 = load <4 x i32>, ptr %6, align 4
  %7 = icmp eq <4 x i32> %wide.load, zeroinitializer
  %8 = icmp eq <4 x i32> %wide.load5, zeroinitializer
  %9 = or <4 x i1> %vec.phi, %7
  %10 = or <4 x i1> %vec.phi4, %8
  %index.next = add nuw i64 %index, 8
  %11 = icmp eq i64 %index.next, %n.vec
  br i1 %11, label %middle.block, label %vector.body, !llvm.loop !22

middle.block:                                     ; preds = %vector.body
  %bin.rdx = or <4 x i1> %10, %9
  %bin.rdx.fr = freeze <4 x i1> %bin.rdx
  %12 = bitcast <4 x i1> %bin.rdx.fr to i4
  %13 = icmp ne i4 %12, 0
  %cmp.n = icmp eq i64 %2, %n.vec
  br i1 %cmp.n, label %bb4, label %bb5.preheader6

bb5.preheader6:                                   ; preds = %bb5.preheader, %middle.block
  %found.sroa.0.03.ph = phi i1 [ false, %bb5.preheader ], [ %13, %middle.block ]
  %iter.sroa.0.02.ph = phi ptr [ %xs.0, %bb5.preheader ], [ %4, %middle.block ]
  br label %bb5

bb5:                                              ; preds = %bb5.preheader6, %bb5
  %found.sroa.0.03 = phi i1 [ %spec.select, %bb5 ], [ %found.sroa.0.03.ph, %bb5.preheader6 ]
  %iter.sroa.0.02 = phi ptr [ %_23, %bb5 ], [ %iter.sroa.0.02.ph, %bb5.preheader6 ]
  %_23 = getelementptr inbounds nuw i8, ptr %iter.sroa.0.02, i64 4
  %x = load i32, ptr %iter.sroa.0.02, align 4, !noundef !14
  %14 = icmp eq i32 %x, 0
  %spec.select = select i1 %14, i1 true, i1 %found.sroa.0.03
  %_17 = icmp eq ptr %_23, %_10
  br i1 %_17, label %bb4, label %bb5, !llvm.loop !25

bb4:                                              ; preds = %bb5, %middle.block, %start
  %found.sroa.0.0.lcssa = phi i1 [ false, %start ], [ %13, %middle.block ], [ %spec.select, %bb5 ]
  ret i1 %found.sroa.0.0.lcssa
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u8 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !26 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsfaCg7DRyNu7_4main4main, ptr %_7.i, align 8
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

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 -1788915027279708980}
!1 = !{i64 7000538304848699270}
!2 = !{i64 479120787194902588}
!3 = !{i64 -7082862524251725084}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 -230803483844297480}
!10 = !{i64 6457184621165253724}
!11 = distinct !{null}
!12 = !{i64 1307327915664607}
!13 = !{i64 380822041001419119}
!14 = !{}
!15 = !{i64 -1549163542732451619}
!16 = !{!17}
!17 = distinct !{!17, !18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfaCg7DRyNu7_4main: %_1"}
!18 = distinct !{!18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfaCg7DRyNu7_4main"}
!19 = !{i64 3959833026762663963}
!20 = !{i64 4}
!21 = !{i64 1763096413464631375}
!22 = distinct !{!22, !23, !24}
!23 = !{!"llvm.loop.isvectorized", i32 1}
!24 = !{!"llvm.loop.unroll.runtime.disable"}
!25 = distinct !{!25, !24, !23}
!26 = !{i64 -2624081020897602054}
