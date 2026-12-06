; ModuleID = 'main.74e9e051fd6776ed-cgu.0'
source_filename = "main.74e9e051fd6776ed-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsa2klKlXorhh_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa2klKlXorhh_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa2klKlXorhh_4main }>, align 8, !guid !0
@alloc_bc12aa1aa6367acf6ea9c5c55236620c = private unnamed_addr constant [6 x i8] c"ferris", align 1, !guid !1
@alloc_61247b90e1706a3f65e71312b599d3d1 = private unnamed_addr constant [4 x i8] c"\C0\01\0A\00", align 1, !guid !2
@vtable.1 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_, [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCNvCsa2klKlXorhh_4main12make_counter0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTmEE9call_once6vtableB8_, ptr @_RNCNvCsa2klKlXorhh_4main12make_counter0B3_, ptr @_RNCNvCsa2klKlXorhh_4main12make_counter0B3_ }>, align 8, !guid !3

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsa2klKlXorhh_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !9 {
start:
  %_7 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  ret i64 %_0
}

; core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::Fn<(u32,), Output = usize>>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function2FnTmEEp6OutputjEL_EECsa2klKlXorhh_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(16) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !10 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_6.1 = load ptr, ptr %0, align 8, !nonnull !11, !align !12, !noundef !11
  %1 = load ptr, ptr %_6.1, align 8, !invariant.load !11
  %.not = icmp eq ptr %1, null
  br i1 %.not, label %bb3, label %is_not_null

is_not_null:                                      ; preds = %start
  %_6.0 = load ptr, ptr %_1, align 8, !nonnull !11, !noundef !11
  invoke void %1(ptr noundef nonnull %_6.0)
          to label %bb3 unwind label %cleanup

bb3:                                              ; preds = %is_not_null, %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !13)
  %2 = getelementptr inbounds nuw i8, ptr %_6.1, i64 8
  %size.i = load i64, ptr %2, align 8, !range !16, !invariant.load !11, !noalias !13
  %3 = icmp eq i64 %size.i, 0
  br i1 %3, label %_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i: ; preds = %bb3
  %4 = getelementptr inbounds nuw i8, ptr %_6.1, i64 16
  %align.i = load i64, ptr %4, align 8, !range !17, !invariant.load !11, !noalias !13
  %ptr.0.i = load ptr, ptr %_1, align 8, !alias.scope !13, !nonnull !11, !noundef !11
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.0.i, i64 noundef %size.i, i64 noundef range(i64 1, -9223372036854775807) %align.i) #14, !noalias !13
  br label %_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main.exit

_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main.exit: ; preds = %bb3, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i
  ret void

cleanup:                                          ; preds = %is_not_null
  %5 = landingpad { ptr, i32 }
          cleanup
  %6 = getelementptr inbounds nuw i8, ptr %_6.1, i64 8
  %size.i2 = load i64, ptr %6, align 8, !range !16, !invariant.load !11, !noalias !18
  %7 = icmp eq i64 %size.i2, 0
  br i1 %7, label %bb2, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3: ; preds = %cleanup
  %8 = getelementptr inbounds nuw i8, ptr %_6.1, i64 16
  %align.i4 = load i64, ptr %8, align 8, !range !17, !invariant.load !11, !noalias !18
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_6.0, i64 noundef %size.i2, i64 noundef range(i64 1, -9223372036854775807) %align.i4) #14, !noalias !18
  br label %bb2

bb2:                                              ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3, %cleanup
  resume { ptr, i32 } %5
}

; core::ptr::drop_glue::<main::make_counter::{closure#0}>
; Function Attrs: nounwind nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(24) %_1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !21 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !22)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !25)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !28)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !31)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !34)
  %self1.i.i.i.i1.i.i = load i64, ptr %_1, align 8, !range !16, !alias.scope !37, !noalias !40, !noundef !11
  %0 = icmp eq i64 %self1.i.i.i.i1.i.i, 0
  br i1 %0, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i: ; preds = %start
  %1 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %self3.i.i.i.i3.i.i = load ptr, ptr %1, align 8, !alias.scope !37, !noalias !40, !nonnull !11, !noundef !11
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i, i64 noundef %self1.i.i.i.i1.i.i, i64 noundef range(i64 1, -9223372036854775807) 1) #14, !noalias !42
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main.exit

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main.exit: ; preds = %start, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i
  ret void
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsa2klKlXorhh_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #2 !guid !43 {
start:
  tail call void %f(), !inline_history !44
  tail call void asm sideeffect "", "~{memory}"() #14, !srcloc !45
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa2klKlXorhh_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #3 !guid !46 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !11, !noundef !11
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsa2klKlXorhh_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; main::make_counter::{closure#0}
; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind nonlazybind willreturn memory(argmem: read, inaccessiblemem: write) uwtable
define internal noundef i64 @_RNCNvCsa2klKlXorhh_4main12make_counter0B3_(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(24) %_1, i32 noundef %n) unnamed_addr #4 !guid !47 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %_3 = load i64, ptr %0, align 8, !noundef !11
  %_5 = icmp sgt i64 %_3, -1
  tail call void @llvm.assume(i1 %_5)
  %_4 = zext i32 %n to i64
  %_0 = mul i64 %_3, %_4
  ret i64 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsa2klKlXorhh_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #3 personality ptr @rust_eh_personality !guid !48 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !11, !noundef !11
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsa2klKlXorhh_4main(ptr noundef nonnull readonly %0), !noalias !49
  ret i32 0
}

