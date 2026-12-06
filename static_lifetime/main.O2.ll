; ModuleID = 'main.f02f7e94443df9a2-cgu.0'
source_filename = "main.f02f7e94443df9a2-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::sync::atomic::Atomic<usize>" = type { %"core::cell::UnsafeCell<core::sync::atomic::private::Align8<usize>>" }
%"core::cell::UnsafeCell<core::sync::atomic::private::Align8<usize>>" = type { %"core::sync::atomic::private::Align8<usize>" }
%"core::sync::atomic::private::Align8<usize>" = type { i64 }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskCv7mjBZtxC_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskCv7mjBZtxC_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskCv7mjBZtxC_4main }>, align 8, !guid !0
@vtable.1 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0EB1E_, [16 x i8] c"8\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableB17_ }>, align 8, !guid !1
@alloc_89daea6b4309e291d98cb3af5ea8445e = private unnamed_addr constant [77 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/io/write.rs\00", align 1, !guid !2
@_RNvNCNvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_unchecked03MIN = external local_unnamed_addr global %"core::sync::atomic::Atomic<usize>"
@alloc_7a0078e56453c84a4274ce689b2bb39a = private unnamed_addr constant [14 x i8] c"RUST_MIN_STACK", align 1, !guid !3
@alloc_e3605bf48dd8479a638909176cc37fce = private unnamed_addr constant [22 x i8] c"failed to spawn thread", align 1, !guid !4
@alloc_466887cb2a6df6440cfd46ac3bf5c1af = private unnamed_addr constant [84 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/std/src/thread/functions.rs\00", align 1, !guid !5
@alloc_7d9e2cb7b488585fcab50ae03e94fea8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_466887cb2a6df6440cfd46ac3bf5c1af, [16 x i8] c"S\00\00\00\00\00\00\00\83\00\00\00\1D\00\00\00" }>, align 8, !guid !6
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !7
@alloc_189200e99621941e1564853f811ba73b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\13\00\00\00!\00\00\00" }>, align 8, !guid !8
@alloc_b1b3cecaa6a7183967abcfd14f99ae78 = private unnamed_addr constant [7 x i8] c"\C0\01 \C0\01\0A\00", align 1, !guid !9
@alloc_1a2b9f3efbe1a8edd339fa75af2334ed = private unnamed_addr constant [5 x i8] c"hello", align 1, !guid !10
@alloc_740efbcd7be34da3a59b0df500843002 = private unnamed_addr constant [3 x i8] c"bye", align 1, !guid !11
@_RNvCskCv7mjBZtxC_4main9GREETINGS = internal unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_1a2b9f3efbe1a8edd339fa75af2334ed, [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @alloc_740efbcd7be34da3a59b0df500843002, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8, !guid !12
@vtable.3 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main, [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXNtNtCsiNekjdl96nZ_4core2io5errorNtB2_5ErrorNtNtB6_3fmt5Debug3fmt }>, align 8, !guid !13
@vtable.4 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main, [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXsn_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtBM_3fmt5Debug3fmtCskCv7mjBZtxC_4main }>, align 8, !guid !14
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant [43 x i8] c"called `Result::unwrap()` on an `Err` value", align 1, !guid !15
@alloc_987f9181f01088182face37be6d0a1cd = private unnamed_addr constant [41 x i8] c"threads should not terminate unexpectedly", align 1, !guid !16
@alloc_a36a7759fca5c6782d1fdd712aac1623 = private unnamed_addr constant [84 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/std/src/thread/lifecycle.rs\00", align 1, !guid !17
@alloc_d96a59810f00a78e6da9e371657e6ddd = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a36a7759fca5c6782d1fdd712aac1623, [16 x i8] c"S\00\00\00\00\00\00\00\E6\00\00\00\0E\00\00\00" }>, align 8, !guid !18
@alloc_19ebc0f2119043782fefeb97550997c4 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a36a7759fca5c6782d1fdd712aac1623, [16 x i8] c"S\00\00\00\00\00\00\00\EA\00\00\00\0E\00\00\00" }>, align 8, !guid !19
@alloc_58f213f5b48e0bea76ba0b429606a6b5 = private unnamed_addr constant [62 x i8] c"fatal runtime error: thread result panicked on drop, aborting\0A", align 1, !guid !20
@alloc_8d68fcbc011419193bd208f22e2789d1 = private unnamed_addr constant [28 x i8] c"failed to write whole buffer", align 1, !guid !21
@alloc_0c6bd0c1dc63d8d7fb1eb0c800f5dec2 = private unnamed_addr constant <{ ptr, [9 x i8], [7 x i8] }> <{ ptr @alloc_8d68fcbc011419193bd208f22e2789d1, [9 x i8] c"\1C\00\00\00\00\00\00\00\17", [7 x i8] undef }>, align 8, !guid !22
@alloc_3b9a6259ff3c24aa4a5f2754aa856522 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_89daea6b4309e291d98cb3af5ea8445e, [16 x i8] c"L\00\00\00\00\00\00\00\DC\00\00\00$\00\00\00" }>, align 8, !guid !23

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECskCv7mjBZtxC_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !29 {
start:
  %_7 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  ret i64 %_0
}

; core::ptr::drop_glue::<core::cell::UnsafeCell<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(24) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !30 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !31)
  %_2.i = load i64, ptr %_1, align 8, !range !34, !alias.scope !31, !noundef !35
  %0 = icmp eq i64 %_2.i, 0
  br i1 %0, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main.exit, label %bb2.i

bb2.i:                                            ; preds = %start
  %1 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !36)
  %2 = load ptr, ptr %1, align 8, !alias.scope !39, !noundef !35
  %3 = icmp eq ptr %2, null
  br i1 %3, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main.exit, label %bb2.i.i

bb2.i.i:                                          ; preds = %bb2.i
  tail call void @llvm.experimental.noalias.scope.decl(metadata !40)
  %4 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %_6.1.i.i.i = load ptr, ptr %4, align 8, !alias.scope !43, !nonnull !35, !align !44, !noundef !35
  %5 = load ptr, ptr %_6.1.i.i.i, align 8, !invariant.load !35, !noalias !43
  %.not.i.i.i = icmp eq ptr %5, null
  br i1 %.not.i.i.i, label %bb3.i.i.i, label %is_not_null.i.i.i

is_not_null.i.i.i:                                ; preds = %bb2.i.i
  invoke void %5(ptr noundef nonnull %2)
          to label %bb3.i.i.i unwind label %cleanup.i.i.i, !noalias !43

bb3.i.i.i:                                        ; preds = %is_not_null.i.i.i, %bb2.i.i
  %6 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 8
  %size.i.i.i.i = load i64, ptr %6, align 8, !range !45, !invariant.load !35, !noalias !46
  %7 = icmp eq i64 %size.i.i.i.i, 0
  br i1 %7, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i: ; preds = %bb3.i.i.i
  %8 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 16
  %align.i.i.i.i = load i64, ptr %8, align 8, !range !49, !invariant.load !35, !noalias !46
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %2, i64 noundef %size.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i.i.i.i) #20, !noalias !46
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main.exit

cleanup.i.i.i:                                    ; preds = %is_not_null.i.i.i
  %9 = landingpad { ptr, i32 }
          cleanup
  %10 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 8
  %size.i2.i.i.i = load i64, ptr %10, align 8, !range !45, !invariant.load !35, !noalias !50
  %11 = icmp eq i64 %size.i2.i.i.i, 0
  br i1 %11, label %bb2.i.i.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i: ; preds = %cleanup.i.i.i
  %12 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 16
  %align.i4.i.i.i = load i64, ptr %12, align 8, !range !49, !invariant.load !35, !noalias !50
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %2, i64 noundef %size.i2.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i4.i.i.i) #20, !noalias !50
  br label %bb2.i.i.i

bb2.i.i.i:                                        ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i, %cleanup.i.i.i
  resume { ptr, i32 } %9

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main.exit: ; preds = %start, %bb2.i, %bb3.i.i.i, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i
  ret void
}

; core::ptr::drop_glue::<core::result::Result<(), alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(16) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !53 {
start:
  %0 = load ptr, ptr %_1, align 8, !noundef !35
  %1 = icmp eq ptr %0, null
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i, %bb3.i, %start
  ret void

bb2:                                              ; preds = %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !54)
  %2 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_6.1.i = load ptr, ptr %2, align 8, !alias.scope !54, !nonnull !35, !align !44, !noundef !35
  %3 = load ptr, ptr %_6.1.i, align 8, !invariant.load !35, !noalias !54
  %.not.i = icmp eq ptr %3, null
  br i1 %.not.i, label %bb3.i, label %is_not_null.i

is_not_null.i:                                    ; preds = %bb2
  invoke void %3(ptr noundef nonnull %0)
          to label %bb3.i unwind label %cleanup.i, !noalias !54

bb3.i:                                            ; preds = %is_not_null.i, %bb2
  %4 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 8
  %size.i.i = load i64, ptr %4, align 8, !range !45, !invariant.load !35, !noalias !57
  %5 = icmp eq i64 %size.i.i, 0
  br i1 %5, label %bb1, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i: ; preds = %bb3.i
  %6 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 16
  %align.i.i = load i64, ptr %6, align 8, !range !49, !invariant.load !35, !noalias !57
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %0, i64 noundef %size.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i.i) #20, !noalias !57
  br label %bb1

cleanup.i:                                        ; preds = %is_not_null.i
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 8
  %size.i2.i = load i64, ptr %8, align 8, !range !45, !invariant.load !35, !noalias !60
  %9 = icmp eq i64 %size.i2.i, 0
  br i1 %9, label %bb2.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i: ; preds = %cleanup.i
  %10 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 16
  %align.i4.i = load i64, ptr %10, align 8, !range !49, !invariant.load !35, !noalias !60
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %0, i64 noundef %size.i2.i, i64 noundef range(i64 1, -9223372036854775807) %align.i4.i) #20, !noalias !60
  br label %bb2.i

bb2.i:                                            ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i, %cleanup.i
  resume { ptr, i32 } %7
}

; core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !63 {
start:
  %_2.i.i.i = alloca [16 x i8], align 8
  %0 = load ptr, ptr %_1, align 8, !noundef !35
  %1 = icmp eq ptr %0, null
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit, %start
  ret void

bb2:                                              ; preds = %start
  call void @llvm.lifetime.start.p0(ptr nonnull %_2.i.i.i), !noalias !64
  %bits.i.i.i.i = ptrtoint ptr %0 to i64
  %_5.i.i.i.i = and i64 %bits.i.i.i.i, 3
  switch i64 %_5.i.i.i.i, label %default.unreachable [
    i64 2, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit
    i64 3, label %bb4.i.i.i.i
    i64 0, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit
    i64 1, label %bb2.i1.i.i.i
  ], !prof !71

default.unreachable:                              ; preds = %bb2
  unreachable

bb4.i.i.i.i:                                      ; preds = %bb2
  %2 = icmp ult ptr %0, inttoptr (i64 188978561024 to ptr)
  %3 = and i64 %bits.i.i.i.i, 1095216660480
  %4 = icmp ne i64 %3, 1095216660480
  tail call void @llvm.assume(i1 %2)
  tail call void @llvm.assume(i1 %4)
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit

bb2.i1.i.i.i:                                     ; preds = %bb2
  %_33.i.i.i.i = getelementptr i8, ptr %0, i64 -1
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %_33.i.i.i.i) ]
  %5 = getelementptr inbounds nuw i8, ptr %_2.i.i.i, i64 8
  store ptr %_33.i.i.i.i, ptr %5, align 8, !alias.scope !72, !noalias !64
  store i8 3, ptr %_2.i.i.i, align 8, !alias.scope !72, !noalias !64
; call <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
  call void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %5), !noalias !64
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit: ; preds = %bb2, %bb2, %bb4.i.i.i.i, %bb2.i1.i.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %_2.i.i.i), !noalias !64
  br label %bb1
}

; core::ptr::drop_glue::<alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(24) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !75 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !76)
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_5.i = load ptr, ptr %0, align 8, !alias.scope !76, !nonnull !35, !noundef !35
  %1 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %len.i = load i64, ptr %1, align 8, !alias.scope !76, !noundef !35
  tail call void @llvm.experimental.noalias.scope.decl(metadata !79)
  %_76.i.i = icmp eq i64 %len.i, 0
  br i1 %_76.i.i, label %bb4, label %bb5.i.i

bb5.i.i:                                          ; preds = %start, %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit.i.i
  %_3.sroa.0.07.i.i = phi i64 [ %2, %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit.i.i ], [ 0, %start ]
  %_6.i.i = getelementptr inbounds nuw [16 x i8], ptr %_5.i, i64 %_3.sroa.0.07.i.i
  %2 = add nuw nsw i64 %_3.sroa.0.07.i.i, 1
  tail call void @llvm.experimental.noalias.scope.decl(metadata !82)
  %3 = getelementptr inbounds nuw i8, ptr %_6.i.i, i64 8
  %_6.1.i.i.i = load ptr, ptr %3, align 8, !alias.scope !85, !noalias !76, !nonnull !35, !align !44, !noundef !35
  %4 = load ptr, ptr %_6.1.i.i.i, align 8, !invariant.load !35, !noalias !86
  %.not.i.i.i = icmp eq ptr %4, null
  br i1 %.not.i.i.i, label %bb3.i.i.i, label %is_not_null.i.i.i

is_not_null.i.i.i:                                ; preds = %bb5.i.i
  %_6.0.i.i.i = load ptr, ptr %_6.i.i, align 8, !alias.scope !85, !noalias !76, !nonnull !35, !noundef !35
  invoke void %4(ptr noundef nonnull %_6.0.i.i.i)
          to label %bb3.i.i.i unwind label %cleanup.i.i.i, !noalias !86

bb3.i.i.i:                                        ; preds = %is_not_null.i.i.i, %bb5.i.i
  tail call void @llvm.experimental.noalias.scope.decl(metadata !87)
  %5 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 8
  %size.i.i.i.i = load i64, ptr %5, align 8, !range !45, !invariant.load !35, !noalias !90
  %6 = icmp eq i64 %size.i.i.i.i, 0
  br i1 %6, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit.i.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i: ; preds = %bb3.i.i.i
  %7 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 16
  %align.i.i.i.i = load i64, ptr %7, align 8, !range !49, !invariant.load !35, !noalias !90
  %ptr.0.i.i.i.i = load ptr, ptr %_6.i.i, align 8, !alias.scope !91, !noalias !76, !nonnull !35, !noundef !35
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.0.i.i.i.i, i64 noundef %size.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i.i.i.i) #20, !noalias !90
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit.i.i

cleanup.i.i.i:                                    ; preds = %is_not_null.i.i.i
  %8 = landingpad { ptr, i32 }
          cleanup
  %9 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 8
  %size.i2.i.i.i = load i64, ptr %9, align 8, !range !45, !invariant.load !35, !noalias !92
  %10 = icmp eq i64 %size.i2.i.i.i, 0
  br i1 %10, label %cleanup.body.i.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i: ; preds = %cleanup.i.i.i
  %11 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i, i64 16
  %align.i4.i.i.i = load i64, ptr %11, align 8, !range !49, !invariant.load !35, !noalias !92
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_6.0.i.i.i, i64 noundef %size.i2.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i4.i.i.i) #20, !noalias !92
  br label %cleanup.body.i.i

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit.i.i: ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i, %bb3.i.i.i
  %_7.i.i = icmp eq i64 %2, %len.i
  br i1 %_7.i.i, label %bb4, label %bb5.i.i

bb4.i.i:                                          ; preds = %bb3.i.i
  %12 = add i64 %_3.sroa.0.1.i.i16, 1
  %_5.i.i = icmp eq i64 %12, %len.i
  br i1 %_5.i.i, label %cleanup.body, label %bb3.i.i

cleanup.body.i.i:                                 ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i, %cleanup.i.i.i
  %_5.i.i15 = icmp eq i64 %2, %len.i
  br i1 %_5.i.i15, label %cleanup.body, label %bb3.i.i

bb3.i.i:                                          ; preds = %cleanup.body.i.i, %bb4.i.i
  %_3.sroa.0.1.i.i16 = phi i64 [ %12, %bb4.i.i ], [ %2, %cleanup.body.i.i ]
  %_4.i.i = getelementptr inbounds nuw [16 x i8], ptr %_5.i, i64 %_3.sroa.0.1.i.i16
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main(ptr noalias nofree noundef readonly align 8 dereferenceable(16) %_4.i.i) #21
          to label %bb4.i.i unwind label %terminate.i.i, !noalias !76

terminate.i.i:                                    ; preds = %bb3.i.i
  %13 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !95
  unreachable

cleanup.body:                                     ; preds = %bb4.i.i, %cleanup.body.i.i
  tail call void @llvm.experimental.noalias.scope.decl(metadata !96)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !99)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !102)
  %self1.i.i.i.i = load i64, ptr %_1, align 8, !range !45, !alias.scope !105, !noalias !108, !noundef !35
  %14 = icmp eq i64 %self1.i.i.i.i, 0
  br i1 %14, label %bb2, label %bb2.i.i.i

bb2.i.i.i:                                        ; preds = %cleanup.body
  %alloc_size.i.i.i.i = shl nuw i64 %self1.i.i.i.i, 4
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_5.i, i64 noundef %alloc_size.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) 8) #20, !noalias !110
  br label %bb2

bb4:                                              ; preds = %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit.i.i, %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !111)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !114)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !117)
  %self1.i.i.i.i1 = load i64, ptr %_1, align 8, !range !45, !alias.scope !120, !noalias !123, !noundef !35
  %15 = icmp eq i64 %self1.i.i.i.i1, 0
  br i1 %15, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit5, label %bb2.i.i.i2

bb2.i.i.i2:                                       ; preds = %bb4
  %alloc_size.i.i.i.i3 = shl nuw i64 %self1.i.i.i.i1, 4
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_5.i, i64 noundef %alloc_size.i.i.i.i3, i64 noundef range(i64 1, -9223372036854775807) 8) #20, !noalias !125
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit5

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit5: ; preds = %bb4, %bb2.i.i.i2
  ret void

bb2:                                              ; preds = %bb2.i.i.i, %cleanup.body
  resume { ptr, i32 } %8
}

; core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(16) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !126 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_6.1 = load ptr, ptr %0, align 8, !nonnull !35, !align !44, !noundef !35
  %1 = load ptr, ptr %_6.1, align 8, !invariant.load !35
  %.not = icmp eq ptr %1, null
  br i1 %.not, label %bb3, label %is_not_null

