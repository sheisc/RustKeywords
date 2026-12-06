; ModuleID = 'main.1c085259501d17e0-cgu.0'
source_filename = "main.1c085259501d17e0-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs2pdpK74LUp8_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs2pdpK74LUp8_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs2pdpK74LUp8_4main }>, align 8, !guid !0
@alloc_dab95c0413ba9b59bfee1a78b068a3df = private unnamed_addr constant [38 x i8] c"\C0\10 count(0..=255)=\C0\0E count(5..=4)=\C0\01\0A\00", align 1, !guid !1
@alloc_fad8087ce9ba23e86b71d97267724fb0 = private unnamed_addr constant [3 x i8] c"..=", align 1, !guid !2
@alloc_63d0cdb2fdc8483ec3ebe6998db842cf = private unnamed_addr constant [12 x i8] c" (exhausted)", align 1, !guid !3

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs2pdpK74LUp8_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #0 !guid !9 {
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
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs2pdpK74LUp8_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #1 !guid !10 {
start:
  tail call void %f(), !inline_history !11
  tail call void asm sideeffect "", "~{memory}"() #7, !srcloc !12
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs2pdpK74LUp8_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #2 !guid !13 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs2pdpK74LUp8_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs2pdpK74LUp8_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !15 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !14, !noundef !14
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs2pdpK74LUp8_4main(ptr noundef nonnull readonly %0), !noalias !16
  ret i32 0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs2pdpK74LUp8_4main4main() unnamed_addr #0 !guid !19 {
start:
  %args = alloca [48 x i8], align 8
  %_9 = alloca [1 x i8], align 1
  %_8 = alloca [1 x i8], align 1
  %e = alloca [4 x i8], align 4
  %_6 = alloca [1 x i8], align 1
  %_5 = alloca [1 x i8], align 1
  %c = alloca [4 x i8], align 4
  %_3 = alloca [1 x i8], align 1
  %_2 = alloca [1 x i8], align 1
  %r = alloca [3 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %r)
  call void @llvm.lifetime.start.p0(ptr nonnull %_2)
  store i8 1, ptr %_2, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_2) #7, !srcloc !12
  call void @llvm.lifetime.start.p0(ptr nonnull %_3)
  store i8 3, ptr %_3, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_3) #7, !srcloc !12
  %0 = load i8, ptr %_2, align 1, !noundef !14
  %1 = load i8, ptr %_3, align 1, !noundef !14
  %2 = call i24 @make_range(i8 noundef %0, i8 noundef %1)
  store i24 %2, ptr %r, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_3)
  call void @llvm.lifetime.end.p0(ptr nonnull %_2)
  call void @llvm.lifetime.start.p0(ptr nonnull %c)
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
  store i8 0, ptr %_5, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_5) #7, !srcloc !12
  call void @llvm.lifetime.start.p0(ptr nonnull %_6)
  store i8 -1, ptr %_6, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_6) #7, !srcloc !12
  %3 = load i8, ptr %_5, align 1, !noundef !14
  %4 = load i8, ptr %_6, align 1, !noundef !14
  %5 = call noundef i32 @count_incl(i8 noundef %3, i8 noundef %4)
  store i32 %5, ptr %c, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_6)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  call void @llvm.lifetime.start.p0(ptr nonnull %e)
  call void @llvm.lifetime.start.p0(ptr nonnull %_8)
  store i8 5, ptr %_8, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_8) #7, !srcloc !12
  call void @llvm.lifetime.start.p0(ptr nonnull %_9)
  store i8 4, ptr %_9, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %_9) #7, !srcloc !12
  %6 = load i8, ptr %_8, align 1, !noundef !14
  %7 = load i8, ptr %_9, align 1, !noundef !14
  %8 = call noundef i32 @count_incl(i8 noundef %6, i8 noundef %7)
  store i32 %8, ptr %e, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %_9)
  call void @llvm.lifetime.end.p0(ptr nonnull %_8)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %r, ptr %args, align 8
  %_16.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs7_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusivehENtNtB9_3fmt5Debug3fmtCs2pdpK74LUp8_4main, ptr %_16.sroa.4.0..sroa_idx, align 8
  %9 = getelementptr inbounds nuw i8, ptr %args, i64 16
  store ptr %c, ptr %9, align 8
  %_17.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 24
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_17.sroa.4.0..sroa_idx, align 8
  %10 = getelementptr inbounds nuw i8, ptr %args, i64 32
  store ptr %e, ptr %10, align 8
  %_18.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 40
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %_18.sroa.4.0..sroa_idx, align 8
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_dab95c0413ba9b59bfee1a78b068a3df, ptr noundef nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.lifetime.end.p0(ptr nonnull %e)
  call void @llvm.lifetime.end.p0(ptr nonnull %c)
  call void @llvm.lifetime.end.p0(ptr nonnull %r)
  ret void
}

