; ModuleID = 'main.1826924adf35a3dc-cgu.0'
source_filename = "main.1826924adf35a3dc-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs24yjseX8aiC_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs24yjseX8aiC_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs24yjseX8aiC_4main }>, align 8, !guid !0
@alloc_bc12aa1aa6367acf6ea9c5c55236620c = private unnamed_addr constant [6 x i8] c"ferris", align 1, !guid !1
@alloc_b07b69939e190b56da5c374aca74e311 = private unnamed_addr constant [23 x i8] c"\C0\09 has len \C0\06; o = \C0\01\0A\00", align 1, !guid !2
@alloc_37d2e53432a03a1f90b3e7253015eaf9 = private unnamed_addr constant [4 x i8] c"None", align 1, !guid !3
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCs24yjseX8aiC_4main }>, align 8, !guid !4
@alloc_9535bf4c204f3eb9b19ec2c83e446e52 = private unnamed_addr constant [4 x i8] c"Some", align 1, !guid !5

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs24yjseX8aiC_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !11 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs24yjseX8aiC_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !12 {
start:
  tail call void %f(), !inline_history !13
  tail call void asm sideeffect "", "~{memory}"() #13, !srcloc !14
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs24yjseX8aiC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !15 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !16, !noundef !16
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs24yjseX8aiC_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs24yjseX8aiC_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !17 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !16, !noundef !16
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs24yjseX8aiC_4main(ptr noundef nonnull readonly %0), !noalias !18
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs24yjseX8aiC_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !21 {
start:
  %args = alloca [48 x i8], align 8
  %o = alloca [8 x i8], align 4
  %n = alloca [8 x i8], align 8
  %_3 = alloca [16 x i8], align 8
  %pair = alloca [32 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %pair)
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store ptr @alloc_bc12aa1aa6367acf6ea9c5c55236620c, ptr %_3, align 8
  %0 = getelementptr inbounds nuw i8, ptr %_3, i64 8
  store i64 6, ptr %0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #13, !srcloc !14
  %_20.0 = load ptr, ptr %_3, align 8, !nonnull !16, !noundef !16
  %_20.1 = load i64, ptr %0, align 8, !noundef !16
  %_38.i = icmp sgt i64 %_20.1, -1
  br i1 %_38.i, label %bb18.i, label %bb12

bb18.i:                                           ; preds = %start
  %1 = icmp eq i64 %_20.1, 0
  br i1 %1, label %bb9, label %bb5.i

bb5.i:                                            ; preds = %bb18.i
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #13, !noalias !22
; call __rustc::__rust_alloc
  %2 = call noundef ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef range(i64 1, -9223372036854775808) %_20.1, i64 noundef 1) #13, !noalias !22
  %3 = icmp eq ptr %2, null
  br i1 %3, label %bb12, label %bb8

bb12:                                             ; preds = %start, %bb5.i
  %_29.sroa.4.0.ph = phi i64 [ 1, %bb5.i ], [ 0, %start ]
; call alloc::raw_vec::handle_error
  call void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef %_29.sroa.4.0.ph, i64 %_20.1) #14
  unreachable

bb9:                                              ; preds = %bb18.i, %bb8
  %4 = phi ptr [ %2, %bb8 ], [ inttoptr (i64 1 to ptr), %bb18.i ]
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  store i64 %_20.1, ptr %pair, align 8
  %_2.sroa.4.0.pair.sroa_idx = getelementptr inbounds nuw i8, ptr %pair, i64 8
  store ptr %4, ptr %_2.sroa.4.0.pair.sroa_idx, align 8
  %_2.sroa.5.0.pair.sroa_idx = getelementptr inbounds nuw i8, ptr %pair, i64 16
  store i64 %_20.1, ptr %_2.sroa.5.0.pair.sroa_idx, align 8
  %5 = getelementptr inbounds nuw i8, ptr %pair, i64 24
  store i32 7, ptr %5, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %n)
  %6 = call noundef i64 @name_len(ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(32) %pair)
  store i64 %6, ptr %n, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %o)
  store i32 1, ptr %o, align 4
  %7 = getelementptr inbounds nuw i8, ptr %o, i64 4
  store i32 41, ptr %7, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %o) #13, !srcloc !14
  call void @add_one(ptr noalias nofree noundef nonnull align 4 dereferenceable(8) %o)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %pair, ptr %args, align 8
  %_15.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsq_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringNtNtCsiNekjdl96nZ_4core3fmt7Display3fmt, ptr %_15.sroa.4.0..sroa_idx, align 8
  %8 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %n, ptr %8, align 8
  %_16.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %_16.sroa.4.0..sroa_idx, align 8
  %9 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %o, ptr %9, align 8
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXsR_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionmENtNtB7_3fmt5Debug3fmtCs24yjseX8aiC_4main, ptr %_17.sroa.4.0..sroa_idx, align 8
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_b07b69939e190b56da5c374aca74e311, ptr noundef nonnull %args)
          to label %bb3 unwind label %cleanup