is_not_null:                                      ; preds = %start
  %_6.0 = load ptr, ptr %_1, align 8, !nonnull !35, !noundef !35
  invoke void %1(ptr noundef nonnull %_6.0)
          to label %bb3 unwind label %cleanup

bb3:                                              ; preds = %is_not_null, %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !127)
  %2 = getelementptr inbounds nuw i8, ptr %_6.1, i64 8
  %size.i = load i64, ptr %2, align 8, !range !45, !invariant.load !35, !noalias !127
  %3 = icmp eq i64 %size.i, 0
  br i1 %3, label %_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i: ; preds = %bb3
  %4 = getelementptr inbounds nuw i8, ptr %_6.1, i64 16
  %align.i = load i64, ptr %4, align 8, !range !49, !invariant.load !35, !noalias !127
  %ptr.0.i = load ptr, ptr %_1, align 8, !alias.scope !127, !nonnull !35, !noundef !35
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.0.i, i64 noundef %size.i, i64 noundef range(i64 1, -9223372036854775807) %align.i) #20, !noalias !127
  br label %_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main.exit

_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main.exit: ; preds = %bb3, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i
  ret void

cleanup:                                          ; preds = %is_not_null
  %5 = landingpad { ptr, i32 }
          cleanup
  %6 = getelementptr inbounds nuw i8, ptr %_6.1, i64 8
  %size.i2 = load i64, ptr %6, align 8, !range !45, !invariant.load !35, !noalias !130
  %7 = icmp eq i64 %size.i2, 0
  br i1 %7, label %bb2, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3: ; preds = %cleanup
  %8 = getelementptr inbounds nuw i8, ptr %_6.1, i64 16
  %align.i4 = load i64, ptr %8, align 8, !range !49, !invariant.load !35, !noalias !130
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_6.0, i64 noundef %size.i2, i64 noundef range(i64 1, -9223372036854775807) %align.i4) #20, !noalias !130
  br label %bb2

bb2:                                              ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3, %cleanup
  resume { ptr, i32 } %5
}

; core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(16) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !133 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_6.1 = load ptr, ptr %0, align 8, !nonnull !35, !align !44, !noundef !35
  %1 = load ptr, ptr %_6.1, align 8, !invariant.load !35
  %.not = icmp eq ptr %1, null
  br i1 %.not, label %bb3, label %is_not_null

is_not_null:                                      ; preds = %start
  %_6.0 = load ptr, ptr %_1, align 8, !nonnull !35, !noundef !35
  invoke void %1(ptr noundef nonnull %_6.0)
          to label %bb3 unwind label %cleanup

bb3:                                              ; preds = %is_not_null, %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !134)
  %2 = getelementptr inbounds nuw i8, ptr %_6.1, i64 8
  %size.i = load i64, ptr %2, align 8, !range !45, !invariant.load !35, !noalias !134
  %3 = icmp eq i64 %size.i, 0
  br i1 %3, label %_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i: ; preds = %bb3
  %4 = getelementptr inbounds nuw i8, ptr %_6.1, i64 16
  %align.i = load i64, ptr %4, align 8, !range !49, !invariant.load !35, !noalias !134
  %ptr.0.i = load ptr, ptr %_1, align 8, !alias.scope !134, !nonnull !35, !noundef !35
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.0.i, i64 noundef %size.i, i64 noundef range(i64 1, -9223372036854775807) %align.i) #20, !noalias !134
  br label %_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main.exit

_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main.exit: ; preds = %bb3, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i
  ret void

cleanup:                                          ; preds = %is_not_null
  %5 = landingpad { ptr, i32 }
          cleanup
  %6 = getelementptr inbounds nuw i8, ptr %_6.1, i64 8
  %size.i2 = load i64, ptr %6, align 8, !range !45, !invariant.load !35, !noalias !137
  %7 = icmp eq i64 %size.i2, 0
  br i1 %7, label %bb2, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3: ; preds = %cleanup
  %8 = getelementptr inbounds nuw i8, ptr %_6.1, i64 16
  %align.i4 = load i64, ptr %8, align 8, !range !49, !invariant.load !35, !noalias !137
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_6.0, i64 noundef %size.i2, i64 noundef range(i64 1, -9223372036854775807) %align.i4) #20, !noalias !137
  br label %bb2

bb2:                                              ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3, %cleanup
  resume { ptr, i32 } %5
}

; core::ptr::drop_glue::<std::thread::lifecycle::Packet<usize>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull align 8 captures(none) dereferenceable(32) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !140 {
start:
  %_11.i = alloca [0 x i8], align 1
  %_12.i = alloca [8 x i8], align 8
  %_6.i = alloca [16 x i8], align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !141)
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_5.i = load i64, ptr %0, align 8, !range !34, !alias.scope !141, !noundef !35
  %1 = trunc nuw i64 %_5.i to i1
  %2 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %3 = load ptr, ptr %2, align 8, !alias.scope !141
  %4 = icmp ne ptr %3, null
  %unhandled_panic.sroa.0.0.i = select i1 %1, i1 %4, i1 false
  call void @llvm.lifetime.start.p0(ptr nonnull %_6.i), !noalias !141
  tail call void @llvm.experimental.noalias.scope.decl(metadata !144)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !147)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !150)
  %5 = icmp eq i64 %_5.i, 0
  br i1 %5, label %bb17.thread.i, label %bb2.i.i.i.i.i.i

bb2.i.i.i.i.i.i:                                  ; preds = %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !153)
  %6 = icmp eq ptr %3, null
  br i1 %6, label %bb17.thread.i, label %bb2.i.i.i.i.i.i.i

bb2.i.i.i.i.i.i.i:                                ; preds = %bb2.i.i.i.i.i.i
  tail call void @llvm.experimental.noalias.scope.decl(metadata !156)
  %7 = getelementptr inbounds nuw i8, ptr %_1, i64 24
  %_6.1.i.i.i.i.i.i.i.i = load ptr, ptr %7, align 8, !alias.scope !159, !noalias !160, !nonnull !35, !align !44, !noundef !35
  %8 = load ptr, ptr %_6.1.i.i.i.i.i.i.i.i, align 8, !invariant.load !35, !noalias !163
  %.not.i.i.i.i.i.i.i.i = icmp eq ptr %8, null
  br i1 %.not.i.i.i.i.i.i.i.i, label %bb3.i.i.i.i.i.i.i.i, label %is_not_null.i.i.i.i.i.i.i.i

is_not_null.i.i.i.i.i.i.i.i:                      ; preds = %bb2.i.i.i.i.i.i.i
  invoke void %8(ptr noundef nonnull %3)
          to label %bb3.i.i.i.i.i.i.i.i unwind label %cleanup.i.i.i.i.i.i.i.i, !noalias !163

bb3.i.i.i.i.i.i.i.i:                              ; preds = %is_not_null.i.i.i.i.i.i.i.i, %bb2.i.i.i.i.i.i.i
  %9 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i.i.i.i.i, i64 8
  %size.i.i.i.i.i.i.i.i.i = load i64, ptr %9, align 8, !range !45, !invariant.load !35, !noalias !164
  %10 = icmp eq i64 %size.i.i.i.i.i.i.i.i.i, 0
  br i1 %10, label %bb17.thread.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i.i.i.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i.i.i.i.i.i: ; preds = %bb3.i.i.i.i.i.i.i.i
  %11 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i.i.i.i.i, i64 16
  %align.i.i.i.i.i.i.i.i.i = load i64, ptr %11, align 8, !range !49, !invariant.load !35, !noalias !164
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %3, i64 noundef %size.i.i.i.i.i.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i.i.i.i.i.i.i.i.i) #20, !noalias !164
  br label %bb17.thread.i

cleanup.i.i.i.i.i.i.i.i:                          ; preds = %is_not_null.i.i.i.i.i.i.i.i
  %12 = landingpad { ptr, i32 }
          cleanup
          catch ptr null
  %13 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i.i.i.i.i, i64 8
  %size.i2.i.i.i.i.i.i.i.i = load i64, ptr %13, align 8, !range !45, !invariant.load !35, !noalias !167
  %14 = icmp eq i64 %size.i2.i.i.i.i.i.i.i.i, 0
  br i1 %14, label %cleanup.body.i.i.i.i.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i.i.i.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i.i.i.i.i.i: ; preds = %cleanup.i.i.i.i.i.i.i.i
  %15 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i.i.i.i.i, i64 16
  %align.i4.i.i.i.i.i.i.i.i = load i64, ptr %15, align 8, !range !49, !invariant.load !35, !noalias !167
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %3, i64 noundef %size.i2.i.i.i.i.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i4.i.i.i.i.i.i.i.i) #20, !noalias !167
  br label %cleanup.body.i.i.i.i.i

cleanup.body.i.i.i.i.i:                           ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i.i.i.i.i.i, %cleanup.i.i.i.i.i.i.i.i
  store i64 0, ptr %0, align 8, !alias.scope !170, !noalias !160
  %16 = extractvalue { ptr, i32 } %12, 0
; invoke std::panicking::catch_unwind::cleanup
  %17 = invoke { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr noundef %16)
          to label %bb17.i unwind label %terminate.i.i, !noalias !141

terminate.i.i:                                    ; preds = %cleanup.body.i.i.i.i.i
  %18 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #22, !noalias !141
  unreachable

bb17.thread.i:                                    ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i.i.i.i.i.i, %bb3.i.i.i.i.i.i.i.i, %bb2.i.i.i.i.i.i, %start
  store i64 0, ptr %0, align 8, !alias.scope !170, !noalias !160
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit.i

bb17.i:                                           ; preds = %cleanup.body.i.i.i.i.i
  %obj.0.i.i = extractvalue { ptr, ptr } %17, 0
  %obj.1.i.i = extractvalue { ptr, ptr } %17, 1
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %obj.1.i.i) ]
  store ptr %obj.0.i.i, ptr %_6.i, align 8, !noalias !141
  %19 = getelementptr inbounds nuw i8, ptr %_6.i, i64 8
  store ptr %obj.1.i.i, ptr %19, align 8, !noalias !141
  %.not.i = icmp eq ptr %obj.0.i.i, null
  br i1 %.not.i, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i
  call void @llvm.lifetime.start.p0(ptr nonnull %_12.i), !noalias !141
; invoke <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_all
  %20 = invoke fastcc noundef ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull %_11.i, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_58f213f5b48e0bea76ba0b429606a6b5, i64 noundef 62)
          to label %bb5.i unwind label %cleanup.i, !noalias !141

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit.i: ; preds = %bb17.i, %bb17.thread.i
  call void @llvm.lifetime.end.p0(ptr nonnull %_6.i), !noalias !141
  %21 = load ptr, ptr %_1, align 8, !alias.scope !141, !noundef !35
  %.not1.i = icmp eq ptr %21, null
  br i1 %.not1.i, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECskCv7mjBZtxC_4main.exit, label %bb9.i

cleanup.i:                                        ; preds = %bb6.i, %bb5.i, %bb4.i
  %22 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<core::result::Result<(), alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(16) %_6.i) #21
          to label %cleanup.body unwind label %terminate.i, !noalias !141

bb5.i:                                            ; preds = %bb4.i
  store ptr %20, ptr %_12.i, align 8, !noalias !141
; invoke core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(8) %_12.i)
          to label %bb6.i unwind label %cleanup.i, !noalias !141

bb6.i:                                            ; preds = %bb5.i
  call void @llvm.lifetime.end.p0(ptr nonnull %_12.i), !noalias !141
; invoke std::process::abort
  invoke void @_RNvNtCs6dJFaLZZr4u_3std7process5abort() #23
          to label %unreachable.i unwind label %cleanup.i, !noalias !141

unreachable.i:                                    ; preds = %bb6.i
  unreachable

terminate.i:                                      ; preds = %cleanup.i
  %23 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !141
  unreachable

bb9.i:                                            ; preds = %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit.i
  %_19.i = getelementptr inbounds nuw i8, ptr %21, i64 16
; invoke <std::thread::scoped::ScopeData>::decrement_num_running_threads
  invoke void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29decrement_num_running_threads(ptr noundef nonnull align 8 %_19.i, i1 noundef zeroext %unhandled_panic.sroa.0.0.i)
          to label %bb2.i4 unwind label %cleanup.body.thread

cleanup.body.thread:                              ; preds = %bb9.i
  %24 = landingpad { ptr, i32 }
          cleanup
  br label %bb2.i

cleanup.body:                                     ; preds = %cleanup.i
  %.pre = load ptr, ptr %_1, align 8, !alias.scope !171
  call void @llvm.experimental.noalias.scope.decl(metadata !171)
  %25 = icmp eq ptr %.pre, null
  br i1 %25, label %bb3, label %bb2.i

bb2.i:                                            ; preds = %cleanup.body.thread, %cleanup.body
  %eh.lpad-body16 = phi { ptr, i32 } [ %24, %cleanup.body.thread ], [ %22, %cleanup.body ]
  %26 = phi ptr [ %21, %cleanup.body.thread ], [ %.pre, %cleanup.body ]
  %_2.i.i.i = atomicrmw sub ptr %26, i64 1 release, align 8, !noalias !174
  %27 = icmp eq i64 %_2.i.i.i, 1
  br i1 %27, label %bb2.i.i.i, label %bb3

bb2.i.i.i:                                        ; preds = %bb2.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::scoped::ScopeData>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %_1)
          to label %bb3 unwind label %terminate

bb2.i4:                                           ; preds = %bb9.i
  %_2.i.i.i5 = atomicrmw sub ptr %21, i64 1 release, align 8, !noalias !179
  %28 = icmp eq i64 %_2.i.i.i5, 1
  br i1 %28, label %bb2.i.i.i6, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECskCv7mjBZtxC_4main.exit

bb2.i.i.i6:                                       ; preds = %bb2.i4
  fence acquire
; invoke <alloc::sync::Arc<std::thread::scoped::ScopeData>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %_1)
          to label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECskCv7mjBZtxC_4main.exit unwind label %cleanup1

bb3:                                              ; preds = %bb2.i, %cleanup.body, %bb2.i.i.i, %cleanup1
  %.pn = phi { ptr, i32 } [ %29, %cleanup1 ], [ %eh.lpad-body16, %bb2.i.i.i ], [ %22, %cleanup.body ], [ %eh.lpad-body16, %bb2.i ]
; invoke core::ptr::drop_glue::<core::cell::UnsafeCell<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(24) %0) #21
          to label %common.resume unwind label %terminate

cleanup1:                                         ; preds = %bb2.i.i.i6
  %29 = landingpad { ptr, i32 }
          cleanup
  br label %bb3

common.resume:                                    ; preds = %bb3
  resume { ptr, i32 } %.pn

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECskCv7mjBZtxC_4main.exit: ; preds = %bb2.i.i.i6, %bb2.i4, %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main.exit.i
  ret void

terminate:                                        ; preds = %bb2.i.i.i, %bb3
  %30 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22
  unreachable
}

; core::ptr::drop_glue::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0EB1E_(ptr noalias nofree noundef align 8 dereferenceable(56) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !186 {
start:
; invoke core::ptr::drop_glue::<std::thread::spawnhook::ChildSpawnHooks>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15ChildSpawnHooksECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(32) %_1)
          to label %bb4 unwind label %cleanup

cleanup:                                          ; preds = %start
  %0 = landingpad { ptr, i32 }
          cleanup
  %1 = getelementptr inbounds nuw i8, ptr %_1, i64 48
  tail call void @llvm.experimental.noalias.scope.decl(metadata !187)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !190)
  %_10.i.i = load ptr, ptr %1, align 8, !alias.scope !193, !nonnull !35, !noundef !35
  %_2.i.i = atomicrmw sub ptr %_10.i.i, i64 1 release, align 8, !noalias !193
  %2 = icmp eq i64 %_2.i.i, 1
  br i1 %2, label %bb2.i.i, label %bb2

bb2.i.i:                                          ; preds = %cleanup
  fence acquire
; invoke <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %1)
          to label %bb2 unwind label %terminate

bb4:                                              ; preds = %start
  %3 = getelementptr inbounds nuw i8, ptr %_1, i64 48
  tail call void @llvm.experimental.noalias.scope.decl(metadata !194)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !197)
  %_10.i.i1 = load ptr, ptr %3, align 8, !alias.scope !200, !nonnull !35, !noundef !35
  %_2.i.i2 = atomicrmw sub ptr %_10.i.i1, i64 1 release, align 8, !noalias !200
  %4 = icmp eq i64 %_2.i.i2, 1
  br i1 %4, label %bb2.i.i3, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main.exit4

bb2.i.i3:                                         ; preds = %bb4
  fence acquire
; call <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  tail call fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %3)
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main.exit4

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main.exit4: ; preds = %bb4, %bb2.i.i3
  ret void

terminate:                                        ; preds = %bb2.i.i
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22
  unreachable

bb2:                                              ; preds = %cleanup, %bb2.i.i
  resume { ptr, i32 } %0
}

; core::ptr::drop_glue::<core::io::error::Error>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !201 {
start:
  %_2.i.i = alloca [16 x i8], align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !202)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !205)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2.i.i), !noalias !208
  %_3.i.i = load ptr, ptr %_1, align 8, !alias.scope !208, !nonnull !35, !noundef !35
  %bits.i.i.i = ptrtoint ptr %_3.i.i to i64
  %_5.i.i.i = and i64 %bits.i.i.i, 3
  switch i64 %_5.i.i.i, label %default.unreachable [
    i64 2, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main.exit
    i64 3, label %bb4.i.i.i
    i64 0, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main.exit
    i64 1, label %bb2.i1.i.i
  ], !prof !71

default.unreachable:                              ; preds = %start
  unreachable

bb4.i.i.i:                                        ; preds = %start
  %0 = icmp ult ptr %_3.i.i, inttoptr (i64 188978561024 to ptr)
  %1 = and i64 %bits.i.i.i, 1095216660480
  %2 = icmp ne i64 %1, 1095216660480
  tail call void @llvm.assume(i1 %0)
  tail call void @llvm.assume(i1 %2)
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main.exit

bb2.i1.i.i:                                       ; preds = %start
  %_33.i.i.i = getelementptr i8, ptr %_3.i.i, i64 -1
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %_33.i.i.i) ]
  %3 = getelementptr inbounds nuw i8, ptr %_2.i.i, i64 8
  store ptr %_33.i.i.i, ptr %3, align 8, !alias.scope !209, !noalias !208
  store i8 3, ptr %_2.i.i, align 8, !alias.scope !209, !noalias !208
