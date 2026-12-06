; ModuleID = 'main.2e0b9a90f93a2cb3-cgu.0'
source_filename = "main.2e0b9a90f93a2cb3-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs3X65sY1mtsl_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3X65sY1mtsl_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3X65sY1mtsl_4main }>, align 8, !guid !0
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !1
@alloc_ffb46fc9a04af06acca9590831535b9c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\17\00\00\00)\00\00\00" }>, align 8, !guid !2
@alloc_a238ee59ddf87c47479d2ff22bac5554 = private unnamed_addr constant [19 x i8] c"\C0\07 after \C0\07 polls\0A\00", align 1, !guid !3

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs3X65sY1mtsl_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !9 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3X65sY1mtsl_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !10 {
start:
  tail call void %f(), !inline_history !11
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !12
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3X65sY1mtsl_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !13 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3X65sY1mtsl_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs3X65sY1mtsl_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !15 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3X65sY1mtsl_4main(ptr noundef nonnull readonly %0), !noalias !16
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs3X65sY1mtsl_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !19 {
start:
  %args = alloca [32 x i8], align 8
  %v = alloca [4 x i8], align 4
  %polls = alloca [4 x i8], align 4
  %_4 = alloca [4 x i8], align 4
  %_3 = alloca [4 x i8], align 4
  %_2 = alloca [28 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i32 2, ptr %_3, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #8, !srcloc !12
  call void @llvm.lifetime.start.p0(ptr nonnull %_4)
  store i32 3, ptr %_4, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_4) #8, !srcloc !12
  %0 = load i32, ptr %_3, align 4, !noundef !14
  %1 = load i32, ptr %_4, align 4, !noundef !14
  call void @add_two(ptr noalias nofree noundef nonnull sret([28 x i8]) align 4 captures(none) dereferenceable(28) %_2, i32 noundef %0, i32 noundef %1)
  call void @llvm.lifetime.end.p0(ptr nonnull %_4)
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  %pinned.sroa.0.0.copyload = load i32, ptr %_2, align 4
  %pinned.sroa.4.0._2.sroa_idx = getelementptr inbounds nuw i8, ptr %_2, i64 4
  %pinned.sroa.4.0.copyload = load i32, ptr %pinned.sroa.4.0._2.sroa_idx, align 4
  %pinned.sroa.5.0._2.sroa_idx = getelementptr inbounds nuw i8, ptr %_2, i64 8
  %pinned.sroa.5.0.copyload = load i32, ptr %pinned.sroa.5.0._2.sroa_idx, align 4
  %pinned.sroa.7.0._2.sroa_idx = getelementptr inbounds nuw i8, ptr %_2, i64 12
  %pinned.sroa.7.0.copyload = load i32, ptr %pinned.sroa.7.0._2.sroa_idx, align 4
  %pinned.sroa.9.0._2.sroa_idx = getelementptr inbounds nuw i8, ptr %_2, i64 16
  %pinned.sroa.9.0.copyload = load i8, ptr %pinned.sroa.9.0._2.sroa_idx, align 4
  %pinned.sroa.134.0._2.sroa_idx = getelementptr inbounds nuw i8, ptr %_2, i64 20
  %pinned.sroa.134.0.copyload = load i32, ptr %pinned.sroa.134.0._2.sroa_idx, align 4
  %pinned.sroa.17.0._2.sroa_idx = getelementptr inbounds nuw i8, ptr %_2, i64 24
  %pinned.sroa.17.0.copyload = load i8, ptr %pinned.sroa.17.0._2.sroa_idx, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %polls)
  call void @llvm.lifetime.start.p0(ptr nonnull %v)
  %2 = trunc nuw i8 %pinned.sroa.17.0.copyload to i1
  switch i8 %pinned.sroa.9.0.copyload, label %default.unreachable30.i [
    i8 0, label %bb3.peel
    i8 1, label %panic.i
    i8 2, label %panic1.i
    i8 3, label %bb3.i.peel
    i8 4, label %bb10.i.peel
  ]

bb10.i.peel:                                      ; preds = %start
  br i1 %2, label %bb13.i.peel, label %bb3.peel

bb13.i.peel:                                      ; preds = %bb10.i.peel
  %_23.i.peel = add i32 %pinned.sroa.134.0.copyload, %pinned.sroa.7.0.copyload
  %3 = insertvalue { i32, i32 } { i32 0, i32 poison }, i32 %_23.i.peel, 1
  br label %bb3.peel

bb3.i.peel:                                       ; preds = %start
  br i1 %2, label %bb12.i.peel, label %bb3.peel

bb12.i.peel:                                      ; preds = %bb3.i.peel
  br label %bb3.peel

bb3.peel:                                         ; preds = %bb12.i.peel, %bb3.i.peel, %bb13.i.peel, %bb10.i.peel, %start
  %pinned.sroa.9.1.peel = phi i8 [ 1, %bb13.i.peel ], [ 3, %bb3.i.peel ], [ 3, %start ], [ 4, %bb10.i.peel ], [ 4, %bb12.i.peel ]
  %pinned.sroa.7.2.peel = phi i32 [ %pinned.sroa.7.0.copyload, %bb13.i.peel ], [ %pinned.sroa.7.0.copyload, %bb3.i.peel ], [ %pinned.sroa.7.0.copyload, %start ], [ %pinned.sroa.7.0.copyload, %bb10.i.peel ], [ %pinned.sroa.134.0.copyload, %bb12.i.peel ]
  %pinned.sroa.5.2.peel = phi i32 [ %pinned.sroa.5.0.copyload, %bb13.i.peel ], [ %pinned.sroa.5.0.copyload, %bb3.i.peel ], [ %pinned.sroa.4.0.copyload, %start ], [ %pinned.sroa.5.0.copyload, %bb10.i.peel ], [ %pinned.sroa.5.0.copyload, %bb12.i.peel ]
  %pinned.sroa.134.3.peel = phi i32 [ %pinned.sroa.134.0.copyload, %bb13.i.peel ], [ %pinned.sroa.134.0.copyload, %bb3.i.peel ], [ %pinned.sroa.0.0.copyload, %start ], [ %pinned.sroa.134.0.copyload, %bb10.i.peel ], [ %pinned.sroa.5.0.copyload, %bb12.i.peel ]
  %common.ret.op.i.peel = phi { i32, i32 } [ %3, %bb13.i.peel ], [ { i32 1, i32 undef }, %bb3.i.peel ], [ { i32 1, i32 undef }, %start ], [ { i32 1, i32 undef }, %bb10.i.peel ], [ { i32 1, i32 undef }, %bb12.i.peel ]
  %4 = extractvalue { i32, i32 } %common.ret.op.i.peel, 0
  %5 = trunc nuw i32 %4 to i1
  br i1 %5, label %bb2, label %bb4

bb2:                                              ; preds = %bb3.peel
  switch i8 %pinned.sroa.9.1.peel, label %default.unreachable [
    i8 4, label %bb3.jt1
    i8 1, label %panic.i
    i8 3, label %bb3.jt4
  ]

default.unreachable:                              ; preds = %bb2
  unreachable

default.unreachable30.i:                          ; preds = %start
  unreachable

panic.i:                                          ; preds = %bb2, %start
; call core::panicking::panic_const::panic_const_async_fn_resumed
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const28panic_const_async_fn_resumed(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_ffb46fc9a04af06acca9590831535b9c) #9
  unreachable

panic1.i:                                         ; preds = %start
; call core::panicking::panic_const::panic_const_async_fn_resumed_panic
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const34panic_const_async_fn_resumed_panic(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_ffb46fc9a04af06acca9590831535b9c) #9
  unreachable

bb3.jt4:                                          ; preds = %bb2
  br label %bb3.jt1

bb3.jt1:                                          ; preds = %bb3.jt4, %bb2
  %pinned.sroa.134.014 = phi i32 [ %pinned.sroa.134.3.peel, %bb2 ], [ %pinned.sroa.5.2.peel, %bb3.jt4 ]
  %pinned.sroa.7.013 = phi i32 [ %pinned.sroa.7.2.peel, %bb2 ], [ %pinned.sroa.134.3.peel, %bb3.jt4 ]
  %6 = phi i32 [ 2, %bb2 ], [ 3, %bb3.jt4 ]
  %_23.i = add i32 %pinned.sroa.134.014, %pinned.sroa.7.013
  %7 = insertvalue { i32, i32 } { i32 0, i32 poison }, i32 %_23.i, 1
  br label %bb4

bb4:                                              ; preds = %bb3.jt1, %bb3.peel
  %common.ret.op.i.lcssa = phi { i32, i32 } [ %common.ret.op.i.peel, %bb3.peel ], [ %7, %bb3.jt1 ]
  %.lcssa10 = phi i32 [ 1, %bb3.peel ], [ %6, %bb3.jt1 ]
  store i32 %.lcssa10, ptr %polls, align 4
  %8 = extractvalue { i32, i32 } %common.ret.op.i.lcssa, 1
  store i32 %8, ptr %v, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %v, ptr %args, align 8
  %_19.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_19.sroa.4.0..sroa_idx, align 8
  %9 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %polls, ptr %9, align 8
  %_20.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %_20.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_a238ee59ddf87c47479d2ff22bac5554, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %v)
  call void @llvm.lifetime.end.p0(ptr nonnull %polls)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: write) uwtable
