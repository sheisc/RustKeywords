; ModuleID = '82390jzvbumctta1cq38upuzr'
source_filename = "82390jzvbumctta1cq38upuzr"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslxYZ9Eg96kn_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslxYZ9Eg96kn_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslxYZ9Eg96kn_4main }>, align 8, !guid !0
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !1
@alloc_c763affaae02abac62d595378e8f92ce = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\19\00\00\00 \00\00\00" }>, align 8, !guid !2
@alloc_92f3060776b1674e929612798be8b160 = private unnamed_addr constant [21 x i8] c"\06tag = \C0\08, val = \C0\01\0A\00", align 1, !guid !3
@alloc_f1d1a6550d3d753ec225ef22f6bf9f11 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\12\00\00\00&\00\00\00" }>, align 8, !guid !4
@alloc_afa40ab0f543905ddef80cd5cc4ffc78 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\12\00\00\00\22\00\00\00" }>, align 8, !guid !5
@alloc_85818e98da7694577b6377b5eb6192dc = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\12\00\00\00\12\00\00\00" }>, align 8, !guid !6

; <core::fmt::rt::Argument>::new_display::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayhECslxYZ9Eg96kn_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !12 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECslxYZ9Eg96kn_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !13 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<21, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj15_Kj2_ECslxYZ9Eg96kn_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !14 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECslxYZ9Eg96kn_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !15 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECslxYZ9Eg96kn_4main(i32 %dummy) unnamed_addr #0 !guid !16 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !17
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslxYZ9Eg96kn_4main(ptr %f) unnamed_addr #2 !guid !18 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCslxYZ9Eg96kn_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !17
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslxYZ9Eg96kn_4main(ptr align 8 %_1) unnamed_addr #0 !guid !19 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECslxYZ9Eg96kn_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCslxYZ9Eg96kn_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCslxYZ9Eg96kn_4main(ptr %_1) unnamed_addr #0 !guid !20 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCslxYZ9Eg96kn_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCslxYZ9Eg96kn_4main4main() unnamed_addr #1 !guid !21 {
start:
  %_18 = alloca [16 x i8], align 8
  %_17 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %val = alloca [4 x i8], align 4
  %tag = alloca [1 x i8], align 1
  %p = alloca [5 x i8], align 1
; call core::hint::black_box::<u32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECslxYZ9Eg96kn_4main(i32 41)
  store i8 7, ptr %p, align 1
  %0 = getelementptr inbounds i8, ptr %p, i64 1
  store i32 %_2, ptr %0, align 1
  call void @bump_packed(ptr %p)
  %_24 = ptrtoint ptr %p to i64
  %_26 = icmp eq i64 %_24, 0
  %_27 = and i1 %_26, true
  %_28 = xor i1 %_27, true
  br i1 %_28, label %bb7, label %panic

bb7:                                              ; preds = %start
  %_9 = load i8, ptr %p, align 1
  %1 = getelementptr inbounds i8, ptr %p, i64 1
  %_10 = load i32, ptr %1, align 1
  store i8 %_9, ptr %tag, align 1
  store i32 %_10, ptr %val, align 4
; call <core::fmt::rt::Argument>::new_display::<u8>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayhECslxYZ9Eg96kn_4main(ptr sret([16 x i8]) align 8 %_17, ptr %tag)
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECslxYZ9Eg96kn_4main(ptr sret([16 x i8]) align 8 %_18, ptr align 4 %val)
  %2 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %2, ptr align 8 %_17, i64 16, i1 false)
  %3 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %3, ptr align 8 %_18, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<21, 2>
  %4 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj15_Kj2_ECslxYZ9Eg96kn_4main(ptr @alloc_92f3060776b1674e929612798be8b160, ptr align 8 %args)
  %_12.0 = extractvalue { ptr, ptr } %4, 0
  %_12.1 = extractvalue { ptr, ptr } %4, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_12.0, ptr %_12.1)
  ret void

panic:                                            ; preds = %start
; call core::panicking::panic_null_pointer_dereference
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking30panic_null_pointer_dereference(ptr align 8 @alloc_c763affaae02abac62d595378e8f92ce) #8
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCslxYZ9Eg96kn_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCslxYZ9Eg96kn_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCslxYZ9Eg96kn_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CslxYZ9Eg96kn_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @bump_packed(ptr %p) unnamed_addr #2 !guid !25 {
start:
  %_4.i = alloca [4 x i8], align 1
  %_3.i = alloca [4 x i8], align 1
  %ptr = getelementptr inbounds i8, ptr %p, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_3.i, ptr align 1 %ptr, i64 4, i1 false)
  %_0.i = load i32, ptr %_3.i, align 1
  %_6.0 = add i32 %_0.i, 1
  %_6.1 = icmp ult i32 %_6.0, %_0.i
  br i1 %_6.1, label %panic, label %bb2

bb2:                                              ; preds = %start
  store i32 %_6.0, ptr %_4.i, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ptr, ptr align 1 %_4.i, i64 4, i1 false)
  ret void

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_afa40ab0f543905ddef80cd5cc4ffc78) #9
  unreachable
}

; <u8 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; core::panicking::panic_null_pointer_dereference
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking30panic_null_pointer_dereference(ptr align 8) unnamed_addr #4

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 !guid !26 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECslxYZ9Eg96kn_4main(ptr @_RNvCslxYZ9Eg96kn_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn nounwind }
attributes #9 = { noreturn }

!llvm.module.flags = !{!7, !8, !9, !10}
!llvm.ident = !{!11}

!0 = !{i64 3834983538799396783}
!1 = !{i64 6462866825028269607}
!2 = !{i64 4955500333660905049}
!3 = !{i64 -301093356603413900}
!4 = !{i64 3661791618819847471}
!5 = !{i64 90584316590070089}
!6 = !{i64 -5197786503429018170}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"PIE Level", i32 2}
!9 = !{i32 2, !"RtLibUseGOT", i32 1}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!12 = !{i64 5291878819472154004}
!13 = !{i64 -5157112551447818327}
!14 = !{i64 -8593209997774473974}
!15 = !{i64 -1955281866595960524}
!16 = !{i64 -6309000523508940138}
!17 = !{i64 4298944436716987}
!18 = !{i64 -31927840785882676}
!19 = !{i64 3758800931417247198}
!20 = !{i64 527631302639731072}
!21 = !{i64 7206169478343220177}
!22 = !{i64 -8139833804407035657}
!23 = !{i64 229860033520125111}
!24 = !{i64 -7246914998018039994}
!25 = !{i64 -4036571972540224084}
!26 = !{i64 -2624081020897602054}