; call <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
  call void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %3), !noalias !208
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main.exit

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main.exit: ; preds = %start, %start, %bb4.i.i.i, %bb2.i1.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %_2.i.i), !noalias !208
  ret void
}

; core::ptr::drop_glue::<std::thread::lifecycle::ThreadInit>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !212 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !213)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !216)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !219)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !222)
  %_10.i.i.i.i = load ptr, ptr %_1, align 8, !alias.scope !225, !nonnull !35, !noundef !35
  %_2.i.i.i.i = atomicrmw sub ptr %_10.i.i.i.i, i64 1 release, align 8, !noalias !225
  %0 = icmp eq i64 %_2.i.i.i.i, 1
  br i1 %0, label %bb2.i.i.i.i, label %bb4

bb2.i.i.i.i:                                      ; preds = %start
  fence acquire
; invoke <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
  invoke void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %_1)
          to label %bb4 unwind label %cleanup

cleanup:                                          ; preds = %bb2.i.i.i.i
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = getelementptr inbounds nuw i8, ptr %_1, i64 8
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(16) %2) #21
          to label %common.resume unwind label %terminate

bb4:                                              ; preds = %start, %bb2.i.i.i.i
  %3 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !226)
  %4 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %_6.1.i = load ptr, ptr %4, align 8, !alias.scope !226, !nonnull !35, !align !44, !noundef !35
  %5 = load ptr, ptr %_6.1.i, align 8, !invariant.load !35, !noalias !226
  %.not.i = icmp eq ptr %5, null
  br i1 %.not.i, label %bb3.i, label %is_not_null.i

is_not_null.i:                                    ; preds = %bb4
  %_6.0.i = load ptr, ptr %3, align 8, !alias.scope !226, !nonnull !35, !noundef !35
  invoke void %5(ptr noundef nonnull %_6.0.i)
          to label %bb3.i unwind label %cleanup.i, !noalias !226

bb3.i:                                            ; preds = %is_not_null.i, %bb4
  tail call void @llvm.experimental.noalias.scope.decl(metadata !229)
  %6 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 8
  %size.i.i = load i64, ptr %6, align 8, !range !45, !invariant.load !35, !noalias !232
  %7 = icmp eq i64 %size.i.i, 0
  br i1 %7, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i: ; preds = %bb3.i
  %8 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 16
  %align.i.i = load i64, ptr %8, align 8, !range !49, !invariant.load !35, !noalias !232
  %ptr.0.i.i = load ptr, ptr %3, align 8, !alias.scope !232, !nonnull !35, !noundef !35
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.0.i.i, i64 noundef %size.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i.i) #20, !noalias !232
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit

cleanup.i:                                        ; preds = %is_not_null.i
  %9 = landingpad { ptr, i32 }
          cleanup
  %10 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 8
  %size.i2.i = load i64, ptr %10, align 8, !range !45, !invariant.load !35, !noalias !233
  %11 = icmp eq i64 %size.i2.i, 0
  br i1 %11, label %common.resume, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i: ; preds = %cleanup.i
  %12 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 16
  %align.i4.i = load i64, ptr %12, align 8, !range !49, !invariant.load !35, !noalias !233
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_6.0.i, i64 noundef %size.i2.i, i64 noundef range(i64 1, -9223372036854775807) %align.i4.i) #20, !noalias !233
  br label %common.resume

common.resume:                                    ; preds = %cleanup, %cleanup.i, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i
  %common.resume.op = phi { ptr, i32 } [ %9, %cleanup.i ], [ %9, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i ], [ %1, %cleanup ]
  resume { ptr, i32 } %common.resume.op

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main.exit: ; preds = %bb3.i, %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i
  ret void

terminate:                                        ; preds = %cleanup
  %13 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22
  unreachable
}

; core::ptr::drop_glue::<std::thread::spawnhook::ChildSpawnHooks>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15ChildSpawnHooksECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(32) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !236 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 24
; invoke <std::thread::spawnhook::SpawnHooks as core::ops::drop::Drop>::drop
  invoke void @_RNvXNtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB2_10SpawnHooksNtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %0)
          to label %bb4.i unwind label %cleanup.i

cleanup.i:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  tail call void @llvm.experimental.noalias.scope.decl(metadata !237)
  %2 = load ptr, ptr %0, align 8, !alias.scope !240, !noundef !35
  %3 = icmp eq ptr %2, null
  br i1 %3, label %cleanup.body, label %bb2.i.i

bb2.i.i:                                          ; preds = %cleanup.i
  %_2.i.i.i.i = atomicrmw sub ptr %2, i64 1 release, align 8, !noalias !243
  %4 = icmp eq i64 %_2.i.i.i.i, 1
  br i1 %4, label %bb2.i.i.i.i, label %cleanup.body

bb2.i.i.i.i:                                      ; preds = %bb2.i.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>::drop_slow
  invoke void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %0)
          to label %cleanup.body unwind label %terminate.i

bb4.i:                                            ; preds = %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !248)
  %5 = load ptr, ptr %0, align 8, !alias.scope !251, !noundef !35
  %6 = icmp eq ptr %5, null
  br i1 %6, label %bb4, label %bb2.i1.i

bb2.i1.i:                                         ; preds = %bb4.i
  %_2.i.i.i2.i = atomicrmw sub ptr %5, i64 1 release, align 8, !noalias !252
  %7 = icmp eq i64 %_2.i.i.i2.i, 1
  br i1 %7, label %bb2.i.i.i3.i, label %bb4

bb2.i.i.i3.i:                                     ; preds = %bb2.i1.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>::drop_slow
  invoke void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %0)
          to label %bb4 unwind label %cleanup

terminate.i:                                      ; preds = %bb2.i.i.i.i
  %8 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22
  unreachable

cleanup:                                          ; preds = %bb2.i.i.i3.i
  %9 = landingpad { ptr, i32 }
          cleanup
  br label %cleanup.body

cleanup.body:                                     ; preds = %cleanup.i, %bb2.i.i, %bb2.i.i.i.i, %cleanup
  %eh.lpad-body = phi { ptr, i32 } [ %9, %cleanup ], [ %1, %bb2.i.i.i.i ], [ %1, %bb2.i.i ], [ %1, %cleanup.i ]
; invoke core::ptr::drop_glue::<alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(24) %_1) #21
          to label %bb2 unwind label %terminate

bb4:                                              ; preds = %bb2.i1.i, %bb4.i, %bb2.i.i.i3.i
; call core::ptr::drop_glue::<alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
  tail call fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(24) %_1)
  ret void

terminate:                                        ; preds = %cleanup.body
  %10 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22
  unreachable

bb2:                                              ; preds = %cleanup.body
  resume { ptr, i32 } %eh.lpad-body
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskCv7mjBZtxC_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !257 {
start:
  tail call void %f(), !inline_history !258
  tail call void asm sideeffect "", "~{memory}"() #20, !srcloc !259
  ret void
}

; std::sys::backtrace::__rust_begin_short_backtrace::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}::{closure#0}, ()>
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_000uEB1Z_(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dead_on_return dereferenceable(32) %f) unnamed_addr #1 !guid !260 {
start:
  %_2.i = alloca [32 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_2.i), !noalias !261
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %_2.i, ptr noundef nonnull readonly align 8 dereferenceable(32) %f, i64 32, i1 false)
; call <std::thread::spawnhook::ChildSpawnHooks>::inherit_and_run
  call void @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB4_15ChildSpawnHooks15inherit_and_run(ptr noalias nofree noundef nonnull align 8 captures(address) dereferenceable(32) %_2.i), !noalias !261
  call void @llvm.lifetime.end.p0(ptr nonnull %_2.i), !noalias !261
  call void asm sideeffect "", "~{memory}"() #20, !srcloc !259
  ret void
}

; std::sys::backtrace::__rust_begin_short_backtrace::<main::main::{closure#0}, usize>
; Function Attrs: noinline nounwind nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNvCskCv7mjBZtxC_4main4main0jEB1b_() unnamed_addr #2 !guid !264 {
start:
  tail call void asm sideeffect "", "~{memory}"() #20, !srcloc !259
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskCv7mjBZtxC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #3 !guid !265 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !35, !noundef !35
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskCv7mjBZtxC_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCskCv7mjBZtxC_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #3 personality ptr @rust_eh_personality !guid !266 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !35, !noundef !35
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECskCv7mjBZtxC_4main(ptr noundef nonnull readonly %0), !noalias !267
  ret i32 0
}

; <std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNSNvYNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableB17_(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #3 personality ptr @rust_eh_personality !guid !270 {
start:
  %f.i.i = alloca [48 x i8], align 8
  %_x.i = alloca [8 x i8], align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !271)
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 32
  %f.0.i = load ptr, ptr %0, align 8, !alias.scope !271, !nonnull !35, !noundef !35
  %1 = getelementptr inbounds nuw i8, ptr %_1, i64 40
  %f.1.i = load i64, ptr %1, align 8, !alias.scope !271, !noundef !35
  %_4.sroa.0.sroa.0.0.copyload.i = load i64, ptr %_1, align 8, !alias.scope !271
  %_4.sroa.0.sroa.4.0._1.sroa_idx.i = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_4.sroa.0.sroa.4.0.copyload.i = load ptr, ptr %_4.sroa.0.sroa.4.0._1.sroa_idx.i, align 8, !alias.scope !271
  %_4.sroa.0.sroa.5.0._1.sroa_idx.i = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %data.sroa.10.0.f.i.sroa_idx.i = getelementptr inbounds nuw i8, ptr %f.i.i, i64 16
  call void @llvm.lifetime.start.p0(ptr nonnull %f.i.i), !noalias !271
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %data.sroa.10.0.f.i.sroa_idx.i, ptr noundef nonnull readonly align 8 dereferenceable(16) %_4.sroa.0.sroa.5.0._1.sroa_idx.i, i64 16, i1 false)
  store i64 %_4.sroa.0.sroa.0.0.copyload.i, ptr %f.i.i, align 8, !noalias !271
  %data.sroa.8.0.f.i.sroa_idx.i = getelementptr inbounds nuw i8, ptr %f.i.i, i64 8
  store ptr %_4.sroa.0.sroa.4.0.copyload.i, ptr %data.sroa.8.0.f.i.sroa_idx.i, align 8, !noalias !271
  %data.sroa.1017.0.f.i.sroa_idx.i = getelementptr inbounds nuw i8, ptr %f.i.i, i64 32
  store ptr %f.0.i, ptr %data.sroa.1017.0.f.i.sroa_idx.i, align 8, !noalias !271
  %data.sroa.11.0.f.i.sroa_idx.i = getelementptr inbounds nuw i8, ptr %f.i.i, i64 40
  store i64 %f.1.i, ptr %data.sroa.11.0.f.i.sroa_idx.i, align 8, !noalias !271
; invoke std::sys::backtrace::__rust_begin_short_backtrace::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}::{closure#0}, ()>
  invoke fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_000uEB1Z_(ptr noalias nofree noundef nonnull readonly align 8 captures(address) dereferenceable(48) %f.i.i)
          to label %6 unwind label %catch.i.i, !noalias !271

catch.i.i:                                        ; preds = %start
  %2 = landingpad { ptr, i32 }
          catch ptr null
  %3 = extractvalue { ptr, i32 } %2, 0
; invoke std::panicking::catch_unwind::cleanup
  %4 = invoke { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr noundef %3)
          to label %7 unwind label %terminate.i.i, !noalias !271

terminate.i.i:                                    ; preds = %catch.i.i
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #22, !noalias !271
  unreachable

6:                                                ; preds = %start
; call std::sys::backtrace::__rust_begin_short_backtrace::<main::main::{closure#0}, usize>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNvCskCv7mjBZtxC_4main4main0jEB1b_()
  call void @llvm.lifetime.end.p0(ptr nonnull %f.i.i), !noalias !271
  br label %9

7:                                                ; preds = %catch.i.i
  %obj.0.i.i = extractvalue { ptr, ptr } %4, 0
  %obj.1.i.i = extractvalue { ptr, ptr } %4, 1
  %8 = ptrtoint ptr %obj.1.i.i to i64
  br label %9

9:                                                ; preds = %7, %6
  %10 = phi i64 [ %8, %7 ], [ %f.1.i, %6 ]
  %11 = phi ptr [ %obj.0.i.i, %7 ], [ null, %6 ]
  %12 = getelementptr inbounds nuw i8, ptr %_1, i64 48
  %_20.i = load ptr, ptr %12, align 8, !alias.scope !271, !nonnull !35, !noundef !35
  %_21.i = getelementptr inbounds nuw i8, ptr %_20.i, i64 24
  tail call void @llvm.experimental.noalias.scope.decl(metadata !274)
  %_2.i.i = load i64, ptr %_21.i, align 8, !range !34, !alias.scope !274, !noalias !271, !noundef !35
  %13 = icmp eq i64 %_2.i.i, 0
  br i1 %13, label %bb1.i, label %bb2.i.i

bb2.i.i:                                          ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %_20.i, i64 32
  tail call void @llvm.experimental.noalias.scope.decl(metadata !277)
  %15 = load ptr, ptr %14, align 8, !alias.scope !280, !noalias !271, !noundef !35
  %16 = icmp eq ptr %15, null
  br i1 %16, label %bb1.i, label %bb2.i.i.i

bb2.i.i.i:                                        ; preds = %bb2.i.i
  tail call void @llvm.experimental.noalias.scope.decl(metadata !281)
  %17 = getelementptr inbounds nuw i8, ptr %_20.i, i64 40
  %_6.1.i.i.i.i = load ptr, ptr %17, align 8, !alias.scope !284, !noalias !271, !nonnull !35, !align !44, !noundef !35
  %18 = load ptr, ptr %_6.1.i.i.i.i, align 8, !invariant.load !35, !noalias !285
  %.not.i.i.i.i = icmp eq ptr %18, null
  br i1 %.not.i.i.i.i, label %bb3.i.i.i.i, label %is_not_null.i.i.i.i

is_not_null.i.i.i.i:                              ; preds = %bb2.i.i.i
  invoke void %18(ptr noundef nonnull %15)
          to label %bb3.i.i.i.i unwind label %cleanup.i.i.i.i, !noalias !285

bb3.i.i.i.i:                                      ; preds = %is_not_null.i.i.i.i, %bb2.i.i.i
  %19 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i, i64 8
  %size.i.i.i.i.i = load i64, ptr %19, align 8, !range !45, !invariant.load !35, !noalias !286
  %20 = icmp eq i64 %size.i.i.i.i.i, 0
  br i1 %20, label %bb1.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i.i: ; preds = %bb3.i.i.i.i
  %21 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i, i64 16
  %align.i.i.i.i.i = load i64, ptr %21, align 8, !range !49, !invariant.load !35, !noalias !286
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %15, i64 noundef %size.i.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i.i.i.i.i) #20, !noalias !286
  br label %bb1.i

cleanup.i.i.i.i:                                  ; preds = %is_not_null.i.i.i.i
  %22 = landingpad { ptr, i32 }
          cleanup
  %23 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i, i64 8
  %size.i2.i.i.i.i = load i64, ptr %23, align 8, !range !45, !invariant.load !35, !noalias !289
  %24 = icmp eq i64 %size.i2.i.i.i.i, 0
  br i1 %24, label %bb5.i, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i.i

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i.i: ; preds = %cleanup.i.i.i.i
  %25 = getelementptr inbounds nuw i8, ptr %_6.1.i.i.i.i, i64 16
  %align.i4.i.i.i.i = load i64, ptr %25, align 8, !range !49, !invariant.load !35, !noalias !289
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %15, i64 noundef %size.i2.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) %align.i4.i.i.i.i) #20, !noalias !289
  br label %bb5.i

bb1.i:                                            ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i.i.i.i.i, %bb3.i.i.i.i, %bb2.i.i, %9
  store i64 1, ptr %_21.i, align 8, !noalias !271
  %_5.sroa.5.0._21.sroa_idx.i = getelementptr inbounds nuw i8, ptr %_20.i, i64 32
  store ptr %11, ptr %_5.sroa.5.0._21.sroa_idx.i, align 8, !noalias !271
  %_5.sroa.6.0._21.sroa_idx.i = getelementptr inbounds nuw i8, ptr %_20.i, i64 40
  store i64 %10, ptr %_5.sroa.6.0._21.sroa_idx.i, align 8, !noalias !271
  call void @llvm.lifetime.start.p0(ptr nonnull %_x.i), !noalias !271
  store ptr %_20.i, ptr %_x.i, align 8, !noalias !271
  %_2.i.i.i = atomicrmw sub ptr %_20.i, i64 1 release, align 8, !noalias !292
  %26 = icmp eq i64 %_2.i.i.i, 1
  br i1 %26, label %bb2.i.i8.i, label %_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0B12_.exit

bb2.i.i8.i:                                       ; preds = %bb1.i
  fence acquire
; call <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  call fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %_x.i), !noalias !271
  br label %_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0B12_.exit

bb3.i:                                            ; preds = %bb2.i.i11.i, %bb5.i
  resume { ptr, i32 } %22

bb5.i:                                            ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocate.exit.i3.i.i.i.i, %cleanup.i.i.i.i
  store i64 1, ptr %_21.i, align 8, !noalias !271
  store ptr %11, ptr %14, align 8, !noalias !271
  store i64 %10, ptr %17, align 8, !noalias !271
  %_2.i.i10.i = atomicrmw sub ptr %_20.i, i64 1 release, align 8, !noalias !297
  %27 = icmp eq i64 %_2.i.i10.i, 1
  br i1 %27, label %bb2.i.i11.i, label %bb3.i

bb2.i.i11.i:                                      ; preds = %bb5.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %12)
          to label %bb3.i unwind label %terminate.i

terminate.i:                                      ; preds = %bb2.i.i11.i
  %28 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !271
  unreachable

