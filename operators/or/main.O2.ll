; ModuleID = 'main.f6952ebe05814499-cgu.0'
source_filename = "main.f6952ebe05814499-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslaymcvMFPwP_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslaymcvMFPwP_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslaymcvMFPwP_4main }>, align 8, !guid !0
@alloc_f02df76e8f8471387e8b881246058922 = private unnamed_addr constant [12 x i8] c"\01\00\00\00\00\00\00\00\03\00\00\00", align 4, !guid !1
@alloc_72acac2a153c559fc2a0a16124449613 = private unnamed_addr constant [67 x i8] c"\13true || check(4) = \C0\16, false || check(4) = \C0\11, guard(i = 7) = \C0\01\0A\00", align 1, !guid !2

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECslaymcvMFPwP_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !8 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslaymcvMFPwP_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !9 {
start:
  tail call void %f(), !inline_history !10
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !11
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslaymcvMFPwP_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !12 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslaymcvMFPwP_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslaymcvMFPwP_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !14 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslaymcvMFPwP_4main(ptr noundef nonnull readonly %0), !noalias !15
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCslaymcvMFPwP_4main4main() unnamed_addr #0 !guid !18 {
start:
  %args = alloca [48 x i8], align 8
  %_10 = alloca [8 x i8], align 8
  %_8 = alloca [16 x i8], align 8
  %g = alloca [1 x i8], align 1
  %_6 = alloca [4 x i8], align 4
  %_5 = alloca [1 x i8], align 1
  %b = alloca [1 x i8], align 1
  %_3 = alloca [4 x i8], align 4
  %_2 = alloca [1 x i8], align 1
  %a = alloca [1 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %a)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i8 1, ptr %_2, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #8, !srcloc !11
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 4, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #8, !srcloc !11
  %0 = load i8, ptr %_2, align 1, !range !19, !noundef !13
  %1 = trunc nuw i8 %0 to i1
  %2 = load i32, ptr %_3, align 4, !noundef !13
  %3 = call noundef zeroext i1 @or_demo(i1 noundef zeroext %1, i32 noundef %2)
  %4 = zext i1 %3 to i8
  store i8 %4, ptr %a, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %b)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i8 0, ptr %_5, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #8, !srcloc !11
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 4, ptr %_6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #8, !srcloc !11
  %5 = load i8, ptr %_5, align 1, !range !19, !noundef !13
  %6 = trunc nuw i8 %5 to i1
  %7 = load i32, ptr %_6, align 4, !noundef !13
  %8 = call noundef zeroext i1 @or_demo(i1 noundef zeroext %6, i32 noundef %7)
  %9 = zext i1 %8 to i8
  store i8 %9, ptr %b, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %g)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  store ptr @alloc_f02df76e8f8471387e8b881246058922, ptr %_8, align 8
  %10 = getelementptr inbounds nuw i8, ptr %_8, i64 8
  store i64 3, ptr %10, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #8, !srcloc !11
  call void @llvm.lifetime.start.p0(ptr nonnull %_10)
  store i64 7, ptr %_10, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_10) #8, !srcloc !11
  %11 = load ptr, ptr %_8, align 8, !nonnull !13, !align !20, !noundef !13
  %12 = load i64, ptr %10, align 8, !noundef !13
  %13 = load i64, ptr %_10, align 8, !noundef !13
  %14 = call noundef zeroext i1 @or_guard(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) %11, i64 noundef %12, i64 noundef %13)
  %15 = zext i1 %14 to i8
  store i8 %15, ptr %g, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %_10)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %a, ptr %args, align 8
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
  %16 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %b, ptr %16, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_18.sroa.4.0..sroa_idx, align 8
  %17 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %g, ptr %17, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_19.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_72acac2a153c559fc2a0a16124449613, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %g)
  call void @llvm.lifetime.end.p0(ptr nonnull %b)
  call void @llvm.lifetime.end.p0(ptr nonnull %a)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @check(i32 noundef %x) unnamed_addr #3 !guid !21 {
start:
  %_2 = and i32 %x, 1
  %_0 = icmp eq i32 %_2, 0
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @or_demo(i1 noundef zeroext %a, i32 noundef %x) unnamed_addr #3 !guid !22 {
start:
  br i1 %a, label %bb3, label %bb2

bb2:                                              ; preds = %start
  %0 = tail call noundef zeroext i1 @check(i32 noundef %x)
  br label %bb3

bb3:                                              ; preds = %start, %bb2
  %_0.sroa.0.0 = phi i1 [ %0, %bb2 ], [ true, %start ]
  ret i1 %_0.sroa.0.0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @or_guard(ptr noalias nofree noundef nonnull readonly align 4 captures(none) %v.0, i64 noundef range(i64 0, 2305843009213693952) %v.1, i64 noundef %i) unnamed_addr #4 !guid !23 {
start:
  %_3.not = icmp ult i64 %i, %v.1
  br i1 %_3.not, label %bb3, label %bb4

bb3:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %v.0, i64 %i
  %_5 = load i32, ptr %0, align 4, !noundef !13
  %1 = icmp eq i32 %_5, 0
  br label %bb4

bb4:                                              ; preds = %start, %bb3
  %_0.sroa.0.0 = phi i1 [ %1, %bb3 ], [ true, %start ]
  ret i1 %_0.sroa.0.0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #6

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !24 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCslaymcvMFPwP_4main4main, ptr %_7.i, align 8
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
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind }

!llvm.module.flags = !{!3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = !{i64 3490724382589334359}
!1 = !{i64 -8442793994016141855}
!2 = !{i64 6039568078207597741}
!3 = !{i32 8, !"PIC Level", i32 2}
!4 = !{i32 7, !"PIE Level", i32 2}
!5 = !{i32 2, !"RtLibUseGOT", i32 1}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!8 = !{i64 -8725000600268506160}
!9 = !{i64 2970937411602893239}
!10 = distinct !{null}
!11 = !{i64 1309131801929347}
!12 = !{i64 -7688888993288836972}
!13 = !{}
!14 = !{i64 -2516447292860767246}
!15 = !{!16}
!16 = distinct !{!16, !17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslaymcvMFPwP_4main: %_1"}
!17 = distinct !{!17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslaymcvMFPwP_4main"}
!18 = !{i64 7677652663056260217}
!19 = !{i8 0, i8 2}
!20 = !{i64 4}
!21 = !{i64 -7102839714003835893}
!22 = !{i64 -5838502172263942174}
!23 = !{i64 8037314376820638739}
!24 = !{i64 -2624081020897602054}
