; ModuleID = 'main.2eab0b154448806e-cgu.0'
source_filename = "main.2eab0b154448806e-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs40pD7sqFkkI_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs40pD7sqFkkI_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs40pD7sqFkkI_4main }>, align 8, !guid !0
@alloc_2325a7526b62717996f19be5cdb5a5cb = private unnamed_addr constant [23 x i8] c"\04r = \C0\07, v = (\C0\02, \C0\02)\0A\00", align 1, !guid !1
@alloc_dff838108c59165a1a4997430937afec = private unnamed_addr constant [21 x i8] c"\101 % 0 panicked: \C0\01\0A\00", align 1, !guid !2
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !3
@alloc_cfadfe50189b479c98ba1a525fcca3da = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0D\00\00\00\0B\00\00\00" }>, align 8, !guid !4
@alloc_5c3051534010064020301a98078891b7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0D\00\00\00\19\00\00\00" }>, align 8, !guid !5
@alloc_7baa7fdb834435ebdc9a757966ff9428 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\15\00\00\00\05\00\00\00" }>, align 8, !guid !6

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs40pD7sqFkkI_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  ret i64 %_0
}

; core::ptr::drop_glue::<core::result::Result<i32, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(16) %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !13 {
start:
  %0 = load ptr, ptr %_1, align 8, !noundef !14
  %1 = icmp eq ptr %0, null
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %bb1.i.i, %bb3.i, %start
  ret void

bb2:                                              ; preds = %start
  tail call void @llvm.experimental.noalias.scope.decl(metadata !15)
  %2 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_6.1.i = load ptr, ptr %2, align 8, !alias.scope !15, !nonnull !14, !align !18, !noundef !14
  %3 = load ptr, ptr %_6.1.i, align 8, !invariant.load !14, !noalias !15
  %.not.i = icmp eq ptr %3, null
  br i1 %.not.i, label %bb3.i, label %is_not_null.i

is_not_null.i:                                    ; preds = %bb2
  invoke void %3(ptr noundef nonnull %0)
          to label %bb3.i unwind label %cleanup.i, !noalias !15

bb3.i:                                            ; preds = %is_not_null.i, %bb2
  %4 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 8
  %size.i.i = load i64, ptr %4, align 8, !range !19, !invariant.load !14, !noalias !20
  %5 = icmp eq i64 %size.i.i, 0
  br i1 %5, label %bb1, label %bb1.i.i

bb1.i.i:                                          ; preds = %bb3.i
  %6 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 16
  %align.i.i = load i64, ptr %6, align 8, !range !23, !invariant.load !14, !noalias !20
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %0, i64 noundef range(i64 1, -9223372036854775808) %size.i.i, i64 noundef range(i64 1, 536870913) %align.i.i) #12, !noalias !20
  br label %bb1

cleanup.i:                                        ; preds = %is_not_null.i
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 8
  %size.i2.i = load i64, ptr %8, align 8, !range !19, !invariant.load !14, !noalias !24
  %9 = icmp eq i64 %size.i2.i, 0
  br i1 %9, label %bb2.i, label %bb1.i3.i

bb1.i3.i:                                         ; preds = %cleanup.i
  %10 = getelementptr inbounds nuw i8, ptr %_6.1.i, i64 16
  %align.i4.i = load i64, ptr %10, align 8, !range !23, !invariant.load !14, !noalias !24
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %0, i64 noundef range(i64 1, -9223372036854775808) %size.i2.i, i64 noundef range(i64 1, 536870913) %align.i4.i) #12, !noalias !24
  br label %bb2.i