_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0B12_.exit: ; preds = %bb1.i, %bb2.i.i8.i
  call void @llvm.lifetime.end.p0(ptr nonnull %_x.i), !noalias !271
  ret void
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCskCv7mjBZtxC_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !302 {
bb30.i.i:
  %e.i2 = alloca [8 x i8], align 8
  %self1.i.i.i.i = alloca [24 x i8], align 8
  %self1.i.i.i = alloca [24 x i8], align 8
  %_51.i.i = alloca [48 x i8], align 8
  %_33.i.i = alloca [24 x i8], align 8
  %_30.i.i = alloca [56 x i8], align 8
  %rust_start.i.i = alloca [56 x i8], align 8
  %my_packet.i.i = alloca [8 x i8], align 8
  %hooks.i.i = alloca [32 x i8], align 8
  %thread.i.i = alloca [8 x i8], align 8
  %e.i = alloca [16 x i8], align 8
  %_30 = alloca [24 x i8], align 8
  %_16 = alloca [48 x i8], align 8
  %args = alloca [32 x i8], align 8
  %_8 = alloca [8 x i8], align 8
  %_2 = alloca [8 x i8], align 8
  %s = alloca [16 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %s)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i64 1, ptr %_2, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #20, !srcloc !259
  %0 = load i64, ptr %_2, align 8, !noundef !35
  %1 = call { ptr, i64 } @pick_greeting(i64 noundef %0)
  %2 = extractvalue { ptr, i64 } %1, 0
  %3 = extractvalue { ptr, i64 } %1, 1
  store ptr %2, ptr %s, align 8
  %4 = getelementptr inbounds nuw i8, ptr %s, i64 8
  store i64 %3, ptr %4, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %_16)
  %5 = getelementptr inbounds nuw i8, ptr %_16, i64 16
  store i64 -1, ptr %5, align 8
  store i64 0, ptr %_16, align 8
  %6 = getelementptr inbounds nuw i8, ptr %_16, i64 40
  store i8 0, ptr %6, align 8
  %7 = load atomic i64, ptr @_RNvNCNvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_unchecked03MIN monotonic, align 8, !noalias !303
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %bb2.i25.i.i, label %bb1.i.i.i

bb2.i25.i.i:                                      ; preds = %bb30.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %self1.i.i.i), !noalias !303
; call std::sys::env::unix::getenv
  call void @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys3env4unix6getenv(ptr noalias nofree noundef nonnull sret([24 x i8]) align 8 captures(none) dereferenceable(24) %self1.i.i.i, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_7a0078e56453c84a4274ce689b2bb39a, i64 noundef 14), !noalias !312
  %9 = load i64, ptr %self1.i.i.i, align 8, !range !313, !noalias !303, !noundef !35
  %.not.i.i.i = icmp eq i64 %9, -1
  br i1 %.not.i.i.i, label %bb10.i.i.i, label %bb8.i.i.i

bb1.i.i.i:                                        ; preds = %bb30.i.i
  %10 = add i64 %7, -1
  br label %bb29.i.i

bb8.i.i.i:                                        ; preds = %bb2.i25.i.i
  %x.sroa.4.0.self1.sroa_idx.i.i.i = getelementptr inbounds nuw i8, ptr %self1.i.i.i, i64 8
  %x.sroa.4.0.copyload.i.i.i = load ptr, ptr %x.sroa.4.0.self1.sroa_idx.i.i.i, align 8, !noalias !303, !nonnull !35, !noundef !35
  %x.sroa.5.0.self1.sroa_idx.i.i.i = getelementptr inbounds nuw i8, ptr %self1.i.i.i, i64 16
  %x.sroa.5.0.copyload.i.i.i = load i64, ptr %x.sroa.5.0.self1.sroa_idx.i.i.i, align 8, !noalias !303
  call void @llvm.lifetime.start.p0(ptr nonnull %self1.i.i.i.i), !noalias !314
; invoke core::str::converts::from_utf8
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core3str8converts9from_utf8(ptr noalias nofree noundef nonnull sret([24 x i8]) align 8 captures(none) dereferenceable(24) %self1.i.i.i.i, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %x.sroa.4.0.copyload.i.i.i, i64 noundef %x.sroa.5.0.copyload.i.i.i)
          to label %bb4.i.i.i.i unwind label %cleanup.i.i.i.i, !noalias !317

cleanup.i.i.i.i:                                  ; preds = %bb8.i.i.i
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = icmp eq i64 %9, 0
  br i1 %12, label %common.resume, label %bb2.i.i.i2.i.i.i.i.i.i.i

bb2.i.i.i2.i.i.i.i.i.i.i:                         ; preds = %cleanup.i.i.i.i
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %x.sroa.4.0.copyload.i.i.i, i64 noundef %9, i64 noundef range(i64 1, -9223372036854775807) 1) #20, !noalias !318
  br label %common.resume

bb4.i.i.i.i:                                      ; preds = %bb8.i.i.i
  %_16.i.i.i.i = load i64, ptr %self1.i.i.i.i, align 8, !range !34, !noalias !314, !noundef !35
  %13 = trunc nuw i64 %_16.i.i.i.i to i1
  br i1 %13, label %bb6.i.i.i.i, label %bb7.i.i.i.i

bb6.i.i.i.i:                                      ; preds = %bb4.i.i.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %self1.i.i.i.i), !noalias !314
  br label %bb8.i.i.i.i

bb7.i.i.i.i:                                      ; preds = %bb4.i.i.i.i
  %14 = getelementptr inbounds nuw i8, ptr %self1.i.i.i.i, i64 8
  %x.0.i.i.i.i = load ptr, ptr %14, align 8, !noalias !314, !nonnull !35, !noundef !35
  %15 = getelementptr inbounds nuw i8, ptr %self1.i.i.i.i, i64 16
  %x.1.i.i.i.i = load i64, ptr %15, align 8, !noalias !314, !noundef !35
  call void @llvm.lifetime.end.p0(ptr nonnull %self1.i.i.i.i), !noalias !314
  switch i64 %x.1.i.i.i.i, label %bb9thread-pre-split.i.i.i.i.i [
    i64 0, label %bb8.i.i.i.i
    i64 1, label %bb7.i.i.i.i.i
  ]

bb7.i.i.i.i.i:                                    ; preds = %bb7.i.i.i.i
  %16 = load i8, ptr %x.0.i.i.i.i, align 1, !alias.scope !331, !noalias !334, !noundef !35
  switch i8 %16, label %bb9.i.i.i.i.i [
    i8 43, label %bb8.i.i.i.i
    i8 45, label %bb8.i.i.i.i
  ]

bb9thread-pre-split.i.i.i.i.i:                    ; preds = %bb7.i.i.i.i
  %.pr.i.i.i.i.i = load i8, ptr %x.0.i.i.i.i, align 1, !alias.scope !331, !noalias !334
  br label %bb9.i.i.i.i.i

bb9.i.i.i.i.i:                                    ; preds = %bb9thread-pre-split.i.i.i.i.i, %bb7.i.i.i.i.i
  %17 = phi i8 [ %.pr.i.i.i.i.i, %bb9thread-pre-split.i.i.i.i.i ], [ %16, %bb7.i.i.i.i.i ]
  %cond.i.i.i.i.i = icmp eq i8 %17, 43
  %rest.1.i.i.i.i.i = sext i1 %cond.i.i.i.i.i to i64
  %src.sroa.15.0.i.i.i.i.i = add nsw i64 %x.1.i.i.i.i, %rest.1.i.i.i.i.i
  %src.sroa.0.0.idx.i.i.i.i.i = zext i1 %cond.i.i.i.i.i to i64
  %src.sroa.0.0.i.i.i.i.i = getelementptr inbounds nuw i8, ptr %x.0.i.i.i.i, i64 %src.sroa.0.0.idx.i.i.i.i.i
  %_10.i.i.i.i.i = icmp samesign ult i64 %src.sroa.15.0.i.i.i.i.i, 17
  br i1 %_10.i.i.i.i.i, label %bb15.preheader.i.i.i.i.i, label %bb23.i.i.i.i.i

bb15.preheader.i.i.i.i.i:                         ; preds = %bb9.i.i.i.i.i
  %_13.not58.i.i.i.i.i = icmp eq i64 %src.sroa.15.0.i.i.i.i.i, 0
  br i1 %_13.not58.i.i.i.i.i, label %bb8.i.i.i.i, label %bb16.i.i.i.i.i

bb22.i.i.i.i.i:                                   ; preds = %bb34.i.i.i.i.i
  %rest.01.i.i.i.i.i = getelementptr inbounds nuw i8, ptr %src.sroa.0.1.i.i.i.i.i34, i64 1
  %rest.12.i.i.i.i.i = add nsw i64 %src.sroa.15.1.i.i.i.i.i33, -1
  %_34.not.i.not.i.i.i.i = icmp eq i64 %rest.12.i.i.i.i.i, 0
  br i1 %_34.not.i.not.i.i.i.i, label %bb8.i.i.i.i, label %bb23.i.i.i.i.i

bb23.i.i.i.i.i:                                   ; preds = %bb9.i.i.i.i.i, %bb22.i.i.i.i.i
  %src.sroa.0.1.i.i.i.i.i34 = phi ptr [ %rest.01.i.i.i.i.i, %bb22.i.i.i.i.i ], [ %src.sroa.0.0.i.i.i.i.i, %bb9.i.i.i.i.i ]
  %src.sroa.15.1.i.i.i.i.i33 = phi i64 [ %rest.12.i.i.i.i.i, %bb22.i.i.i.i.i ], [ %src.sroa.15.0.i.i.i.i.i, %bb9.i.i.i.i.i ]
  %result.sroa.0.0.i.i.i.i.i32 = phi i64 [ %_70.0.i.i.i.i.i, %bb22.i.i.i.i.i ], [ 0, %bb9.i.i.i.i.i ]
  %18 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %result.sroa.0.0.i.i.i.i.i32, i64 10)
  %_64.1.i.i.i.i.i = extractvalue { i64, i1 } %18, 1
  br i1 %_64.1.i.i.i.i.i, label %bb8.i.i.i.i, label %bb34.i.i.i.i.i, !prof !336

bb34.i.i.i.i.i:                                   ; preds = %bb23.i.i.i.i.i
  %_64.0.i.i.i.i.i = extractvalue { i64, i1 } %18, 0
  %19 = load i8, ptr %src.sroa.0.1.i.i.i.i.i34, align 1, !alias.scope !331, !noalias !334, !noundef !35
  %20 = zext i8 %19 to i32
  %21 = add nsw i32 %20, -48
  %_14.i.i.i.i.i.i = icmp ugt i32 %21, 9
  %22 = zext nneg i32 %21 to i64
  %_70.0.i.i.i.i.i = add i64 %_64.0.i.i.i.i.i, %22
  %_70.1.i.i.i.i.i = icmp ult i64 %_70.0.i.i.i.i.i, %_64.0.i.i.i.i.i
  %or.cond.i.i.i.i = select i1 %_14.i.i.i.i.i.i, i1 true, i1 %_70.1.i.i.i.i.i, !prof !337
  br i1 %or.cond.i.i.i.i, label %bb8.i.i.i.i, label %bb22.i.i.i.i.i, !prof !337

bb16.i.i.i.i.i:                                   ; preds = %bb15.preheader.i.i.i.i.i, %bb20.i.i.i.i.i
  %src.sroa.0.261.i.i.i.i.i = phi ptr [ %rest.05.i.i.i.i.i, %bb20.i.i.i.i.i ], [ %src.sroa.0.0.i.i.i.i.i, %bb15.preheader.i.i.i.i.i ]
  %src.sroa.15.260.i.i.i.i.i = phi i64 [ %rest.16.i.i.i.i.i, %bb20.i.i.i.i.i ], [ %src.sroa.15.0.i.i.i.i.i, %bb15.preheader.i.i.i.i.i ]
  %result.sroa.0.259.i.i.i.i.i = phi i64 [ %_23.i.i.i.i.i, %bb20.i.i.i.i.i ], [ 0, %bb15.preheader.i.i.i.i.i ]
  %_20.i.i.i.i.i = load i8, ptr %src.sroa.0.261.i.i.i.i.i, align 1, !alias.scope !331, !noalias !334, !noundef !35
  %_19.i.i.i.i.i = zext i8 %_20.i.i.i.i.i to i32
  %23 = add nsw i32 %_19.i.i.i.i.i, -48
  %_14.i48.i.i.i.i.i = icmp ugt i32 %23, 9
  br i1 %_14.i48.i.i.i.i.i, label %bb8.i.i.i.i, label %bb20.i.i.i.i.i

bb20.i.i.i.i.i:                                   ; preds = %bb16.i.i.i.i.i
  %_16.i.i.i.i.i = mul i64 %result.sroa.0.259.i.i.i.i.i, 10
  %rest.16.i.i.i.i.i = add nsw i64 %src.sroa.15.260.i.i.i.i.i, -1
  %rest.05.i.i.i.i.i = getelementptr inbounds nuw i8, ptr %src.sroa.0.261.i.i.i.i.i, i64 1
  %rhs9.i.i.i.i.i = zext nneg i32 %23 to i64
  %_23.i.i.i.i.i = add i64 %_16.i.i.i.i.i, %rhs9.i.i.i.i.i
  %_13.not.i.i.i.i.i = icmp eq i64 %rest.16.i.i.i.i.i, 0
  br i1 %_13.not.i.i.i.i.i, label %bb8.i.i.i.i, label %bb16.i.i.i.i.i

bb8.i.i.i.i:                                      ; preds = %bb34.i.i.i.i.i, %bb23.i.i.i.i.i, %bb22.i.i.i.i.i, %bb20.i.i.i.i.i, %bb16.i.i.i.i.i, %bb15.preheader.i.i.i.i.i, %bb7.i.i.i.i.i, %bb7.i.i.i.i.i, %bb7.i.i.i.i, %bb6.i.i.i.i
  %_0.sroa.0.1.i.i.i.i = phi i64 [ 2097152, %bb6.i.i.i.i ], [ 0, %bb15.preheader.i.i.i.i.i ], [ 2097152, %bb7.i.i.i.i.i ], [ 2097152, %bb7.i.i.i.i ], [ 2097152, %bb7.i.i.i.i.i ], [ %_23.i.i.i.i.i, %bb20.i.i.i.i.i ], [ 2097152, %bb16.i.i.i.i.i ], [ 2097152, %bb34.i.i.i.i.i ], [ 2097152, %bb23.i.i.i.i.i ], [ %_70.0.i.i.i.i.i, %bb22.i.i.i.i.i ]
  %24 = icmp eq i64 %9, 0
  br i1 %24, label %bb10.i.i.i, label %bb2.i.i.i2.i.i.i6.i.i.i.i

bb2.i.i.i2.i.i.i6.i.i.i.i:                        ; preds = %bb8.i.i.i.i
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %x.sroa.4.0.copyload.i.i.i, i64 noundef %9, i64 noundef range(i64 1, -9223372036854775807) 1) #20, !noalias !338
  br label %bb10.i.i.i

bb10.i.i.i:                                       ; preds = %bb2.i.i.i2.i.i.i6.i.i.i.i, %bb8.i.i.i.i, %bb2.i25.i.i
  %amt.sroa.0.0.i.i.i = phi i64 [ %_0.sroa.0.1.i.i.i.i, %bb2.i.i.i2.i.i.i6.i.i.i.i ], [ %_0.sroa.0.1.i.i.i.i, %bb8.i.i.i.i ], [ 2097152, %bb2.i25.i.i ]
  call void @llvm.lifetime.end.p0(ptr nonnull %self1.i.i.i), !noalias !303
  %val.i.i.i = add i64 %amt.sroa.0.0.i.i.i, 1
  store atomic i64 %val.i.i.i, ptr @_RNvNCNvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_unchecked03MIN monotonic, align 8, !noalias !303
  br label %bb29.i.i

bb29.i.i:                                         ; preds = %bb10.i.i.i, %bb1.i.i.i
  %stack_size1.sroa.0.0.i.i = phi i64 [ %10, %bb1.i.i.i ], [ %amt.sroa.0.0.i.i.i, %bb10.i.i.i ]
; call <std::thread::id::ThreadId>::new
  %id.i.i = call noundef i64 @_RNvMNtNtCs6dJFaLZZr4u_3std6thread2idNtB2_8ThreadId3new(), !noalias !312
  call void @llvm.lifetime.start.p0(ptr nonnull %thread.i.i), !noalias !303
; call <std::thread::thread::Thread>::new
  %25 = call noundef nonnull ptr @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread6threadNtB4_6Thread3new(i64 noundef %id.i.i, ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(24) %5), !noalias !351
  store ptr %25, ptr %thread.i.i, align 8, !noalias !303
  call void @llvm.lifetime.start.p0(ptr nonnull %hooks.i.i), !noalias !303
; invoke std::thread::spawnhook::run_spawn_hooks
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15run_spawn_hooks(ptr noalias nofree noundef nonnull sret([32 x i8]) align 8 captures(none) dereferenceable(32) %hooks.i.i, ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(8) %thread.i.i)
          to label %bb5.i.i unwind label %cleanup2.i.i, !noalias !312

bb17.i.i:                                         ; preds = %bb23.i.i, %bb2.i.i45.i.i, %bb16.i.i, %bb24.i.i, %cleanup2.i.i
  %.pn.pn.i.i = phi { ptr, i32 } [ %32, %bb23.i.i ], [ %34, %bb24.i.i ], [ %27, %cleanup2.i.i ], [ %eh.lpad-body1761.i.i, %bb16.i.i ], [ %eh.lpad-body1761.i.i, %bb2.i.i45.i.i ]
  call void @llvm.experimental.noalias.scope.decl(metadata !352)
  call void @llvm.experimental.noalias.scope.decl(metadata !355)
  call void @llvm.experimental.noalias.scope.decl(metadata !358)
  call void @llvm.experimental.noalias.scope.decl(metadata !361)
  %_10.i.i.i.i.i.i = load ptr, ptr %thread.i.i, align 8, !alias.scope !364, !noalias !303, !nonnull !35, !noundef !35
  %_2.i.i.i.i.i.i = atomicrmw sub ptr %_10.i.i.i.i.i.i, i64 1 release, align 8, !noalias !365
  %26 = icmp eq i64 %_2.i.i.i.i.i.i, 1
  br i1 %26, label %bb2.i.i.i.i.i.i, label %common.resume

bb2.i.i.i.i.i.i:                                  ; preds = %bb17.i.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
  invoke void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %thread.i.i)
          to label %common.resume unwind label %terminate.i.i, !noalias !366

cleanup2.i.i:                                     ; preds = %bb29.i.i
  %27 = landingpad { ptr, i32 }
          cleanup
  br label %bb17.i.i

