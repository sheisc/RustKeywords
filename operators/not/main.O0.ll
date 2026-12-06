; ModuleID = '5hjs8dh7ci8xyddg6uc98hzdn'
source_filename = "5hjs8dh7ci8xyddg6uc98hzdn"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsc1TV9056SAo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc1TV9056SAo_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc1TV9056SAo_4main }>, align 8, !guid !0
@alloc_dc7328ce7f19e37d52bf735f2b0c4987 = private unnamed_addr constant [63 x i8] c"\08!true = \C0\11, !0b1010_0000 = \C3 \00\80i\0A\00\11, !Flags(0x0f) = \C3 \00\80i\04\00\01\0A\00", align 1, !guid !1

; <core::fmt::rt::Argument>::new_binary::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument10new_binaryhECsc1TV9056SAo_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !7 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsa_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_6Binary3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsc1TV9056SAo_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !8 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_lower_hex::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument13new_lower_hexhECsc1TV9056SAo_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !9 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<63, 3>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj3f_Kj3_ECsc1TV9056SAo_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !10 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsc1TV9056SAo_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !11 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<main::Flags>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCsc1TV9056SAo_4main5FlagsEBE_(i8 %dummy) unnamed_addr #0 !guid !12 {
start:
  %_0 = alloca [1 x i8], align 1
  store i8 %dummy, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !13
  %0 = load i8, ptr %_0, align 1
  ret i8 %0
}

; core::hint::black_box::<bool>
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECsc1TV9056SAo_4main(i1 zeroext %dummy) unnamed_addr #0 !guid !14 {
start:
  %_0 = alloca [1 x i8], align 1
  %0 = zext i1 %dummy to i8
  store i8 %0, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !13
  %1 = load i8, ptr %_0, align 1
  %2 = trunc nuw i8 %1 to i1
  ret i1 %2
}

; core::hint::black_box::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsc1TV9056SAo_4main(i8 %dummy) unnamed_addr #0 !guid !15 {
start:
  %_0 = alloca [1 x i8], align 1
  store i8 %dummy, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !13
  %0 = load i8, ptr %_0, align 1
  ret i8 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsc1TV9056SAo_4main(ptr %f) unnamed_addr #2 !guid !16 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc1TV9056SAo_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !13
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc1TV9056SAo_4main(ptr align 8 %_1) unnamed_addr #0 !guid !17 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsc1TV9056SAo_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsc1TV9056SAo_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsc1TV9056SAo_4main(ptr %_1) unnamed_addr #0 !guid !18 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc1TV9056SAo_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsc1TV9056SAo_4main4main() unnamed_addr #1 !guid !19 {
start:
  %_17 = alloca [16 x i8], align 8
  %_16 = alloca [16 x i8], align 8
  %_15 = alloca [16 x i8], align 8
  %args1 = alloca [48 x i8], align 8
  %args = alloca [24 x i8], align 8
  %f = alloca [1 x i8], align 1
  %x = alloca [1 x i8], align 1
  %b = alloca [1 x i8], align 1
; call core::hint::black_box::<bool>
  %_2 = call zeroext i1 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxbECsc1TV9056SAo_4main(i1 zeroext true)
  %0 = call zeroext i1 @not_bool(i1 zeroext %_2)
  %1 = zext i1 %0 to i8
  store i8 %1, ptr %b, align 1
; call core::hint::black_box::<u8>
  %_4 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsc1TV9056SAo_4main(i8 -96)
  %2 = call i8 @not_u8(i8 %_4)
  store i8 %2, ptr %x, align 1
; call core::hint::black_box::<main::Flags>
  %_6 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtCsc1TV9056SAo_4main5FlagsEBE_(i8 15)
  %3 = call i8 @not_flags(i8 %_6)
  store i8 %3, ptr %f, align 1
  store ptr %f, ptr %args, align 8
  %4 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %b, ptr %4, align 8
  %5 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %x, ptr %5, align 8
  %6 = getelementptr inbounds i8, ptr %args, i64 8
  %_20 = load ptr, ptr %6, align 8
