; ModuleID = 'main.3b537084ece5397a-cgu.0'
source_filename = "main.3b537084ece5397a-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs55N0VoJkJCw_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs55N0VoJkJCw_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs55N0VoJkJCw_4main }>, align 8, !guid !0
@alloc_d4f9eee8b3859a4cb2c5427791046c70 = private unnamed_addr constant [13 x i8] c"\C0\01 \C0\01 \C0\01 \C0\01\0A\00", align 1, !guid !1
@alloc_37d2e53432a03a1f90b3e7253015eaf9 = private unnamed_addr constant [4 x i8] c"None", align 1, !guid !2
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCs55N0VoJkJCw_4main }>, align 8, !guid !3
@alloc_9535bf4c204f3eb9b19ec2c83e446e52 = private unnamed_addr constant [4 x i8] c"Some", align 1, !guid !4
@alloc_c73d17da7498663a071b898ac2218935 = private unnamed_addr constant [2 x i8] c"Ok", align 1, !guid !5
@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCs55N0VoJkJCw_4main }>, align 8, !guid !6
@alloc_bf301217d548e4f1fd13189dd935c554 = private unnamed_addr constant [3 x i8] c"Err", align 1, !guid !7

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs55N0VoJkJCw_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !13 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs55N0VoJkJCw_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !14 {
start:
  tail call void %f(), !inline_history !15
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !16
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs55N0VoJkJCw_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !17 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !18, !noundef !18
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs55N0VoJkJCw_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs55N0VoJkJCw_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !19 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !18, !noundef !18
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs55N0VoJkJCw_4main(ptr noundef nonnull readonly %0), !noalias !20
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs55N0VoJkJCw_4main4main() unnamed_addr #0 !guid !23 {
start:
  %args = alloca [64 x i8], align 8
  %_10 = alloca [4 x i8], align 4
  %e = alloca [8 x i8], align 4
  %_8 = alloca [4 x i8], align 4
  %h = alloca [8 x i8], align 4
  %_6 = alloca [8 x i8], align 4
  %_5 = alloca [8 x i8], align 4
  %n = alloca [8 x i8], align 4
  %_3 = alloca [8 x i8], align 4
  %_2 = alloca [8 x i8], align 4
  %s = alloca [8 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %s)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i32 1, ptr %_2, align 4
  %0 = getelementptr inbounds nuw i8, ptr %_2, i64 4
  store i32 2, ptr %0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #7, !srcloc !16
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 1, ptr %_3, align 4
  %1 = getelementptr inbounds nuw i8, ptr %_3, i64 4
  store i32 3, ptr %1, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !16
  %2 = load i32, ptr %_2, align 4, !range !24, !noundef !18
  %3 = load i32, ptr %0, align 4
  %4 = load i32, ptr %_3, align 4, !range !24, !noundef !18
  %5 = load i32, ptr %1, align 4
  %6 = call { i32, i32 } @add_opt(i32 noundef %2, i32 %3, i32 noundef %4, i32 %5)
  %7 = extractvalue { i32, i32 } %6, 0
  %8 = extractvalue { i32, i32 } %6, 1
  store i32 %7, ptr %s, align 4
  %9 = getelementptr inbounds nuw i8, ptr %s, i64 4
  store i32 %8, ptr %9, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %n)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i32 1, ptr %_5, align 4
  %10 = getelementptr inbounds nuw i8, ptr %_5, i64 4
  store i32 2, ptr %10, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #7, !srcloc !16
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 0, ptr %_6, align 4
  %11 = getelementptr inbounds nuw i8, ptr %_6, i64 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #7, !srcloc !16
  %12 = load i32, ptr %_5, align 4, !range !24, !noundef !18
  %13 = load i32, ptr %10, align 4
  %14 = load i32, ptr %_6, align 4, !range !24, !noundef !18
  %15 = load i32, ptr %11, align 4
  %16 = call { i32, i32 } @add_opt(i32 noundef %12, i32 %13, i32 noundef %14, i32 %15)
  %17 = extractvalue { i32, i32 } %16, 0
  %18 = extractvalue { i32, i32 } %16, 1
  store i32 %17, ptr %n, align 4
  %19 = getelementptr inbounds nuw i8, ptr %n, i64 4
  store i32 %18, ptr %19, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %h)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  store i32 10, ptr %_8, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #7, !srcloc !16
  %20 = load i32, ptr %_8, align 4, !noundef !18
  %21 = call { i32, i32 } @checked_half(i32 noundef %20)
  %22 = extractvalue { i32, i32 } %21, 0
  %23 = extractvalue { i32, i32 } %21, 1
  store i32 %22, ptr %h, align 4
  %24 = getelementptr inbounds nuw i8, ptr %h, i64 4
  store i32 %23, ptr %24, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %e)
  call void @llvm.lifetime.start.p0(ptr nonnull %_10)
  store i32 7, ptr %_10, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_10) #7, !srcloc !16
  %25 = load i32, ptr %_10, align 4, !noundef !18
  %26 = call { i32, i32 } @checked_half(i32 noundef %25)
  %27 = extractvalue { i32, i32 } %26, 0
  %28 = extractvalue { i32, i32 } %26, 1
  store i32 %27, ptr %e, align 4
  %29 = getelementptr inbounds nuw i8, ptr %e, i64 4
  store i32 %28, ptr %29, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_10)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %s, ptr %args, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsR_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtB7_3fmt5Debug3fmtCs55N0VoJkJCw_4main, ptr %_18.sroa.4.0..sroa_idx, align 8
  %30 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %n, ptr %30, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsR_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtB7_3fmt5Debug3fmtCs55N0VoJkJCw_4main, ptr %_19.sroa.4.0..sroa_idx, align 8
  %31 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %h, ptr %31, align 8
  %_20.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXst_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlmENtNtB7_3fmt5Debug3fmtCs55N0VoJkJCw_4main, ptr %_20.sroa.4.0..sroa_idx, align 8
  %32 = getelementptr inbounds nuw i8, ptr %args, i64 48
  store ptr %e, ptr %32, align 8
  %_21.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 56
  store ptr @_RNvXst_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlmENtNtB7_3fmt5Debug3fmtCs55N0VoJkJCw_4main, ptr %_21.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_d4f9eee8b3859a4cb2c5427791046c70, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %e)
  call void @llvm.lifetime.end.p0(ptr nonnull %h)
  call void @llvm.lifetime.end.p0(ptr nonnull %n)
  call void @llvm.lifetime.end.p0(ptr nonnull %s)
  ret void
}