bb5.i.i:                                          ; preds = %bb29.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %my_packet.i.i), !noalias !303
  call void @llvm.lifetime.start.p0(ptr nonnull %_51.i.i), !noalias !303
  store i64 1, ptr %_51.i.i, align 8, !noalias !303
  %28 = getelementptr inbounds nuw i8, ptr %_51.i.i, i64 8
  store i64 1, ptr %28, align 8, !noalias !303
  %29 = getelementptr inbounds nuw i8, ptr %_51.i.i, i64 16
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %29, i8 0, i64 16, i1 false), !noalias !303
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #20, !noalias !367
; call __rustc::__rust_alloc
  %30 = call noundef align 8 dereferenceable_or_null(48) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef range(i64 24, 57) 48, i64 noundef 8) #20, !noalias !367
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bb2.i28.i.i, label %bb33.i.i, !prof !336

bb2.i28.i.i:                                      ; preds = %bb5.i.i
; invoke alloc::alloc::handle_alloc_error
  invoke void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 noundef 8, i64 noundef 48) #23
          to label %.noexc29.i.i unwind label %cleanup.i.i.i, !noalias !312

.noexc29.i.i:                                     ; preds = %bb2.i28.i.i
  unreachable

cleanup.i.i.i:                                    ; preds = %bb2.i28.i.i
  %32 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<std::thread::lifecycle::Packet<usize>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(32) %29)
          to label %bb23.i.i unwind label %terminate.i.i.i, !noalias !312

terminate.i.i.i:                                  ; preds = %cleanup.i.i.i
  %33 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !312
  unreachable

bb24.i.i:                                         ; preds = %bb2.i.i.i.i
  %34 = landingpad { ptr, i32 }
          cleanup
  br label %bb17.i.i

bb33.i.i:                                         ; preds = %bb5.i.i
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %30, ptr noundef nonnull align 8 dereferenceable(48) %_51.i.i, i64 48, i1 false), !noalias !312
  call void @llvm.lifetime.end.p0(ptr nonnull %_51.i.i), !noalias !303
  store ptr %30, ptr %my_packet.i.i, align 8, !noalias !303
  %old_size.i.i = atomicrmw add ptr %30, i64 1 monotonic, align 8, !noalias !312
  %_61.i.i = icmp slt i64 %old_size.i.i, 0
  br i1 %_61.i.i, label %bb37.i.i, label %bb38.i.i

bb38.i.i:                                         ; preds = %bb33.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %rust_start.i.i), !noalias !303
  %35 = getelementptr inbounds nuw i8, ptr %rust_start.i.i, i64 32
  store ptr %2, ptr %35, align 8, !noalias !303
  %36 = getelementptr inbounds nuw i8, ptr %rust_start.i.i, i64 40
  store i64 %3, ptr %36, align 8, !noalias !303
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %rust_start.i.i, ptr noundef nonnull align 8 dereferenceable(32) %hooks.i.i, i64 32, i1 false), !noalias !303
  %37 = getelementptr inbounds nuw i8, ptr %rust_start.i.i, i64 48
  store ptr %30, ptr %37, align 8, !noalias !303
  %38 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %39 = load ptr, ptr %38, align 8, !noalias !366, !noundef !35
  %.not.i.i = icmp eq ptr %39, null
  br i1 %.not.i.i, label %bb8.i.i, label %bb6.i.i

bb37.i.i:                                         ; preds = %bb33.i.i
  call void @llvm.trap()
  unreachable

bb6.i.i:                                          ; preds = %bb38.i.i
  %_26.i.i = getelementptr inbounds nuw i8, ptr %39, i64 16
; invoke <std::thread::scoped::ScopeData>::increment_num_running_threads
  invoke void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29increment_num_running_threads(ptr noundef nonnull align 8 %_26.i.i)
          to label %bb8.i.i unwind label %bb21.i.i, !noalias !366

bb8.i.i:                                          ; preds = %bb6.i.i, %bb38.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %_30.i.i), !noalias !303
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %_30.i.i, ptr noundef nonnull align 8 dereferenceable(56) %rust_start.i.i, i64 56, i1 false), !noalias !303
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #20, !noalias !370
; call __rustc::__rust_alloc
  %40 = call noundef align 8 dereferenceable_or_null(56) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef range(i64 24, 57) 56, i64 noundef 8) #20, !noalias !370
  %41 = icmp eq ptr %40, null
  br i1 %41, label %bb2.i31.i.i, label %bb9.i.i, !prof !336

bb2.i31.i.i:                                      ; preds = %bb8.i.i
; invoke alloc::alloc::handle_alloc_error
  invoke void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 noundef 8, i64 noundef 56) #23
          to label %.noexc32.i.i unwind label %cleanup.i14.i.i, !noalias !366

.noexc32.i.i:                                     ; preds = %bb2.i31.i.i
  unreachable

cleanup.i14.i.i:                                  ; preds = %bb2.i31.i.i
  %42 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0EB1E_(ptr noalias nofree noundef nonnull align 8 dereferenceable(56) %_30.i.i) #21
          to label %bb16.i.i unwind label %terminate.i15.i.i, !noalias !366

terminate.i15.i.i:                                ; preds = %cleanup.i14.i.i
  %43 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !366
  unreachable

cleanup4.body.i.i:                                ; preds = %bb10.i.i
  %44 = landingpad { ptr, i32 }
          cleanup
  br label %bb16.i.i

bb9.i.i:                                          ; preds = %bb8.i.i
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %40, ptr noundef nonnull align 8 dereferenceable(56) %rust_start.i.i, i64 56, i1 false), !noalias !366
  call void @llvm.lifetime.end.p0(ptr nonnull %_30.i.i), !noalias !303
  call void @llvm.lifetime.start.p0(ptr nonnull %_33.i.i), !noalias !303
  %_90.i.i = load ptr, ptr %thread.i.i, align 8, !noalias !303, !nonnull !35, !noundef !35
  %old_size5.i.i = atomicrmw add ptr %_90.i.i, i64 1 monotonic, align 8, !noalias !366
  %_85.i.i = icmp slt i64 %old_size5.i.i, 0
  br i1 %_85.i.i, label %bb43.i.i, label %bb44.i.i

bb44.i.i:                                         ; preds = %bb9.i.i
  %ptr6.i.i = load ptr, ptr %thread.i.i, align 8, !noalias !303, !nonnull !35, !noundef !35
  store ptr %ptr6.i.i, ptr %_33.i.i, align 8, !noalias !303
  %45 = getelementptr inbounds nuw i8, ptr %_33.i.i, i64 8
  store ptr %40, ptr %45, align 8, !noalias !303
  %46 = getelementptr inbounds nuw i8, ptr %_33.i.i, i64 16
  store ptr @vtable.1, ptr %46, align 8, !noalias !303
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #20, !noalias !373
; call __rustc::__rust_alloc
  %47 = call noundef align 8 dereferenceable_or_null(24) ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef range(i64 24, 57) 24, i64 noundef 8) #20, !noalias !373
  %48 = icmp eq ptr %47, null
  br i1 %48, label %bb2.i34.i.i, label %bb10.i.i, !prof !336

bb2.i34.i.i:                                      ; preds = %bb44.i.i
; invoke alloc::alloc::handle_alloc_error
  invoke void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 noundef 8, i64 noundef 24) #23
          to label %.noexc35.i.i unwind label %cleanup.i19.i.i, !noalias !366

.noexc35.i.i:                                     ; preds = %bb2.i34.i.i
  unreachable

cleanup.i19.i.i:                                  ; preds = %bb2.i34.i.i
  %49 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<std::thread::lifecycle::ThreadInit>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %_33.i.i) #21
          to label %bb16.i.i unwind label %terminate.i20.i.i, !noalias !366

terminate.i20.i.i:                                ; preds = %cleanup.i19.i.i
  %50 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !366
  unreachable

bb43.i.i:                                         ; preds = %bb9.i.i
  call void @llvm.trap()
  unreachable

bb10.i.i:                                         ; preds = %bb44.i.i
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %47, ptr noundef nonnull align 8 dereferenceable(24) %_33.i.i, i64 24, i1 false), !noalias !366
  call void @llvm.lifetime.end.p0(ptr nonnull %_33.i.i), !noalias !303
; invoke <std::sys::thread::unix::Thread>::new
  %51 = invoke { i64, ptr } @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread3new(i64 noundef %stack_size1.sroa.0.0.i.i, ptr noalias noundef nonnull align 8 %47)
          to label %bb11.i.i unwind label %cleanup4.body.i.i, !noalias !366

bb11.i.i:                                         ; preds = %bb10.i.i
  %52 = extractvalue { i64, ptr } %51, 0
  %53 = extractvalue { i64, ptr } %51, 1
  %54 = trunc nuw i64 %52 to i1
  br i1 %54, label %bb46.i.i, label %_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCskCv7mjBZtxC_4main.exit

bb46.i.i:                                         ; preds = %bb11.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %rust_start.i.i), !noalias !303
  %_2.i.i.i.i = atomicrmw sub ptr %30, i64 1 release, align 8, !noalias !376
  %55 = icmp eq i64 %_2.i.i.i.i, 1
  br i1 %55, label %bb2.i.i.i.i, label %bb13.i.i

bb2.i.i.i.i:                                      ; preds = %bb46.i.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %my_packet.i.i)
          to label %bb13.i.i unwind label %bb24.i.i, !noalias !366

bb13.i.i:                                         ; preds = %bb2.i.i.i.i, %bb46.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %my_packet.i.i), !noalias !303
  call void @llvm.lifetime.end.p0(ptr nonnull %hooks.i.i), !noalias !303
  call void @llvm.experimental.noalias.scope.decl(metadata !381)
  call void @llvm.experimental.noalias.scope.decl(metadata !384)
  call void @llvm.experimental.noalias.scope.decl(metadata !387)
  call void @llvm.experimental.noalias.scope.decl(metadata !390)
  %_10.i.i.i.i38.i.i = load ptr, ptr %thread.i.i, align 8, !alias.scope !393, !noalias !303, !nonnull !35, !noundef !35
  %_2.i.i.i.i39.i.i = atomicrmw sub ptr %_10.i.i.i.i38.i.i, i64 1 release, align 8, !noalias !394
  %56 = icmp eq i64 %_2.i.i.i.i39.i.i, 1
  br i1 %56, label %bb2.i.i.i.i40.i.i, label %bb2.i3

bb2.i.i.i.i40.i.i:                                ; preds = %bb13.i.i
  fence acquire
; call <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
  call void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %thread.i.i), !noalias !366
  br label %bb2.i3

bb16.i.i:                                         ; preds = %bb21.i.i, %cleanup.i19.i.i, %cleanup4.body.i.i, %cleanup.i14.i.i
  %eh.lpad-body1761.i.i = phi { ptr, i32 } [ %44, %cleanup4.body.i.i ], [ %58, %bb21.i.i ], [ %42, %cleanup.i14.i.i ], [ %49, %cleanup.i19.i.i ]
  %_2.i.i44.i.i = atomicrmw sub ptr %30, i64 1 release, align 8, !noalias !395
  %57 = icmp eq i64 %_2.i.i44.i.i, 1
  br i1 %57, label %bb2.i.i45.i.i, label %bb17.i.i

bb2.i.i45.i.i:                                    ; preds = %bb16.i.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %my_packet.i.i)
          to label %bb17.i.i unwind label %terminate.i.i, !noalias !366

bb21.i.i:                                         ; preds = %bb6.i.i
  %58 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0EB1E_(ptr noalias nofree noundef nonnull align 8 dereferenceable(56) %rust_start.i.i) #21
          to label %bb16.i.i unwind label %terminate.i.i, !noalias !366

terminate.i.i:                                    ; preds = %bb23.i.i, %bb21.i.i, %bb2.i.i45.i.i, %bb2.i.i.i.i.i.i
  %59 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !366
  unreachable

bb23.i.i:                                         ; preds = %cleanup.i.i.i
; invoke core::ptr::drop_glue::<std::thread::spawnhook::ChildSpawnHooks>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15ChildSpawnHooksECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(32) %hooks.i.i) #21
          to label %bb17.i.i unwind label %terminate.i.i, !noalias !312

common.resume:                                    ; preds = %cleanup.i.i.i.i, %bb2.i.i.i2.i.i.i.i.i.i.i, %cleanup.i, %cleanup4.i, %bb2.i.i.i, %bb6.i, %bb2.i.i18.i, %cleanup.i4, %bb17.i.i, %bb2.i.i.i.i.i.i
  %common.resume.op = phi { ptr, i32 } [ %63, %bb6.i ], [ %79, %cleanup.i ], [ %60, %cleanup.i4 ], [ %.pn.pn.i.i, %bb17.i.i ], [ %.pn.pn.i.i, %bb2.i.i.i.i.i.i ], [ %72, %cleanup4.i ], [ %72, %bb2.i.i.i ], [ %63, %bb2.i.i18.i ], [ %11, %cleanup.i.i.i.i ], [ %11, %bb2.i.i.i2.i.i.i.i.i.i.i ]
  resume { ptr, i32 } %common.resume.op

bb2.i3:                                           ; preds = %bb13.i.i, %bb2.i.i.i.i40.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %thread.i.i), !noalias !303
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %53) ]
  call void @llvm.lifetime.end.p0(ptr nonnull %_16)
  call void @llvm.lifetime.start.p0(ptr nonnull %e.i2), !noalias !400
  store ptr %53, ptr %e.i2, align 8, !noalias !400
; invoke core::result::unwrap_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6result13unwrap_failed(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_e3605bf48dd8479a638909176cc37fce, i64 noundef 22, ptr noundef nonnull %e.i2, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.3, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_7d9e2cb7b488585fcab50ae03e94fea8) #23
          to label %unreachable.i7 unwind label %cleanup.i4, !noalias !400

cleanup.i4:                                       ; preds = %bb2.i3
  %60 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<core::io::error::Error>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %e.i2) #21
          to label %common.resume unwind label %terminate.i5, !noalias !400

unreachable.i7:                                   ; preds = %bb2.i3
  unreachable

terminate.i5:                                     ; preds = %cleanup.i4
  %61 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !400
  unreachable

_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCskCv7mjBZtxC_4main.exit: ; preds = %bb11.i.i
  %62 = ptrtoint ptr %53 to i64
  %_41.i.i = load ptr, ptr %thread.i.i, align 8, !noalias !303, !nonnull !35, !noundef !35
  call void @llvm.lifetime.end.p0(ptr nonnull %rust_start.i.i), !noalias !303
  call void @llvm.lifetime.end.p0(ptr nonnull %my_packet.i.i), !noalias !303
  call void @llvm.lifetime.end.p0(ptr nonnull %hooks.i.i), !noalias !303
  call void @llvm.lifetime.end.p0(ptr nonnull %thread.i.i), !noalias !303
  call void @llvm.lifetime.end.p0(ptr nonnull %_16)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %_30)
  store ptr %_41.i.i, ptr %_30, align 8
  %h.sroa.4.0._30.sroa_idx = getelementptr inbounds nuw i8, ptr %_30, i64 8
  store ptr %30, ptr %h.sroa.4.0._30.sroa_idx, align 8
  %h.sroa.5.0._30.sroa_idx = getelementptr inbounds nuw i8, ptr %_30, i64 16
  store i64 %62, ptr %h.sroa.5.0._30.sroa_idx, align 8
  call void @llvm.experimental.noalias.scope.decl(metadata !404)
; invoke <std::sys::thread::unix::Thread>::join
  invoke void @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread4join(i64 noundef %62)
          to label %bb1.i unwind label %cleanup.i8, !noalias !407

cleanup.i8:                                       ; preds = %bb12.i, %bb10.i, %_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCskCv7mjBZtxC_4main.exit
  %63 = landingpad { ptr, i32 }
          cleanup
  call void @llvm.experimental.noalias.scope.decl(metadata !409)
  call void @llvm.experimental.noalias.scope.decl(metadata !412)
  call void @llvm.experimental.noalias.scope.decl(metadata !415)
  call void @llvm.experimental.noalias.scope.decl(metadata !418)
  %_10.i.i.i.i.i9 = load ptr, ptr %_30, align 8, !alias.scope !421, !noalias !422, !nonnull !35, !noundef !35
  %_2.i.i.i.i.i = atomicrmw sub ptr %_10.i.i.i.i.i9, i64 1 release, align 8, !noalias !423
  %64 = icmp eq i64 %_2.i.i.i.i.i, 1
  br i1 %64, label %bb2.i.i.i.i.i, label %bb6.i

bb2.i.i.i.i.i:                                    ; preds = %cleanup.i8
  fence acquire
; invoke <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
  invoke void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %_30)
          to label %bb6.i unwind label %terminate.i10, !noalias !422

bb1.i:                                            ; preds = %_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCskCv7mjBZtxC_4main.exit
  %_12.i.i = getelementptr inbounds nuw i8, ptr %30, i64 8
  %65 = cmpxchg ptr %_12.i.i, i64 1, i64 -1 acquire monotonic, align 8, !noalias !424
  %66 = extractvalue { i64, i1 } %65, 1
  br i1 %66, label %bb8.i, label %bb10.i, !prof !427

bb8.i:                                            ; preds = %bb1.i
  %67 = load atomic i64, ptr %30 acquire, align 8, !noalias !424
  %68 = icmp eq i64 %67, 1
  store atomic i64 1, ptr %_12.i.i release, align 8, !noalias !424
  br i1 %68, label %bb9.i, label %bb10.i, !prof !428

bb10.i:                                           ; preds = %bb8.i, %bb1.i
; invoke core::option::expect_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6option13expect_failed(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_987f9181f01088182face37be6d0a1cd, i64 noundef 41, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_d96a59810f00a78e6da9e371657e6ddd) #23
          to label %unreachable.i11 unwind label %cleanup.i8, !noalias !407

bb9.i:                                            ; preds = %bb8.i
  %_14.i = load ptr, ptr %h.sroa.4.0._30.sroa_idx, align 8, !alias.scope !404, !noalias !422, !nonnull !35, !noundef !35
  %69 = getelementptr inbounds nuw i8, ptr %_14.i, i64 24
  %self1.sroa.0.0.copyload.i = load i64, ptr %69, align 8, !noalias !407
  store i64 0, ptr %69, align 8, !noalias !407
  %70 = trunc nuw i64 %self1.sroa.0.0.copyload.i to i1
  br i1 %70, label %bb13.i, label %bb12.i, !prof !429