; <core::ops::range::RangeInclusive<u8> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs7_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusivehENtNtB9_3fmt5Debug3fmtCs2pdpK74LUp8_4main(ptr noalias nofree noundef readonly captures(address, read_provenance) dereferenceable(3) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %fmt) unnamed_addr #0 !guid !20 {
start:
  %_4 = getelementptr inbounds nuw i8, ptr %self, i64 1
  %0 = getelementptr inbounds nuw i8, ptr %fmt, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !21, !noalias !24, !noundef !14
  %_5.i = and i32 %_6.i, 33554432
  %_3.not.i = icmp eq i32 %_5.i, 0
  br i1 %_3.not.i, label %bb2.i, label %bb1.i

bb2.i:                                            ; preds = %start
  %_7.i = and i32 %_6.i, 67108864
  %_4.not.i = icmp eq i32 %_7.i, 0
  br i1 %_4.not.i, label %bb4.i, label %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit

bb1.i:                                            ; preds = %start
; call <u8 as core::fmt::LowerHex>::fmt
  %1 = tail call noundef zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_4, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %1, label %bb6, label %bb9

bb4.i:                                            ; preds = %bb2.i
; call <u8 as core::fmt::Display>::fmt
  %2 = tail call noundef zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_4, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %2, label %bb6, label %bb9

_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit: ; preds = %bb2.i
; call <u8 as core::fmt::UpperHex>::fmt
  %3 = tail call noundef zeroext i1 @_RNvXsg_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_4, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %3, label %bb6, label %bb9

bb9:                                              ; preds = %bb4.i, %bb1.i, %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit
  %_32.0 = load ptr, ptr %fmt, align 8, !nonnull !14, !noundef !14
  %4 = getelementptr inbounds nuw i8, ptr %fmt, i64 8
  %_32.1 = load ptr, ptr %4, align 8, !nonnull !14, !align !26, !noundef !14
  %5 = getelementptr inbounds nuw i8, ptr %_32.1, i64 24
  %6 = load ptr, ptr %5, align 8, !invariant.load !14, !nonnull !14
  %7 = tail call noundef zeroext i1 %6(ptr noundef nonnull %_32.0, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_fad8087ce9ba23e86b71d97267724fb0, i64 noundef 3)
  br i1 %7, label %bb6, label %bb15

bb15:                                             ; preds = %bb9
  %_10 = getelementptr inbounds nuw i8, ptr %self, i64 2
  %_6.i13 = load i32, ptr %0, align 8, !alias.scope !27, !noalias !30, !noundef !14
  %_5.i14 = and i32 %_6.i13, 33554432
  %_3.not.i15 = icmp eq i32 %_5.i14, 0
  br i1 %_3.not.i15, label %bb2.i18, label %bb1.i16

bb2.i18:                                          ; preds = %bb15
  %_7.i19 = and i32 %_6.i13, 67108864
  %_4.not.i20 = icmp eq i32 %_7.i19, 0
  br i1 %_4.not.i20, label %bb4.i22, label %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit23

bb1.i16:                                          ; preds = %bb15
; call <u8 as core::fmt::LowerHex>::fmt
  %8 = tail call noundef zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_10, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %8, label %bb6, label %bb17

bb4.i22:                                          ; preds = %bb2.i18
; call <u8 as core::fmt::Display>::fmt
  %9 = tail call noundef zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_10, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %9, label %bb6, label %bb17

_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit23: ; preds = %bb2.i18
; call <u8 as core::fmt::UpperHex>::fmt
  %10 = tail call noundef zeroext i1 @_RNvXsg_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) dereferenceable(1) %_10, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %fmt)
  br i1 %10, label %bb6, label %bb17