; <&i32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCs55N0VoJkJCw_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !25 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !18, !align !26, !noundef !18
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !27, !noalias !30, !noundef !18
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

; <&u32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCs55N0VoJkJCw_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !32 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !18, !align !26, !noundef !18
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !33, !noalias !36, !noundef !18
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

; <core::option::Option<i32> as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXsR_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtB7_3fmt5Debug3fmtCs55N0VoJkJCw_4main(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !38 {
start:
  %__self_0 = alloca [8 x i8], align 8
  %0 = load i32, ptr %self, align 4, !range !24, !noundef !18
  %1 = trunc nuw i32 %0 to i1
  br i1 %1, label %bb2, label %bb3

bb2:                                              ; preds = %start
  %2 = getelementptr inbounds nuw i8, ptr %self, i64 4
  call void @llvm.lifetime.start.p0(ptr nonnull %__self_0)
  store ptr %2, ptr %__self_0, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %3 = call noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_9535bf4c204f3eb9b19ec2c83e446e52, i64 noundef 4, ptr noundef nonnull %__self_0, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
  call void @llvm.lifetime.end.p0(ptr nonnull %__self_0)
  br label %bb5

bb3:                                              ; preds = %start
; call <core::fmt::Formatter>::write_str
  %4 = tail call noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9write_str(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_37d2e53432a03a1f90b3e7253015eaf9, i64 noundef 4)
  br label %bb5

bb5:                                              ; preds = %bb2, %bb3
  %_0.sroa.0.0.in = phi i1 [ %3, %bb2 ], [ %4, %bb3 ]
  ret i1 %_0.sroa.0.0.in
}

; <core::result::Result<i32, u32> as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXst_NtCsiNekjdl96nZ_4core6resultINtB5_6ResultlmENtNtB7_3fmt5Debug3fmtCs55N0VoJkJCw_4main(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !39 {
start:
  %__self_01 = alloca [8 x i8], align 8
  %__self_0 = alloca [8 x i8], align 8
  %0 = load i32, ptr %self, align 4, !range !24, !noundef !18
  %1 = getelementptr inbounds nuw i8, ptr %self, i64 4
  %2 = trunc nuw i32 %0 to i1
  br i1 %2, label %bb2, label %bb3

bb2:                                              ; preds = %start
  call void @llvm.lifetime.start.p0(ptr nonnull %__self_01)
  store ptr %1, ptr %__self_01, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %3 = call noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_bf301217d548e4f1fd13189dd935c554, i64 noundef 3, ptr noundef nonnull %__self_01, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.2)
  call void @llvm.lifetime.end.p0(ptr nonnull %__self_01)
  br label %bb6

bb3:                                              ; preds = %start
  call void @llvm.lifetime.start.p0(ptr nonnull %__self_0)
  store ptr %1, ptr %__self_0, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %4 = call noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_c73d17da7498663a071b898ac2218935, i64 noundef 2, ptr noundef nonnull %__self_0, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.1)
  call void @llvm.lifetime.end.p0(ptr nonnull %__self_0)
  br label %bb6

bb6:                                              ; preds = %bb2, %bb3
  %_0.sroa.0.0.in = phi i1 [ %3, %bb2 ], [ %4, %bb3 ]
  ret i1 %_0.sroa.0.0.in
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local { i32, i32 } @add_opt(i32 noundef range(i32 0, 2) %0, i32 %1, i32 noundef range(i32 0, 2) %2, i32 %3) unnamed_addr #3 !guid !40 {
start:
  %4 = and i32 %2, %0
  %or.cond.not.not = icmp eq i32 %4, 0
  %_3 = add i32 %3, %1
  %_0.sroa.4.1 = select i1 %or.cond.not.not, i32 undef, i32 %_3
  %5 = insertvalue { i32, i32 } poison, i32 %4, 0
  %6 = insertvalue { i32, i32 } %5, i32 %_0.sroa.4.1, 1
  ret { i32, i32 } %6
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local { i32, i32 } @checked_half(i32 noundef %x) unnamed_addr #3 !guid !41 {
start:
  %0 = trunc i32 %x to i1
  %_4 = ashr exact i32 %x, 1
  %_0.sroa.3.0 = select i1 %0, i32 1, i32 %_4
  %_0.sroa.0.0 = and i32 %x, 1
  %1 = insertvalue { i32, i32 } poison, i32 %_0.sroa.0.0, 0
  %2 = insertvalue { i32, i32 } %1, i32 %_0.sroa.3.0, 1
  ret { i32, i32 } %2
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

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <i32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsx_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <i32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsv_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <core::fmt::Formatter>::write_str
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9write_str(ptr noalias nofree noundef align 8 dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef) unnamed_addr #0

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef align 8 dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32)) unnamed_addr #0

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
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !42 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs55N0VoJkJCw_4main4main, ptr %_7.i, align 8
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

