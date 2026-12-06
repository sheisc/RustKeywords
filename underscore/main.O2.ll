; ModuleID = 'main.43c39df27ddbfa44-cgu.0'
source_filename = "main.43c39df27ddbfa44-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCs5OHPcmzhbYC_4main }>, align 8, !guid !0
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5OHPcmzhbYC_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5OHPcmzhbYC_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5OHPcmzhbYC_4main }>, align 8, !guid !1
@alloc_61247b90e1706a3f65e71312b599d3d1 = private unnamed_addr constant [4 x i8] c"\C0\01\0A\00", align 1, !guid !2

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs5OHPcmzhbYC_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !8 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5OHPcmzhbYC_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !9 {
start:
  tail call void %f(), !inline_history !10
  tail call void asm sideeffect "", "~{memory}"() #11, !srcloc !11
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5OHPcmzhbYC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !12 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5OHPcmzhbYC_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5OHPcmzhbYC_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !14 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !13, !noundef !13
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5OHPcmzhbYC_4main(ptr noundef nonnull readonly %0), !noalias !15
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs5OHPcmzhbYC_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !18 {
start:
  %_3.i.i.i.i.i.i.i.i = alloca [8 x i8], align 4
  %args = alloca [16 x i8], align 8
  %v = alloca [24 x i8], align 8
  %_1 = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_1)
  store i32 1000, ptr %_1, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_1) #11, !srcloc !11
  call void @llvm.lifetime.end.p0(ptr nonnull %_1)
  call void @llvm.lifetime.start.p0(ptr nonnull %v)
  call void @llvm.experimental.noalias.scope.decl(metadata !19)
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #11, !noalias !22
; call __rustc::__rust_alloc
  %0 = call noundef align 4 dereferenceable_or_null(12) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef range(i64 0, 9223372036854775805) 12, i64 noundef 4) #11, !noalias !22
  %1 = icmp eq ptr %0, null
  br i1 %1, label %bb3.i.i, label %_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec21spec_from_iter_nestedINtB6_3VecmEINtB4_18SpecFromIterNestedmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1F_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE9from_iterB2R_.exit

bb3.i.i:                                          ; preds = %start
; call alloc::raw_vec::handle_error
  call void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef 4, i64 12) #12, !noalias !19
  unreachable