bb8:                                              ; preds = %bb5.i
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %2, ptr nonnull align 1 %_20.0, i64 %_20.1, i1 false)
  br label %bb9

cleanup:                                          ; preds = %bb9
  %10 = landingpad { ptr, i32 }
          cleanup
  call void @llvm.experimental.noalias.scope.decl(metadata !25)
  call void @llvm.experimental.noalias.scope.decl(metadata !28)
  call void @llvm.experimental.noalias.scope.decl(metadata !31)
  call void @llvm.experimental.noalias.scope.decl(metadata !34)
  call void @llvm.experimental.noalias.scope.decl(metadata !37)
  call void @llvm.experimental.noalias.scope.decl(metadata !40)
  %self1.i.i.i.i1.i.i.i = load i64, ptr %pair, align 8, !range !43, !alias.scope !44, !noalias !47, !noundef !16
  %11 = icmp eq i64 %self1.i.i.i.i1.i.i.i, 0
  br i1 %11, label %bb6, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i: ; preds = %cleanup
  %self3.i.i.i.i3.i.i.i = load ptr, ptr %_2.sroa.4.0.pair.sroa_idx, align 8, !alias.scope !44, !noalias !47, !nonnull !16, !noundef !16
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i.i, i64 noundef %self1.i.i.i.i1.i.i.i, i64 noundef range(i64 1, -9223372036854775807) 1) #13, !noalias !49
  br label %bb6

bb3:                                              ; preds = %bb9
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %o)
  call void @llvm.lifetime.end.p0(ptr nonnull %n)
  call void @llvm.experimental.noalias.scope.decl(metadata !50)
  call void @llvm.experimental.noalias.scope.decl(metadata !53)
  call void @llvm.experimental.noalias.scope.decl(metadata !56)
  call void @llvm.experimental.noalias.scope.decl(metadata !59)
  call void @llvm.experimental.noalias.scope.decl(metadata !62)
  call void @llvm.experimental.noalias.scope.decl(metadata !65)
  %self1.i.i.i.i1.i.i.i1 = load i64, ptr %pair, align 8, !range !43, !alias.scope !68, !noalias !71, !noundef !16
  %12 = icmp eq i64 %self1.i.i.i.i1.i.i.i1, 0
  br i1 %12, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueTNtNtCs5SeityxpVkl_5alloc6string6StringmEECs24yjseX8aiC_4main.exit4, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i2

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i2: ; preds = %bb3
  %self3.i.i.i.i3.i.i.i3 = load ptr, ptr %_2.sroa.4.0.pair.sroa_idx, align 8, !alias.scope !68, !noalias !71, !nonnull !16, !noundef !16
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i.i3, i64 noundef %self1.i.i.i.i1.i.i.i1, i64 noundef range(i64 1, -9223372036854775807) 1) #13, !noalias !73
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueTNtNtCs5SeityxpVkl_5alloc6string6StringmEECs24yjseX8aiC_4main.exit4

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueTNtNtCs5SeityxpVkl_5alloc6string6StringmEECs24yjseX8aiC_4main.exit4: ; preds = %bb3, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i2
  call void @llvm.lifetime.end.p0(ptr nonnull %pair)
  ret void

