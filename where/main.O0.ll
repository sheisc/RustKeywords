; ModuleID = 'ad355hq4dypgbwwk4qcl8enek'
source_filename = "ad355hq4dypgbwwk4qcl8enek"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !0
@alloc_6cd040015f1332c2e584147d30fa3046 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0D\00\00\00\05\00\00\00" }>, align 8, !guid !1
@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsgUQ5dFs6yWl_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgUQ5dFs6yWl_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgUQ5dFs6yWl_4main }>, align 8, !guid !2
@alloc_b1b3cecaa6a7183967abcfd14f99ae78 = private unnamed_addr constant [7 x i8] c"\C0\01 \C0\01\0A\00", align 1, !guid !3

; main::sum3::<f64>
; Function Attrs: noinline nonlazybind uwtable
define internal double @_RINvCsgUQ5dFs6yWl_4main4sum3dEB2_(double %a, double %b, double %c) unnamed_addr #0 !guid !9 {
start:
; call <f64 as core::ops::arith::Add>::add
  %_4 = call double @_RNvXsc_NtNtCsiNekjdl96nZ_4core3ops5arithdNtB5_3Add3addCsgUQ5dFs6yWl_4main(double %a, double %b, ptr align 8 @alloc_6cd040015f1332c2e584147d30fa3046)
; call <f64 as core::ops::arith::Add>::add
  %_0 = call double @_RNvXsc_NtNtCsiNekjdl96nZ_4core3ops5arithdNtB5_3Add3addCsgUQ5dFs6yWl_4main(double %_4, double %c, ptr align 8 @alloc_6cd040015f1332c2e584147d30fa3046)
  ret double %_0
}

; main::sum3::<u32>
; Function Attrs: noinline nonlazybind uwtable
define internal i32 @_RINvCsgUQ5dFs6yWl_4main4sum3mEB2_(i32 %a, i32 %b, i32 %c) unnamed_addr #0 !guid !10 {
start:
; call <u32 as core::ops::arith::Add>::add
  %_4 = call i32 @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5arithmNtB5_3Add3addCsgUQ5dFs6yWl_4main(i32 %a, i32 %b, ptr align 8 @alloc_6cd040015f1332c2e584147d30fa3046)
; call <u32 as core::ops::arith::Add>::add
  %_0 = call i32 @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5arithmNtB5_3Add3addCsgUQ5dFs6yWl_4main(i32 %_4, i32 %c, ptr align 8 @alloc_6cd040015f1332c2e584147d30fa3046)
  ret i32 %_0
}

; <core::fmt::rt::Argument>::new_display::<f64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaydECsgUQ5dFs6yWl_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #1 !guid !11 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs7_NtNtCsiNekjdl96nZ_4core3fmt5floatdNtB7_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECsgUQ5dFs6yWl_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #1 !guid !12 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<7, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj7_Kj2_ECsgUQ5dFs6yWl_4main(ptr %template, ptr align 8 %args) unnamed_addr #1 !guid !13 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsgUQ5dFs6yWl_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #2 !guid !14 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<f64>
; Function Attrs: inlinehint nonlazybind uwtable
define internal double @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxdECsgUQ5dFs6yWl_4main(double %dummy) unnamed_addr #1 !guid !15 {
start:
  %_0 = alloca [8 x i8], align 8
  store double %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !16
  %0 = load double, ptr %_0, align 8
  ret double %0
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsgUQ5dFs6yWl_4main(i32 %dummy) unnamed_addr #1 !guid !17 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !16
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsgUQ5dFs6yWl_4main(ptr %f) unnamed_addr #0 !guid !18 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgUQ5dFs6yWl_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !16
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgUQ5dFs6yWl_4main(ptr align 8 %_1) unnamed_addr #1 !guid !19 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsgUQ5dFs6yWl_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsgUQ5dFs6yWl_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsgUQ5dFs6yWl_4main(ptr %_1) unnamed_addr #1 !guid !20 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgUQ5dFs6yWl_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsgUQ5dFs6yWl_4main4main() unnamed_addr #2 !guid !21 {
start:
  %_12 = alloca [16 x i8], align 8
  %_11 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %y = alloca [8 x i8], align 8
  %x = alloca [4 x i8], align 4