define dso_local void @add_two(ptr dead_on_unwind noalias nofree noundef writable writeonly sret([28 x i8]) align 4 captures(none) dereferenceable(28) initializes((0, 8), (16, 17)) %_0, i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !20 {
start:
  store i32 %a, ptr %_0, align 4
  %0 = getelementptr inbounds nuw i8, ptr %_0, i64 4
  store i32 %b, ptr %0, align 4
  %1 = getelementptr inbounds nuw i8, ptr %_0, i64 16
  store i8 0, ptr %1, align 4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; core::panicking::panic_const::panic_const_async_fn_resumed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const28panic_const_async_fn_resumed(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #6

; core::panicking::panic_const::panic_const_async_fn_resumed_panic
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const34panic_const_async_fn_resumed_panic(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #6

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #0

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !21 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs3X65sY1mtsl_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.0, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: write) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind }
attributes #9 = { noreturn }

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 5195642553297157178}
!1 = !{i64 788788255951057103}
!2 = !{i64 6166426622857803272}
!3 = !{i64 9160716394688781913}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 -1899767871939089415}
!10 = !{i64 -3226392370138204533}
!11 = distinct !{null}
!12 = !{i64 5815785152096586}
!13 = !{i64 7599427233838326408}
!14 = !{}
!15 = !{i64 -580348082836850642}
!16 = !{!17}
!17 = distinct !{!17, !18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3X65sY1mtsl_4main: %_1"}
!18 = distinct !{!18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3X65sY1mtsl_4main"}
!19 = !{i64 6088697233233308949}
!20 = !{i64 1416643791049542043}
!21 = !{i64 -2624081020897602054}