; <main::make_counter::{closure#0} as core::ops::function::FnOnce<(u32,)>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal noundef i64 @_RNSNvYNCNvCsa2klKlXorhh_4main12make_counter0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTmEE9call_once6vtableB8_(ptr nofree noundef readonly captures(none) %_1, i32 noundef %0) unnamed_addr #5 personality ptr @rust_eh_personality !guid !52 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !53)
  %1 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %_3.i.i = load i64, ptr %1, align 8, !alias.scope !56, !noundef !11
  %_5.i.i = icmp sgt i64 %_3.i.i, -1
  tail call void @llvm.assume(i1 %_5.i.i)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !59)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !62)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !65)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !68)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !71)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !74)
  %self1.i.i.i.i1.i.i.i1.i = load i64, ptr %_1, align 8, !range !16, !alias.scope !77, !noalias !80, !noundef !11
  %2 = icmp eq i64 %self1.i.i.i.i1.i.i.i1.i, 0
  br i1 %2, label %_RNvYNCNvCsa2klKlXorhh_4main12make_counter0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTmEE9call_onceB6_.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i2.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i2.i: ; preds = %start
  %3 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %self3.i.i.i.i3.i.i.i3.i = load ptr, ptr %3, align 8, !alias.scope !77, !noalias !80, !nonnull !11, !noundef !11
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i.i3.i, i64 noundef %self1.i.i.i.i1.i.i.i1.i, i64 noundef range(i64 1, -9223372036854775807) 1) #14, !noalias !82
  br label %_RNvYNCNvCsa2klKlXorhh_4main12make_counter0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTmEE9call_onceB6_.exit

_RNvYNCNvCsa2klKlXorhh_4main12make_counter0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTmEE9call_onceB6_.exit: ; preds = %start, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i2.i
  %_4.i.i = zext i32 %0 to i64
  %_0.i.i = mul i64 %_3.i.i, %_4.i.i
  ret i64 %_0.i.i
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsa2klKlXorhh_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !83 {
start:
  %args = alloca [16 x i8], align 8
  %_9 = alloca [4 x i8], align 4
  %_7 = alloca [8 x i8], align 8
  %f = alloca [16 x i8], align 8
  %name = alloca [24 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %name)
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #14, !noalias !84
; call __rustc::__rust_alloc
  %0 = tail call noundef dereferenceable_or_null(6) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef 6, i64 noundef 1) #14, !noalias !84
  %1 = icmp eq ptr %0, null
  br i1 %1, label %bb10, label %bb11, !prof !87

bb10:                                             ; preds = %start
; call alloc::raw_vec::handle_error
  tail call void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef 1, i64 6) #15
  unreachable

bb11:                                             ; preds = %start
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %0, ptr noundef nonnull align 1 dereferenceable(6) @alloc_bc12aa1aa6367acf6ea9c5c55236620c, i64 6, i1 false)
  store i64 6, ptr %name, align 8
  %_2.sroa.4.0.name.sroa_idx = getelementptr inbounds nuw i8, ptr %name, i64 8
  store ptr %0, ptr %_2.sroa.4.0.name.sroa_idx, align 8
  %_2.sroa.5.0.name.sroa_idx = getelementptr inbounds nuw i8, ptr %name, i64 16
  store i64 6, ptr %_2.sroa.5.0.name.sroa_idx, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %name) #14, !srcloc !45
  call void @llvm.lifetime.start.p0(ptr nonnull %f)
  %2 = call { ptr, ptr } @make_counter(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(24) %name)
  %3 = extractvalue { ptr, ptr } %2, 0
  store ptr %3, ptr %f, align 8
  %4 = getelementptr inbounds nuw i8, ptr %f, i64 8
  store ptr @vtable.1, ptr %4, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  call void @llvm.lifetime.start.p0(ptr nonnull %_9)
  store i32 3, ptr %_9, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_9) #14, !srcloc !45
  %_8 = load i32, ptr %_9, align 4, !noundef !11
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %_3.i = load i64, ptr %5, align 8, !alias.scope !88, !noundef !11
  %_5.i = icmp sgt i64 %_3.i, -1
  call void @llvm.assume(i1 %_5.i)
  %_4.i = zext i32 %_8 to i64
  %_0.i = mul i64 %_3.i, %_4.i
  store i64 %_0.i, ptr %_7, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %_9)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %_7, ptr %args, align 8
  %_11.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %_11.sroa.4.0..sroa_idx, align 8
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_61247b90e1706a3f65e71312b599d3d1, ptr noundef nonnull %args)
          to label %is_not_null.i unwind label %cleanup

