; ModuleID = 'main.fe8702fe762e578a-cgu.0'
source_filename = "main.fe8702fe762e578a-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslQQhJ7s24oo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslQQhJ7s24oo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslQQhJ7s24oo_4main }>, align 8, !guid !0
@alloc_ffa899b0b7811a4bd9801f918f44e7c5 = private unnamed_addr constant [3 x i8] c"old", align 1, !guid !1
@alloc_0686ccf25c0b72058902e9fc110d4ec6 = private unnamed_addr constant [3 x i8] c"new", align 1, !guid !2
@alloc_6d5dfae11655c9038bcd69f7662a4f25 = private unnamed_addr constant [17 x i8] c"\04x = \C0\06, s = \C0\01\0A\00", align 1, !guid !3

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECslQQhJ7s24oo_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !9 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslQQhJ7s24oo_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !10 {
start:
  tail call void %f(), !inline_history !11
  tail call void asm sideeffect "", "~{memory}"() #12, !srcloc !12
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslQQhJ7s24oo_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !13 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslQQhJ7s24oo_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslQQhJ7s24oo_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !15 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslQQhJ7s24oo_4main(ptr noundef nonnull readonly %0), !noalias !16
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCslQQhJ7s24oo_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !19 {
start:
  %args = alloca [32 x i8], align 8
  %_8 = alloca [24 x i8], align 8
  %s = alloca [24 x i8], align 8
  %_4 = alloca [4 x i8], align 4
  %x = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %x)
  store i32 1, ptr %x, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  store i32 42, ptr %_4, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #12, !srcloc !12
  %0 = load i32, ptr %_4, align 4, !noundef !14
  call void @set_int(ptr noalias nofree noundef nonnull align 4 dereferenceable(4) %x, i32 noundef %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  call void @llvm.lifetime.start.p0(ptr nonnull %s)
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #12, !noalias !20
; call __rustc::__rust_alloc
  %1 = call noundef dereferenceable_or_null(3) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef 3, i64 noundef 1) #12, !noalias !20
  %2 = icmp eq ptr %1, null
  br i1 %2, label %bb12, label %bb16, !prof !23

bb12:                                             ; preds = %start
; call alloc::raw_vec::handle_error
  call void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef 1, i64 3) #13
  unreachable

cleanup:                                          ; preds = %bb17, %bb18
  %3 = landingpad { ptr, i32 }
          cleanup
  call void @llvm.experimental.noalias.scope.decl(metadata !24)
  call void @llvm.experimental.noalias.scope.decl(metadata !27)
  call void @llvm.experimental.noalias.scope.decl(metadata !30)
  call void @llvm.experimental.noalias.scope.decl(metadata !33)
  call void @llvm.experimental.noalias.scope.decl(metadata !36)
  %self1.i.i.i.i1.i.i = load i64, ptr %s, align 8, !range !39, !alias.scope !40, !noalias !43, !noundef !14
  %4 = icmp eq i64 %self1.i.i.i.i1.i.i, 0
  br i1 %4, label %bb6, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i: ; preds = %cleanup
  %self3.i.i.i.i3.i.i = load ptr, ptr %_18.sroa.4.0.s.sroa_idx, align 8, !alias.scope !40, !noalias !43, !nonnull !14, !noundef !14
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i, i64 noundef %self1.i.i.i.i1.i.i, i64 noundef range(i64 1, -9223372036854775807) 1) #12, !noalias !45
  br label %bb6

bb16:                                             ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %1, ptr noundef nonnull align 1 dereferenceable(3) @alloc_ffa899b0b7811a4bd9801f918f44e7c5, i64 3, i1 false)
  store i64 3, ptr %s, align 8
  %_18.sroa.4.0.s.sroa_idx = getelementptr inbounds nuw i8, ptr %s, i64 8
  store ptr %1, ptr %_18.sroa.4.0.s.sroa_idx, align 8
  %_18.sroa.6.0.s.sroa_idx = getelementptr inbounds nuw i8, ptr %s, i64 16
  store i64 3, ptr %_18.sroa.6.0.s.sroa_idx, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #12, !noalias !46
; call __rustc::__rust_alloc
  %5 = call noundef dereferenceable_or_null(3) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef 3, i64 noundef 1) #12, !noalias !46
  %6 = icmp eq ptr %5, null
  br i1 %6, label %bb17, label %bb18, !prof !23

bb17:                                             ; preds = %bb16
; invoke alloc::raw_vec::handle_error
  invoke void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef 1, i64 3) #13
          to label %unreachable unwind label %cleanup