bb6:                                              ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i, %cleanup
  resume { ptr, i32 } %10
}

; <&u32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCs24yjseX8aiC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !74 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !16, !align !75, !noundef !16
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !76, !noalias !79, !noundef !16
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

; <core::option::Option<u32> as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXsR_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionmENtNtB7_3fmt5Debug3fmtCs24yjseX8aiC_4main(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !81 {
start:
  %__self_0 = alloca [8 x i8], align 8
  %0 = load i32, ptr %self, align 4, !range !82, !noundef !16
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

; <alloc::string::String as core::fmt::Display>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXsq_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringNtNtCsiNekjdl96nZ_4core3fmt7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(24) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !83 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %_8 = load ptr, ptr %0, align 8, !nonnull !16, !noundef !16
  %1 = getelementptr inbounds nuw i8, ptr %self, i64 16
  %_7 = load i64, ptr %1, align 8, !noundef !16
; call <str as core::fmt::Display>::fmt
  %_0 = tail call noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %_8, i64 noundef %_7, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: readwrite) uwtable
define dso_local void @add_one(ptr noalias nofree noundef align 4 captures(none) dereferenceable(8) %opt) unnamed_addr #3 !guid !84 {
start:
  %0 = load i32, ptr %opt, align 4, !range !82, !noundef !16
  %1 = trunc nuw i32 %0 to i1
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %start
  %2 = getelementptr inbounds nuw i8, ptr %opt, i64 4
  %3 = load i32, ptr %2, align 4, !noundef !16
  %4 = add i32 %3, 1
  store i32 %4, ptr %2, align 4
  br label %bb2

bb2:                                              ; preds = %bb1, %start
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read, inaccessiblemem: write) uwtable
define dso_local noundef range(i64 0, -9223372036854775808) i64 @name_len(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(32) %pair) unnamed_addr #4 !guid !85 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %pair, i64 16
  %_0 = load i64, ptr %0, align 8, !noundef !16
  %_3 = icmp sgt i64 %_0, -1
  tail call void @llvm.assume(i1 %_3)
  ret i64 %_0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; alloc::raw_vec::handle_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef range(i64 0, -9223372036854775807), i64) unnamed_addr #8

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #6

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias noundef ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef, i64 allocalign noundef range(i64 1, -9223372036854775807)) unnamed_addr #9

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr noundef nonnull captures(address), i64 noundef, i64 noundef range(i64 1, -9223372036854775807)) unnamed_addr #10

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

; <str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #11 !guid !86 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs24yjseX8aiC_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #12

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: readwrite) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: read, inaccessiblemem: write) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #8 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #13 = { nounwind }
attributes #14 = { noreturn }

!llvm.module.flags = !{!6, !7, !8, !9}
!llvm.ident = !{!10}