bb2.i:                                            ; preds = %bb1.i3.i, %cleanup.i
  resume { ptr, i32 } %7
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs40pD7sqFkkI_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !27 {
start:
  tail call void %f(), !inline_history !28
  tail call void asm sideeffect "", "~{memory}"() #12, !srcloc !29
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs40pD7sqFkkI_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !30 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs40pD7sqFkkI_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs40pD7sqFkkI_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !31 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs40pD7sqFkkI_4main(ptr noundef nonnull readonly %0), !noalias !32
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs40pD7sqFkkI_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !35 {
start:
  %_3.i.i.i = alloca [4 x i8], align 4
  %_2.i.i.i = alloca [4 x i8], align 4
  %args1 = alloca [16 x i8], align 8
  %_21 = alloca [1 x i8], align 1
  %z = alloca [16 x i8], align 8
  %args = alloca [48 x i8], align 8
  %_6 = alloca [8 x i8], align 4
  %_5 = alloca [8 x i8], align 4
  %v = alloca [8 x i8], align 4
  %_3 = alloca [4 x i8], align 4
  %_2 = alloca [4 x i8], align 4
  %r = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i32 -7, ptr %_2, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #12, !srcloc !29
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 2, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #12, !srcloc !29
  %0 = load i32, ptr %_2, align 4, !noundef !14
  %1 = load i32, ptr %_3, align 4, !noundef !14
  %2 = call noundef i32 @rem_i32(i32 noundef %0, i32 noundef %1)
  store i32 %2, ptr %r, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %v)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i32 10, ptr %_5, align 4
  %3 = getelementptr inbounds nuw i8, ptr %_5, i64 4
  store i32 20, ptr %3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #12, !srcloc !29
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 3, ptr %_6, align 4
  %4 = getelementptr inbounds nuw i8, ptr %_6, i64 4
  store i32 -6, ptr %4, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #12, !srcloc !29
  %5 = load i32, ptr %_5, align 4, !noundef !14
  %6 = load i32, ptr %3, align 4, !noundef !14
  %7 = load i32, ptr %_6, align 4, !noundef !14
  %8 = load i32, ptr %4, align 4, !noundef !14
  %9 = call { i32, i32 } @rem_v(i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8)
  %10 = extractvalue { i32, i32 } %9, 0
  %11 = extractvalue { i32, i32 } %9, 1
  store i32 %10, ptr %v, align 4
  %12 = getelementptr inbounds nuw i8, ptr %v, i64 4
  store i32 %11, ptr %12, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_13.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_13.sroa.4.0..sroa_idx, align 8
  %13 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %v, ptr %13, align 8
  %_14.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_14.sroa.4.0..sroa_idx, align 8
  %14 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %12, ptr %14, align 8
  %_15.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_15.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_2325a7526b62717996f19be5cdb5a5cb, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.start.p0(ptr nonnull %z)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2.i.i.i)
  store i32 1, ptr %_2.i.i.i, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2.i.i.i) #12, !srcloc !29
  call void @llvm.lifetime.start.p0(ptr nonnull %_3.i.i.i)
  store i32 0, ptr %_3.i.i.i, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3.i.i.i) #12, !srcloc !29
  %15 = load i32, ptr %_2.i.i.i, align 4, !noundef !14
  %16 = load i32, ptr %_3.i.i.i, align 4, !noundef !14
  %_0.i.i1.i = invoke noundef range(i32 -2147483647, -2147483648) i32 @rem_i32(i32 noundef %15, i32 noundef %16)
          to label %bb14 unwind label %catch.i

catch.i:                                          ; preds = %start
  %17 = landingpad { ptr, i32 }
          catch ptr null
  %18 = extractvalue { ptr, i32 } %17, 0
; invoke std::panicking::catch_unwind::cleanup
  %19 = invoke { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr noundef %18)
          to label %bb13 unwind label %terminate.i.i

terminate.i.i:                                    ; preds = %catch.i
  %20 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #13
  unreachable

bb14:                                             ; preds = %start
  call void @llvm.lifetime.end.p0(ptr nonnull %_3.i.i.i)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2.i.i.i)
  %21 = getelementptr inbounds nuw i8, ptr %z, i64 8
  store i32 %_0.i.i1.i, ptr %21, align 8
  store ptr null, ptr %z, align 8
  br label %bb15

bb13:                                             ; preds = %catch.i
  %obj.0.i.i = extractvalue { ptr, ptr } %19, 0
  %obj.1.i.i = extractvalue { ptr, ptr } %19, 1
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %obj.0.i.i) ]
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %obj.1.i.i) ]
  store ptr %obj.0.i.i, ptr %z, align 8
  %22 = getelementptr inbounds nuw i8, ptr %z, i64 8
  store ptr %obj.1.i.i, ptr %22, align 8
  br label %bb15

bb15:                                             ; preds = %bb13, %bb14
  %23 = phi ptr [ %obj.0.i.i, %bb13 ], [ null, %bb14 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %_21)
  %24 = icmp ne ptr %23, null
  %25 = zext i1 %24 to i8
  store i8 %25, ptr %_21, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %args1)
  store ptr %_21, ptr %args1, align 8
  %_23.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args1, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %_23.sroa.4.0..sroa_idx, align 8
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_dff838108c59165a1a4997430937afec, ptr noundef nonnull %args1)
          to label %bb4 unwind label %cleanup

cleanup:                                          ; preds = %bb15
  %26 = landingpad { ptr, i32 }
          cleanup
; invoke core::ptr::drop_glue::<core::result::Result<i32, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
  invoke fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main(ptr noalias nofree noundef align 8 dereferenceable(16) %z) #14
          to label %common.resume unwind label %terminate

bb4:                                              ; preds = %bb15
  call void @llvm.lifetime.end.p0(ptr nonnull %args1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_21)
  call void @llvm.experimental.noalias.scope.decl(metadata !36)
  %27 = icmp eq ptr %23, null
  br i1 %27, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main.exit, label %bb2.i

