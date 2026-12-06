; ModuleID = 'main.b8e150d0e785c6f5-cgu.0'
source_filename = "main.b8e150d0e785c6f5-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCsfS6Z0bcfMs3_4main }>, align 8, !guid !0
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsfS6Z0bcfMs3_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfS6Z0bcfMs3_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfS6Z0bcfMs3_4main }>, align 8, !guid !1
@alloc_9e33e8964ae28809ec67750e5f4c1304 = private unnamed_addr constant [4 x i8] c"\0A\14\1E(", align 1, !guid !2
@alloc_d08334f8e4677f3aa5d1a2048e855ff3 = private unnamed_addr constant [25 x i8] c"\C0\05 len=\C0\05 sum=\C0\05 mid=\C0\01\0A\00", align 1, !guid !3
@alloc_07656b3a0de61ce5c628545e169e4a19 = private unnamed_addr constant [2 x i8] c"..", align 1, !guid !4
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !5
@alloc_a33089f4f0bfb0d7a64fdf2f3c28cee6 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\1C\00\00\00\07\00\00\00" }>, align 8, !guid !6

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsfS6Z0bcfMs3_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.1, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  ret i64 %_0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfS6Z0bcfMs3_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !13 {
start:
  tail call void %f(), !inline_history !14
  tail call void asm sideeffect "", "~{memory}"() #9, !srcloc !15
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfS6Z0bcfMs3_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !16 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !17, !noundef !17
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfS6Z0bcfMs3_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsfS6Z0bcfMs3_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !18 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !17, !noundef !17
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfS6Z0bcfMs3_4main(ptr noundef nonnull readonly %0), !noalias !19
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsfS6Z0bcfMs3_4main4main() unnamed_addr #0 !guid !22 {
bb10:
  %args = alloca [64 x i8], align 8
  %_13 = alloca [8 x i8], align 8
  %_8 = alloca [16 x i8], align 8
  %m = alloca [16 x i8], align 8
  %_6 = alloca [4 x i8], align 4
  %_5 = alloca [4 x i8], align 4
  %s = alloca [4 x i8], align 4
  %_3 = alloca [4 x i8], align 4
  %_2 = alloca [4 x i8], align 4
  %r = alloca [8 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i32 2, ptr %_2, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #9, !srcloc !15
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 5, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #9, !srcloc !15
  %0 = load i32, ptr %_2, align 4, !noundef !17
  %1 = load i32, ptr %_3, align 4, !noundef !17
  %2 = call { i32, i32 } @make_range(i32 noundef %0, i32 noundef %1)
  %3 = extractvalue { i32, i32 } %2, 0
  %4 = extractvalue { i32, i32 } %2, 1
  store i32 %3, ptr %r, align 4
  %5 = getelementptr inbounds nuw i8, ptr %r, i64 4
  store i32 %4, ptr %5, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %s)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i32 1, ptr %_5, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #9, !srcloc !15
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 5, ptr %_6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #9, !srcloc !15
  %6 = load i32, ptr %_5, align 4, !noundef !17
  %7 = load i32, ptr %_6, align 4, !noundef !17
  %8 = call noundef i32 @sum_range(i32 noundef %6, i32 noundef %7)
  store i32 %8, ptr %s, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %m)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  store ptr @alloc_9e33e8964ae28809ec67750e5f4c1304, ptr %_8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %_8, i64 8
  store i64 4, ptr %9, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #9, !srcloc !15
  %10 = load ptr, ptr %_8, align 8, !nonnull !17, !noundef !17
  %11 = load i64, ptr %9, align 8, !noundef !17
  %12 = call { ptr, i64 } @mid(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %10, i64 noundef %11)
  %13 = extractvalue { ptr, i64 } %12, 0
  store ptr %13, ptr %m, align 8
  %14 = getelementptr inbounds nuw i8, ptr %m, i64 8
  store i64 2, ptr %14, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %_13)
  %_32 = load i32, ptr %r, align 4, !noundef !17
  %_33 = load i32, ptr %5, align 4, !noundef !17
  %narrow = call i32 @llvm.usub.sat.i32(i32 %_33, i32 %_32)
  %_35.sroa.0.0 = zext i32 %narrow to i64
  store i64 %_35.sroa.0.0, ptr %_13, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB4_5RangemENtNtB8_3fmt5Debug3fmtCsfS6Z0bcfMs3_4main, ptr %_18.sroa.4.0..sroa_idx, align 8
  %15 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %_13, ptr %15, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %_19.sroa.4.0..sroa_idx, align 8
  %16 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %s, ptr %16, align 8
  %_20.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_20.sroa.4.0..sroa_idx, align 8
  %17 = getelementptr inbounds nuw i8, ptr %args, i64 48
  store ptr %m, ptr %17, align 8
  %_21.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 56
  store ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRShNtB6_5Debug3fmtCsfS6Z0bcfMs3_4main, ptr %_21.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_d08334f8e4677f3aa5d1a2048e855ff3, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_13)
  call void @llvm.lifetime.end.p0(ptr nonnull %m)
  call void @llvm.lifetime.end.p0(ptr nonnull %s)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  ret void
}