!llvm.module.flags = !{!8, !9, !10, !11}
!llvm.ident = !{!12}

!0 = !{i64 -5607460733384662394}
!1 = !{i64 4404815826472232091}
!2 = !{i64 -6470597855354990792}
!3 = !{i64 -4090501115694346991}
!4 = !{i64 -8446070839167048570}
!5 = !{i64 5747705094037500858}
!6 = !{i64 7106500526212497330}
!7 = !{i64 -3595627907019622350}
!8 = !{i32 8, !"PIC Level", i32 2}
!9 = !{i32 7, !"PIE Level", i32 2}
!10 = !{i32 2, !"RtLibUseGOT", i32 1}
!11 = !{i32 7, !"uwtable", i32 2}
!12 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!13 = !{i64 4897410737088047066}
!14 = !{i64 827644386061839808}
!15 = distinct !{null}
!16 = !{i64 1309209111340693}
!17 = !{i64 8884672636132307324}
!18 = !{}
!19 = !{i64 -4763823427234016246}
!20 = !{!21}
!21 = distinct !{!21, !22, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs55N0VoJkJCw_4main: %_1"}
!22 = distinct !{!22, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs55N0VoJkJCw_4main"}
!23 = !{i64 -2130049366894478125}
!24 = !{i32 0, i32 2}
!25 = !{i64 -4006132080400875971}
!26 = !{i64 4}
!27 = !{!28}
!28 = distinct !{!28, !29, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %f"}
!29 = distinct !{!29, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt"}
!30 = !{!31}
!31 = distinct !{!31, !29, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %self"}
!32 = !{i64 -1996558606244102700}
!33 = !{!34}
!34 = distinct !{!34, !35, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %f"}
!35 = distinct !{!35, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt"}
!36 = !{!37}
!37 = distinct !{!37, !35, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %self"}
!38 = !{i64 -6182664187695913787}
!39 = !{i64 -4760336270166599925}
!40 = !{i64 4596440656135779635}
!41 = !{i64 8520601204571423985}
!42 = !{i64 -2624081020897602054}