bb2.i:                                            ; preds = %bb4
  call void @llvm.experimental.noalias.scope.decl(metadata !39)
  %28 = getelementptr inbounds nuw i8, ptr %z, i64 8
  %_6.1.i.i = load ptr, ptr %28, align 8, !alias.scope !42, !nonnull !14, !align !18, !noundef !14
  %29 = load ptr, ptr %_6.1.i.i, align 8, !invariant.load !14, !noalias !42
  %.not.i.i = icmp eq ptr %29, null
  br i1 %.not.i.i, label %bb3.i.i, label %is_not_null.i.i

is_not_null.i.i:                                  ; preds = %bb2.i
  invoke void %29(ptr noundef nonnull %23)
          to label %bb3.i.i unwind label %cleanup.i.i, !noalias !42

bb3.i.i:                                          ; preds = %is_not_null.i.i, %bb2.i
  %30 = getelementptr inbounds nuw i8, ptr %_6.1.i.i, i64 8
  %size.i.i.i = load i64, ptr %30, align 8, !range !19, !invariant.load !14, !noalias !43
  %31 = icmp eq i64 %size.i.i.i, 0
  br i1 %31, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main.exit, label %bb1.i.i.i

bb1.i.i.i:                                        ; preds = %bb3.i.i
  %32 = getelementptr inbounds nuw i8, ptr %_6.1.i.i, i64 16
  %align.i.i.i = load i64, ptr %32, align 8, !range !23, !invariant.load !14, !noalias !43
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %23, i64 noundef range(i64 1, -9223372036854775808) %size.i.i.i, i64 noundef range(i64 1, 536870913) %align.i.i.i) #12, !noalias !43
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main.exit

cleanup.i.i:                                      ; preds = %is_not_null.i.i
  %33 = landingpad { ptr, i32 }
          cleanup
  %34 = getelementptr inbounds nuw i8, ptr %_6.1.i.i, i64 8
  %size.i2.i.i = load i64, ptr %34, align 8, !range !19, !invariant.load !14, !noalias !46
  %35 = icmp eq i64 %size.i2.i.i, 0
  br i1 %35, label %common.resume, label %bb1.i3.i.i

bb1.i3.i.i:                                       ; preds = %cleanup.i.i
  %36 = getelementptr inbounds nuw i8, ptr %_6.1.i.i, i64 16
  %align.i4.i.i = load i64, ptr %36, align 8, !range !23, !invariant.load !14, !noalias !46
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %23, i64 noundef range(i64 1, -9223372036854775808) %size.i2.i.i, i64 noundef range(i64 1, 536870913) %align.i4.i.i) #12, !noalias !46
  br label %common.resume

common.resume:                                    ; preds = %cleanup, %cleanup.i.i, %bb1.i3.i.i
  %common.resume.op = phi { ptr, i32 } [ %33, %cleanup.i.i ], [ %33, %bb1.i3.i.i ], [ %26, %cleanup ]
  resume { ptr, i32 } %common.resume.op

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main.exit: ; preds = %bb4, %bb3.i.i, %bb1.i.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %z)
  call void @llvm.lifetime.end.p0(ptr nonnull %v)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  ret void

terminate:                                        ; preds = %cleanup
  %37 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #13
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local noundef range(i32 -2147483647, -2147483648) i32 @rem_i32(i32 noundef %a, i32 noundef %b) unnamed_addr #1 !guid !49 {
start:
  %_3 = icmp eq i32 %b, 0
  br i1 %_3, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp eq i32 %b, -1
  %_5 = icmp eq i32 %a, -2147483648
  %_6 = and i1 %_5, %_4
  br i1 %_6, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_rem_by_zero
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_7baa7fdb834435ebdc9a757966ff9428) #15
  unreachable

bb2:                                              ; preds = %bb1
  %_0 = srem i32 %a, %b
  ret i32 %_0

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_rem_overflow
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_7baa7fdb834435ebdc9a757966ff9428) #15
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { i32, i32 } @rem_v(i32 noundef %p.0, i32 noundef %p.1, i32 noundef %q.0, i32 noundef %q.1) unnamed_addr #1 !guid !50 {
start:
  %_6.i = icmp eq i32 %q.0, 0
  br i1 %_6.i, label %panic.i, label %bb1.i

bb1.i:                                            ; preds = %start
  %_7.i = icmp eq i32 %q.0, -1
  %_8.i = icmp eq i32 %p.0, -2147483648
  %_9.i = and i1 %_8.i, %_7.i
  br i1 %_9.i, label %panic1.i, label %bb2.i

panic.i:                                          ; preds = %start
; call core::panicking::panic_const::panic_const_rem_by_zero
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_cfadfe50189b479c98ba1a525fcca3da) #15
  unreachable

bb2.i:                                            ; preds = %bb1.i
  %_13.i = icmp eq i32 %q.1, 0
  br i1 %_13.i, label %panic2.i, label %bb3.i