unreachable.i11:                                  ; preds = %bb12.i, %bb10.i
  unreachable

bb13.i:                                           ; preds = %bb9.i
  %self1.sroa.4.0..sroa_idx.i = getelementptr inbounds nuw i8, ptr %_14.i, i64 32
  %_9.sroa.0.0.copyload = load ptr, ptr %self1.sroa.4.0..sroa_idx.i, align 8, !noalias !404
  %_9.sroa.5.0.self1.sroa.4.0..sroa_idx.i.sroa_idx = getelementptr inbounds nuw i8, ptr %_14.i, i64 40
  %_9.sroa.5.0.copyload = load i64, ptr %_9.sroa.5.0.self1.sroa.4.0..sroa_idx.i.sroa_idx, align 8, !noalias !404
  call void @llvm.experimental.noalias.scope.decl(metadata !430)
  call void @llvm.experimental.noalias.scope.decl(metadata !433)
  call void @llvm.experimental.noalias.scope.decl(metadata !436)
  call void @llvm.experimental.noalias.scope.decl(metadata !439)
  %_10.i.i.i.i6.i = load ptr, ptr %_30, align 8, !alias.scope !442, !noalias !422, !nonnull !35, !noundef !35
  %_2.i.i.i.i7.i = atomicrmw sub ptr %_10.i.i.i.i6.i, i64 1 release, align 8, !noalias !443
  %71 = icmp eq i64 %_2.i.i.i.i7.i, 1
  br i1 %71, label %bb2.i.i.i.i8.i, label %bb5.i12

bb2.i.i.i.i8.i:                                   ; preds = %bb13.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
  invoke void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %_30)
          to label %bb5.i12 unwind label %cleanup4.i, !noalias !422

bb12.i:                                           ; preds = %bb9.i
; invoke core::option::unwrap_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6option13unwrap_failed(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_19ebc0f2119043782fefeb97550997c4) #23
          to label %unreachable.i11 unwind label %cleanup.i8, !noalias !407

cleanup4.i:                                       ; preds = %bb2.i.i.i.i8.i
  %72 = landingpad { ptr, i32 }
          cleanup
  call void @llvm.experimental.noalias.scope.decl(metadata !444)
  call void @llvm.experimental.noalias.scope.decl(metadata !447)
  %_10.i.i.i = load ptr, ptr %h.sroa.4.0._30.sroa_idx, align 8, !alias.scope !450, !noalias !422, !nonnull !35, !noundef !35
  %_2.i.i.i = atomicrmw sub ptr %_10.i.i.i, i64 1 release, align 8, !noalias !451
  %73 = icmp eq i64 %_2.i.i.i, 1
  br i1 %73, label %bb2.i.i.i, label %common.resume

bb2.i.i.i:                                        ; preds = %cleanup4.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %h.sroa.4.0._30.sroa_idx)
          to label %common.resume unwind label %terminate.i10, !noalias !422

bb5.i12:                                          ; preds = %bb2.i.i.i.i8.i, %bb13.i
  call void @llvm.experimental.noalias.scope.decl(metadata !452)
  call void @llvm.experimental.noalias.scope.decl(metadata !455)
  %_10.i.i12.i = load ptr, ptr %h.sroa.4.0._30.sroa_idx, align 8, !alias.scope !458, !noalias !422, !nonnull !35, !noundef !35
  %_2.i.i13.i = atomicrmw sub ptr %_10.i.i12.i, i64 1 release, align 8, !noalias !459
  %74 = icmp eq i64 %_2.i.i13.i, 1
  br i1 %74, label %bb2.i.i14.i, label %_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main.exit

bb2.i.i14.i:                                      ; preds = %bb5.i12
  fence acquire
; call <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  call fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %h.sroa.4.0._30.sroa_idx), !noalias !422
  br label %_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main.exit

terminate.i10:                                    ; preds = %bb2.i.i18.i, %bb2.i.i.i, %bb2.i.i.i.i.i
  %75 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !422
  unreachable

bb6.i:                                            ; preds = %bb2.i.i.i.i.i, %cleanup.i8
  call void @llvm.experimental.noalias.scope.decl(metadata !460)
  call void @llvm.experimental.noalias.scope.decl(metadata !463)
  %_10.i.i16.i = load ptr, ptr %h.sroa.4.0._30.sroa_idx, align 8, !alias.scope !466, !noalias !422, !nonnull !35, !noundef !35
  %_2.i.i17.i = atomicrmw sub ptr %_10.i.i16.i, i64 1 release, align 8, !noalias !467
  %76 = icmp eq i64 %_2.i.i17.i, 1
  br i1 %76, label %bb2.i.i18.i, label %common.resume

bb2.i.i18.i:                                      ; preds = %bb6.i
  fence acquire
; invoke <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  invoke fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 dereferenceable(8) %h.sroa.4.0._30.sroa_idx)
          to label %common.resume unwind label %terminate.i10, !noalias !422

_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main.exit: ; preds = %bb5.i12, %bb2.i.i14.i
  call void @llvm.lifetime.end.p0(ptr nonnull %_30)
  %.not.i = icmp eq ptr %_9.sroa.0.0.copyload, null
  br i1 %.not.i, label %_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6unwrapCskCv7mjBZtxC_4main.exit, label %bb2.i, !prof !429

bb2.i:                                            ; preds = %_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main.exit
  call void @llvm.lifetime.start.p0(ptr nonnull %e.i), !noalias !468
  %77 = inttoptr i64 %_9.sroa.5.0.copyload to ptr
  store ptr %_9.sroa.0.0.copyload, ptr %e.i, align 8, !noalias !468
  %78 = getelementptr inbounds nuw i8, ptr %e.i, i64 8
  store ptr %77, ptr %78, align 8, !noalias !468
; invoke core::result::unwrap_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6result13unwrap_failed(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 noundef 43, ptr noundef nonnull %e.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.4, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_189200e99621941e1564853f811ba73b) #23
          to label %unreachable.i unwind label %cleanup.i, !noalias !468

cleanup.i:                                        ; preds = %bb2.i
  %79 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %e.i) #21
          to label %common.resume unwind label %terminate.i, !noalias !468

unreachable.i:                                    ; preds = %bb2.i
  unreachable

terminate.i:                                      ; preds = %cleanup.i
  %80 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22, !noalias !468
  unreachable

_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6unwrapCskCv7mjBZtxC_4main.exit: ; preds = %_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main.exit
  store i64 %_9.sroa.5.0.copyload, ptr %_8, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %s, ptr %args, align 8
  %_12.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCskCv7mjBZtxC_4main, ptr %_12.sroa.4.0..sroa_idx, align 8
  %81 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %_8, ptr %81, align 8
  %_13.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %_13.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_b1b3cecaa6a7183967abcfd14f99ae78, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.end.p0(ptr nonnull %s)
  ret void
}

; <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(8) %self) unnamed_addr #1 personality ptr @rust_eh_personality !guid !471 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !35, !noundef !35
  %_9 = getelementptr inbounds nuw i8, ptr %_3, i64 16
; invoke core::ptr::drop_glue::<std::thread::lifecycle::Packet<usize>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEECskCv7mjBZtxC_4main(ptr noalias nofree noundef align 8 dereferenceable(32) %_9)
          to label %bb4 unwind label %cleanup

cleanup:                                          ; preds = %start
  %0 = landingpad { ptr, i32 }
          cleanup
  %_16.i.i = icmp eq ptr %_3, inttoptr (i64 -1 to ptr)
  br i1 %_16.i.i, label %bb3, label %bb8.i.i

bb8.i.i:                                          ; preds = %cleanup
  %_20.i.i = getelementptr inbounds nuw i8, ptr %_3, i64 8
  %_3.i.i = atomicrmw sub ptr %_20.i.i, i64 1 release, align 8, !noalias !472
  %1 = icmp eq i64 %_3.i.i, 1
  br i1 %1, label %bb1.i.i, label %bb3

bb1.i.i:                                          ; preds = %bb8.i.i
  fence acquire
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_3, i64 noundef 48, i64 noundef 8) #20, !noalias !472
  br label %bb3

bb4:                                              ; preds = %start
  %_16.i.i3 = icmp eq ptr %_3, inttoptr (i64 -1 to ptr)
  br i1 %_16.i.i3, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8, label %bb8.i.i4

bb8.i.i4:                                         ; preds = %bb4
  %_20.i.i5 = getelementptr inbounds nuw i8, ptr %_3, i64 8
  %_3.i.i6 = atomicrmw sub ptr %_20.i.i5, i64 1 release, align 8, !noalias !477
  %2 = icmp eq i64 %_3.i.i6, 1
  br i1 %2, label %bb1.i.i7, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8

bb1.i.i7:                                         ; preds = %bb8.i.i4
  fence acquire
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_3, i64 noundef 48, i64 noundef 8) #20, !noalias !477
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8: ; preds = %bb4, %bb8.i.i4, %bb1.i.i7
  ret void

bb3:                                              ; preds = %bb1.i.i, %bb8.i.i, %cleanup
  resume { ptr, i32 } %0
}

; <alloc::sync::Arc<std::thread::scoped::ScopeData>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataE9drop_slowCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(8) %self) unnamed_addr #1 personality ptr @rust_eh_personality !guid !482 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !35, !noundef !35
  %_9 = getelementptr inbounds nuw i8, ptr %_3, i64 16
  tail call void @llvm.experimental.noalias.scope.decl(metadata !483)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !486)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !489)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !492)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !495)
  %_10.i.i.i.i.i = load ptr, ptr %_9, align 8, !alias.scope !498, !nonnull !35, !noundef !35
  %_2.i.i.i.i.i = atomicrmw sub ptr %_10.i.i.i.i.i, i64 1 release, align 8, !noalias !498
  %0 = icmp eq i64 %_2.i.i.i.i.i, 1
  br i1 %0, label %bb2.i.i.i.i.i, label %bb4

bb2.i.i.i.i.i:                                    ; preds = %start
  fence acquire
; invoke <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
  invoke void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %_9)
          to label %bb4 unwind label %cleanup

cleanup:                                          ; preds = %bb2.i.i.i.i.i
  %1 = landingpad { ptr, i32 }
          cleanup
  %_16.i.i = icmp eq ptr %_3, inttoptr (i64 -1 to ptr)
  br i1 %_16.i.i, label %bb3, label %bb8.i.i

bb8.i.i:                                          ; preds = %cleanup
  %_20.i.i = getelementptr inbounds nuw i8, ptr %_3, i64 8
  %_3.i.i = atomicrmw sub ptr %_20.i.i, i64 1 release, align 8, !noalias !499
  %2 = icmp eq i64 %_3.i.i, 1
  br i1 %2, label %bb1.i.i, label %bb3

bb1.i.i:                                          ; preds = %bb8.i.i
  fence acquire
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_3, i64 noundef 40, i64 noundef 8) #20, !noalias !499
  br label %bb3

bb4:                                              ; preds = %start, %bb2.i.i.i.i.i
  %_16.i.i3 = icmp eq ptr %_3, inttoptr (i64 -1 to ptr)
  br i1 %_16.i.i3, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8, label %bb8.i.i4

bb8.i.i4:                                         ; preds = %bb4
  %_20.i.i5 = getelementptr inbounds nuw i8, ptr %_3, i64 8
  %_3.i.i6 = atomicrmw sub ptr %_20.i.i5, i64 1 release, align 8, !noalias !504
  %3 = icmp eq i64 %_3.i.i6, 1
  br i1 %3, label %bb1.i.i7, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8

bb1.i.i7:                                         ; preds = %bb8.i.i4
  fence acquire
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %_3, i64 noundef 40, i64 noundef 8) #20, !noalias !504
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main.exit8: ; preds = %bb4, %bb8.i.i4, %bb1.i.i7
  ret void

bb3:                                              ; preds = %bb1.i.i, %bb8.i.i, %cleanup
  resume { ptr, i32 } %1
}

; <&str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCskCv7mjBZtxC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(16) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !509 {
start:
  %_3.0 = load ptr, ptr %self, align 8, !nonnull !35, !noundef !35
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %_3.1 = load i64, ptr %0, align 8, !noundef !35
; call <str as core::fmt::Display>::fmt
  %_0 = tail call noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %_3.0, i64 noundef %_3.1, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  ret i1 %_0
}

; <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXsn_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtBM_3fmt5Debug3fmtCskCv7mjBZtxC_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(16) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !510 {
start:
  %_5.0 = load ptr, ptr %self, align 8, !nonnull !35, !noundef !35
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %_5.1 = load ptr, ptr %0, align 8, !nonnull !35, !align !44, !noundef !35
; call <dyn core::any::Any + core::marker::Send as core::fmt::Debug>::fmt
  %_0 = tail call noundef zeroext i1 @_RNvXs0_NtCsiNekjdl96nZ_4core3anyDNtB5_3AnyNtNtB7_6marker4SendEL_NtNtB7_3fmt5Debug3fmt(ptr noundef nonnull %_5.0, ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(32) %_5.1, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  ret i1 %_0
}

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_all
; Function Attrs: nonlazybind uwtable
define internal fastcc noundef ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull %self, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %0, i64 noundef range(i64 0, -9223372036854775808) %1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !511 {
start:
  %_2.i.i.i = alloca [16 x i8], align 8
  %_5 = alloca [16 x i8], align 8
  %_327 = icmp eq i64 %1, 0
  br i1 %_327, label %bb15, label %bb3.lr.ph

bb3.lr.ph:                                        ; preds = %start
  %2 = getelementptr inbounds nuw i8, ptr %_5, i64 8
  %3 = getelementptr inbounds nuw i8, ptr %_2.i.i.i, i64 8
  br label %bb3

bb3:                                              ; preds = %bb3.lr.ph, %bb13
  %buf.sroa.0.029 = phi ptr [ %0, %bb3.lr.ph ], [ %buf.sroa.0.111, %bb13 ]
  %buf.sroa.6.028 = phi i64 [ %1, %bb3.lr.ph ], [ %buf.sroa.6.19, %bb13 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
; call <std::sys::stdio::unix::Stderr as core::io::write::Write>::write
  %4 = call { i64, ptr } @_RNvXs3_NtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unixNtB5_6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write5write(ptr noalias nofree noundef nonnull %self, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %buf.sroa.0.029, i64 noundef %buf.sroa.6.028)
  %5 = extractvalue { i64, ptr } %4, 0
  %6 = extractvalue { i64, ptr } %4, 1
  store i64 %5, ptr %_5, align 8
  store ptr %6, ptr %2, align 8
  %7 = trunc nuw i64 %5 to i1
  %8 = ptrtoint ptr %6 to i64
  br i1 %7, label %bb7, label %bb6

bb7:                                              ; preds = %bb3
  %_5.i.i = and i64 %8, 3
  switch i64 %_5.i.i, label %default.unreachable [
    i64 2, label %bb5.i
    i64 3, label %bb3.i
    i64 0, label %bb2.i
    i64 1, label %bb4.i
  ], !prof !71

default.unreachable:                              ; preds = %bb7
  unreachable

bb5.i:                                            ; preds = %bb7
; invoke core::io::error::os_functions::get_os_functions
  %f.i5 = invoke noundef nonnull align 8 ptr @_RNvNtNtNtCsiNekjdl96nZ_4core2io5error12os_functions16get_os_functions()
          to label %f.i.noexc unwind label %bb19

f.i.noexc:                                        ; preds = %bb5.i
  %_7.i.i = lshr i64 %8, 32
  %code.i.i = trunc nuw i64 %_7.i.i to i32
  %9 = getelementptr inbounds nuw i8, ptr %f.i5, i64 16
  %_17.i = load ptr, ptr %9, align 8, !noalias !512, !nonnull !35, !noundef !35
  %10 = invoke noundef zeroext i1 %_17.i(i32 noundef %code.i.i)
          to label %bb10 unwind label %bb19, !inline_history !515

bb3.i:                                            ; preds = %bb7
  %_10.i.i = lshr i64 %8, 32
  %11 = icmp ult ptr %6, inttoptr (i64 188978561024 to ptr)
  %switch.idx.cast.i.i.i = trunc i64 %_10.i.i to i8
  %spec.select.i.i.i = select i1 %11, i8 %switch.idx.cast.i.i.i, i8 -1
  %12 = icmp ne i8 %spec.select.i.i.i, -1
  call void @llvm.assume(i1 %12)
  %13 = icmp eq i8 %spec.select.i.i.i, 35
  br i1 %13, label %bb4.i.i.i.i, label %bb14

bb2.i:                                            ; preds = %bb7
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %15 = load i8, ptr %14, align 8, !range !516, !noalias !512, !noundef !35
  %16 = icmp eq i8 %15, 35
  br i1 %16, label %bb17.thread, label %bb14

bb4.i:                                            ; preds = %bb7
  %17 = getelementptr i8, ptr %6, i64 31
  %18 = load i8, ptr %17, align 8, !range !516, !noalias !512, !noundef !35
  %19 = icmp eq i8 %18, 35
  br i1 %19, label %bb2.i1.i.i.i, label %bb14

bb6:                                              ; preds = %bb3
  %20 = icmp eq ptr %6, null
  br i1 %20, label %bb14, label %bb8

bb8:                                              ; preds = %bb6
  %_16 = icmp ult i64 %buf.sroa.6.028, %8
  br i1 %_16, label %bb21, label %bb18, !prof !336

bb14:                                             ; preds = %bb10, %bb4.i, %bb3.i, %bb2.i, %bb6
  %_0.sroa.0.0 = phi ptr [ @alloc_0c6bd0c1dc63d8d7fb1eb0c800f5dec2, %bb6 ], [ %6, %bb2.i ], [ %6, %bb3.i ], [ %6, %bb4.i ], [ %6, %bb10 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  br label %bb15

bb21:                                             ; preds = %bb8
; call core::slice::index::slice_index_fail
  call void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64 noundef %8, i64 noundef %buf.sroa.6.028, i64 noundef %buf.sroa.6.028, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_3b9a6259ff3c24aa4a5f2754aa856522) #23
  unreachable

bb18:                                             ; preds = %bb8
  %new_len = sub nuw nsw i64 %buf.sroa.6.028, %8
  %_23 = getelementptr inbounds nuw i8, ptr %buf.sroa.0.029, i64 %8
  br label %bb13

bb10:                                             ; preds = %f.i.noexc
  br i1 %10, label %bb17.thread, label %bb14

bb15:                                             ; preds = %bb13, %start, %bb14
  %_0.sroa.0.1 = phi ptr [ %_0.sroa.0.0, %bb14 ], [ null, %start ], [ null, %bb13 ]
  ret ptr %_0.sroa.0.1

bb17.thread:                                      ; preds = %bb10, %bb2.i
  call void @llvm.lifetime.start.p0(ptr nonnull %_2.i.i.i), !noalias !517
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit

bb4.i.i.i.i:                                      ; preds = %bb3.i
  call void @llvm.lifetime.start.p0(ptr nonnull %_2.i.i.i), !noalias !517
  %21 = icmp ult ptr %6, inttoptr (i64 188978561024 to ptr)
  %22 = and i64 %8, 1095216660480
  %23 = icmp ne i64 %22, 1095216660480
  call void @llvm.assume(i1 %21)
  call void @llvm.assume(i1 %23)
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit

bb2.i1.i.i.i:                                     ; preds = %bb4.i
  call void @llvm.lifetime.start.p0(ptr nonnull %_2.i.i.i), !noalias !517
  %_33.i.i.i.i = getelementptr i8, ptr %6, i64 -1
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %_33.i.i.i.i) ]
  store ptr %_33.i.i.i.i, ptr %3, align 8, !alias.scope !524, !noalias !517
  store i8 3, ptr %_2.i.i.i, align 8, !alias.scope !524, !noalias !517
; call <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
  call void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %3), !noalias !517
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit: ; preds = %bb17.thread, %bb4.i.i.i.i, %bb2.i1.i.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %_2.i.i.i), !noalias !517
  br label %bb13