; call core::hint::black_box::<u32>
  %_2 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsgUQ5dFs6yWl_4main(i32 1)
; call main::sum3::<u32>
  %0 = call i32 @_RINvCsgUQ5dFs6yWl_4main4sum3mEB2_(i32 %_2, i32 2, i32 3)
  store i32 %0, ptr %x, align 4
; call core::hint::black_box::<f64>
  %_4 = call double @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxdECsgUQ5dFs6yWl_4main(double 1.500000e+00)
; call main::sum3::<f64>
  %1 = call double @_RINvCsgUQ5dFs6yWl_4main4sum3dEB2_(double %_4, double 2.000000e+00, double 3.000000e+00)
  store double %1, ptr %y, align 8
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECsgUQ5dFs6yWl_4main(ptr sret([16 x i8]) align 8 %_11, ptr align 4 %x)
; call <core::fmt::rt::Argument>::new_display::<f64>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaydECsgUQ5dFs6yWl_4main(ptr sret([16 x i8]) align 8 %_12, ptr align 8 %y)
  %2 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %2, ptr align 8 %_11, i64 16, i1 false)
  %3 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %3, ptr align 8 %_12, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<7, 2>
  %4 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj7_Kj2_ECsgUQ5dFs6yWl_4main(ptr @alloc_b1b3cecaa6a7183967abcfd14f99ae78, ptr align 8 %args)
  %_6.0 = extractvalue { ptr, ptr } %4, 0
  %_6.1 = extractvalue { ptr, ptr } %4, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_6.0, ptr %_6.1)
  ret void
}

; <u32 as core::ops::arith::Add>::add
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5arithmNtB5_3Add3addCsgUQ5dFs6yWl_4main(i32 %self, i32 %other, ptr align 8 %0) unnamed_addr #1 !guid !22 {
start:
  %_3.0 = add i32 %self, %other
  %_3.1 = icmp ult i32 %_3.0, %self
  br i1 %_3.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_3.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 %0) #7
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsgUQ5dFs6yWl_4main() unnamed_addr #1 !guid !23 {
start:
  ret i8 0
}

; <f64 as core::ops::arith::Add>::add
; Function Attrs: inlinehint nonlazybind uwtable
define internal double @_RNvXsc_NtNtCsiNekjdl96nZ_4core3ops5arithdNtB5_3Add3addCsgUQ5dFs6yWl_4main(double %self, double %other, ptr align 8 %0) unnamed_addr #1 !guid !24 {
start:
  %_0 = fadd double %self, %other
  ret double %_0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgUQ5dFs6yWl_4main(ptr %_1) unnamed_addr #1 !guid !25 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsgUQ5dFs6yWl_4main(ptr %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !26 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsgUQ5dFs6yWl_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <f64 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs7_NtNtCsiNekjdl96nZ_4core3fmt5floatdNtB7_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #2

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #2

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #2

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #4

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #6 !guid !27 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsgUQ5dFs6yWl_4main(ptr @_RNvCsgUQ5dFs6yWl_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nonlazybind "target-cpu"="x86-64" }
attributes #7 = { noreturn }

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{i64 1090147915981404080}
!1 = !{i64 -3779418827275620161}
!2 = !{i64 -2775992525141603917}
!3 = !{i64 -8181694594285604140}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 2, !"RtLibUseGOT", i32 1}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!9 = !{i64 -2876314005771736314}
!10 = !{i64 -6798539860613010325}
!11 = !{i64 5182651487682936865}
!12 = !{i64 -5527925283215073742}
!13 = !{i64 -8832592212019885168}
!14 = !{i64 6343096837281277611}
!15 = !{i64 3612494603869378142}
!16 = !{i64 1307877671478623}
!17 = !{i64 -7593628258790026329}
!18 = !{i64 2710359008365777261}
!19 = !{i64 1122070977863012804}
!20 = !{i64 4693809710644048217}
!21 = !{i64 5332964308173498408}
!22 = !{i64 -8104474190953040441}
!23 = !{i64 3753477374512025998}
!24 = !{i64 5188182569086995408}
!25 = !{i64 3683842284202152512}
!26 = !{i64 -1402015902745759905}
!27 = !{i64 -2624081020897602054}
