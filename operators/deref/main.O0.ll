; ModuleID = 'ermki9hiqk5i115fhbpi5qt3a'
source_filename = "ermki9hiqk5i115fhbpi5qt3a"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs3YfyhffYcs9_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3YfyhffYcs9_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3YfyhffYcs9_4main }>, align 8, !guid !0
@alloc_6b52ea83f0bb48cecb393b17e7057ea9 = private unnamed_addr constant [35 x i8] c"\0Bload(&7) = \C0\11, load_wrapper = \C0\01\0A\00", align 1, !guid !1
@alloc_11186f11f94bf489d7a2e6bc748026ed = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/non_null.rs\00", align 1, !guid !2
@alloc_6ef9b0f491675417e9d7bae7faa41a81 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_11186f11f94bf489d7a2e6bc748026ed, [16 x i8] c"P\00\00\00\00\00\00\00s\05\00\00\12\00\00\00" }>, align 8, !guid !3
@alloc_7a7b9d85317d0285dbd062b15f6664a2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_11186f11f94bf489d7a2e6bc748026ed, [16 x i8] c"P\00\00\00\00\00\00\00\1A\01\00\00\1B\00\00\00" }>, align 8, !guid !4
@anon.eff78afb0731f62f4f20920466ab8a50.0 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] zeroinitializer, [8 x i8] undef }>, align 8, !guid !5
@alloc_0625062a5eee489a7813ee965a38d15a = private unnamed_addr constant [198 x i8] c"unsafe precondition(s) violated: Alignment::new_unchecked requires a power of two\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !6
@alloc_8cf3531fd3c828ab298b686071a40c17 = private unnamed_addr constant [259 x i8] c"unsafe precondition(s) violated: Layout::from_size_alignment_unchecked requires that the rounded-up allocation size does not exceed isize::MAX\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !7
@alloc_560a59ed819b9d9a5841f6e731c4c8e5 = private unnamed_addr constant [210 x i8] c"unsafe precondition(s) violated: NonNull::new_unchecked requires that the pointer is non-null\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !8
@alloc_96fba0c716eb51ad19765b07f7eae685 = private unnamed_addr constant [82 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/mem/alignment.rs\00", align 1, !guid !9
@alloc_36393010b8cf9b5eb6bfd9d184cd4568 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_96fba0c716eb51ad19765b07f7eae685, [16 x i8] c"Q\00\00\00\00\00\00\00\A1\00\00\00\12\00\00\00" }>, align 8, !guid !10
@alloc_bdcb46edc30d2942940ea5a6657fe31a = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/alloc/layout.rs\00", align 1, !guid !11
@alloc_ea0a7407f7811b555b2c623eacc92a18 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_bdcb46edc30d2942940ea5a6657fe31a, [16 x i8] c"P\00\00\00\00\00\00\00\07\01\00\00\12\00\00\00" }>, align 8, !guid !12
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !13
@alloc_5b29c7f4e7cc01a37c515007e45eaf0b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\1A\00\00\00\0B\00\00\00" }>, align 8, !guid !14
@alloc_a3abca32bf0d5af6d3c889ef394fe357 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\1A\00\00\00\05\00\00\00" }>, align 8, !guid !15

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs3YfyhffYcs9_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !21 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<35, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj23_Kj2_ECs3YfyhffYcs9_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !22 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs3YfyhffYcs9_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !23 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::ptr::drop_glue::<alloc::boxed::Box<i32>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxlEECs3YfyhffYcs9_4main(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !24 {
start:
  %0 = alloca [16 x i8], align 8
  %_6 = load ptr, ptr %_1, align 8
  br label %bb3

bb3:                                              ; preds = %start
; call <alloc::boxed::Box<i32> as core::ops::drop::Drop>::drop
  call void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxlENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs3YfyhffYcs9_4main(ptr align 8 %_1)
  ret void

bb4:                                              ; No predecessors!
; invoke <alloc::boxed::Box<i32> as core::ops::drop::Drop>::drop
  invoke void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxlENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs3YfyhffYcs9_4main(ptr align 8 %_1) #15
          to label %bb2 unwind label %terminate

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #16
  unreachable

bb2:                                              ; preds = %bb4
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1
  resume { ptr, i32 } %6
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs3YfyhffYcs9_4main(i32 %dummy) unnamed_addr #0 !guid !25 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !26
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3YfyhffYcs9_4main(ptr %f) unnamed_addr #2 !guid !27 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs3YfyhffYcs9_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !26
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3YfyhffYcs9_4main(ptr align 8 %_1) unnamed_addr #0 !guid !28 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs3YfyhffYcs9_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs3YfyhffYcs9_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs3YfyhffYcs9_4main(ptr %_1) unnamed_addr #0 !guid !29 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs3YfyhffYcs9_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs3YfyhffYcs9_4main4main() unnamed_addr #1 personality ptr @rust_eh_personality !guid !30 {
start:
  %_17 = alloca [16 x i8], align 8
  %_16 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %b = alloca [4 x i8], align 4
  %w = alloca [4 x i8], align 4
  %a = alloca [4 x i8], align 4
  %x = alloca [4 x i8], align 4
; call core::hint::black_box::<i32>
  %0 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs3YfyhffYcs9_4main(i32 7)
  store i32 %0, ptr %x, align 4
  %1 = call i32 @load(ptr align 4 %x)
  store i32 %1, ptr %a, align 4
; call core::hint::black_box::<i32>
  %_5 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs3YfyhffYcs9_4main(i32 30)
  store i32 %_5, ptr %w, align 4
; call core::hint::black_box::<i32>
  %_9 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs3YfyhffYcs9_4main(i32 5)
; call alloc::boxed::box_new_uninit
  %_3.i = call ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCs3YfyhffYcs9_4main(i64 4, i64 4)
  store i32 %_9, ptr %_3.i, align 4
  %2 = call i32 @load_wrapper(ptr align 4 %w, ptr align 4 %_3.i)
  store i32 %2, ptr %b, align 4
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs3YfyhffYcs9_4main(ptr sret([16 x i8]) align 8 %_16, ptr align 4 %a)
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs3YfyhffYcs9_4main(ptr sret([16 x i8]) align 8 %_17, ptr align 4 %b)
  %3 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %3, ptr align 8 %_16, i64 16, i1 false)
  %4 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %4, ptr align 8 %_17, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<35, 2>
  %5 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj23_Kj2_ECs3YfyhffYcs9_4main(ptr @alloc_6b52ea83f0bb48cecb393b17e7057ea9, ptr align 8 %args)
  %_11.0 = extractvalue { ptr, ptr } %5, 0
  %_11.1 = extractvalue { ptr, ptr } %5, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_11.0, ptr %_11.1)
  ret void
}

