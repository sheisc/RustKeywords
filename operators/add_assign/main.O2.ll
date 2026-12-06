; ModuleID = 'main.36a61e0c87097058-cgu.0'
source_filename = "main.36a61e0c87097058-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCs4GTtzMkJ2ho_4main }>, align 8, !guid !0
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs4GTtzMkJ2ho_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs4GTtzMkJ2ho_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs4GTtzMkJ2ho_4main }>, align 8, !guid !1
@alloc_b507a28608041a9890f93cc07c5610ce = private unnamed_addr constant [17 x i8] c"\04v = \C0\06, m = \C0\01\0A\00", align 1, !guid !2
@alloc_402b14d13dbcc17f1702f3a8802abba0 = private unnamed_addr constant [6 x i8] c"Meters", align 1, !guid !3
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !4
@alloc_1817a389837195d82a4b991a8a502526 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0B\00\00\00\05\00\00\00" }>, align 8, !guid !5

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs4GTtzMkJ2ho_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !11 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs4GTtzMkJ2ho_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !12 {
start:
  tail call void %f(), !inline_history !13
  tail call void asm sideeffect "", "~{memory}"() #8, !srcloc !14
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs4GTtzMkJ2ho_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !15 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !16, !noundef !16
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs4GTtzMkJ2ho_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs4GTtzMkJ2ho_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !17 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !16, !noundef !16
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs4GTtzMkJ2ho_4main(ptr noundef nonnull readonly %0), !noalias !18
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs4GTtzMkJ2ho_4main4main() unnamed_addr #0 !guid !21 {
start:
  %args = alloca [32 x i8], align 8
  %_10 = alloca [4 x i8], align 4
  %m = alloca [4 x i8], align 4
  %_6 = alloca [4 x i8], align 4
  %_5 = alloca [8 x i8], align 8
  %v = alloca [12 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %v)
  store i32 10, ptr %v, align 4
  %0 = getelementptr inbounds nuw i8, ptr %v, i64 4
  store i32 20, ptr %0, align 4
  %1 = getelementptr inbounds nuw i8, ptr %v, i64 8
  store i32 30, ptr %1, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i64 1, ptr %_5, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #8, !srcloc !14
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i32 3, ptr %_6, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #8, !srcloc !14
  %2 = load i64, ptr %_5, align 8, !noundef !16
  %3 = load i32, ptr %_6, align 4, !noundef !16
  call void @bump_at(ptr noalias nofree noundef nonnull align 4 %v, i64 noundef 3, i64 noundef %2, i32 noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %m)
  store i32 7, ptr %m, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %_10)
  store i32 2, ptr %_10, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_10) #8, !srcloc !14
  %4 = load i32, ptr %_10, align 4, !noundef !16
  call void @bump_meters(ptr noalias nofree noundef nonnull align 4 dereferenceable(4) %m, i32 noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %_10)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %v, ptr %args, align 8
  %_16.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXsa_NtCsiNekjdl96nZ_4core5arrayAlj3_NtNtB7_3fmt5Debug3fmtCs4GTtzMkJ2ho_4main, ptr %_16.sroa.4.0..sroa_idx, align 8
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %m, ptr %5, align 8
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs_Cs4GTtzMkJ2ho_4mainNtB4_6MetersNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_b507a28608041a9890f93cc07c5610ce, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %m)
  call void @llvm.lifetime.end.p0(ptr nonnull %v)
  ret void
}

; <&i32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRlNtB6_5Debug3fmtCs4GTtzMkJ2ho_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 !guid !22 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !16, !align !23, !noundef !16
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !24, !noalias !27, !noundef !16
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

; <main::Meters as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs_Cs4GTtzMkJ2ho_4mainNtB4_6MetersNtNtCsiNekjdl96nZ_4core3fmt5Debug3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #2 !guid !29 {
start:
  %_5 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store ptr %self, ptr %_5, align 8
; call <core::fmt::Formatter>::debug_tuple_field1_finish
  %_0 = call noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_402b14d13dbcc17f1702f3a8802abba0, i64 noundef 6, ptr noundef nonnull %_5, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  ret i1 %_0
}

; <[i32; 3] as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXsa_NtCsiNekjdl96nZ_4core5arrayAlj3_NtNtB7_3fmt5Debug3fmtCs4GTtzMkJ2ho_4main(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(12) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #0 personality ptr @rust_eh_personality !guid !30 {
start:
  %entry.i.i = alloca [8 x i8], align 8
  %_5.i = alloca [16 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_5.i), !noalias !31
; call <core::fmt::Formatter>::debug_list
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter10debug_list(ptr noalias nofree noundef nonnull sret([16 x i8]) align 8 captures(address) dereferenceable(16) %_5.i, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f), !noalias !35
  call void @llvm.lifetime.start.p0(ptr nonnull %entry.i.i), !noalias !36
  store ptr %self, ptr %entry.i.i, align 8, !noalias !36, !captures !39
; call <core::fmt::builders::DebugList>::entry
  %_9.i.i = call noundef nonnull align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i, ptr noundef nonnull %entry.i.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.0)
  call void @llvm.lifetime.end.p0(ptr nonnull %entry.i.i), !noalias !36
  %iter.sroa.0.06.i.ptr.1.i = getelementptr inbounds nuw i8, ptr %self, i64 4
  call void @llvm.lifetime.start.p0(ptr nonnull %entry.i.i), !noalias !36
  store ptr %iter.sroa.0.06.i.ptr.1.i, ptr %entry.i.i, align 8, !noalias !36, !captures !39