_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec21spec_from_iter_nestedINtB6_3VecmEINtB4_18SpecFromIterNestedmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1F_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE9from_iterB2R_.exit: ; preds = %start
  %2 = getelementptr inbounds nuw i8, ptr %_3.i.i.i.i.i.i.i.i, i64 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_3.i.i.i.i.i.i.i.i), !noalias !25
  store i32 0, ptr %_3.i.i.i.i.i.i.i.i, align 4, !noalias !25
  store i32 1, ptr %2, align 4, !noalias !25
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3.i.i.i.i.i.i.i.i) #11, !noalias !25, !srcloc !11
  %3 = load i32, ptr %_3.i.i.i.i.i.i.i.i, align 4, !noalias !25, !noundef !13
  %4 = load i32, ptr %2, align 4, !noalias !25, !noundef !13
  %_0.i.i.i.i.i.i.i.i = call noundef range(i32 0, 3) i32 @classify(i32 noundef %3, i32 noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %_3.i.i.i.i.i.i.i.i), !noalias !25
  store i32 %_0.i.i.i.i.i.i.i.i, ptr %0, align 4, !noalias !38
  call void @llvm.lifetime.start.p0(ptr nonnull %_3.i.i.i.i.i.i.i.i), !noalias !43
  store i32 1, ptr %_3.i.i.i.i.i.i.i.i, align 4, !noalias !43
  store i32 0, ptr %2, align 4, !noalias !43
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3.i.i.i.i.i.i.i.i) #11, !noalias !43, !srcloc !11
  %5 = load i32, ptr %_3.i.i.i.i.i.i.i.i, align 4, !noalias !43, !noundef !13
  %6 = load i32, ptr %2, align 4, !noalias !43, !noundef !13
  %_0.i.i.1.i.i.i.i.i.i = call noundef range(i32 0, 3) i32 @classify(i32 noundef %5, i32 noundef %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_3.i.i.i.i.i.i.i.i), !noalias !43
  %_3.i.i.i3.1.i.i.i.i.i.i = getelementptr i8, ptr %0, i64 4
  store i32 %_0.i.i.1.i.i.i.i.i.i, ptr %_3.i.i.i3.1.i.i.i.i.i.i, align 4, !noalias !45
  call void @llvm.lifetime.start.p0(ptr nonnull %_3.i.i.i.i.i.i.i.i), !noalias !48
  store i32 2, ptr %_3.i.i.i.i.i.i.i.i, align 4, !noalias !48
  store i32 -1, ptr %2, align 4, !noalias !48
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3.i.i.i.i.i.i.i.i) #11, !noalias !48, !srcloc !11
  %7 = load i32, ptr %_3.i.i.i.i.i.i.i.i, align 4, !noalias !48, !noundef !13
  %8 = load i32, ptr %2, align 4, !noalias !48, !noundef !13
  %_0.i.i.2.i.i.i.i.i.i = call noundef range(i32 0, 3) i32 @classify(i32 noundef %7, i32 noundef %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %_3.i.i.i.i.i.i.i.i), !noalias !48
  %_3.i.i.i3.2.i.i.i.i.i.i = getelementptr i8, ptr %0, i64 8
  store i32 %_0.i.i.2.i.i.i.i.i.i, ptr %_3.i.i.i3.2.i.i.i.i.i.i, align 4, !noalias !50
  store i64 3, ptr %v, align 8, !alias.scope !19
  %vector.sroa.4.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %v, i64 8
  store ptr %0, ptr %vector.sroa.4.0._0.sroa_idx.i, align 8, !alias.scope !19
  %vector.sroa.5.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %v, i64 16
  store i64 3, ptr %vector.sroa.5.0._0.sroa_idx.i, align 8, !alias.scope !19
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %v, ptr %args, align 8
  %_7.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsr_NtCs5SeityxpVkl_5alloc3vecINtB5_3VecmENtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtCs5OHPcmzhbYC_4main, ptr %_7.sroa.4.0..sroa_idx, align 8
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_61247b90e1706a3f65e71312b599d3d1, ptr noundef nonnull %args)
          to label %bb1 unwind label %cleanup

cleanup:                                          ; preds = %_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec21spec_from_iter_nestedINtB6_3VecmEINtB4_18SpecFromIterNestedmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1F_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE9from_iterB2R_.exit
  %9 = landingpad { ptr, i32 }
          cleanup
  call void @llvm.experimental.noalias.scope.decl(metadata !53)
  call void @llvm.experimental.noalias.scope.decl(metadata !56)
  call void @llvm.experimental.noalias.scope.decl(metadata !59)
  call void @llvm.experimental.noalias.scope.decl(metadata !62)
  %self1.i.i.i.i1.i = load i64, ptr %v, align 8, !range !65, !alias.scope !66, !noalias !69, !noundef !13
  %10 = icmp eq i64 %self1.i.i.i.i1.i, 0
  br i1 %10, label %bb4, label %bb2.i.i.i2.i

bb2.i.i.i2.i:                                     ; preds = %cleanup
  %alloc_size.i.i.i.i3.i = shl nuw i64 %self1.i.i.i.i1.i, 2
  %self3.i.i.i.i4.i = load ptr, ptr %vector.sroa.4.0._0.sroa_idx.i, align 8, !alias.scope !66, !noalias !69, !nonnull !13, !noundef !13
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i4.i, i64 noundef %alloc_size.i.i.i.i3.i, i64 noundef range(i64 1, -9223372036854775807) 4) #11, !noalias !71
  br label %bb4

bb1:                                              ; preds = %_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec21spec_from_iter_nestedINtB6_3VecmEINtB4_18SpecFromIterNestedmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1F_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE9from_iterB2R_.exit
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.experimental.noalias.scope.decl(metadata !72)
  call void @llvm.experimental.noalias.scope.decl(metadata !75)
  call void @llvm.experimental.noalias.scope.decl(metadata !78)
  call void @llvm.experimental.noalias.scope.decl(metadata !81)
  %self1.i.i.i.i1.i1 = load i64, ptr %v, align 8, !range !65, !alias.scope !84, !noalias !87, !noundef !13
  %11 = icmp eq i64 %self1.i.i.i.i1.i1, 0
  br i1 %11, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecmEECs5OHPcmzhbYC_4main.exit5, label %bb2.i.i.i2.i2