bb18:                                             ; preds = %bb16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %5, ptr noundef nonnull align 1 dereferenceable(3) @alloc_0686ccf25c0b72058902e9fc110d4ec6, i64 3, i1 false)
  store i64 3, ptr %_8, align 8
  %_9.sroa.4.0._8.sroa_idx = getelementptr inbounds nuw i8, ptr %_8, i64 8
  store ptr %5, ptr %_9.sroa.4.0._8.sroa_idx, align 8
  %_9.sroa.5.0._8.sroa_idx = getelementptr inbounds nuw i8, ptr %_8, i64 16
  store i64 3, ptr %_9.sroa.5.0._8.sroa_idx, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #12, !srcloc !12
  call void @set_string(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %s, ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(24) %_8)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %x, ptr %args, align 8
  %_15.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_15.sroa.4.0..sroa_idx, align 8
  %7 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %s, ptr %7, align 8
  %_16.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsq_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringNtNtCsiNekjdl96nZ_4core3fmt7Display3fmt, ptr %_16.sroa.4.0..sroa_idx, align 8
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_6d5dfae11655c9038bcd69f7662a4f25, ptr noundef nonnull %args)
          to label %bb3 unwind label %cleanup

bb3:                                              ; preds = %bb18
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.experimental.noalias.scope.decl(metadata !49)
  call void @llvm.experimental.noalias.scope.decl(metadata !52)
  call void @llvm.experimental.noalias.scope.decl(metadata !55)
  call void @llvm.experimental.noalias.scope.decl(metadata !58)
  call void @llvm.experimental.noalias.scope.decl(metadata !61)
  %self1.i.i.i.i1.i.i4 = load i64, ptr %s, align 8, !range !39, !alias.scope !64, !noalias !67, !noundef !14
  %8 = icmp eq i64 %self1.i.i.i.i1.i.i4, 0
  br i1 %8, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main.exit7, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i5

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i5: ; preds = %bb3
  %self3.i.i.i.i3.i.i6 = load ptr, ptr %_18.sroa.4.0.s.sroa_idx, align 8, !alias.scope !64, !noalias !67, !nonnull !14, !noundef !14
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i6, i64 noundef %self1.i.i.i.i1.i.i4, i64 noundef range(i64 1, -9223372036854775807) 1) #12, !noalias !69
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main.exit7

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main.exit7: ; preds = %bb3, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i5
  call void @llvm.lifetime.end.p0(ptr nonnull %s)
  call void @llvm.lifetime.end.p0(ptr nonnull %x)
  ret void

unreachable:                                      ; preds = %bb17
  unreachable

bb6:                                              ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i, %cleanup
  resume { ptr, i32 } %3
}

; <alloc::string::String as core::fmt::Display>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXsq_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringNtNtCsiNekjdl96nZ_4core3fmt7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(24) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !70 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %_8 = load ptr, ptr %0, align 8, !nonnull !14, !noundef !14
  %1 = getelementptr inbounds nuw i8, ptr %self, i64 16
  %_7 = load i64, ptr %1, align 8, !noundef !14
; call <str as core::fmt::Display>::fmt
  %_0 = tail call noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %_8, i64 noundef %_7, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: write) uwtable
define dso_local void @set_int(ptr noalias nofree noundef writeonly align 4 captures(none) dereferenceable(4) initializes((0, 4)) %x, i32 noundef %v) unnamed_addr #3 !guid !71 {
start:
  store i32 %v, ptr %x, align 4
  ret void
}

; Function Attrs: noinline nounwind nonlazybind uwtable
define dso_local void @set_string(ptr noalias nofree noundef align 8 captures(none) dereferenceable(24) initializes((16, 24)) %s, ptr noalias nofree noundef readonly align 8 captures(none) dead_on_return dereferenceable(24) %v) unnamed_addr #4 personality ptr @rust_eh_personality !guid !72 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !73)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !76)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !79)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !82)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !85)
  %self1.i.i.i.i1.i.i = load i64, ptr %s, align 8, !range !39, !alias.scope !88, !noalias !91, !noundef !14
  %0 = icmp eq i64 %self1.i.i.i.i1.i.i, 0
  br i1 %0, label %bb1, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i: ; preds = %start
  %1 = getelementptr inbounds nuw i8, ptr %s, i64 8
  %self3.i.i.i.i3.i.i = load ptr, ptr %1, align 8, !alias.scope !88, !noalias !91, !nonnull !14, !noundef !14
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i, i64 noundef %self1.i.i.i.i1.i.i, i64 noundef range(i64 1, -9223372036854775807) 1) #12, !noalias !93
  br label %bb1

bb1:                                              ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i, %start
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %s, ptr noundef nonnull align 8 dereferenceable(24) %v, i64 24, i1 false)
  ret void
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

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; alloc::raw_vec::handle_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef range(i64 0, -9223372036854775807), i64) unnamed_addr #7

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #6

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias noundef ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef, i64 allocalign noundef range(i64 1, -9223372036854775807)) unnamed_addr #8

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr noundef nonnull captures(address), i64 noundef, i64 noundef range(i64 1, -9223372036854775807)) unnamed_addr #9

