; ModuleID = '9tzi6hmsni2fe8i9mk25jfo7j'
source_filename = "9tzi6hmsni2fe8i9mk25jfo7j"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsdshAkOQDhab_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdshAkOQDhab_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdshAkOQDhab_4main }>, align 8, !guid !0
@alloc_e839ae718e27a893f665c82e223dec64 = private unnamed_addr constant [26 x i8] c"\06get = \C0\0D, grid_get = \C0\01\0A\00", align 1, !guid !1
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !2
@alloc_9019da78d8b73a6ff9f6d43bc7bee5a1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0A\00\00\00\05\00\00\00" }>, align 8, !guid !3
@alloc_9214ede5b69892cad00034005a98370d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\1C\00\00\00\06\00\00\00" }>, align 8, !guid !4

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsdshAkOQDhab_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !10 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<26, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj1a_Kj2_ECsdshAkOQDhab_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !11 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsdshAkOQDhab_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !12 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::hint::black_box::<&main::Grid>
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRNtCsdshAkOQDhab_4main4GridEBF_(ptr align 4 %dummy) unnamed_addr #0 !guid !13 {
start:
  %_0 = alloca [8 x i8], align 8
  store ptr %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load ptr, ptr %_0, align 8
  ret ptr %0
}

; core::hint::black_box::<&[i32]>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSlECsdshAkOQDhab_4main(ptr align 4 %dummy.0, i64 %dummy.1) unnamed_addr #0 !guid !15 {
start:
  %_0 = alloca [16 x i8], align 8
  store ptr %dummy.0, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %dummy.1, ptr %0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %1 = load ptr, ptr %_0, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = insertvalue { ptr, i64 } poison, ptr %1, 0
  %5 = insertvalue { ptr, i64 } %4, i64 %3, 1
  ret { ptr, i64 } %5
}

; core::hint::black_box::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECsdshAkOQDhab_4main(i64 %dummy) unnamed_addr #0 !guid !16 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !14
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsdshAkOQDhab_4main(ptr %f) unnamed_addr #2 !guid !17 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsdshAkOQDhab_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !14
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdshAkOQDhab_4main(ptr align 8 %_1) unnamed_addr #0 !guid !18 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsdshAkOQDhab_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsdshAkOQDhab_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsdshAkOQDhab_4main(ptr %_1) unnamed_addr #0 !guid !19 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsdshAkOQDhab_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsdshAkOQDhab_4main4main() unnamed_addr #1 !guid !20 {
start:
  %_21 = alloca [16 x i8], align 8
  %_20 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %b = alloca [4 x i8], align 4
  %_8 = alloca [16 x i8], align 4
  %g = alloca [16 x i8], align 4
  %a = alloca [4 x i8], align 4
  %v = alloca [12 x i8], align 4
  %0 = getelementptr inbounds nuw i32, ptr %v, i64 0
  store i32 10, ptr %0, align 4
  %1 = getelementptr inbounds nuw i32, ptr %v, i64 1
  store i32 20, ptr %1, align 4
  %2 = getelementptr inbounds nuw i32, ptr %v, i64 2
  store i32 30, ptr %2, align 4
; call core::hint::black_box::<&[i32]>
  %3 = call { ptr, i64 } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRSlECsdshAkOQDhab_4main(ptr align 4 %v, i64 3)
  %_3.0 = extractvalue { ptr, i64 } %3, 0
  %_3.1 = extractvalue { ptr, i64 } %3, 1
; call core::hint::black_box::<usize>
  %_6 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECsdshAkOQDhab_4main(i64 2)
  %4 = call i32 @get(ptr align 4 %_3.0, i64 %_3.1, i64 %_6)
  store i32 %4, ptr %a, align 4
  %5 = getelementptr inbounds nuw i32, ptr %_8, i64 0
  store i32 1, ptr %5, align 4
  %6 = getelementptr inbounds nuw i32, ptr %_8, i64 1
  store i32 2, ptr %6, align 4
  %7 = getelementptr inbounds nuw i32, ptr %_8, i64 2
  store i32 3, ptr %7, align 4
  %8 = getelementptr inbounds nuw i32, ptr %_8, i64 3
  store i32 4, ptr %8, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %g, ptr align 4 %_8, i64 16, i1 false)
; call core::hint::black_box::<&main::Grid>
  %_10 = call align 4 ptr @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRNtCsdshAkOQDhab_4main4GridEBF_(ptr align 4 %g)
; call core::hint::black_box::<usize>
  %_12 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECsdshAkOQDhab_4main(i64 1)