bb13:                                             ; preds = %bb18, %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit
  %buf.sroa.0.111 = phi ptr [ %buf.sroa.0.029, %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit ], [ %_23, %bb18 ]
  %buf.sroa.6.19 = phi i64 [ %buf.sroa.6.028, %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main.exit ], [ %new_len, %bb18 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  %_3 = icmp eq i64 %buf.sroa.6.19, 0
  br i1 %_3, label %bb15, label %bb3

bb19:                                             ; preds = %f.i.noexc, %bb5.i
  %lpad.thr_comm = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<core::io::error::Error>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(8) %2) #21
          to label %bb16 unwind label %terminate

bb16:                                             ; preds = %bb19
  resume { ptr, i32 } %lpad.thr_comm

terminate:                                        ; preds = %bb19
  %24 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #22
  unreachable
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local { ptr, i64 } @pick_greeting(i64 noundef %i) unnamed_addr #4 !guid !527 {
start:
  %_3 = and i64 %i, 1
  %0 = getelementptr inbounds nuw [16 x i8], ptr @_RNvCskCv7mjBZtxC_4main9GREETINGS, i64 %_3
  %_0.0 = load ptr, ptr %0, align 8, !nonnull !35, !noundef !35
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %_0.1 = load i64, ptr %1, align 8, !noundef !35
  %2 = insertvalue { ptr, i64 } poison, ptr %_0.0, 0
  %3 = insertvalue { ptr, i64 } %2, i64 %_0.1, 1
  ret { ptr, i64 } %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #6

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #7

; std::sys::env::unix::getenv
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys3env4unix6getenv(ptr dead_on_unwind noalias nofree noundef writable sret([24 x i8]) align 8 captures(none) dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef) unnamed_addr #0

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #8

; <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr noalias nofree noundef align 8 dereferenceable(8)) unnamed_addr #0

; <std::thread::spawnhook::SpawnHooks as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXNtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB2_10SpawnHooksNtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop(ptr noalias nofree noundef align 8 dereferenceable(8)) unnamed_addr #0

; <std::thread::id::ThreadId>::new
; Function Attrs: nonlazybind uwtable
declare noundef range(i64 1, 0) i64 @_RNvMNtNtCs6dJFaLZZr4u_3std6thread2idNtB2_8ThreadId3new() unnamed_addr #0

; <std::thread::thread::Thread>::new
; Function Attrs: nonlazybind uwtable
declare noundef nonnull ptr @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread6threadNtB4_6Thread3new(i64 noundef range(i64 1, 0), ptr noalias nofree noundef readonly align 8 captures(none) dead_on_return dereferenceable(24)) unnamed_addr #0

; std::thread::spawnhook::run_spawn_hooks
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15run_spawn_hooks(ptr dead_on_unwind noalias nofree noundef writable sret([32 x i8]) align 8 captures(none) dereferenceable(32), ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8)) unnamed_addr #0

; <std::thread::scoped::ScopeData>::increment_num_running_threads
; Function Attrs: nonlazybind uwtable
declare void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29increment_num_running_threads(ptr noundef nonnull align 8) unnamed_addr #0

; <std::sys::thread::unix::Thread>::new
; Function Attrs: nonlazybind uwtable
declare { i64, ptr } @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread3new(i64 noundef, ptr noalias noundef nonnull align 8) unnamed_addr #0

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #9

; std::panicking::catch_unwind::cleanup
; Function Attrs: cold minsize nonlazybind optsize uwtable
declare { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr noundef) unnamed_addr #10

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() unnamed_addr #8

; core::str::converts::from_utf8
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core3str8converts9from_utf8(ptr dead_on_unwind noalias nofree noundef writable sret([24 x i8]) align 8 captures(none) dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef range(i64 0, -9223372036854775808)) unnamed_addr #0

; <std::thread::spawnhook::ChildSpawnHooks>::inherit_and_run
; Function Attrs: nonlazybind uwtable
declare void @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB4_15ChildSpawnHooks15inherit_and_run(ptr noalias nofree noundef align 8 captures(address) dead_on_return dereferenceable(32)) unnamed_addr #0

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; <core::io::error::Error as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXNtNtCsiNekjdl96nZ_4core2io5errorNtB2_5ErrorNtNtB6_3fmt5Debug3fmt(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(8), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; core::result::unwrap_failed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core6result13unwrap_failed(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32), ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #11

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #7

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias noundef ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef, i64 allocalign noundef range(i64 1, -9223372036854775807)) unnamed_addr #12

; <std::sys::thread::unix::Thread>::join
; Function Attrs: nonlazybind uwtable
declare void @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread4join(i64 noundef) unnamed_addr #0

; core::option::expect_failed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core6option13expect_failed(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #11

; core::option::unwrap_failed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core6option13unwrap_failed(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #11

; core::io::error::os_functions::get_os_functions
; Function Attrs: nonlazybind uwtable
declare noundef nonnull align 8 ptr @_RNvNtNtNtCsiNekjdl96nZ_4core2io5error12os_functions16get_os_functions() unnamed_addr #0

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #13

; alloc::alloc::handle_alloc_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 noundef range(i64 1, -9223372036854775807), i64 noundef) unnamed_addr #14

; std::process::abort
; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_RNvNtCs6dJFaLZZr4u_3std7process5abort() unnamed_addr #15

; <std::thread::scoped::ScopeData>::decrement_num_running_threads
; Function Attrs: nonlazybind uwtable
declare void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29decrement_num_running_threads(ptr noundef nonnull align 8, i1 noundef zeroext) unnamed_addr #0

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr noundef nonnull captures(address), i64 noundef, i64 noundef range(i64 1, -9223372036854775807)) unnamed_addr #16

; <str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
declare void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr noalias nofree noundef align 8 dereferenceable(8)) unnamed_addr #1

; <alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
declare void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookE9drop_slowBM_(ptr noalias nofree noundef align 8 dereferenceable(8)) unnamed_addr #1