bb2.i.i.i2.i2:                                    ; preds = %bb1
  %alloc_size.i.i.i.i3.i3 = shl nuw i64 %self1.i.i.i.i1.i1, 2
  %self3.i.i.i.i4.i4 = load ptr, ptr %vector.sroa.4.0._0.sroa_idx.i, align 8, !alias.scope !84, !noalias !87, !nonnull !13, !noundef !13
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i4.i4, i64 noundef %alloc_size.i.i.i.i3.i3, i64 noundef range(i64 1, -9223372036854775807) 4) #11, !noalias !89
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecmEECs5OHPcmzhbYC_4main.exit5

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecmEECs5OHPcmzhbYC_4main.exit5: ; preds = %bb1, %bb2.i.i.i2.i2
  call void @llvm.lifetime.end.p0(ptr nonnull %v)
  ret void

bb4:                                              ; preds = %bb2.i.i.i2.i, %cleanup
  resume { ptr, i32 } %9
}

; <&u32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCs5OHPcmzhbYC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !90 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !13, !align !91, !noundef !13
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !92, !noalias !95, !noundef !13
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

; <alloc::vec::Vec<u32> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXsr_NtCs5SeityxpVkl_5alloc3vecINtB5_3VecmENtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtCs5OHPcmzhbYC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(24) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 personality ptr @rust_eh_personality !guid !97 {
start:
  %entry.i.i = alloca [8 x i8], align 8
  %_5.i = alloca [16 x i8], align 8
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %_7 = load ptr, ptr %0, align 8, !nonnull !13, !noundef !13
  %1 = getelementptr inbounds nuw i8, ptr %self, i64 16
  %_6 = load i64, ptr %1, align 8, !noundef !13
  call void @llvm.lifetime.start.p0(ptr nonnull %_5.i), !noalias !98
; call <core::fmt::Formatter>::debug_list
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter10debug_list(ptr noalias nofree noundef nonnull sret([16 x i8]) align 8 captures(address) dereferenceable(16) %_5.i, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f), !noalias !102
  %_11.idx.i = shl nuw nsw i64 %_6, 2
  %_11.i = getelementptr inbounds nuw i8, ptr %_7, i64 %_11.idx.i
  %_6.i5.i.i = icmp eq i64 %_6, 0
  br i1 %_6.i5.i.i, label %_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSmNtB5_5Debug3fmtCs5OHPcmzhbYC_4main.exit, label %bb5.i.i

bb5.i.i:                                          ; preds = %start, %bb5.i.i
  %iter.sroa.0.06.i.i = phi ptr [ %_16.i.i.i, %bb5.i.i ], [ %_7, %start ]
  %_16.i.i.i = getelementptr inbounds nuw i8, ptr %iter.sroa.0.06.i.i, i64 4
  call void @llvm.lifetime.start.p0(ptr nonnull %entry.i.i), !noalias !103
  store ptr %iter.sroa.0.06.i.i, ptr %entry.i.i, align 8, !noalias !103, !captures !106
; call <core::fmt::builders::DebugList>::entry
  %_9.i.i = call noundef nonnull align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i, ptr noundef nonnull %entry.i.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.0)
  call void @llvm.lifetime.end.p0(ptr nonnull %entry.i.i), !noalias !103
  %_6.i.i.i = icmp eq ptr %_16.i.i.i, %_11.i
  br i1 %_6.i.i.i, label %_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSmNtB5_5Debug3fmtCs5OHPcmzhbYC_4main.exit, label %bb5.i.i

_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSmNtB5_5Debug3fmtCs5OHPcmzhbYC_4main.exit: ; preds = %bb5.i.i, %start
; call <core::fmt::builders::DebugList>::finish
  %_0.i = call noundef zeroext i1 @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList6finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5.i), !noalias !98
  ret i1 %_0.i
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 3) i32 @classify(i32 noundef %p.0, i32 noundef %p.1) unnamed_addr #3 !guid !107 {
start:
  %0 = icmp eq i32 %p.0, 0
  %1 = icmp eq i32 %p.1, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
  br i1 %1, label %bb6, label %bb4