; <&[u8] as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRShNtB6_5Debug3fmtCsfS6Z0bcfMs3_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(16) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 personality ptr @rust_eh_personality !guid !23 {
start:
  %entry.i.i = alloca [8 x i8], align 8
  %_5.i = alloca [16 x i8], align 8
  %_3.0 = load ptr, ptr %self, align 8, !nonnull !17, !noundef !17
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %_3.1 = load i64, ptr %0, align 8, !noundef !17
  call void @llvm.lifetime.start.p0(ptr nonnull %_5.i), !noalias !24
; call <core::fmt::Formatter>::debug_list
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter10debug_list(ptr noalias nofree noundef nonnull sret([16 x i8]) align 8 captures(address) dereferenceable(16) %_5.i, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f), !noalias !28
  %_11.i = getelementptr inbounds nuw i8, ptr %_3.0, i64 %_3.1
  %_6.i5.i.i = icmp samesign eq i64 %_3.1, 0
  br i1 %_6.i5.i.i, label %_RNvXsr_NtCsiNekjdl96nZ_4core3fmtShNtB5_5Debug3fmtCsfS6Z0bcfMs3_4main.exit, label %bb5.i.i

bb5.i.i:                                          ; preds = %start, %bb5.i.i
  %iter.sroa.0.06.i.i = phi ptr [ %_16.i.i.i, %bb5.i.i ], [ %_3.0, %start ]
  %_16.i.i.i = getelementptr inbounds nuw i8, ptr %iter.sroa.0.06.i.i, i64 1
  call void @llvm.lifetime.start.p0(ptr nonnull %entry.i.i), !noalias !29
  store ptr %iter.sroa.0.06.i.i, ptr %entry.i.i, align 8, !noalias !29, !captures !32
; call <core::fmt::builders::DebugList>::entry
  %_9.i.i = call noundef nonnull align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i, ptr noundef nonnull %entry.i.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.0)
  call void @llvm.lifetime.end.p0(ptr nonnull %entry.i.i), !noalias !29
  %_6.i.i.i = icmp eq ptr %_16.i.i.i, %_11.i
  br i1 %_6.i.i.i, label %_RNvXsr_NtCsiNekjdl96nZ_4core3fmtShNtB5_5Debug3fmtCsfS6Z0bcfMs3_4main.exit, label %bb5.i.i

_RNvXsr_NtCsiNekjdl96nZ_4core3fmtShNtB5_5Debug3fmtCsfS6Z0bcfMs3_4main.exit: ; preds = %bb5.i.i, %start
; call <core::fmt::builders::DebugList>::finish
  %_0.i = call noundef zeroext i1 @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList6finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5.i), !noalias !24
  ret i1 %_0.i
}

; <&u8 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRhNtB6_5Debug3fmtCsfS6Z0bcfMs3_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !33 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !17, !noundef !17
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !34, !noalias !37, !noundef !17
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

; <core::ops::range::Range<u32> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB4_5RangemENtNtB8_3fmt5Debug3fmtCsfS6Z0bcfMs3_4main(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %fmt) unnamed_addr #0 !guid !39 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %fmt, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !40, !noalias !43, !noundef !17
  %_5.i = and i32 %_6.i, 33554432
  %_3.not.i = icmp eq i32 %_5.i, 0
  br i1 %_3.not.i, label %bb2.i, label %bb1.i

bb2.i:                                            ; preds = %start
  %_7.i = and i32 %_6.i, 67108864
  %_4.not.i = icmp eq i32 %_7.i, 0
  br i1 %_4.not.i, label %bb4.i, label %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit

bb1.i:                                            ; preds = %start
; call <u32 as core::fmt::LowerHex>::fmt
  %1 = tail call noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %self, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %1, label %bb4, label %bb7