; <alloc::alloc::Global>::alloc_impl_runtime
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvMs0_NtCs5SeityxpVkl_5alloc5allocNtB5_6Global18alloc_impl_runtimeCs3YfyhffYcs9_4main(i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #0 !guid !31 {
start:
  %self1 = alloca [8 x i8], align 8
  %self = alloca [8 x i8], align 8
  %_9 = alloca [8 x i8], align 8
  %raw_ptr = alloca [8 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %0 = icmp eq i64 %layout.1, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
  %self2 = inttoptr i64 %layout.0 to ptr
  %self3 = inttoptr i64 %layout.0 to ptr
  br label %bb8

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4

bb8:                                              ; preds = %bb2
  %_19 = inttoptr i64 %layout.0 to ptr
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs3YfyhffYcs9_4main(ptr %_19, ptr align 8 @alloc_6ef9b0f491675417e9d7bae7faa41a81) #17
  br label %bb10

bb10:                                             ; preds = %bb8
  store ptr %self3, ptr %_0, align 8
  %1 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 0, ptr %1, align 8
  br label %bb6

bb6:                                              ; preds = %bb22, %bb10
  br label %bb7

bb4:                                              ; preds = %bb1
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #17
; call __rustc::__rust_alloc
  %2 = call ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 %layout.1, i64 %layout.0) #17
  store ptr %2, ptr %raw_ptr, align 8
  br label %bb5

bb3:                                              ; preds = %bb1
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #17
; call __rustc::__rust_alloc_zeroed
  %3 = call ptr @_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed(i64 %layout.1, i64 %layout.0) #17
  store ptr %3, ptr %raw_ptr, align 8
  br label %bb5

bb5:                                              ; preds = %bb3, %bb4
  %4 = load ptr, ptr %raw_ptr, align 8
  %_30 = ptrtoint ptr %4 to i64
  %_28 = icmp eq i64 %_30, 0
  br i1 %_28, label %bb15, label %bb16

bb16:                                             ; preds = %bb5
  br label %bb17

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self1, align 8
  store ptr null, ptr %self, align 8
  %5 = load ptr, ptr @anon.eff78afb0731f62f4f20920466ab8a50.0, align 8
  %6 = load i64, ptr getelementptr inbounds (i8, ptr @anon.eff78afb0731f62f4f20920466ab8a50.0, i64 8), align 8
  store ptr %5, ptr %_0, align 8
  %7 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %6, ptr %7, align 8
  br label %bb7

bb17:                                             ; preds = %bb16
  %_32 = load ptr, ptr %raw_ptr, align 8
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs3YfyhffYcs9_4main(ptr %_32, ptr align 8 @alloc_7a7b9d85317d0285dbd062b15f6664a2) #17
  br label %bb19

bb19:                                             ; preds = %bb17
  %_29 = load ptr, ptr %raw_ptr, align 8
  store ptr %_29, ptr %self1, align 8
  %v = load ptr, ptr %self1, align 8
  store ptr %v, ptr %self, align 8
  %v4 = load ptr, ptr %self, align 8
  store ptr %v4, ptr %_9, align 8
  %ptr = load ptr, ptr %_9, align 8
  br label %bb20

bb20:                                             ; preds = %bb19
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs3YfyhffYcs9_4main(ptr %ptr, ptr align 8 @alloc_6ef9b0f491675417e9d7bae7faa41a81) #17
  br label %bb22

bb22:                                             ; preds = %bb20
  store ptr %ptr, ptr %_0, align 8
  %8 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %layout.1, ptr %8, align 8
  br label %bb6

bb7:                                              ; preds = %bb15, %bb6
  %9 = load ptr, ptr %_0, align 8
  %10 = getelementptr inbounds i8, ptr %_0, i64 8
  %11 = load i64, ptr %10, align 8
  %12 = insertvalue { ptr, i64 } poison, ptr %9, 0
  %13 = insertvalue { ptr, i64 } %12, i64 %11, 1
  ret { ptr, i64 } %13
}