; call <core::fmt::builders::DebugList>::entry
  %_9.i.1.i = call noundef nonnull align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i, ptr noundef nonnull %entry.i.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.0)
  call void @llvm.lifetime.end.p0(ptr nonnull %entry.i.i), !noalias !36
  %iter.sroa.0.06.i.ptr.2.i = getelementptr inbounds nuw i8, ptr %self, i64 8
  call void @llvm.lifetime.start.p0(ptr nonnull %entry.i.i), !noalias !36
  store ptr %iter.sroa.0.06.i.ptr.2.i, ptr %entry.i.i, align 8, !noalias !36, !captures !39
; call <core::fmt::builders::DebugList>::entry
  %_9.i.2.i = call noundef nonnull align 8 ptr @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList5entry(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i, ptr noundef nonnull %entry.i.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.0)
  call void @llvm.lifetime.end.p0(ptr nonnull %entry.i.i), !noalias !36
; call <core::fmt::builders::DebugList>::finish
  %_0.i = call noundef zeroext i1 @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList6finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5.i)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5.i), !noalias !31
  ret i1 %_0.i
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @bump_at(ptr noalias nofree noundef nonnull align 4 captures(none) %v.0, i64 noundef range(i64 0, 2305843009213693952) %v.1, i64 noundef %i, i32 noundef %x) unnamed_addr #1 !guid !40 {
start:
  %_5 = icmp ult i64 %i, %v.1
  br i1 %_5, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %v.0, i64 %i
  %1 = load i32, ptr %0, align 4, !noundef !16
  %2 = add i32 %1, %x
  store i32 %2, ptr %0, align 4
  ret void

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  tail call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 noundef %i, i64 noundef %v.1, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24) @alloc_1817a389837195d82a4b991a8a502526) #9
  unreachable
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: readwrite) uwtable
define dso_local void @bump_meters(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %a, i32 noundef %b) unnamed_addr #3 !guid !41 {
start:
  %0 = load i32, ptr %a, align 4, !noundef !16
  %1 = add i32 %0, %b
  store i32 %1, ptr %a, align 4
  ret void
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

; <core::fmt::Formatter>::debug_tuple_field1_finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter25debug_tuple_field1_finish(ptr noalias nofree noundef align 8 dereferenceable(24), ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32)) unnamed_addr #0

; <core::fmt::Formatter>::debug_list
; Function Attrs: nonlazybind uwtable
declare void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter10debug_list(ptr dead_on_unwind noalias nofree noundef writable sret([16 x i8]) align 8 captures(address) dereferenceable(16), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #0

; <core::fmt::builders::DebugList>::finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_9DebugList6finish(ptr noalias nofree noundef align 8 dereferenceable(16)) unnamed_addr #0

; core::panicking::panic_bounds_check
; Function Attrs: cold minsize noinline noreturn nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 noundef, i64 noundef, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(24)) unnamed_addr #6

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !42 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs4GTtzMkJ2ho_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.1, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(argmem: readwrite) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { cold minsize noinline noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind }
attributes #9 = { noreturn }

!llvm.module.flags = !{!6, !7, !8, !9}
!llvm.ident = !{!10}

!0 = !{i64 7275331231045360010}
!1 = !{i64 -44391454591947270}
!2 = !{i64 -7105809770037524515}
!3 = !{i64 -7884077745744469536}
!4 = !{i64 -5118435893937297734}
!5 = !{i64 -8060172104347750688}
!6 = !{i32 8, !"PIC Level", i32 2}
!7 = !{i32 7, !"PIE Level", i32 2}
!8 = !{i32 2, !"RtLibUseGOT", i32 1}
!9 = !{i32 7, !"uwtable", i32 2}
!10 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!11 = !{i64 -3134166389506668006}
!12 = !{i64 -3906494712506894794}
!13 = distinct !{null}
!14 = !{i64 1309604248332017}
!15 = !{i64 6285639759223895678}
!16 = !{}
!17 = !{i64 3275812735350082496}
!18 = !{!19}
!19 = distinct !{!19, !20, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs4GTtzMkJ2ho_4main: %_1"}
!20 = distinct !{!20, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs4GTtzMkJ2ho_4main"}
!21 = !{i64 2467617078783763240}
!22 = !{i64 -4337439361471145221}
!23 = !{i64 4}
!24 = !{!25}
!25 = distinct !{!25, !26, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %f"}
!26 = distinct !{!26, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt"}
!27 = !{!28}
!28 = distinct !{!28, !26, !"_RNvXsQ_NtNtCsiNekjdl96nZ_4core3fmt3numlNtB7_5Debug3fmt: %self"}
!29 = !{i64 -2799796014894012034}
!30 = !{i64 2277214210522442639}
!31 = !{!32, !34}
!32 = distinct !{!32, !33, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSlNtB5_5Debug3fmtCs4GTtzMkJ2ho_4main: %self.0"}
!33 = distinct !{!33, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSlNtB5_5Debug3fmtCs4GTtzMkJ2ho_4main"}
!34 = distinct !{!34, !33, !"_RNvXsr_NtCsiNekjdl96nZ_4core3fmtSlNtB5_5Debug3fmtCs4GTtzMkJ2ho_4main: %f"}
!35 = !{!32}
!36 = !{!37, !32, !34}
!37 = distinct !{!37, !38, !"_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRlINtNtNtBa_5slice4iter4IterlEECs4GTtzMkJ2ho_4main: %self"}
!38 = distinct !{!38, !"_RINvMs6_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_9DebugList7entriesRlINtNtNtBa_5slice4iter4IterlEECs4GTtzMkJ2ho_4main"}
!39 = !{!"address", !"read_provenance"}
!40 = !{i64 -3205505074052744111}
!41 = !{i64 -6218937872521179913}
!42 = !{i64 -2624081020897602054}