; call <core::fmt::rt::Argument>::new_display::<bool>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaybECsc1TV9056SAo_4main(ptr sret([16 x i8]) align 8 %_15, ptr %_20)
  %7 = getelementptr inbounds i8, ptr %args, i64 16
  %_21 = load ptr, ptr %7, align 8
; call <core::fmt::rt::Argument>::new_binary::<u8>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument10new_binaryhECsc1TV9056SAo_4main(ptr sret([16 x i8]) align 8 %_16, ptr %_21)
  %_22 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_lower_hex::<u8>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument13new_lower_hexhECsc1TV9056SAo_4main(ptr sret([16 x i8]) align 8 %_17, ptr %_22)
  %8 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %_15, i64 16, i1 false)
  %9 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %9, ptr align 8 %_16, i64 16, i1 false)
  %10 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 %_17, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<63, 3>
  %11 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj3f_Kj3_ECsc1TV9056SAo_4main(ptr @alloc_dc7328ce7f19e37d52bf735f2b0c4987, ptr align 8 %args1)
  %_9.0 = extractvalue { ptr, ptr } %11, 0
  %_9.1 = extractvalue { ptr, ptr } %11, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_9.0, ptr %_9.1)
  ret void
}

; <main::Flags as core::ops::bit::Not>::not
; Function Attrs: nonlazybind uwtable
define internal i8 @_RNvXCsc1TV9056SAo_4mainNtB2_5FlagsNtNtNtCsiNekjdl96nZ_4core3ops3bit3Not3not(i8 %self) unnamed_addr #1 !guid !20 {
start:
  %_2 = xor i8 %self, -1
  ret i8 %_2
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsc1TV9056SAo_4main() unnamed_addr #0 !guid !21 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc1TV9056SAo_4main(ptr %_1) unnamed_addr #0 !guid !22 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsc1TV9056SAo_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Csc1TV9056SAo_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local zeroext i1 @not_bool(i1 zeroext %b) unnamed_addr #2 !guid !24 {
start:
  %_0 = xor i1 %b, true
  ret i1 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i8 @not_flags(i8 %f) unnamed_addr #2 !guid !25 {
start:
; call <main::Flags as core::ops::bit::Not>::not
  %_0 = call i8 @_RNvXCsc1TV9056SAo_4mainNtB2_5FlagsNtNtNtCsiNekjdl96nZ_4core3ops3bit3Not3not(i8 %f)
  ret i8 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i8 @not_u8(i8 %x) unnamed_addr #2 !guid !26 {
start:
  %_0 = xor i8 %x, -1
  ret i8 %_0
}

; <u8 as core::fmt::Binary>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsa_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_6Binary3fmt(ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <bool as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsg_NtCsiNekjdl96nZ_4core3fmtbNtB5_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; <u8 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #5 !guid !27 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsc1TV9056SAo_4main(ptr @_RNvCsc1TV9056SAo_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nonlazybind "target-cpu"="x86-64" }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i64 6229581025006005612}
!1 = !{i64 -2560519464800394669}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 2, !"RtLibUseGOT", i32 1}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!7 = !{i64 -12776911455054019}
!8 = !{i64 -8958804519065349758}
!9 = !{i64 6323141564023394789}
!10 = !{i64 -4011366156662699523}
!11 = !{i64 -8136739645417892127}
!12 = !{i64 -612858137027341692}
!13 = !{i64 1309711622514442}
!14 = !{i64 -6193737521734279185}
!15 = !{i64 1817549190806245373}
!16 = !{i64 3789989742323987452}
!17 = !{i64 5892508986160029993}
!18 = !{i64 8070657751155746823}
!19 = !{i64 -3815714455410457190}
!20 = !{i64 -7317499313863270588}
!21 = !{i64 -6950280755772833956}
!22 = !{i64 6296628088256823418}
!23 = !{i64 -4310928909811897056}
!24 = !{i64 -2400898924695457030}
!25 = !{i64 3292152183957994477}
!26 = !{i64 -8094707271809007724}
!27 = !{i64 -2624081020897602054}