; alloc::boxed::box_new_uninit
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCs3YfyhffYcs9_4main(i64 %layout.0, i64 %layout.1) unnamed_addr #0 !guid !32 {
start:
  %_2 = alloca [16 x i8], align 8
; call <alloc::alloc::Global>::alloc_impl_runtime
  %0 = call { ptr, i64 } @_RNvMs0_NtCs5SeityxpVkl_5alloc5allocNtB5_6Global18alloc_impl_runtimeCs3YfyhffYcs9_4main(i64 %layout.0, i64 %layout.1, i1 zeroext false)
  %1 = extractvalue { ptr, i64 } %0, 0
  %2 = extractvalue { ptr, i64 } %0, 1
  store ptr %1, ptr %_2, align 8
  %3 = getelementptr inbounds i8, ptr %_2, i64 8
  store i64 %2, ptr %3, align 8
  %4 = load ptr, ptr %_2, align 8
  %5 = getelementptr inbounds i8, ptr %_2, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = ptrtoint ptr %4 to i64
  %8 = icmp eq i64 %7, 0
  %_3 = select i1 %8, i64 1, i64 0
  %9 = trunc nuw i64 %_3 to i1
  br i1 %9, label %bb2, label %bb3

bb2:                                              ; preds = %start
; call alloc::alloc::handle_alloc_error
  call void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 %layout.0, i64 %layout.1) #18
  unreachable

bb3:                                              ; preds = %start
  %ptr.0 = load ptr, ptr %_2, align 8
  %10 = getelementptr inbounds i8, ptr %_2, i64 8
  %ptr.1 = load i64, ptr %10, align 8
  ret ptr %ptr.0

bb1:                                              ; No predecessors!
  unreachable
}

; <core::mem::alignment::Alignment>::new_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCs3YfyhffYcs9_4main(i64 %align, ptr align 8 %0) unnamed_addr #3 !guid !33 {
start:
  %1 = call i64 @llvm.ctpop.i64(i64 %align)
  %_6 = trunc i64 %1 to i32
  %_2 = icmp eq i32 %_6, 1
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_0625062a5eee489a7813ee965a38d15a, ptr inttoptr (i64 397 to ptr), i1 zeroext false, ptr align 8 %0) #19
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCs3YfyhffYcs9_4main(i64 %size, i64 %alignment, ptr align 8 %0) unnamed_addr #3 !guid !34 {
start:
  %_7 = sub nuw i64 -9223372036854775808, %alignment
  %_3 = icmp ule i64 %size, %_7
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_8cf3531fd3c828ab298b686071a40c17, ptr inttoptr (i64 519 to ptr), i1 zeroext false, ptr align 8 %0) #19
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs3YfyhffYcs9_4main(ptr %ptr, ptr align 8 %0) unnamed_addr #3 !guid !35 {
start:
  %_6 = ptrtoint ptr %ptr to i64
  %_2 = icmp eq i64 %_6, 0
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  ret void

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_560a59ed819b9d9a5841f6e731c4c8e5, ptr inttoptr (i64 421 to ptr), i1 zeroext false, ptr align 8 %0) #19
  unreachable
}

