; ModuleID = 'main.72e0d6c5e858a3cf-cgu.0'
source_filename = "main.72e0d6c5e858a3cf-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs9RuEn7hVaqN_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9RuEn7hVaqN_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9RuEn7hVaqN_4main }>, align 8, !guid !0
@alloc_f6bcc9f73bde3629cb55cde6f6987e9f = private unnamed_addr constant [12 x i8] c"\07area = \C0\01\0A\00", align 1, !guid !1

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs9RuEn7hVaqN_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !7 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9RuEn7hVaqN_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !8 {
start:
  tail call void %f(), !inline_history !9
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !10
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9RuEn7hVaqN_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !11 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9RuEn7hVaqN_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs9RuEn7hVaqN_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !13 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !12, !noundef !12
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9RuEn7hVaqN_4main(ptr noundef nonnull readonly %0), !noalias !14
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs9RuEn7hVaqN_4main4main() unnamed_addr #0 !guid !17 {
start:
  %args = alloca [16 x i8], align 8
  %_15 = alloca [8 x i8], align 8
  %_14 = alloca [4 x i8], align 4
  %_6 = alloca [4 x i8], align 4
  %_4 = alloca [4 x i8], align 4
  %shapes = alloca [36 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %shapes)
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  store i32 3, ptr %_4, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #7, !srcloc !10
  %0 = load i32, ptr %_4, align 4, !noundef !12
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 4, ptr %_6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #7, !srcloc !10
  %1 = load i32, ptr %_6, align 4, !noundef !12
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  store i32 0, ptr %shapes, align 4
  %2 = getelementptr inbounds nuw i8, ptr %shapes, i64 12
  store i32 1, ptr %2, align 4
  %_3.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %shapes, i64 16
  store i32 %0, ptr %_3.sroa.4.0..sroa_idx, align 4
  %3 = getelementptr inbounds nuw i8, ptr %shapes, i64 24
  store i32 2, ptr %3, align 4
  %_5.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %shapes, i64 28
  store i32 %1, ptr %_5.sroa.4.0..sroa_idx, align 4
  %_5.sroa.5.0..sroa_idx = getelementptr inbounds nuw i8, ptr %shapes, i64 32
  store i32 5, ptr %_5.sroa.5.0..sroa_idx, align 4
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_14)
  call void @llvm.lifetime.start.p0(ptr nonnull %_15)
  store ptr %shapes, ptr %_15, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_15) #7, !srcloc !10
  %4 = load ptr, ptr %_15, align 8, !nonnull !12, !align !18, !noundef !12
  %5 = call noundef i32 @area(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(12) %4)
  store i32 %5, ptr %_14, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %_14, ptr %args, align 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_f6bcc9f73bde3629cb55cde6f6987e9f, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_15)
  call void @llvm.lifetime.end.p0(ptr nonnull %_14)
  call void @llvm.lifetime.start.p0(ptr nonnull %_14)
  call void @llvm.lifetime.start.p0(ptr nonnull %_15)
  store ptr %2, ptr %_15, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_15) #7, !srcloc !10
  %6 = load ptr, ptr %_15, align 8, !nonnull !12, !align !18, !noundef !12
  %7 = call noundef i32 @area(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(12) %6)
  store i32 %7, ptr %_14, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %_14, ptr %args, align 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_f6bcc9f73bde3629cb55cde6f6987e9f, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_15)
  call void @llvm.lifetime.end.p0(ptr nonnull %_14)
  call void @llvm.lifetime.start.p0(ptr nonnull %_14)
  call void @llvm.lifetime.start.p0(ptr nonnull %_15)
  store ptr %3, ptr %_15, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_15) #7, !srcloc !10
  %8 = load ptr, ptr %_15, align 8, !nonnull !12, !align !18, !noundef !12
  %9 = call noundef i32 @area(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(12) %8)
  store i32 %9, ptr %_14, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %_14, ptr %args, align 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_f6bcc9f73bde3629cb55cde6f6987e9f, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_15)
  call void @llvm.lifetime.end.p0(ptr nonnull %_14)
  call void @llvm.lifetime.end.p0(ptr nonnull %shapes)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @area(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(12) %s) unnamed_addr #3 !guid !19 {
start:
  %0 = load i32, ptr %s, align 4, !range !20, !noundef !12
  switch i32 %0, label %default.unreachable1 [
    i32 0, label %bb5
    i32 1, label %bb3
    i32 2, label %bb2
  ]

default.unreachable1:                             ; preds = %start
  unreachable

bb3:                                              ; preds = %start
  %1 = getelementptr inbounds nuw i8, ptr %s, i64 4
  %_9 = load i32, ptr %1, align 4, !noundef !12
  %_10.0 = mul i32 %_9, %_9
  br label %bb5

bb2:                                              ; preds = %start
  %2 = getelementptr inbounds nuw i8, ptr %s, i64 4
  %_6 = load i32, ptr %2, align 4, !noundef !12
  %3 = getelementptr inbounds nuw i8, ptr %s, i64 8
  %_7 = load i32, ptr %3, align 4, !noundef !12
  %_8.0 = mul i32 %_7, %_6
  br label %bb5

bb5:                                              ; preds = %start, %bb2, %bb3
  %_0.sroa.0.0 = phi i32 [ %_8.0, %bb2 ], [ %_10.0, %bb3 ], [ %0, %start ]
  ret i32 %_0.sroa.0.0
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
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !21 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs9RuEn7hVaqN_4main4main, ptr %_7.i, align 8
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
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 -5348567463934966205}
!1 = !{i64 5303359125623619616}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 5670234203153717935}
!8 = !{i64 -3927463510346103153}
!9 = distinct !{null}
!10 = !{i64 1308182614156710}
!11 = !{i64 5291194280209135967}
!12 = !{}
!13 = !{i64 -6755781183047341598}
!14 = !{!15}
!15 = distinct !{!15, !16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9RuEn7hVaqN_4main: %_1"}
!16 = distinct !{!16, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs9RuEn7hVaqN_4main"}
!17 = !{i64 4128042848655096194}
!18 = !{i64 4}
!19 = !{i64 -2375626347278532021}
!20 = !{i32 0, i32 3}
!21 = !{i64 -2624081020897602054}