; <str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #10 !guid !94 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCslQQhJ7s24oo_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #11

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: write) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { noinline nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #12 = { nounwind }
attributes #13 = { noreturn }

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 2277892800674458836}
!1 = !{i64 -6036082833123254173}
!2 = !{i64 -6419976995298448508}
!3 = !{i64 -2592074139420523381}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 -2728038349859202392}
!10 = !{i64 -3467546862960774382}
!11 = distinct !{null}
!12 = !{i64 1308247038666165}
!13 = !{i64 -5143534663570517995}
!14 = !{}
!15 = !{i64 5535797195317941747}
!16 = !{!17}
!17 = distinct !{!17, !18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslQQhJ7s24oo_4main: %_1"}
!18 = distinct !{!18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslQQhJ7s24oo_4main"}
!19 = !{i64 2450013900113053827}
!20 = !{!21}
!21 = distinct !{!21, !22, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCslQQhJ7s24oo_4main: %_0"}
!22 = distinct !{!22, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCslQQhJ7s24oo_4main"}
!23 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!24 = !{!25}
!25 = distinct !{!25, !26, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main: %_1"}
!26 = distinct !{!26, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main"}
!27 = !{!28}
!28 = distinct !{!28, !29, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECslQQhJ7s24oo_4main: %_1"}
!29 = distinct !{!29, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECslQQhJ7s24oo_4main"}
!30 = !{!31}
!31 = distinct !{!31, !32, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECslQQhJ7s24oo_4main: %_1"}
!32 = distinct !{!32, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECslQQhJ7s24oo_4main"}
!33 = !{!34}
!34 = distinct !{!34, !35, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCslQQhJ7s24oo_4main: %self"}
!35 = distinct !{!35, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCslQQhJ7s24oo_4main"}
!36 = !{!37}
!37 = distinct !{!37, !38, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCslQQhJ7s24oo_4main: %self"}
!38 = distinct !{!38, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCslQQhJ7s24oo_4main"}
!39 = !{i64 0, i64 -9223372036854775808}
!40 = !{!41, !37, !34, !31, !28, !25}
!41 = distinct !{!41, !42, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main: %self"}
!42 = distinct !{!42, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main"}
!43 = !{!44}
!44 = distinct !{!44, !42, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main: %_0"}
!45 = !{!37, !34, !31, !28, !25}
!46 = !{!47}
!47 = distinct !{!47, !48, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCslQQhJ7s24oo_4main: %_0"}
!48 = distinct !{!48, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCslQQhJ7s24oo_4main"}
!49 = !{!50}
!50 = distinct !{!50, !51, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main: %_1"}
!51 = distinct !{!51, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main"}
!52 = !{!53}
!53 = distinct !{!53, !54, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECslQQhJ7s24oo_4main: %_1"}
!54 = distinct !{!54, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECslQQhJ7s24oo_4main"}
!55 = !{!56}
!56 = distinct !{!56, !57, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECslQQhJ7s24oo_4main: %_1"}
!57 = distinct !{!57, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECslQQhJ7s24oo_4main"}
!58 = !{!59}
!59 = distinct !{!59, !60, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCslQQhJ7s24oo_4main: %self"}
!60 = distinct !{!60, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCslQQhJ7s24oo_4main"}
!61 = !{!62}
!62 = distinct !{!62, !63, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCslQQhJ7s24oo_4main: %self"}
!63 = distinct !{!63, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCslQQhJ7s24oo_4main"}
!64 = !{!65, !62, !59, !56, !53, !50}
!65 = distinct !{!65, !66, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main: %self"}
!66 = distinct !{!66, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main"}
!67 = !{!68}
!68 = distinct !{!68, !66, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main: %_0"}
!69 = !{!62, !59, !56, !53, !50}
!70 = !{i64 4576096392174896152}
!71 = !{i64 8995011285130580189}
!72 = !{i64 122438663700931854}
!73 = !{!74}
!74 = distinct !{!74, !75, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main: %_1"}
!75 = distinct !{!75, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECslQQhJ7s24oo_4main"}
!76 = !{!77}
!77 = distinct !{!77, !78, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECslQQhJ7s24oo_4main: %_1"}
!78 = distinct !{!78, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECslQQhJ7s24oo_4main"}
!79 = !{!80}
!80 = distinct !{!80, !81, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECslQQhJ7s24oo_4main: %_1"}
!81 = distinct !{!81, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECslQQhJ7s24oo_4main"}
!82 = !{!83}
!83 = distinct !{!83, !84, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCslQQhJ7s24oo_4main: %self"}
!84 = distinct !{!84, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCslQQhJ7s24oo_4main"}
!85 = !{!86}
!86 = distinct !{!86, !87, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCslQQhJ7s24oo_4main: %self"}
!87 = distinct !{!87, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCslQQhJ7s24oo_4main"}
!88 = !{!89, !86, !83, !80, !77, !74}
!89 = distinct !{!89, !90, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main: %self"}
!90 = distinct !{!90, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main"}
!91 = !{!92}
!92 = distinct !{!92, !90, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCslQQhJ7s24oo_4main: %_0"}
!93 = !{!86, !83, !80, !77, !74}
!94 = !{i64 -2624081020897602054}