; call core::hint::black_box::<usize>
  %_13 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECsdshAkOQDhab_4main(i64 0)
  %9 = call i32 @grid_get(ptr align 4 %_10, i64 %_12, i64 %_13)
  store i32 %9, ptr %b, align 4
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsdshAkOQDhab_4main(ptr sret([16 x i8]) align 8 %_20, ptr align 4 %a)
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECsdshAkOQDhab_4main(ptr sret([16 x i8]) align 8 %_21, ptr align 4 %b)
  %10 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 %_20, i64 16, i1 false)
  %11 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %_21, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<26, 2>
  %12 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj1a_Kj2_ECsdshAkOQDhab_4main(ptr @alloc_e839ae718e27a893f665c82e223dec64, ptr align 8 %args)
  %_15.0 = extractvalue { ptr, ptr } %12, 0
  %_15.1 = extractvalue { ptr, ptr } %12, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_15.0, ptr %_15.1)
  ret void
}

; <main::Grid as core::ops::index::Index<(usize, usize)>>::index
; Function Attrs: nonlazybind uwtable
define internal align 4 ptr @_RNvXCsdshAkOQDhab_4mainNtB2_4GridINtNtNtCsiNekjdl96nZ_4core3ops5index5IndexTjjEE5index(ptr align 4 %self, i64 %_2.0, i64 %_2.1, ptr align 8 %0) unnamed_addr #1 !guid !21 {
start:
  %1 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %_2.0, i64 2)
  %_7.0 = extractvalue { i64, i1 } %1, 0
  %_7.1 = extractvalue { i64, i1 } %1, 1
  br i1 %_7.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_8.0 = add i64 %_7.0, %_2.1
  %_8.1 = icmp ult i64 %_8.0, %_7.0
  br i1 %_8.1, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_mul_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 %0) #9
  unreachable

bb2:                                              ; preds = %bb1
  %_9 = icmp ult i64 %_8.0, 4
  br i1 %_9, label %bb3, label %panic2

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 %0) #9
  unreachable

bb3:                                              ; preds = %bb2
  %_0 = getelementptr inbounds nuw i32, ptr %self, i64 %_8.0
  ret ptr %_0

panic2:                                           ; preds = %bb2
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %_8.0, i64 4, ptr align 8 %0) #9
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsdshAkOQDhab_4main() unnamed_addr #0 !guid !22 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsdshAkOQDhab_4main(ptr %_1) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsdshAkOQDhab_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !24 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsdshAkOQDhab_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @get(ptr align 4 %s.0, i64 %s.1, i64 %i) unnamed_addr #2 !guid !25 {
start:
  %_4 = icmp ult i64 %i, %s.1
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw i32, ptr %s.0, i64 %i
  %_0 = load i32, ptr %0, align 4
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %i, i64 %s.1, ptr align 8 @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #9
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @grid_get(ptr align 4 %g, i64 %r, i64 %c) unnamed_addr #2 !guid !26 {
start:
; call <main::Grid as core::ops::index::Index<(usize, usize)>>::index
  %_4 = call align 4 ptr @_RNvXCsdshAkOQDhab_4mainNtB2_4GridINtNtNtCsiNekjdl96nZ_4core3ops5index5IndexTjjEE5index(ptr align 4 %g, i64 %r, i64 %c, ptr align 8 @alloc_9214ede5b69892cad00034005a98370d)
  %_0 = load i32, ptr %_4, align 4
  ret i32 %_0
}

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #4

; core::panicking::panic_const::panic_const_mul_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8) unnamed_addr #5

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #5

; core::panicking::panic_bounds_check
; Function Attrs: cold minsize noinline noreturn nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64, i64, ptr align 8) unnamed_addr #6

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #7

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #8 !guid !27 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsdshAkOQDhab_4main(ptr @_RNvCsdshAkOQDhab_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold minsize noinline noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nonlazybind "target-cpu"="x86-64" }
attributes #9 = { noreturn }

!llvm.module.flags = !{!5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = !{i64 1555246326948192690}
!1 = !{i64 6741146573188985960}
!2 = !{i64 7290619655021592651}
!3 = !{i64 -1061332952009060201}
!4 = !{i64 -5044333442135774820}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 2, !"RtLibUseGOT", i32 1}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!10 = !{i64 8456501111196891501}
!11 = !{i64 1284021270480629151}
!12 = !{i64 -7878981707906055318}
!13 = !{i64 -1442722324157359870}
!14 = !{i64 1310059514865499}
!15 = !{i64 -5438333912774663621}
!16 = !{i64 -2337174713388220150}
!17 = !{i64 8519224473297486981}
!18 = !{i64 -6909171294477755834}
!19 = !{i64 5033409946119986925}
!20 = !{i64 5686350053340426129}
!21 = !{i64 6800772038562549391}
!22 = !{i64 -5030359826032474602}
!23 = !{i64 -4267915429008269614}
!24 = !{i64 -4622233606661573568}
!25 = !{i64 4801778683895410101}
!26 = !{i64 1478877322027869059}
!27 = !{i64 -2624081020897602054}