; <main::Wrapper as core::ops::deref::Deref>::deref
; Function Attrs: nonlazybind uwtable
define internal align 4 ptr @_RNvXCs3YfyhffYcs9_4mainNtB2_7WrapperNtNtNtCsiNekjdl96nZ_4core3ops5deref5Deref5deref(ptr align 4 %self) unnamed_addr #1 !guid !36 {
start:
  ret ptr %self
}

; <alloc::alloc::Global as core::alloc::Allocator>::deallocate
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCs3YfyhffYcs9_4main(ptr %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #0 !guid !37 {
start:
  %0 = icmp eq i64 %layout.1, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %bb1, %start
  ret void

bb1:                                              ; preds = %start
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr %ptr, i64 %layout.1, i64 %layout.0) #17
  br label %bb2
}

; <alloc::boxed::Box<i32> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxlENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs3YfyhffYcs9_4main(ptr align 8 %self) unnamed_addr #0 !guid !38 {
start:
  %ptr = load ptr, ptr %self, align 8
  br label %bb6

bb6:                                              ; preds = %start
; call <core::mem::alignment::Alignment>::new_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCs3YfyhffYcs9_4main(i64 4, ptr align 8 @alloc_36393010b8cf9b5eb6bfd9d184cd4568) #17
  br label %bb7

bb7:                                              ; preds = %bb6
  br label %bb8

bb8:                                              ; preds = %bb7
; call <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCs3YfyhffYcs9_4main(i64 4, i64 4, ptr align 8 @alloc_ea0a7407f7811b555b2c623eacc92a18) #17
  br label %bb9

bb9:                                              ; preds = %bb8
  br label %bb1

bb1:                                              ; preds = %bb9
  %_7 = getelementptr inbounds i8, ptr %self, i64 8
; call <alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCs3YfyhffYcs9_4main(ptr %_7, ptr %ptr, i64 4, i64 4)
  br label %bb3

bb3:                                              ; preds = %bb1
  ret void
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs3YfyhffYcs9_4main() unnamed_addr #0 !guid !39 {
start:
  ret i8 0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs3YfyhffYcs9_4main(ptr %_1) unnamed_addr #0 !guid !40 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs3YfyhffYcs9_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !41 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs3YfyhffYcs9_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @load(ptr align 4 %r) unnamed_addr #2 !guid !42 {
start:
  %_0 = load i32, ptr %r, align 4
  ret i32 %_0
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @load_wrapper(ptr align 4 %w, ptr align 4 %0) unnamed_addr #2 personality ptr @rust_eh_personality !guid !43 {
start:
  %1 = alloca [16 x i8], align 8
  %b = alloca [8 x i8], align 8
  store ptr %0, ptr %b, align 8
; invoke <main::Wrapper as core::ops::deref::Deref>::deref
  %_4 = invoke align 4 ptr @_RNvXCs3YfyhffYcs9_4mainNtB2_7WrapperNtNtNtCsiNekjdl96nZ_4core3ops5deref5Deref5deref(ptr align 4 %w)
          to label %bb1 unwind label %cleanup

bb4:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::boxed::Box<i32>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxlEECs3YfyhffYcs9_4main(ptr align 8 %b) #15
          to label %bb5 unwind label %terminate

cleanup:                                          ; preds = %panic2, %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %1, align 8
  %5 = getelementptr inbounds i8, ptr %1, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb4

bb1:                                              ; preds = %start
  %_3 = load i32, ptr %_4, align 4
  %_7 = load ptr, ptr %b, align 8
  %_9 = ptrtoint ptr %_7 to i64
  %_11 = and i64 %_9, 3
  %_12 = icmp eq i64 %_11, 0
  br i1 %_12, label %bb6, label %panic

bb6:                                              ; preds = %bb1
  %_14 = ptrtoint ptr %_7 to i64
  %_16 = icmp eq i64 %_14, 0
  %_17 = and i1 %_16, true
  %_18 = xor i1 %_17, true
  br i1 %_18, label %bb7, label %panic1

panic:                                            ; preds = %bb1
; call core::panicking::panic_misaligned_pointer_dereference
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking36panic_misaligned_pointer_dereference(i64 4, i64 %_9, ptr align 8 @alloc_5b29c7f4e7cc01a37c515007e45eaf0b) #19
  unreachable