panic1.i:                                         ; preds = %bb1.i
; call core::panicking::panic_const::panic_const_rem_overflow
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_cfadfe50189b479c98ba1a525fcca3da) #15
  unreachable

bb3.i:                                            ; preds = %bb2.i
  %_14.i = icmp eq i32 %q.1, -1
  %_15.i = icmp eq i32 %p.1, -2147483648
  %_16.i = and i1 %_15.i, %_14.i
  br i1 %_16.i, label %panic3.i, label %_RNvXCs40pD7sqFkkI_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Rem3rem.exit

panic2.i:                                         ; preds = %bb2.i
; call core::panicking::panic_const::panic_const_rem_by_zero
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_5c3051534010064020301a98078891b7) #15
  unreachable

panic3.i:                                         ; preds = %bb3.i
; call core::panicking::panic_const::panic_const_rem_overflow
  tail call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_5c3051534010064020301a98078891b7) #15
  unreachable

_RNvXCs40pD7sqFkkI_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Rem3rem.exit: ; preds = %bb3.i
  %_3.i = srem i32 %p.0, %q.0
  %_10.i = srem i32 %p.1, %q.1
  %0 = insertvalue { i32, i32 } poison, i32 %_3.i, 0
  %1 = insertvalue { i32, i32 } %0, i32 %_10.i, 1
  ret { i32, i32 } %1
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #5

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #6

; std::panicking::catch_unwind::cleanup
; Function Attrs: cold minsize nonlazybind optsize uwtable
declare { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr noundef) unnamed_addr #7

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() unnamed_addr #6

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(1), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; core::panicking::panic_const::panic_const_rem_by_zero
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #8

; core::panicking::panic_const::panic_const_rem_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_rem_overflow(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #8

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr noundef nonnull captures(address), i64 noundef, i64 noundef range(i64 1, -9223372036854775807)) unnamed_addr #9

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #10 !guid !51 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs40pD7sqFkkI_4main4main, ptr %_7.i, align 8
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
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #6 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { cold minsize nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #12 = { nounwind }
attributes #13 = { cold noreturn nounwind }
attributes #14 = { cold }
attributes #15 = { noreturn }

!llvm.module.flags = !{!7, !8, !9, !10}
!llvm.ident = !{!11}

!0 = !{i64 -4962637366543906983}
!1 = !{i64 -1394712348687040421}
!2 = !{i64 -3319277751822943392}
!3 = !{i64 6174181684875056931}
!4 = !{i64 -2859385500491857697}
!5 = !{i64 -4608025589378564482}
!6 = !{i64 -3034554225261736855}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"PIE Level", i32 2}
!9 = !{i32 2, !"RtLibUseGOT", i32 1}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!12 = !{i64 1111581126135572102}
!13 = !{i64 -6390511533938571832}
!14 = !{}
!15 = !{!16}
!16 = distinct !{!16, !17, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs40pD7sqFkkI_4main: %_1"}
!17 = distinct !{!17, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs40pD7sqFkkI_4main"}
!18 = !{i64 8}
!19 = !{i64 0, i64 -9223372036854775808}
!20 = !{!21, !16}
!21 = distinct !{!21, !22, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main: %self"}
!22 = distinct !{!22, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main"}
!23 = !{i64 1, i64 536870913}
!24 = !{!25, !16}
!25 = distinct !{!25, !26, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main: %self"}
!26 = distinct !{!26, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main"}
!27 = !{i64 -6405817921857805482}
!28 = distinct !{null}
!29 = !{i64 1310085284669281}
!30 = !{i64 -8325724233280409129}
!31 = !{i64 7033023715342094961}
!32 = !{!33}
!33 = distinct !{!33, !34, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs40pD7sqFkkI_4main: %_1"}
!34 = distinct !{!34, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs40pD7sqFkkI_4main"}
!35 = !{i64 -639796866960544717}
!36 = !{!37}
!37 = distinct !{!37, !38, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main: %_1"}
!38 = distinct !{!38, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultlINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs40pD7sqFkkI_4main"}
!39 = !{!40}
!40 = distinct !{!40, !41, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs40pD7sqFkkI_4main: %_1"}
!41 = distinct !{!41, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs40pD7sqFkkI_4main"}
!42 = !{!40, !37}
!43 = !{!44, !40, !37}
!44 = distinct !{!44, !45, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main: %self"}
!45 = distinct !{!45, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main"}
!46 = !{!47, !40, !37}
!47 = distinct !{!47, !48, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main: %self"}
!48 = distinct !{!48, !"_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs40pD7sqFkkI_4main"}
!49 = !{i64 117407530350386968}
!50 = !{i64 8678353725009498687}
!51 = !{i64 -2624081020897602054}