bb4.i:                                            ; preds = %bb2.i
; call <u32 as core::fmt::Display>::fmt
  %2 = tail call noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %self, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %2, label %bb4, label %bb7

_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit: ; preds = %bb2.i
; call <u32 as core::fmt::UpperHex>::fmt
  %3 = tail call noundef zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %self, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %3, label %bb4, label %bb7

bb7:                                              ; preds = %bb4.i, %bb1.i, %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit
  %_28.0 = load ptr, ptr %fmt, align 8, !nonnull !17, !noundef !17
  %4 = getelementptr inbounds nuw i8, ptr %fmt, i64 8
  %_28.1 = load ptr, ptr %4, align 8, !nonnull !17, !align !45, !noundef !17
  %5 = getelementptr inbounds nuw i8, ptr %_28.1, i64 24
  %6 = load ptr, ptr %5, align 8, !invariant.load !17, !nonnull !17
  %7 = tail call noundef zeroext i1 %6(ptr noundef nonnull %_28.0, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_07656b3a0de61ce5c628545e169e4a19, i64 noundef 2)
  br i1 %7, label %bb4, label %bb13

bb13:                                             ; preds = %bb7
  %_10 = getelementptr inbounds nuw i8, ptr %self, i64 4
  %_6.i7 = load i32, ptr %0, align 8, !alias.scope !46, !noalias !49, !noundef !17
  %_5.i8 = and i32 %_6.i7, 33554432
  %_3.not.i9 = icmp eq i32 %_5.i8, 0
  br i1 %_3.not.i9, label %bb2.i12, label %bb1.i10

bb2.i12:                                          ; preds = %bb13
  %_7.i13 = and i32 %_6.i7, 67108864
  %_4.not.i14 = icmp eq i32 %_7.i13, 0
  br i1 %_4.not.i14, label %bb4.i16, label %bb3.i15

bb1.i10:                                          ; preds = %bb13
; call <u32 as core::fmt::LowerHex>::fmt
  %8 = tail call noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_10, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br label %bb4

bb4.i16:                                          ; preds = %bb2.i12
; call <u32 as core::fmt::Display>::fmt
  %9 = tail call noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_10, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br label %bb4

bb3.i15:                                          ; preds = %bb2.i12
; call <u32 as core::fmt::UpperHex>::fmt
  %10 = tail call noundef zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_10, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br label %bb4

bb4:                                              ; preds = %bb3.i15, %bb4.i16, %bb1.i10, %bb4.i, %bb1.i, %bb7, %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit
  %_0.sroa.0.0 = phi i1 [ true, %bb7 ], [ true, %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit ], [ true, %bb4.i ], [ true, %bb1.i ], [ %8, %bb1.i10 ], [ %10, %bb3.i15 ], [ %9, %bb4.i16 ]
  ret i1 %_0.sroa.0.0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local { i32, i32 } @make_range(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !51 {
start:
  %0 = insertvalue { i32, i32 } poison, i32 %a, 0
  %1 = insertvalue { i32, i32 } %0, i32 %b, 1
  ret { i32, i32 } %1
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { ptr, i64 } @mid(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %s.0, i64 noundef range(i64 0, -9223372036854775808) %s.1) unnamed_addr #1 !guid !52 {
start:
  %_2 = icmp samesign ugt i64 %s.1, 2
  br i1 %_2, label %bb1, label %bb2, !prof !53

bb2:                                              ; preds = %start
; call core::slice::index::slice_index_fail
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64 noundef 1, i64 noundef 3, i64 noundef %s.1, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_a33089f4f0bfb0d7a64fdf2f3c28cee6) #10
  unreachable

bb1:                                              ; preds = %start
  %_9 = getelementptr inbounds nuw i8, ptr %s.0, i64 1
  %0 = insertvalue { ptr, i64 } poison, ptr %_9, 0
  %1 = insertvalue { ptr, i64 } %0, i64 2, 1
  ret { ptr, i64 } %1
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef i32 @sum_range(i32 noundef %0, i32 noundef %b) unnamed_addr #3 !guid !54 {
start:
  %_53 = icmp ult i32 %0, %b
  br i1 %_53, label %bb2.preheader, label %bb3

bb2.preheader:                                    ; preds = %start
  %1 = xor i32 %0, -1
  %2 = add i32 %b, %1
  %3 = add nuw i32 %0, 1
  %4 = mul i32 %2, %3
  %5 = add i32 %0, %4
  %6 = zext i32 %2 to i33
  %7 = add i32 %b, -2
  %8 = sub i32 %7, %0
  %9 = zext i32 %8 to i33
  %10 = mul i33 %6, %9
  %11 = lshr i33 %10, 1
  %12 = trunc nuw i33 %11 to i32
  %13 = add i32 %5, %12
  br label %bb3

bb3:                                              ; preds = %bb2.preheader, %start
  %total.sroa.0.0.lcssa = phi i32 [ 0, %start ], [ %13, %bb2.preheader ]
  ret i32 %total.sroa.0.0.lcssa
}

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; <core::fmt::builders::DebugList>::entry
; Function Attrs: nonlazybind uwtable
declare noundef nonnull align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr noalias nofree noundef align 8 dereferenceable(16), ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32)) unnamed_addr #0

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; <u8 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u8 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsg_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u8 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <u32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <core::fmt::Formatter>::debug_list
; Function Attrs: nonlazybind uwtable
declare void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter10debug_list(ptr dead_on_unwind noalias nofree noundef writable sret([16 x i8]) align 8 captures(address) dereferenceable(16), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <core::fmt::builders::DebugList>::finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList6finish(ptr noalias nofree noundef align 8 dereferenceable(16)) unnamed_addr #0

; core::slice::index::slice_index_fail
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64 noundef, i64 noundef, i64 noundef, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #6

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !55 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsfS6Z0bcfMs3_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.1, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.usub.sat.i32(i32, i32) #8

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nounwind }
attributes #10 = { noreturn }