bb1:                                              ; preds = %start
  br i1 %1, label %bb4, label %bb6

bb4:                                              ; preds = %bb1, %bb2
  br label %bb6

bb6:                                              ; preds = %bb1, %bb2, %bb4
  %_0.sroa.0.0 = phi i32 [ 0, %bb2 ], [ 1, %bb4 ], [ 2, %bb1 ]
  ret i32 %_0.sroa.0.0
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

; alloc::raw_vec::handle_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef range(i64 0, -9223372036854775807), i64) unnamed_addr #6

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr noundef nonnull captures(address), i64 noundef, i64 noundef range(i64 1, -9223372036854775807)) unnamed_addr #7

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #4

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias noundef ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef, i64 allocalign noundef range(i64 1, -9223372036854775807)) unnamed_addr #8

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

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

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #9 !guid !108 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs5OHPcmzhbYC_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.1, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #10

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #11 = { nounwind }
attributes #12 = { noreturn }

!llvm.module.flags = !{!3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = !{i64 4626034107487551917}
!1 = !{i64 7849560739205471574}
!2 = !{i64 -9189333414545477454}
!3 = !{i32 8, !"PIC Level", i32 2}
!4 = !{i32 7, !"PIE Level", i32 2}
!5 = !{i32 2, !"RtLibUseGOT", i32 1}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!8 = !{i64 -3655628322234176937}
!9 = !{i64 3413987872878565971}
!10 = distinct !{null}
!11 = !{i64 1307976455726454}
!12 = !{i64 9217148144595266407}
!13 = !{}
!14 = !{i64 3706240061993038345}
!15 = !{!16}
!16 = distinct !{!16, !17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5OHPcmzhbYC_4main: %_1"}
!17 = distinct !{!17, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5OHPcmzhbYC_4main"}
!18 = !{i64 5578454735525401222}
!19 = !{!20}
!20 = distinct !{!20, !21, !"_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec21spec_from_iter_nestedINtB6_3VecmEINtB4_18SpecFromIterNestedmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1F_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE9from_iterB2R_: %_0"}
!21 = distinct !{!21, !"_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec21spec_from_iter_nestedINtB6_3VecmEINtB4_18SpecFromIterNestedmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1F_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE9from_iterB2R_"}
!22 = !{!23, !20}
!23 = distinct !{!23, !24, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCs5OHPcmzhbYC_4main: %_0"}
!24 = distinct !{!24, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCs5OHPcmzhbYC_4main"}
!25 = !{!26, !28, !30, !32, !34, !36, !20}
!26 = distinct !{!26, !27, !"_RNCINvNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map8map_foldlmuNCNvCs5OHPcmzhbYC_4main4main0NCINvNvNtNtNtB8_6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB2t_3VecmE14extend_trustedINtB4_3MapINtNtNtBa_3ops5range5RangelEBX_EE0E0E0B11_: %_1"}
!27 = distinct !{!27, !"_RNCINvNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map8map_foldlmuNCNvCs5OHPcmzhbYC_4main4main0NCINvNvNtNtNtB8_6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB2t_3VecmE14extend_trustedINtB4_3MapINtNtNtBa_3ops5range5RangelEBX_EE0E0E0B11_"}
!28 = distinct !{!28, !29, !"_RINvYINtNtNtCsiNekjdl96nZ_4core3ops5range5RangelENtNtNtNtBa_4iter6traits8iterator8Iterator4folduNCINvNtNtBR_8adapters3map8map_foldlmuNCNvCs5OHPcmzhbYC_4main4main0NCINvNvBL_8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB38_3VecmE14extend_trustedINtB1B_3MapB3_B27_EE0E0E0EB2b_: %f"}
!29 = distinct !{!29, !"_RINvYINtNtNtCsiNekjdl96nZ_4core3ops5range5RangelENtNtNtNtBa_4iter6traits8iterator8Iterator4folduNCINvNtNtBR_8adapters3map8map_foldlmuNCNvCs5OHPcmzhbYC_4main4main0NCINvNvBL_8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB38_3VecmE14extend_trustedINtB1B_3MapB3_B27_EE0E0E0EB2b_"}
!30 = distinct !{!30, !31, !"_RINvXs0_NtNtNtCsiNekjdl96nZ_4core4iter8adapters3mapINtB6_3MapINtNtNtBc_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0ENtNtNtBa_6traits8iterator8Iterator4folduNCINvNvB1T_8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB36_3VecmE14extend_trustedBN_E0E0EB1t_: %g"}
!31 = distinct !{!31, !"_RINvXs0_NtNtNtCsiNekjdl96nZ_4core4iter8adapters3mapINtB6_3MapINtNtNtBc_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0ENtNtNtBa_6traits8iterator8Iterator4folduNCINvNvB1T_8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB36_3VecmE14extend_trustedBN_E0E0EB1t_"}
!32 = distinct !{!32, !33, !"_RINvYINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtBc_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0ENtNtNtBa_6traits8iterator8Iterator8for_eachNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB2D_3VecmE14extend_trustedB3_E0EB1n_: %f"}
!33 = distinct !{!33, !"_RINvYINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtBc_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0ENtNtNtBa_6traits8iterator8Iterator8for_eachNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB2D_3VecmE14extend_trustedB3_E0EB1n_"}
!34 = distinct !{!34, !35, !"_RINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB6_3VecmE14extend_trustedINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB17_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EEB2j_: %self"}
!35 = distinct !{!35, !"_RINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB6_3VecmE14extend_trustedINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB17_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EEB2j_"}
!36 = distinct !{!36, !37, !"_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec11spec_extendINtB6_3VecmEINtB4_10SpecExtendmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1n_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE11spec_extendB2z_: %self"}
!37 = distinct !{!37, !"_RNvXs_NtNtCs5SeityxpVkl_5alloc3vec11spec_extendINtB6_3VecmEINtB4_10SpecExtendmINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB1n_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE11spec_extendB2z_"}
!38 = !{!39, !41, !26, !28, !30, !32, !34, !36, !20}
!39 = distinct !{!39, !40, !"_RNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB8_3VecmE14extend_trustedINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB19_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0B2l_: %_1"}
!40 = distinct !{!40, !"_RNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB8_3VecmE14extend_trustedINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB19_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0B2l_"}
!41 = distinct !{!41, !42, !"_RNCINvNvNtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB1p_3VecmE14extend_trustedINtNtNtBc_8adapters3map3MapINtNtNtBe_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0E0B3f_: %_1"}
!42 = distinct !{!42, !"_RNCINvNvNtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB1p_3VecmE14extend_trustedINtNtNtBc_8adapters3map3MapINtNtNtBe_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0E0B3f_"}
!43 = !{!44, !28, !30, !32, !34, !36, !20}
!44 = distinct !{!44, !27, !"_RNCINvNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map8map_foldlmuNCNvCs5OHPcmzhbYC_4main4main0NCINvNvNtNtNtB8_6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB2t_3VecmE14extend_trustedINtB4_3MapINtNtNtBa_3ops5range5RangelEBX_EE0E0E0B11_: %_1:It1"}
!45 = !{!46, !47, !44, !28, !30, !32, !34, !36, !20}
!46 = distinct !{!46, !40, !"_RNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB8_3VecmE14extend_trustedINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB19_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0B2l_: %_1:It1"}
!47 = distinct !{!47, !42, !"_RNCINvNvNtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB1p_3VecmE14extend_trustedINtNtNtBc_8adapters3map3MapINtNtNtBe_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0E0B3f_: %_1:It1"}
!48 = !{!49, !28, !30, !32, !34, !36, !20}
!49 = distinct !{!49, !27, !"_RNCINvNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map8map_foldlmuNCNvCs5OHPcmzhbYC_4main4main0NCINvNvNtNtNtB8_6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB2t_3VecmE14extend_trustedINtB4_3MapINtNtNtBa_3ops5range5RangelEBX_EE0E0E0B11_: %_1:It2"}
!50 = !{!51, !52, !49, !28, !30, !32, !34, !36, !20}
!51 = distinct !{!51, !40, !"_RNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB8_3VecmE14extend_trustedINtNtNtNtCsiNekjdl96nZ_4core4iter8adapters3map3MapINtNtNtB19_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0B2l_: %_1:It2"}
!52 = distinct !{!52, !42, !"_RNCINvNvNtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator8for_each4callmNCINvMsk_NtCs5SeityxpVkl_5alloc3vecINtB1p_3VecmE14extend_trustedINtNtNtBc_8adapters3map3MapINtNtNtBe_3ops5range5RangelENCNvCs5OHPcmzhbYC_4main4main0EE0E0B3f_: %_1:It2"}
!53 = !{!54}
!54 = distinct !{!54, !55, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecmEECs5OHPcmzhbYC_4main: %_1"}
!55 = distinct !{!55, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecmEECs5OHPcmzhbYC_4main"}
!56 = !{!57}
!57 = distinct !{!57, !58, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecmEECs5OHPcmzhbYC_4main: %_1"}
!58 = distinct !{!58, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecmEECs5OHPcmzhbYC_4main"}
!59 = !{!60}
!60 = distinct !{!60, !61, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecmENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5OHPcmzhbYC_4main: %self"}
!61 = distinct !{!61, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecmENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5OHPcmzhbYC_4main"}
!62 = !{!63}
!63 = distinct !{!63, !64, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs5OHPcmzhbYC_4main: %self"}
!64 = distinct !{!64, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs5OHPcmzhbYC_4main"}
!65 = !{i64 0, i64 -9223372036854775808}
!66 = !{!67, !63, !60, !57, !54}
!67 = distinct !{!67, !68, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs5OHPcmzhbYC_4main: %self"}
!68 = distinct !{!68, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs5OHPcmzhbYC_4main"}
!69 = !{!70}
!70 = distinct !{!70, !68, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs5OHPcmzhbYC_4main: %_0"}
!71 = !{!63, !60, !57, !54}
!72 = !{!73}
!73 = distinct !{!73, !74, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecmEECs5OHPcmzhbYC_4main: %_1"}
!74 = distinct !{!74, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecmEECs5OHPcmzhbYC_4main"}
!75 = !{!76}
!76 = distinct !{!76, !77, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecmEECs5OHPcmzhbYC_4main: %_1"}
!77 = distinct !{!77, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecmEECs5OHPcmzhbYC_4main"}
!78 = !{!79}
!79 = distinct !{!79, !80, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecmENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5OHPcmzhbYC_4main: %self"}
!80 = distinct !{!80, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecmENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5OHPcmzhbYC_4main"}
!81 = !{!82}
!82 = distinct !{!82, !83, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs5OHPcmzhbYC_4main: %self"}
!83 = distinct !{!83, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs5OHPcmzhbYC_4main"}
!84 = !{!85, !82, !79, !76, !73}
!85 = distinct !{!85, !86, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs5OHPcmzhbYC_4main: %self"}
!86 = distinct !{!86, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs5OHPcmzhbYC_4main"}
!87 = !{!88}
!88 = distinct !{!88, !86, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs5OHPcmzhbYC_4main: %_0"}
!89 = !{!82, !79, !76, !73}
!90 = !{i64 -1040591654343147361}
!91 = !{i64 4}
!92 = !{!93}
!93 = distinct !{!93, !94, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %f"}
!94 = distinct !{!94, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt"}
!95 = !{!96}
!96 = distinct !{!96, !94, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %self"}
!97 = !{i64 120556568635495285}
!98 = !{!99, !101}
!99 = distinct !{!99, !100, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSmNtB5_5Debug3fmtCs5OHPcmzhbYC_4main: %self.0"}
!100 = distinct !{!100, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSmNtB5_5Debug3fmtCs5OHPcmzhbYC_4main"}
!101 = distinct !{!101, !100, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSmNtB5_5Debug3fmtCs5OHPcmzhbYC_4main: %f"}
!102 = !{!99}
!103 = !{!104, !99, !101}
!104 = distinct !{!104, !105, !"_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRmINtNtNtBa_5slice4iter4ItermEECs5OHPcmzhbYC_4main: %self"}
!105 = distinct !{!105, !"_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRmINtNtNtBa_5slice4iter4ItermEECs5OHPcmzhbYC_4main"}
!106 = !{!"address", !"read_provenance"}
!107 = !{i64 -6761552294068852299}
!108 = !{i64 -2624081020897602054}