cleanup:                                          ; preds = %bb11
  %6 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::Fn<(u32,), Output = usize>>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function2FnTmEEp6OutputjEL_EECsa2klKlXorhh_4main(ptr noalias nofree noundef align 8 dereferenceable(16) %f) #16
          to label %bb5 unwind label %terminate

is_not_null.i:                                    ; preds = %bb11
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  call void @llvm.experimental.noalias.scope.decl(metadata !91)
  call void @llvm.experimental.noalias.scope.decl(metadata !94), !noalias !97
  call void @llvm.experimental.noalias.scope.decl(metadata !100), !noalias !97
  call void @llvm.experimental.noalias.scope.decl(metadata !103), !noalias !97
  call void @llvm.experimental.noalias.scope.decl(metadata !106), !noalias !97
  call void @llvm.experimental.noalias.scope.decl(metadata !109), !noalias !97
  %self1.i.i.i.i1.i.i.i = load i64, ptr %3, align 8, !range !16, !alias.scope !112, !noalias !115, !noundef !11
  %7 = icmp eq i64 %self1.i.i.i.i1.i.i.i, 0
  br i1 %7, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i: ; preds = %is_not_null.i
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %self3.i.i.i.i3.i.i.i = load ptr, ptr %8, align 8, !alias.scope !112, !noalias !115, !nonnull !11, !noundef !11
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i.i, i64 noundef %self1.i.i.i.i1.i.i.i, i64 noundef range(i64 1, -9223372036854775807) 1) #14, !noalias !117
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_.exit

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_.exit: ; preds = %is_not_null.i, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %3, i64 noundef 24, i64 noundef range(i64 1, -9223372036854775807) 8) #14, !noalias !118
  call void @llvm.lifetime.end.p0(ptr nonnull %f)
  call void @llvm.lifetime.end.p0(ptr nonnull %name)
  ret void

terminate:                                        ; preds = %cleanup
  %9 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #17
  unreachable

bb5:                                              ; preds = %cleanup
  resume { ptr, i32 } %6
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { ptr, ptr } @make_counter(ptr noalias nofree noundef readonly align 8 captures(none) dead_on_return dereferenceable(24) %name) unnamed_addr #2 personality ptr @rust_eh_personality !guid !121 {
start:
  %_3.sroa.0.0.copyload = load i64, ptr %name, align 8
  %_3.sroa.5.0.name.sroa_idx = getelementptr inbounds nuw i8, ptr %name, i64 8
  %_3.sroa.5.0.copyload = load ptr, ptr %_3.sroa.5.0.name.sroa_idx, align 8
  %_3.sroa.6.0.name.sroa_idx = getelementptr inbounds nuw i8, ptr %name, i64 16
  %_3.sroa.6.0.copyload = load i64, ptr %_3.sroa.6.0.name.sroa_idx, align 8
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #14, !noalias !122
; call __rustc::__rust_alloc
  %0 = tail call noundef align 8 dereferenceable_or_null(24) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef 24, i64 noundef 8) #14, !noalias !122
  %1 = icmp eq ptr %0, null
  br i1 %1, label %bb2.i1, label %_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCNvCsa2klKlXorhh_4main12make_counter0E3newBI_.exit, !prof !87

bb2.i1:                                           ; preds = %start
; invoke alloc::alloc::handle_alloc_error
  invoke void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 noundef 8, i64 noundef 24) #15
          to label %.noexc unwind label %cleanup.i

.noexc:                                           ; preds = %bb2.i1
  unreachable

cleanup.i:                                        ; preds = %bb2.i1
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = icmp eq i64 %_3.sroa.0.0.copyload, 0
  br i1 %3, label %bb2.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i: ; preds = %cleanup.i
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %_3.sroa.5.0.copyload) ]
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_3.sroa.5.0.copyload, i64 noundef %_3.sroa.0.0.copyload, i64 noundef range(i64 1, -9223372036854775807) 1) #14, !noalias !125
  br label %bb2.i