bb17:                                             ; preds = %bb4.i22, %bb1.i16, %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit23
  %11 = load i8, ptr %self, align 1, !range !32, !noundef !14
  %_12 = trunc nuw i8 %11 to i1
  br i1 %_12, label %bb18, label %bb6

bb18:                                             ; preds = %bb17
  %_53.0 = load ptr, ptr %fmt, align 8, !nonnull !14, !noundef !14
  %_53.1 = load ptr, ptr %4, align 8, !nonnull !14, !align !26, !noundef !14
  %12 = getelementptr inbounds nuw i8, ptr %_53.1, i64 24
  %13 = load ptr, ptr %12, align 8, !invariant.load !14, !nonnull !14
  %14 = tail call noundef zeroext i1 %13(ptr noundef nonnull %_53.0, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) @alloc_63d0cdb2fdc8483ec3ebe6998db842cf, i64 noundef 12)
  br label %bb6

bb6:                                              ; preds = %bb4.i22, %bb1.i16, %bb4.i, %bb1.i, %bb18, %bb17, %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit23, %bb9, %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit
  %_0.sroa.0.0 = phi i1 [ true, %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit23 ], [ true, %_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt.exit ], [ true, %bb9 ], [ %14, %bb18 ], [ false, %bb17 ], [ true, %bb1.i ], [ true, %bb4.i ], [ true, %bb1.i16 ], [ true, %bb4.i22 ]
  ret i1 %_0.sroa.0.0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 257) i32 @count_incl(i8 noundef %a, i8 noundef %b) unnamed_addr #3 !guid !33 {
start:
  %_0.i.not.i6 = icmp ugt i8 %a, %b
  %0 = sub nuw i8 %b, %a
  %1 = zext i8 %0 to i32
  %2 = add nuw nsw i32 %1, 1
  %n.sroa.0.0.lcssa = select i1 %_0.i.not.i6, i32 0, i32 %2
  ret i32 %n.sroa.0.0.lcssa
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local i24 @make_range(i8 noundef %a, i8 noundef %b) unnamed_addr #3 !guid !34 {
start:
  %_0.sroa.3.0.insert.ext = zext i8 %b to i24
  %_0.sroa.3.0.insert.shift = shl nuw i24 %_0.sroa.3.0.insert.ext, 16
  %_0.sroa.2.0.insert.ext = zext i8 %a to i24
  %_0.sroa.2.0.insert.shift = shl nuw nsw i24 %_0.sroa.2.0.insert.ext, 8
  %_0.sroa.2.0.insert.insert = or disjoint i24 %_0.sroa.3.0.insert.shift, %_0.sroa.2.0.insert.shift
  ret i24 %_0.sroa.2.0.insert.insert
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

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

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #5

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !35 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCs2pdpK74LUp8_4main4main, ptr %_7.i, align 8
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

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 8278773291719456486}
!1 = !{i64 472490451359507092}
!2 = !{i64 -9000091340015117172}
!3 = !{i64 -4196138033283406986}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 4985773817663157523}
!10 = !{i64 6704972689859572279}
!11 = distinct !{null}
!12 = !{i64 1309114622060159}
!13 = !{i64 -6953383584086473613}
!14 = !{}
!15 = !{i64 -955694892369695335}
!16 = !{!17}
!17 = distinct !{!17, !18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs2pdpK74LUp8_4main: %_1"}
!18 = distinct !{!18, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs2pdpK74LUp8_4main"}
!19 = !{i64 -6944617499377343863}
!20 = !{i64 -9131978913157667811}
!21 = !{!22}
!22 = distinct !{!22, !23, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %f"}
!23 = distinct !{!23, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt"}
!24 = !{!25}
!25 = distinct !{!25, !23, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %self"}
!26 = !{i64 8}
!27 = !{!28}
!28 = distinct !{!28, !29, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %f"}
!29 = distinct !{!29, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt"}
!30 = !{!31}
!31 = distinct !{!31, !29, !"_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmt: %self"}
!32 = !{i8 0, i8 2}
!33 = !{i64 -5347634977360449441}
!34 = !{i64 3935006620175566776}
!35 = !{i64 -2624081020897602054}
