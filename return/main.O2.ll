; ModuleID = 'main.da5b1e3e3fde90bd-cgu.0'
source_filename = "main.da5b1e3e3fde90bd-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiKiOCQsrPBh_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiKiOCQsrPBh_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiKiOCQsrPBh_4main }>, align 8, !guid !0
@alloc_7fafc0a3a1f0b9b5927e9e93ce1b785e = private unnamed_addr constant [37 x i8] c" safe_div(10,3), safe_div(1,0) = \C0\01\0A\00", align 1, !guid !1
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCsiKiOCQsrPBh_4main }>, align 8, !guid !2
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !3
@alloc_9893aa3e53777b860df8e2deaa7e1d71 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\05\00\00\00" }>, align 8, !guid !4

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsiKiOCQsrPBh_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !10 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiKiOCQsrPBh_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !11 {
start:
  tail call void %f(), !inline_history !12
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiKiOCQsrPBh_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !14 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !15, !noundef !15
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiKiOCQsrPBh_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiKiOCQsrPBh_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !16 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !15, !noundef !15
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiKiOCQsrPBh_4main(ptr noundef nonnull readonly %0), !noalias !17
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsiKiOCQsrPBh_4main4main() unnamed_addr #0 !guid !20 {
start:
  %args = alloca [16 x i8], align 8
  %_7 = alloca [4 x i8], align 4
  %_6 = alloca [4 x i8], align 4
  %_4 = alloca [4 x i8], align 4
  %_3 = alloca [4 x i8], align 4
  %r = alloca [8 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 10, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !13
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  store i32 3, ptr %_4, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #7, !srcloc !13
  %0 = load i32, ptr %_3, align 4, !noundef !15
  %1 = load i32, ptr %_4, align 4, !noundef !15
  %_2 = call noundef i32 @safe_div(i32 noundef %0, i32 noundef %1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 1, ptr %_6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #7, !srcloc !13
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store i32 0, ptr %_7, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_7) #7, !srcloc !13
  %2 = load i32, ptr %_6, align 4, !noundef !15
  %3 = load i32, ptr %_7, align 4, !noundef !15
  %_5 = call noundef i32 @safe_div(i32 noundef %2, i32 noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  store i32 %_2, ptr %r, align 4
  %4 = getelementptr inbounds nuw i8, ptr %r, i64 4
  store i32 %_5, ptr %4, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_12.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs1G_NtCsiNekjdl96nZ_4core3fmtTllENtB6_5Debug3fmtCsiKiOCQsrPBh_4main, ptr %_12.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_7fafc0a3a1f0b9b5927e9e93ce1b785e, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  ret void
}

; <(i32, i32) as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1G_NtCsiNekjdl96nZ_4core3fmtTllENtB6_5Debug3fmtCsiKiOCQsrPBh_4main(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !21 {
start:
  %T = alloca [8 x i8], align 8
  %U = alloca [8 x i8], align 8
  %builder = alloca [24 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %builder)
; call <core::fmt::Formatter>::debug_tuple
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter11debug_tuple(ptr noalias nofree noundef nonnull sret([24 x i8]) align 8 captures(address) dereferenceable(24) %builder, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) inttoptr (i64 1 to ptr), i64 noundef 0)
  call void @llvm.lifetime.start.p0(ptr nonnull %U)
  store ptr %self, ptr %U, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %T)
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 4
  store ptr %0, ptr %T, align 8
; call <core::fmt::builders::DebugTuple>::field
  %_6 = call noundef nonnull align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %builder, ptr noundef nonnull %U, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
; call <core::fmt::builders::DebugTuple>::field
  %_10 = call noundef nonnull align 8 ptr @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple5field(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %builder, ptr noundef nonnull %T, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
; call <core::fmt::builders::DebugTuple>::finish
  %_0 = call noundef zeroext i1 @_RNvMs3_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_10DebugTuple6finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %builder)
  call void @llvm.lifetime.end.p0(ptr nonnull %T)
  call void @llvm.lifetime.end.p0(ptr nonnull %U)
  call void @llvm.lifetime.end.p0(ptr nonnull %builder)
  ret i1 %_0
}

; <&i32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCsiKiOCQsrPBh_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !22 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !15, !align !23, !noundef !15
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !24, !noalias !27, !noundef !15
  %_5.i = and i32 %_6.i, 33554432
  %_3.not.i = icmp eq i32 %_5.i, 0
  br i1 %_3.not.i, label %bb2.i, label %bb1.i

bb2.i:                                            ; preds = %start
  %_7.i = and i32 %_6.i, 67108864
  %_4.not.i = icmp eq i32 %_7.i, 0
  br i1 %_4.not.i, label %bb4.i, label %bb3.i

bb1.i:                                            ; preds = %start
; call <i32 as core::fmt::LowerHex>::fmt
  %1 = tail call noundef zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit

bb4.i:                                            ; preds = %bb2.i
; call <i32 as core::fmt::Display>::fmt
  %2 = tail call noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit

bb3.i:                                            ; preds = %bb2.i
; call <i32 as core::fmt::UpperHex>::fmt
  %3 = tail call noundef zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit

_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt.exit: ; preds = %bb1.i, %bb4.i, %bb3.i
  %_0.sroa.0.0.in.i = phi i1 [ %1, %bb1.i ], [ %3, %bb3.i ], [ %2, %bb4.i ]
  ret i1 %_0.sroa.0.0.in.i
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local noundef i32 @safe_div(i32 noundef %a, i32 noundef %b) unnamed_addr #1 !guid !29 {
start:
  %0 = icmp eq i32 %b, 0
  br i1 %0, label %bb4, label %bb2

bb2:                                              ; preds = %start
  %_3 = icmp eq i32 %b, -1
  %_4 = icmp eq i32 %a, -2147483648
  %_5 = and i1 %_4, %_3
  br i1 %_5, label %panic, label %bb3

bb4:                                              ; preds = %start, %bb3
  %_0.sroa.0.0 = phi i32 [ %1, %bb3 ], [ -1, %start ]
  ret i32 %_0.sroa.0.0

bb3:                                              ; preds = %bb2
  %1 = sdiv i32 %a, %b
  br label %bb4

panic:                                            ; preds = %bb2
; call core::panicking::panic_const::panic_const_div_overflow
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_div_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_9893aa3e53777b860df8e2deaa7e1d71) #8
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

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

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <i32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <i32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #4

; core::panicking::panic_const::panic_const_div_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_div_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !30 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsiKiOCQsrPBh_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind }
attributes #8 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 -7552450756773645788}
!1 = !{i64 504574681006057291}
!2 = !{i64 8001027806932758163}
!3 = !{i64 -2854390269189559220}
!4 = !{i64 -759459644581909871}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 -548758399906484134}
!11 = !{i64 6630619188152230549}
!12 = distinct !{null}
!13 = !{i64 1307873376511326}
!14 = !{i64 -3430511480296010038}
!15 = !{}
!16 = !{i64 9200808390204535723}
!17 = !{!18}
!18 = distinct !{!18, !19, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiKiOCQsrPBh_4main: %_1"}
!19 = distinct !{!19, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiKiOCQsrPBh_4main"}
!20 = !{i64 -612876723175243713}
!21 = !{i64 -4304008251845681725}
!22 = !{i64 7337078100546508481}
!23 = !{i64 4}
!24 = !{!25}
!25 = distinct !{!25, !26, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %f"}
!26 = distinct !{!26, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt"}
!27 = !{!28}
!28 = distinct !{!28, !26, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %self"}
!29 = !{i64 9145871025480991537}
!30 = !{i64 -2624081020897602054}