; <dyn core::any::Any + core::marker::Send as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs0_NtCsiNekjdl96nZ_4core3anyDNtB5_3AnyNtNtB7_6marker4SendEL_NtNtB7_3fmt5Debug3fmt(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #17

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write
; Function Attrs: nonlazybind uwtable
declare { i64, ptr } @_RNvXs3_NtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unixNtB5_6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write5write(ptr noalias nofree noundef nonnull, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef range(i64 0, -9223372036854775808)) unnamed_addr #0

; core::slice::index::slice_index_fail
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64 noundef, i64 noundef, i64 noundef, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #11

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #18 !guid !528 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCskCv7mjBZtxC_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #19

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #7 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #10 = { cold minsize nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #13 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #15 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #16 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #17 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #18 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #19 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #20 = { nounwind }
attributes #21 = { cold }
attributes #22 = { cold noreturn nounwind }
attributes #23 = { noreturn }

!llvm.module.flags = !{!24, !25, !26, !27}
!llvm.ident = !{!28}

!0 = !{i64 -2703818082247825490}
!1 = !{i64 -5880847691437813405}
!2 = !{i64 6758273238940965422}
!3 = !{i64 -7196649986565478139}
!4 = !{i64 -6237333108429860601}
!5 = !{i64 -5287163669451616303}
!6 = !{i64 -9163119661588609728}
!7 = !{i64 5858549399949382441}
!8 = !{i64 7776561267972605965}
!9 = !{i64 -9014439838935942649}
!10 = !{i64 340666226905074524}
!11 = !{i64 -7582663778034848635}
!12 = !{i64 1581176612391061152}
!13 = !{i64 6131763214331705899}
!14 = !{i64 6908979856458603179}
!15 = !{i64 -6593412188986764666}
!16 = !{i64 6386155217237320291}
!17 = !{i64 1255384711074867158}
!18 = !{i64 7458444746326250452}
!19 = !{i64 8765281173707635513}
!20 = !{i64 8857323073927760959}
!21 = !{i64 -4975560637174694751}
!22 = !{i64 2306933579065808136}
!23 = !{i64 -5446202204171205230}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"PIE Level", i32 2}
!26 = !{i32 2, !"RtLibUseGOT", i32 1}
!27 = !{i32 7, !"uwtable", i32 2}
!28 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!29 = !{i64 -6492898791113800297}
!30 = !{i64 -8602874243595217148}
!31 = !{!32}
!32 = distinct !{!32, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main: %_1"}
!33 = distinct !{!33, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main"}
!34 = !{i64 0, i64 2}
!35 = !{}
!36 = !{!37}
!37 = distinct !{!37, !38, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main: %_1"}
!38 = distinct !{!38, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main"}
!39 = !{!37, !32}
!40 = !{!41}
!41 = distinct !{!41, !42, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main: %_1"}
!42 = distinct !{!42, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main"}
!43 = !{!41, !37, !32}
!44 = !{i64 8}
!45 = !{i64 0, i64 -9223372036854775808}
!46 = !{!47, !41, !37, !32}
!47 = distinct !{!47, !48, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!48 = distinct !{!48, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!49 = !{i64 1, i64 536870913}
!50 = !{!51, !41, !37, !32}
!51 = distinct !{!51, !52, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!52 = distinct !{!52, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!53 = !{i64 -4362034193469419266}
!54 = !{!55}
!55 = distinct !{!55, !56, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main: %_1"}
!56 = distinct !{!56, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main"}
!57 = !{!58, !55}
!58 = distinct !{!58, !59, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!59 = distinct !{!59, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!60 = !{!61, !55}
!61 = distinct !{!61, !62, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!62 = distinct !{!62, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!63 = !{i64 379231948260384796}
!64 = !{!65, !67, !69}
!65 = distinct !{!65, !66, !"_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4drop: %self"}
!66 = distinct !{!66, !"_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4drop"}
!67 = distinct !{!67, !68, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main: %_1"}
!68 = distinct !{!68, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main"}
!69 = distinct !{!69, !70, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main: %_1"}
!70 = distinct !{!70, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main"}
!71 = !{!"branch_weights", i32 1, i32 2000, i32 2000, i32 2000, i32 2000}
!72 = !{!73}
!73 = distinct !{!73, !74, !"_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECskCv7mjBZtxC_4main: %_0"}
!74 = distinct !{!74, !"_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECskCv7mjBZtxC_4main"}
!75 = !{i64 -2803587455179448885}
!76 = !{!77}
!77 = distinct !{!77, !78, !"_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB15_6marker4SendEL_EENtNtB13_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!78 = distinct !{!78, !"_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB15_6marker4SendEL_EENtNtB13_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!79 = !{!80}
!80 = distinct !{!80, !81, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueSINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main: %_1.0"}
!81 = distinct !{!81, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueSINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main"}
!82 = !{!83}
!83 = distinct !{!83, !84, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main: %_1"}
!84 = distinct !{!84, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main"}
!85 = !{!83, !80}
!86 = !{!83, !80, !77}
!87 = !{!88}
!88 = distinct !{!88, !89, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!89 = distinct !{!89, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!90 = !{!88, !83, !80, !77}
!91 = !{!88, !83, !80}
!92 = !{!93, !83, !80, !77}
!93 = distinct !{!93, !94, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!94 = distinct !{!94, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!95 = !{!80, !77}
!96 = !{!97}
!97 = distinct !{!97, !98, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main: %_1"}
!98 = distinct !{!98, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main"}
!99 = !{!100}
!100 = distinct !{!100, !101, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB1c_6marker4SendEL_EENtNtB1a_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!101 = distinct !{!101, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB1c_6marker4SendEL_EENtNtB1a_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!102 = !{!103}
!103 = distinct !{!103, !104, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main: %self"}
!104 = distinct !{!104, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main"}
!105 = !{!106, !103, !100, !97}
!106 = distinct !{!106, !107, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCskCv7mjBZtxC_4main: %self"}
!107 = distinct !{!107, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCskCv7mjBZtxC_4main"}
!108 = !{!109}
!109 = distinct !{!109, !107, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCskCv7mjBZtxC_4main: %_0"}
!110 = !{!103, !100, !97}
!111 = !{!112}
!112 = distinct !{!112, !113, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main: %_1"}
!113 = distinct !{!113, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main"}
!114 = !{!115}
!115 = distinct !{!115, !116, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB1c_6marker4SendEL_EENtNtB1a_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!116 = distinct !{!116, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB1c_6marker4SendEL_EENtNtB1a_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!117 = !{!118}
!118 = distinct !{!118, !119, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main: %self"}
!119 = distinct !{!119, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main"}
!120 = !{!121, !118, !115, !112}
!121 = distinct !{!121, !122, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCskCv7mjBZtxC_4main: %self"}
!122 = distinct !{!122, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCskCv7mjBZtxC_4main"}
!123 = !{!124}
!124 = distinct !{!124, !122, !"_RNvMs5_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner14current_memoryCskCv7mjBZtxC_4main: %_0"}
!125 = !{!118, !115, !112}
!126 = !{i64 1357654218091132541}
!127 = !{!128}
!128 = distinct !{!128, !129, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!129 = distinct !{!129, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!130 = !{!131}
!131 = distinct !{!131, !132, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!132 = distinct !{!132, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!133 = !{i64 9095971513891013040}
!134 = !{!135}
!135 = distinct !{!135, !136, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!136 = distinct !{!136, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!137 = !{!138}
!138 = distinct !{!138, !139, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!139 = distinct !{!139, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!140 = !{i64 -6632858714634399583}
!141 = !{!142}
!142 = distinct !{!142, !143, !"_RNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!143 = distinct !{!143, !"_RNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!144 = !{!145}
!145 = distinct !{!145, !146, !"_RNvXsl_NtNtCsiNekjdl96nZ_4core5panic11unwind_safeINtB5_16AssertUnwindSafeNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB1h_6PacketjENtNtNtB9_3ops4drop4Drop4drop0EINtNtB2e_8function6FnOnceuE9call_onceCskCv7mjBZtxC_4main: %self"}
!146 = distinct !{!146, !"_RNvXsl_NtNtCsiNekjdl96nZ_4core5panic11unwind_safeINtB5_16AssertUnwindSafeNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB1h_6PacketjENtNtNtB9_3ops4drop4Drop4drop0EINtNtB2e_8function6FnOnceuE9call_onceCskCv7mjBZtxC_4main"}
!147 = !{!148}
!148 = distinct !{!148, !149, !"_RNvYNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtBa_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0INtNtB16_8function6FnOnceuE9call_onceCskCv7mjBZtxC_4main: argument 0"}
!149 = distinct !{!149, !"_RNvYNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtBa_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0INtNtB16_8function6FnOnceuE9call_onceCskCv7mjBZtxC_4main"}
!150 = !{!151}
!151 = distinct !{!151, !152, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main: %_1"}
!152 = distinct !{!152, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main"}
!153 = !{!154}
!154 = distinct !{!154, !155, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main: %_1"}
!155 = distinct !{!155, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main"}
!156 = !{!157}
!157 = distinct !{!157, !158, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main: %_1"}
!158 = distinct !{!158, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main"}
!159 = !{!157, !154, !151, !148, !145, !142}
!160 = !{!161}
!161 = distinct !{!161, !162, !"_RNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB7_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0CskCv7mjBZtxC_4main: %_1"}
!162 = distinct !{!162, !"_RNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB7_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0CskCv7mjBZtxC_4main"}
!163 = !{!157, !154, !151, !161, !148, !145, !142}
!164 = !{!165, !157, !154, !151, !161, !148, !145, !142}
!165 = distinct !{!165, !166, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!166 = distinct !{!166, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!167 = !{!168, !157, !154, !151, !161, !148, !145, !142}
!168 = distinct !{!168, !169, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!169 = distinct !{!169, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!170 = !{!148, !145, !142}
!171 = !{!172}
!172 = distinct !{!172, !173, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECskCv7mjBZtxC_4main: %_1"}
!173 = distinct !{!173, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECskCv7mjBZtxC_4main"}
!174 = !{!175, !177, !172}
!175 = distinct !{!175, !176, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!176 = distinct !{!176, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!177 = distinct !{!177, !178, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEECskCv7mjBZtxC_4main: %_1"}
!178 = distinct !{!178, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEECskCv7mjBZtxC_4main"}
!179 = !{!180, !182, !184}
!180 = distinct !{!180, !181, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!181 = distinct !{!181, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!182 = distinct !{!182, !183, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEECskCv7mjBZtxC_4main: %_1"}
!183 = distinct !{!183, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEECskCv7mjBZtxC_4main"}
!184 = distinct !{!184, !185, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECskCv7mjBZtxC_4main: %_1"}
!185 = distinct !{!185, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECskCv7mjBZtxC_4main"}
!186 = !{i64 8038660427769417416}
!187 = !{!188}
!188 = distinct !{!188, !189, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!189 = distinct !{!189, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!190 = !{!191}
!191 = distinct !{!191, !192, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!192 = distinct !{!192, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!193 = !{!191, !188}
!194 = !{!195}
!195 = distinct !{!195, !196, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!196 = distinct !{!196, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!197 = !{!198}
!198 = distinct !{!198, !199, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!199 = distinct !{!199, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!200 = !{!198, !195}
!201 = !{i64 -1720150035083350588}
!202 = !{!203}
!203 = distinct !{!203, !204, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main: %_1"}
!204 = distinct !{!204, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main"}
!205 = !{!206}
!206 = distinct !{!206, !207, !"_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4drop: %self"}
!207 = distinct !{!207, !"_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4drop"}
!208 = !{!206, !203}
!209 = !{!210}
!210 = distinct !{!210, !211, !"_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECskCv7mjBZtxC_4main: %_0"}
!211 = distinct !{!211, !"_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECskCv7mjBZtxC_4main"}
!212 = !{i64 -5531579324647442242}
!213 = !{!214}
!214 = distinct !{!214, !215, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main: %_1"}
!215 = distinct !{!215, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main"}
!216 = !{!217}
!217 = distinct !{!217, !218, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main: %_1"}
!218 = distinct !{!218, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main"}
!219 = !{!220}
!220 = distinct !{!220, !221, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main: %_1"}
!221 = distinct !{!221, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main"}
!222 = !{!223}
!223 = distinct !{!223, !224, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!224 = distinct !{!224, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!225 = !{!223, !220, !217, !214}
!226 = !{!227}
!227 = distinct !{!227, !228, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main: %_1"}
!228 = distinct !{!228, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main"}
!229 = !{!230}
!230 = distinct !{!230, !231, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!231 = distinct !{!231, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!232 = !{!230, !227}
!233 = !{!234, !227}
!234 = distinct !{!234, !235, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!235 = distinct !{!235, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCskCv7mjBZtxC_4main"}
!236 = !{i64 -8620778194892045943}
!237 = !{!238}
!238 = distinct !{!238, !239, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEEECskCv7mjBZtxC_4main: %_1"}
!239 = distinct !{!239, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEEECskCv7mjBZtxC_4main"}
!240 = !{!238, !241}
!241 = distinct !{!241, !242, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook10SpawnHooksECskCv7mjBZtxC_4main: %_1"}
!242 = distinct !{!242, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook10SpawnHooksECskCv7mjBZtxC_4main"}
!243 = !{!244, !246, !238}
!244 = distinct !{!244, !245, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!245 = distinct !{!245, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!246 = distinct !{!246, !247, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEECskCv7mjBZtxC_4main: %_1"}
!247 = distinct !{!247, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEECskCv7mjBZtxC_4main"}
!248 = !{!249}
!249 = distinct !{!249, !250, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEEECskCv7mjBZtxC_4main: %_1"}
!250 = distinct !{!250, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEEECskCv7mjBZtxC_4main"}
!251 = !{!249, !241}
!252 = !{!253, !255, !249}
!253 = distinct !{!253, !254, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!254 = distinct !{!254, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!255 = distinct !{!255, !256, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEECskCv7mjBZtxC_4main: %_1"}
!256 = distinct !{!256, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEECskCv7mjBZtxC_4main"}
!257 = !{i64 -5585413291759974113}
!258 = distinct !{null}
!259 = !{i64 1685740304334089}
!260 = !{i64 -7989306038841805488}
!261 = !{!262}
!262 = distinct !{!262, !263, !"_RNCNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_000B16_: %_1"}
!263 = distinct !{!263, !"_RNCNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_000B16_"}
!264 = !{i64 9139289004446273478}
!265 = !{i64 3944083573705288598}
!266 = !{i64 -351804796626171769}
!267 = !{!268}
!268 = distinct !{!268, !269, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskCv7mjBZtxC_4main: %_1"}
!269 = distinct !{!269, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CskCv7mjBZtxC_4main"}
!270 = !{i64 -6583953615973489229}
!271 = !{!272}
!272 = distinct !{!272, !273, !"_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0B12_: %_1"}
!273 = distinct !{!273, !"_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0B12_"}
!274 = !{!275}
!275 = distinct !{!275, !276, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main: %_1"}
!276 = distinct !{!276, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECskCv7mjBZtxC_4main"}
!277 = !{!278}
!278 = distinct !{!278, !279, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main: %_1"}
!279 = distinct !{!279, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECskCv7mjBZtxC_4main"}
!280 = !{!278, !275}
!281 = !{!282}
!282 = distinct !{!282, !283, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main: %_1"}
!283 = distinct !{!283, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECskCv7mjBZtxC_4main"}
!284 = !{!282, !278, !275}
!285 = !{!282, !278, !275, !272}
!286 = !{!287, !282, !278, !275, !272}
!287 = distinct !{!287, !288, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!288 = distinct !{!288, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!289 = !{!290, !282, !278, !275, !272}
!290 = distinct !{!290, !291, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!291 = distinct !{!291, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!292 = !{!293, !295, !272}
!293 = distinct !{!293, !294, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!294 = distinct !{!294, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!295 = distinct !{!295, !296, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!296 = distinct !{!296, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!297 = !{!298, !300, !272}
!298 = distinct !{!298, !299, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!299 = distinct !{!299, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!300 = distinct !{!300, !301, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!301 = distinct !{!301, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!302 = !{i64 5943885244029722763}
!303 = !{!304, !306, !307, !308, !310, !311}
!304 = distinct !{!304, !305, !"_RINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB10_: %_0"}
!305 = distinct !{!305, !"_RINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB10_"}
!306 = distinct !{!306, !305, !"_RINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB10_: %name"}
!307 = distinct !{!307, !305, !"_RINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB10_: %f.0"}
!308 = distinct !{!308, !309, !"_RINvMNtNtCs6dJFaLZZr4u_3std6thread7builderNtB3_7Builder15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB1c_: %_0"}
!309 = distinct !{!309, !"_RINvMNtNtCs6dJFaLZZr4u_3std6thread7builderNtB3_7Builder15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB1c_"}
!310 = distinct !{!310, !309, !"_RINvMNtNtCs6dJFaLZZr4u_3std6thread7builderNtB3_7Builder15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB1c_: %self"}
!311 = distinct !{!311, !309, !"_RINvMNtNtCs6dJFaLZZr4u_3std6thread7builderNtB3_7Builder15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEB1c_: %f.0"}
!312 = !{!304, !306, !307, !308, !310}
!313 = !{i64 -1, i64 -9223372036854775808}
!314 = !{!315, !304, !306, !307, !308, !310, !311}
!315 = distinct !{!315, !316, !"_RNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jE00B14_: %s"}
!316 = distinct !{!316, !"_RNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jE00B14_"}
!317 = !{!315, !304, !306, !307, !308, !310}
!318 = !{!319, !321, !323, !325, !327, !329, !315, !304, !306, !307, !308, !310}
!319 = distinct !{!319, !320, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main: %self"}
!320 = distinct !{!320, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main"}
!321 = distinct !{!321, !322, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!322 = distinct !{!322, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!323 = distinct !{!323, !324, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECskCv7mjBZtxC_4main: %_1"}
!324 = distinct !{!324, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECskCv7mjBZtxC_4main"}
!325 = distinct !{!325, !326, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECskCv7mjBZtxC_4main: %_1"}
!326 = distinct !{!326, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECskCv7mjBZtxC_4main"}
!327 = distinct !{!327, !328, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtCs6dJFaLZZr4u_3std3sys6os_str5bytes3BufECskCv7mjBZtxC_4main: %_1"}
!328 = distinct !{!328, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtCs6dJFaLZZr4u_3std3sys6os_str5bytes3BufECskCv7mjBZtxC_4main"}
!329 = distinct !{!329, !330, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str8OsStringECskCv7mjBZtxC_4main: %_1"}
!330 = distinct !{!330, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str8OsStringECskCv7mjBZtxC_4main"}
!331 = !{!332}
!332 = distinct !{!332, !333, !"_RNvMsv_NtCsiNekjdl96nZ_4core3numj27from_ascii_bytes_radix_impl: argument 1"}
!333 = distinct !{!333, !"_RNvMsv_NtCsiNekjdl96nZ_4core3numj27from_ascii_bytes_radix_impl"}
!334 = !{!335, !315, !304, !306, !307, !308, !310}
!335 = distinct !{!335, !333, !"_RNvMsv_NtCsiNekjdl96nZ_4core3numj27from_ascii_bytes_radix_impl: %_0"}
!336 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!337 = !{!"branch_weights", i32 2002, i32 2000}
!338 = !{!339, !341, !343, !345, !347, !349, !315, !304, !306, !307, !308, !310}
!339 = distinct !{!339, !340, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main: %self"}
!340 = distinct !{!340, !"_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCskCv7mjBZtxC_4main"}
!341 = distinct !{!341, !342, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!342 = distinct !{!342, !"_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!343 = distinct !{!343, !344, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECskCv7mjBZtxC_4main: %_1"}
!344 = distinct !{!344, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECskCv7mjBZtxC_4main"}
!345 = distinct !{!345, !346, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECskCv7mjBZtxC_4main: %_1"}
!346 = distinct !{!346, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECskCv7mjBZtxC_4main"}
!347 = distinct !{!347, !348, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtCs6dJFaLZZr4u_3std3sys6os_str5bytes3BufECskCv7mjBZtxC_4main: %_1"}
!348 = distinct !{!348, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtCs6dJFaLZZr4u_3std3sys6os_str5bytes3BufECskCv7mjBZtxC_4main"}
!349 = distinct !{!349, !350, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str8OsStringECskCv7mjBZtxC_4main: %_1"}
!350 = distinct !{!350, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str8OsStringECskCv7mjBZtxC_4main"}
!351 = !{!308}
!352 = !{!353}
!353 = distinct !{!353, !354, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main: %_1"}
!354 = distinct !{!354, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main"}
!355 = !{!356}
!356 = distinct !{!356, !357, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main: %_1"}
!357 = distinct !{!357, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main"}
!358 = !{!359}
!359 = distinct !{!359, !360, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main: %_1"}
!360 = distinct !{!360, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main"}
!361 = !{!362}
!362 = distinct !{!362, !363, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!363 = distinct !{!363, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!364 = !{!362, !359, !356, !353}
!365 = !{!362, !359, !356, !353, !304, !306, !308, !310}
!366 = !{!304, !306, !308, !310}
!367 = !{!368, !304, !306, !307, !308, !310}
!368 = distinct !{!368, !369, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxINtNtB4_4sync8ArcInnerINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEE3newCskCv7mjBZtxC_4main: %x"}
!369 = distinct !{!369, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxINtNtB4_4sync8ArcInnerINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEE3newCskCv7mjBZtxC_4main"}
!370 = !{!371, !304, !306, !308, !310}
!371 = distinct !{!371, !372, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0E3newB1H_: %x"}
!372 = distinct !{!372, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCskCv7mjBZtxC_4main4main0jEs_0E3newB1H_"}
!373 = !{!374, !304, !306, !308, !310}
!374 = distinct !{!374, !375, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitE3newCskCv7mjBZtxC_4main: %x"}
!375 = distinct !{!375, !"_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitE3newCskCv7mjBZtxC_4main"}
!376 = !{!377, !379, !304, !306, !308, !310}
!377 = distinct !{!377, !378, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!378 = distinct !{!378, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!379 = distinct !{!379, !380, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!380 = distinct !{!380, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!381 = !{!382}
!382 = distinct !{!382, !383, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main: %_1"}
!383 = distinct !{!383, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main"}
!384 = !{!385}
!385 = distinct !{!385, !386, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main: %_1"}
!386 = distinct !{!386, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main"}
!387 = !{!388}
!388 = distinct !{!388, !389, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main: %_1"}
!389 = distinct !{!389, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main"}
!390 = !{!391}
!391 = distinct !{!391, !392, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!392 = distinct !{!392, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!393 = !{!391, !388, !385, !382}
!394 = !{!391, !388, !385, !382, !304, !306, !308, !310}
!395 = !{!396, !398, !304, !306, !308, !310}
!396 = distinct !{!396, !397, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!397 = distinct !{!397, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!398 = distinct !{!398, !399, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!399 = distinct !{!399, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!400 = !{!401, !403}
!401 = distinct !{!401, !402, !"_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCskCv7mjBZtxC_4main: %t"}
!402 = distinct !{!402, !"_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCskCv7mjBZtxC_4main"}
!403 = distinct !{!403, !402, !"_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCskCv7mjBZtxC_4main: %self"}
!404 = !{!405}
!405 = distinct !{!405, !406, !"_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main: %self"}
!406 = distinct !{!406, !"_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main"}
!407 = !{!408, !405}
!408 = distinct !{!408, !406, !"_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCskCv7mjBZtxC_4main: %val"}
!409 = !{!410}
!410 = distinct !{!410, !411, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main: %_1"}
!411 = distinct !{!411, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main"}
!412 = !{!413}
!413 = distinct !{!413, !414, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main: %_1"}
!414 = distinct !{!414, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main"}
!415 = !{!416}
!416 = distinct !{!416, !417, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main: %_1"}
!417 = distinct !{!417, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main"}
!418 = !{!419}
!419 = distinct !{!419, !420, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!420 = distinct !{!420, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!421 = !{!419, !416, !413, !410, !405}
!422 = !{!408}
!423 = !{!419, !416, !413, !410, !408, !405}
!424 = !{!425, !408, !405}
!425 = distinct !{!425, !426, !"_RNvMsD_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9is_uniqueCskCv7mjBZtxC_4main: %this"}
!426 = distinct !{!426, !"_RNvMsD_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9is_uniqueCskCv7mjBZtxC_4main"}
!427 = !{!"branch_weights", i32 2146410443, i32 1073205}
!428 = !{!"branch_weights", !"expected", i32 -2147483648, i32 0}
!429 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!430 = !{!431}
!431 = distinct !{!431, !432, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main: %_1"}
!432 = distinct !{!432, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main"}
!433 = !{!434}
!434 = distinct !{!434, !435, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main: %_1"}
!435 = distinct !{!435, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main"}
!436 = !{!437}
!437 = distinct !{!437, !438, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main: %_1"}
!438 = distinct !{!438, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main"}
!439 = !{!440}
!440 = distinct !{!440, !441, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!441 = distinct !{!441, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!442 = !{!440, !437, !434, !431, !405}
!443 = !{!440, !437, !434, !431, !408, !405}
!444 = !{!445}
!445 = distinct !{!445, !446, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!446 = distinct !{!446, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!447 = !{!448}
!448 = distinct !{!448, !449, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!449 = distinct !{!449, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!450 = !{!448, !445, !405}
!451 = !{!448, !445, !408}
!452 = !{!453}
!453 = distinct !{!453, !454, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!454 = distinct !{!454, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!455 = !{!456}
!456 = distinct !{!456, !457, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!457 = distinct !{!457, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!458 = !{!456, !453, !405}
!459 = !{!456, !453, !408}
!460 = !{!461}
!461 = distinct !{!461, !462, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main: %_1"}
!462 = distinct !{!462, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECskCv7mjBZtxC_4main"}
!463 = !{!464}
!464 = distinct !{!464, !465, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!465 = distinct !{!465, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!466 = !{!464, !461, !405}
!467 = !{!464, !461, !408}
!468 = !{!469}
!469 = distinct !{!469, !470, !"_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6unwrapCskCv7mjBZtxC_4main: %self"}
!470 = distinct !{!470, !"_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6unwrapCskCv7mjBZtxC_4main"}
!471 = !{i64 -664877296609477740}
!472 = !{!473, !475}
!473 = distinct !{!473, !474, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!474 = distinct !{!474, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!475 = distinct !{!475, !476, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main: %_1"}
!476 = distinct !{!476, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main"}
!477 = !{!478, !480}
!478 = distinct !{!478, !479, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!479 = distinct !{!479, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!480 = distinct !{!480, !481, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main: %_1"}
!481 = distinct !{!481, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main"}
!482 = !{i64 -3342302236163987624}
!483 = !{!484}
!484 = distinct !{!484, !485, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataECskCv7mjBZtxC_4main: %_1"}
!485 = distinct !{!485, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataECskCv7mjBZtxC_4main"}
!486 = !{!487}
!487 = distinct !{!487, !488, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main: %_1"}
!488 = distinct !{!488, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECskCv7mjBZtxC_4main"}
!489 = !{!490}
!490 = distinct !{!490, !491, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main: %_1"}
!491 = distinct !{!491, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECskCv7mjBZtxC_4main"}
!492 = !{!493}
!493 = distinct !{!493, !494, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main: %_1"}
!494 = distinct !{!494, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECskCv7mjBZtxC_4main"}
!495 = !{!496}
!496 = distinct !{!496, !497, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!497 = distinct !{!497, !"_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!498 = !{!496, !493, !490, !487, !484}
!499 = !{!500, !502}
!500 = distinct !{!500, !501, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!501 = distinct !{!501, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!502 = distinct !{!502, !503, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main: %_1"}
!503 = distinct !{!503, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main"}
!504 = !{!505, !507}
!505 = distinct !{!505, !506, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main: %self"}
!506 = distinct !{!506, !"_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCskCv7mjBZtxC_4main"}
!507 = distinct !{!507, !508, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main: %_1"}
!508 = distinct !{!508, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECskCv7mjBZtxC_4main"}
!509 = !{i64 5875399628332523162}
!510 = !{i64 -8213210518610023099}
!511 = !{i64 3455834203606193207}
!512 = !{!513}
!513 = distinct !{!513, !514, !"_RNvMs1_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_5Error14is_interrupted: %self"}
!514 = distinct !{!514, !"_RNvMs1_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_5Error14is_interrupted"}
!515 = distinct !{null}
!516 = !{i8 0, i8 44}
!517 = !{!518, !520, !522}
!518 = distinct !{!518, !519, !"_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4drop: %self"}
!519 = distinct !{!519, !"_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4drop"}
!520 = distinct !{!520, !521, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main: %_1"}
!521 = distinct !{!521, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECskCv7mjBZtxC_4main"}
!522 = distinct !{!522, !523, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main: %_1"}
!523 = distinct !{!523, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECskCv7mjBZtxC_4main"}
!524 = !{!525}
!525 = distinct !{!525, !526, !"_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECskCv7mjBZtxC_4main: %_0"}
!526 = distinct !{!526, !"_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECskCv7mjBZtxC_4main"}
!527 = !{i64 -6234517561458493196}
!528 = !{i64 -2624081020897602054}