!llvm.module.flags = !{!7, !8, !9, !10}
!llvm.ident = !{!11}

!0 = !{i64 3192221210710778790}
!1 = !{i64 7507138508239933907}
!2 = !{i64 3866013136183614655}
!3 = !{i64 4521368311057305184}
!4 = !{i64 -2758556971152823531}
!5 = !{i64 -1973885830688786607}
!6 = !{i64 8592948107684244851}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"PIE Level", i32 2}
!9 = !{i32 2, !"RtLibUseGOT", i32 1}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!12 = !{i64 -2282588865424175922}
!13 = !{i64 -1488995485807285110}
!14 = distinct !{null}
!15 = !{i64 1309548413757156}
!16 = !{i64 -647173419998971383}
!17 = !{}
!18 = !{i64 4561716896037553822}
!19 = !{!20}
!20 = distinct !{!20, !21, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfS6Z0bcfMs3_4main: %_1"}
!21 = distinct !{!21, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfS6Z0bcfMs3_4main"}
!22 = !{i64 -5372382470021343155}
!23 = !{i64 -2248978686719013194}
!24 = !{!25, !27}
!25 = distinct !{!25, !26, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtShNtB5_5Debug3fmtCsfS6Z0bcfMs3_4main: %self.0"}
!26 = distinct !{!26, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtShNtB5_5Debug3fmtCsfS6Z0bcfMs3_4main"}
!27 = distinct !{!27, !26, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtShNtB5_5Debug3fmtCsfS6Z0bcfMs3_4main: %f"}
!28 = !{!25}
!29 = !{!30, !25, !27}
!30 = distinct !{!30, !31, !"_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRhINtNtNtBa_5slice4iter4IterhEECsfS6Z0bcfMs3_4main: %self"}
!31 = distinct !{!31, !"_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRhINtNtNtBa_5slice4iter4IterhEECsfS6Z0bcfMs3_4main"}
!32 = !{!"address", !"read_provenance"}
!33 = !{i64 -6668571529499834931}
!34 = !{!35}
!35 = distinct !{!35, !36, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %f"}
!36 = distinct !{!36, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt"}
!37 = !{!38}
!38 = distinct !{!38, !36, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %self"}
!39 = !{i64 -7062159918835736321}
!40 = !{!41}
!41 = distinct !{!41, !42, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %f"}
!42 = distinct !{!42, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt"}
!43 = !{!44}
!44 = distinct !{!44, !42, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %self"}
!45 = !{i64 8}
!46 = !{!47}
!47 = distinct !{!47, !48, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %f"}
!48 = distinct !{!48, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt"}
!49 = !{!50}
!50 = distinct !{!50, !48, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %self"}
!51 = !{i64 3935006620175566776}
!52 = !{i64 4395024877212874786}
!53 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!54 = !{i64 2500647579234217401}
!55 = !{i64 -2624081020897602054}
