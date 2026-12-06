; ModuleID = 'main.f429927ae3f64e84-cgu.0'
source_filename = "main.f429927ae3f64e84-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskXFA5NWxdn4_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskXFA5NWxdn4_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskXFA5NWxdn4_4main }>, align 8, !guid !0
@alloc_e463d008123ec9a9ecd2d7d386df5e7e = private unnamed_addr constant [46 x i8] c"\0B-16 >> 2 = \C0\14, 0xFFFFFFF0 >> 2 = \C1 \00\80`\02, \C0\01\0A\00", align 1, !guid !1
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCskXFA5NWxdn4_4main }>, align 8, !guid !2
@alloc_cf5bfcefa10553c8ec657b1f3e004bba = private unnamed_addr constant [4 x i8] c"Bits", align 1, !guid !3

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECskXFA5NWxdn4_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !9 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskXFA5NWxdn4_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !10 {
start:
  tail call void %f(), !inline_history !11
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !12
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskXFA5NWxdn4_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !13 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskXFA5NWxdn4_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskXFA5NWxdn4_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !15 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskXFA5NWxdn4_4main(ptr noundef nonnull readonly %0), !noalias !16
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCskXFA5NWxdn4_4main4main() unnamed_addr #0 !guid !19 {
start:
  %args = alloca [48 x i8], align 8
  %_9 = alloca [4 x i8], align 4
  %_8 = alloca [1 x i8], align 1
  %b = alloca [1 x i8], align 1
  %_6 = alloca [4 x i8], align 4
  %_5 = alloca [4 x i8], align 4
  %u = alloca [4 x i8], align 4
  %_3 = alloca [4 x i8], align 4
  %_2 = alloca [4 x i8], align 4
  %s = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %s)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i32 -16, ptr %_2, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #7, !srcloc !12
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 2, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !12
  %0 = load i32, ptr %_2, align 4, !noundef !14
  %1 = load i32, ptr %_3, align 4, !noundef !14
  %2 = call noundef i32 @shr_i32(i32 noundef %0, i32 noundef %1)
  store i32 %2, ptr %s, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %u)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i32 -16, ptr %_5, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #7, !srcloc !12
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 2, ptr %_6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #7, !srcloc !12
  %3 = load i32, ptr %_5, align 4, !noundef !14
  %4 = load i32, ptr %_6, align 4, !noundef !14
  %5 = call noundef i32 @shr_u32(i32 noundef %3, i32 noundef %4)
  store i32 %5, ptr %u, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %b)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  store i8 8, ptr %_8, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #7, !srcloc !12
  call void @llvm.lifetime.start.p0(ptr nonnull %_9)
  store i32 3, ptr %_9, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_9) #7, !srcloc !12
  %6 = load i8, ptr %_8, align 1, !noundef !14
  %7 = load i32, ptr %_9, align 4, !noundef !14
  %8 = call noundef i8 @shr_bits(i8 noundef %6, i32 noundef %7)
  store i8 %8, ptr %b, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %_9)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %s, ptr %args, align 8
  %_16.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_16.sroa.4.0..sroa_idx, align 8
  %9 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %u, ptr %9, align 8
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
  %10 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %b, ptr %10, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXs2_CskXFA5NWxdn4_4mainNtB5_4BitsNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmt, ptr %_18.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_e463d008123ec9a9ecd2d7d386df5e7e, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %b)
  call void @llvm.lifetime.end.p0(ptr nonnull %u)
  call void @llvm.lifetime.end.p0(ptr nonnull %s)
  ret void
}

; <&u8 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCskXFA5NWxdn4_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !20 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !14, !noundef !14
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !21, !noalias !24, !noundef !14
  %_5.i = and i32 %_6.i, 33554432
  %_3.not.i = icmp eq i32 %_5.i, 0
  br i1 %_3.not.i, label %bb2.i, label %bb1.i

bb2.i:                                            ; preds = %start
  %_7.i = and i32 %_6.i, 67108864
  %_4.not.i = icmp eq i32 %_7.i, 0
  br i1 %_4.not.i, label %bb4.i, label %bb3.i

bb1.i:                                            ; preds = %start
; call <u8 as core::fmt::LowerHex>::fmt
  %1 = tail call noundef zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit

bb4.i:                                            ; preds = %bb2.i
; call <u8 as core::fmt::Display>::fmt
  %2 = tail call noundef zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit

bb3.i:                                            ; preds = %bb2.i
; call <u8 as core::fmt::UpperHex>::fmt
  %3 = tail call noundef zeroext i1 @_RNvXsg_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit

_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit: ; preds = %bb1.i, %bb4.i, %bb3.i
  %_0.sroa.0.0.in.i = phi i1 [ %1, %bb1.i ], [ %3, %bb3.i ], [ %2, %bb4.i ]
  ret i1 %_0.sroa.0.0.in.i
}

; <main::Bits as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs2_CskXFA5NWxdn4_4mainNtB5_4BitsNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !26 {
start:
  %_5 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store ptr %self, ptr %_5, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %_0 = call noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_cf5bfcefa10553c8ec657b1f3e004bba, i64 noundef 4, ptr noundef nonnull %_5, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef i8 @shr_bits(i8 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !27 {
start:
  %0 = trunc i32 %n to i8
  %1 = and i8 %0, 7
  %_3 = lshr i8 %a, %1
  ret i8 %_3
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef i32 @shr_i32(i32 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !28 {
start:
  %0 = and i32 %n, 31
  %_0 = ashr i32 %a, %0
  ret i32 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef i32 @shr_u32(i32 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !29 {
start:
  %0 = and i32 %n, 31
  %_0 = lshr i32 %a, %0
  ret i32 %_0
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

; <u32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef align 8 dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32)) unnamed_addr #0

; <u8 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u8 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsg_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u8 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !30 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCskXFA5NWxdn4_4main4main, ptr %_7.i, align 8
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

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 -2665329925411979259}
!1 = !{i64 -7876525947795384151}
!2 = !{i64 -7223108778891921868}
!3 = !{i64 -6874439331911615905}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 842328815133880984}
!10 = !{i64 2728987807176069812}
!11 = distinct !{null}
!12 = !{i64 1310428882053041}
!13 = !{i64 -3916406538467565546}
!14 = !{}
!15 = !{i64 224959469633792492}
!16 = !{!17}
!17 = distinct !{!17, !18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskXFA5NWxdn4_4main: %_1"}
!18 = distinct !{!18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskXFA5NWxdn4_4main"}
!19 = !{i64 -6536243827514028657}
!20 = !{i64 -17133842277290518}
!21 = !{!22}
!22 = distinct !{!22, !23, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %f"}
!23 = distinct !{!23, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt"}
!24 = !{!25}
!25 = distinct !{!25, !23, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %self"}
!26 = !{i64 -8582445022905218892}
!27 = !{i64 3687620136437525292}
!28 = !{i64 8101365465472924817}
!29 = !{i64 198241960462437863}
!30 = !{i64 -2624081020897602054}