bb2.i:                                            ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i2.i.i.i, %cleanup.i
  resume { ptr, i32 } %2

_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCNvCsa2klKlXorhh_4main12make_counter0E3newBI_.exit: ; preds = %start
  store i64 %_3.sroa.0.0.copyload, ptr %0, align 8
  %_3.sroa.5.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  store ptr %_3.sroa.5.0.copyload, ptr %_3.sroa.5.0..sroa_idx, align 8
  %_3.sroa.6.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %_3.sroa.6.0.copyload, ptr %_3.sroa.6.0..sroa_idx, align 8
  %4 = insertvalue { ptr, ptr } poison, ptr %0, 0
  %5 = insertvalue { ptr, ptr } %4, ptr @vtable.1, 1
  ret { ptr, ptr } %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #6

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #6

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #1

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; alloc::raw_vec::handle_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 noundef range(i64 0, -9223372036854775807), i64) unnamed_addr #9

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #1

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias noundef ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef, i64 allocalign noundef range(i64 1, -9223372036854775807)) unnamed_addr #10

; alloc::alloc::handle_alloc_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 noundef range(i64 1, -9223372036854775807), i64 noundef) unnamed_addr #9

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr noundef nonnull captures(address), i64 noundef, i64 noundef range(i64 1, -9223372036854775807)) unnamed_addr #11

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #12 !guid !138 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsa2klKlXorhh_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #13

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { inlinehint mustprogress nofree norecurse nosync nounwind nonlazybind willreturn memory(argmem: read, inaccessiblemem: write) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #13 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #14 = { nounwind }
attributes #15 = { noreturn }
attributes #16 = { cold }
attributes #17 = { cold noreturn nounwind }

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 8775426323878280710}
!1 = !{i64 -8406683187612245159}
!2 = !{i64 566347798425860788}
!3 = !{i64 7496909765397214626}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 -5187394930301080005}
!10 = !{i64 -1392122690049728996}
!11 = !{}
!12 = !{i64 8}
!13 = !{!14}
!14 = distinct !{!14, !15, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main: %self"}
!15 = distinct !{!15, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main"}
!16 = !{i64 0, i64 -9223372036854775808}
!17 = !{i64 1, i64 536870913}
!18 = !{!19}
!19 = distinct !{!19, !20, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main: %self"}
!20 = distinct !{!20, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main"}
!21 = !{i64 -6642601775113328977}
!22 = !{!23}
!23 = distinct !{!23, !24, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main: %_1"}
!24 = distinct !{!24, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main"}
!25 = !{!26}
!26 = distinct !{!26, !27, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main: %_1"}
!27 = distinct !{!27, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main"}
!28 = !{!29}
!29 = distinct !{!29, !30, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main: %_1"}
!30 = distinct !{!30, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main"}
!31 = !{!32}
!32 = distinct !{!32, !33, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main: %self"}
!33 = distinct !{!33, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main"}
!34 = !{!35}
!35 = distinct !{!35, !36, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main: %self"}
!36 = distinct !{!36, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main"}
!37 = !{!38, !35, !32, !29, !26, !23}
!38 = distinct !{!38, !39, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main: %self"}
!39 = distinct !{!39, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main"}
!40 = !{!41}
!41 = distinct !{!41, !39, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main: %_0"}
!42 = !{!35, !32, !29, !26, !23}
!43 = !{i64 -157774160364679170}
!44 = distinct !{null}
!45 = !{i64 4297797680448688}
!46 = !{i64 -4196745289861089036}
!47 = !{i64 7074799871823076097}
!48 = !{i64 4879987391480535902}
!49 = !{!50}
!50 = distinct !{!50, !51, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa2klKlXorhh_4main: %_1"}
!51 = distinct !{!51, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csa2klKlXorhh_4main"}
!52 = !{i64 1494974419037038747}
!53 = !{!54}
!54 = distinct !{!54, !55, !"_RNvYNCNvCsa2klKlXorhh_4main12make_counter0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTmEE9call_onceB6_: %_1"}
!55 = distinct !{!55, !"_RNvYNCNvCsa2klKlXorhh_4main12make_counter0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTmEE9call_onceB6_"}
!56 = !{!57, !54}
!57 = distinct !{!57, !58, !"_RNCNvCsa2klKlXorhh_4main12make_counter0B3_: %_1"}
!58 = distinct !{!58, !"_RNCNvCsa2klKlXorhh_4main12make_counter0B3_"}
!59 = !{!60}
!60 = distinct !{!60, !61, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_: %_1"}
!61 = distinct !{!61, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_"}
!62 = !{!63}
!63 = distinct !{!63, !64, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main: %_1"}
!64 = distinct !{!64, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main"}
!65 = !{!66}
!66 = distinct !{!66, !67, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main: %_1"}
!67 = distinct !{!67, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main"}
!68 = !{!69}
!69 = distinct !{!69, !70, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main: %_1"}
!70 = distinct !{!70, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main"}
!71 = !{!72}
!72 = distinct !{!72, !73, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main: %self"}
!73 = distinct !{!73, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main"}
!74 = !{!75}
!75 = distinct !{!75, !76, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main: %self"}
!76 = distinct !{!76, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main"}
!77 = !{!78, !75, !72, !69, !66, !63, !60, !54}
!78 = distinct !{!78, !79, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main: %self"}
!79 = distinct !{!79, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main"}
!80 = !{!81}
!81 = distinct !{!81, !79, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main: %_0"}
!82 = !{!75, !72, !69, !66, !63, !60, !54}
!83 = !{i64 4205352151443296855}
!84 = !{!85}
!85 = distinct !{!85, !86, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCsa2klKlXorhh_4main: %_0"}
!86 = distinct !{!86, !"_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCsa2klKlXorhh_4main"}
!87 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!88 = !{!89}
!89 = distinct !{!89, !90, !"_RNCNvCsa2klKlXorhh_4main12make_counter0B3_: %_1"}
!90 = distinct !{!90, !"_RNCNvCsa2klKlXorhh_4main12make_counter0B3_"}
!91 = !{!92}
!92 = distinct !{!92, !93, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_: %_1"}
!93 = distinct !{!93, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_"}
!94 = !{!95}
!95 = distinct !{!95, !96, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main: %_1"}
!96 = distinct !{!96, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main"}
!97 = !{!98}
!98 = distinct !{!98, !99, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function2FnTmEEp6OutputjEL_EECsa2klKlXorhh_4main: %_1"}
!99 = distinct !{!99, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function2FnTmEEp6OutputjEL_EECsa2klKlXorhh_4main"}
!100 = !{!101}
!101 = distinct !{!101, !102, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main: %_1"}
!102 = distinct !{!102, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main"}
!103 = !{!104}
!104 = distinct !{!104, !105, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main: %_1"}
!105 = distinct !{!105, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main"}
!106 = !{!107}
!107 = distinct !{!107, !108, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main: %self"}
!108 = distinct !{!108, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main"}
!109 = !{!110}
!110 = distinct !{!110, !111, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main: %self"}
!111 = distinct !{!111, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main"}
!112 = !{!113, !110, !107, !104, !101, !95, !92}
!113 = distinct !{!113, !114, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main: %self"}
!114 = distinct !{!114, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main"}
!115 = !{!116, !98}
!116 = distinct !{!116, !114, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCsa2klKlXorhh_4main: %_0"}
!117 = !{!110, !107, !104, !101, !95, !92, !98}
!118 = !{!119, !98}
!119 = distinct !{!119, !120, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main: %self"}
!120 = distinct !{!120, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function2FnTmEEp6OutputjEL_ENtNtBN_4drop4Drop4dropCsa2klKlXorhh_4main"}
!121 = !{i64 -8712583825895148623}
!122 = !{!123}
!123 = distinct !{!123, !124, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCNvCsa2klKlXorhh_4main12make_counter0E3newBI_: %x"}
!124 = distinct !{!124, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCNvCsa2klKlXorhh_4main12make_counter0E3newBI_"}
!125 = !{!126, !128, !130, !132, !134, !136}
!126 = distinct !{!126, !127, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main: %self"}
!127 = distinct !{!127, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsa2klKlXorhh_4main"}
!128 = distinct !{!128, !129, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main: %self"}
!129 = distinct !{!129, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsa2klKlXorhh_4main"}
!130 = distinct !{!130, !131, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main: %_1"}
!131 = distinct !{!131, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECsa2klKlXorhh_4main"}
!132 = distinct !{!132, !133, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main: %_1"}
!133 = distinct !{!133, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECsa2klKlXorhh_4main"}
!134 = distinct !{!134, !135, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main: %_1"}
!135 = distinct !{!135, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsa2klKlXorhh_4main"}
!136 = distinct !{!136, !137, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_: %_1"}
!137 = distinct !{!137, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsa2klKlXorhh_4main12make_counter0EBF_"}
!138 = !{i64 -2624081020897602054}