bb7:                                              ; preds = %bb6
  %_5 = load i32, ptr %_7, align 4
  %6 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %_3, i32 %_5)
  %_6.0 = extractvalue { i32, i1 } %6, 0
  %_6.1 = extractvalue { i32, i1 } %6, 1
  br i1 %_6.1, label %panic2, label %bb2

panic1:                                           ; preds = %bb6
; call core::panicking::panic_null_pointer_dereference
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking30panic_null_pointer_dereference(ptr align 8 @alloc_5b29c7f4e7cc01a37c515007e45eaf0b) #19
  unreachable

bb2:                                              ; preds = %bb7
; call core::ptr::drop_glue::<alloc::boxed::Box<i32>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxlEECs3YfyhffYcs9_4main(ptr align 8 %b)
  ret i32 %_6.0

panic2:                                           ; preds = %bb7
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_a3abca32bf0d5af6d3c889ef394fe357) #18
          to label %unreachable unwind label %cleanup

unreachable:                                      ; preds = %panic2
  unreachable

terminate:                                        ; preds = %bb4
  %7 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #16
  unreachable

bb5:                                              ; preds = %bb4
  %8 = load ptr, ptr %1, align 8
  %9 = getelementptr inbounds i8, ptr %1, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = insertvalue { ptr, i32 } poison, ptr %8, 0
  %12 = insertvalue { ptr, i32 } %11, i32 %10, 1
  resume { ptr, i32 } %12
}

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #6

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #5

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64, i64 allocalign) unnamed_addr #7

; __rustc::__rust_alloc_zeroed
; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #8

; alloc::alloc::handle_alloc_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64, i64) unnamed_addr #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #10

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #11

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr captures(address), i64, i64) unnamed_addr #12

; core::panicking::panic_misaligned_pointer_dereference
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking36panic_misaligned_pointer_dereference(i64, i64, ptr align 8) unnamed_addr #6

; core::panicking::panic_null_pointer_dereference
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking30panic_null_pointer_dereference(ptr align 8) unnamed_addr #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #10

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #13

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #14 !guid !44 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs3YfyhffYcs9_4main(ptr @_RNvCs3YfyhffYcs9_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #13 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #14 = { nonlazybind "target-cpu"="x86-64" }
attributes #15 = { cold }
attributes #16 = { cold noreturn nounwind }
attributes #17 = { nounwind }
attributes #18 = { noreturn }
attributes #19 = { noreturn nounwind }

!llvm.module.flags = !{!16, !17, !18, !19}
!llvm.ident = !{!20}

!0 = !{i64 6637730898699222888}
!1 = !{i64 -6896695542468257167}
!2 = !{i64 -2884566238684409596}
!3 = !{i64 8079068470454558740}
!4 = !{i64 -5491124661630149653}
!5 = !{i64 6630926327413429063}
!6 = !{i64 -7851219042658077774}
!7 = !{i64 -8279770582679710707}
!8 = !{i64 8988250791584836330}
!9 = !{i64 -4037675520664684487}
!10 = !{i64 678466750789668260}
!11 = !{i64 2841867803798284117}
!12 = !{i64 2148458903560625878}
!13 = !{i64 2028907439970690610}
!14 = !{i64 -4514928276102184027}
!15 = !{i64 -5444273716515369282}
!16 = !{i32 8, !"PIC Level", i32 2}
!17 = !{i32 7, !"PIE Level", i32 2}
!18 = !{i32 2, !"RtLibUseGOT", i32 1}
!19 = !{i32 7, !"uwtable", i32 2}
!20 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!21 = !{i64 -6796010336769762786}
!22 = !{i64 2694932198685941694}
!23 = !{i64 -3303363725249505452}
!24 = !{i64 -4213925663322855097}
!25 = !{i64 -4255792436594359500}
!26 = !{i64 1309350845261494}
!27 = !{i64 7247839539739642371}
!28 = !{i64 6133839310873070946}
!29 = !{i64 5353058795458002676}
!30 = !{i64 -5472018939049924123}
!31 = !{i64 -7502113814635506258}
!32 = !{i64 -816067299248585444}
!33 = !{i64 -1728462234648581708}
!34 = !{i64 6298909906797701949}
!35 = !{i64 -3063266162269240252}
!36 = !{i64 3363299735690558203}
!37 = !{i64 2710431893474368272}
!38 = !{i64 7757128704505276070}
!39 = !{i64 9122873856776751660}
!40 = !{i64 4488843785342365126}
!41 = !{i64 -2450845554096010859}
!42 = !{i64 -7507181257887953428}
!43 = !{i64 3712429353987746606}
!44 = !{i64 -2624081020897602054}