!0 = !{i64 -6463850467397728291}
!1 = !{i64 8804027940458669318}
!2 = !{i64 1404739428807956119}
!3 = !{i64 4853338967289709656}
!4 = !{i64 -1407743777296280498}
!5 = !{i64 -7946601048416254526}
!6 = !{i32 8, !"PIC Level", i32 2}
!7 = !{i32 7, !"PIE Level", i32 2}
!8 = !{i32 2, !"RtLibUseGOT", i32 1}
!9 = !{i32 7, !"uwtable", i32 2}
!10 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!11 = !{i64 6027764674702996575}
!12 = !{i64 -3004816585694805959}
!13 = distinct !{null}
!14 = !{i64 1308977183106655}
!15 = !{i64 -5619834434818865542}
!16 = !{}
!17 = !{i64 6188990803328789634}
!18 = !{!19}
!19 = distinct !{!19, !20, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs24yjseX8aiC_4main: %_1"}
!20 = distinct !{!20, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs24yjseX8aiC_4main"}
!21 = !{i64 -4551733793925209268}
!22 = !{!23}
!23 = distinct !{!23, !24, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCs24yjseX8aiC_4main: %_0"}
!24 = distinct !{!24, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCs24yjseX8aiC_4main"}
!25 = !{!26}
!26 = distinct !{!26, !27, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueTNtNtCs5SeityxpVkl_5alloc6string6StringmEECs24yjseX8aiC_4main: %_1"}
!27 = distinct !{!27, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueTNtNtCs5SeityxpVkl_5alloc6string6StringmEECs24yjseX8aiC_4main"}
!28 = !{!29}
!29 = distinct !{!29, !30, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs24yjseX8aiC_4main: %_1"}
!30 = distinct !{!30, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs24yjseX8aiC_4main"}
!31 = !{!32}
!32 = distinct !{!32, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs24yjseX8aiC_4main: %_1"}
!33 = distinct !{!33, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs24yjseX8aiC_4main"}
!34 = !{!35}
!35 = distinct !{!35, !36, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs24yjseX8aiC_4main: %_1"}
!36 = distinct !{!36, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs24yjseX8aiC_4main"}
!37 = !{!38}
!38 = distinct !{!38, !39, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs24yjseX8aiC_4main: %self"}
!39 = distinct !{!39, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs24yjseX8aiC_4main"}
!40 = !{!41}
!41 = distinct !{!41, !42, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs24yjseX8aiC_4main: %self"}
!42 = distinct !{!42, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs24yjseX8aiC_4main"}
!43 = !{i64 0, i64 -9223372036854775808}
!44 = !{!45, !41, !38, !35, !32, !29, !26}
!45 = distinct !{!45, !46, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs24yjseX8aiC_4main: %self"}
!46 = distinct !{!46, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs24yjseX8aiC_4main"}
!47 = !{!48}
!48 = distinct !{!48, !46, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs24yjseX8aiC_4main: %_0"}
!49 = !{!41, !38, !35, !32, !29, !26}
!50 = !{!51}
!51 = distinct !{!51, !52, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueTNtNtCs5SeityxpVkl_5alloc6string6StringmEECs24yjseX8aiC_4main: %_1"}
!52 = distinct !{!52, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueTNtNtCs5SeityxpVkl_5alloc6string6StringmEECs24yjseX8aiC_4main"}
!53 = !{!54}
!54 = distinct !{!54, !55, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs24yjseX8aiC_4main: %_1"}
!55 = distinct !{!55, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs24yjseX8aiC_4main"}
!56 = !{!57}
!57 = distinct !{!57, !58, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs24yjseX8aiC_4main: %_1"}
!58 = distinct !{!58, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs24yjseX8aiC_4main"}
!59 = !{!60}
!60 = distinct !{!60, !61, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs24yjseX8aiC_4main: %_1"}
!61 = distinct !{!61, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs24yjseX8aiC_4main"}
!62 = !{!63}
!63 = distinct !{!63, !64, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs24yjseX8aiC_4main: %self"}
!64 = distinct !{!64, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs24yjseX8aiC_4main"}
!65 = !{!66}
!66 = distinct !{!66, !67, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs24yjseX8aiC_4main: %self"}
!67 = distinct !{!67, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCs24yjseX8aiC_4main"}
!68 = !{!69, !66, !63, !60, !57, !54, !51}
!69 = distinct !{!69, !70, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs24yjseX8aiC_4main: %self"}
!70 = distinct !{!70, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs24yjseX8aiC_4main"}
!71 = !{!72}
!72 = distinct !{!72, !70, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCs24yjseX8aiC_4main: %_0"}
!73 = !{!66, !63, !60, !57, !54, !51}
!74 = !{i64 5995982901263700060}
!75 = !{i64 4}
!76 = !{!77}
!77 = distinct !{!77, !78, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %f"}
!78 = distinct !{!78, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt"}
!79 = !{!80}
!80 = distinct !{!80, !78, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %self"}
!81 = !{i64 -6918511444320234026}
!82 = !{i32 0, i32 2}
!83 = !{i64 6768493336623007431}
!84 = !{i64 -8255047354391705942}
!85 = !{i64 -6711811486130371267}
!86 = !{i64 -2624081020897602054}
