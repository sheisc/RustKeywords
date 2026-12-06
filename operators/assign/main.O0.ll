; ModuleID = 'er06srimjscx06iaxy3bzaln1'
source_filename = "er06srimjscx06iaxy3bzaln1"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs6I4Ln7cDag5_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6I4Ln7cDag5_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6I4Ln7cDag5_4main }>, align 8, !guid !0
@alloc_82e779881394bda8798fbc6a352e1356 = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/mod.rs\00", align 1, !guid !1
@alloc_60e22ba3f283f45248cb1c2af41735de = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_82e779881394bda8798fbc6a352e1356, [16 x i8] c"K\00\00\00\00\00\00\00*\02\00\00\05\00\00\00" }>, align 8, !guid !2
@alloc_4cf8a2528ee633675c13f19e520f2ea9 = private unnamed_addr constant [77 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/alloc/src/vec/mod.rs\00", align 1, !guid !3
@alloc_c7c7022b40fef482edd45710b89e8deb = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4cf8a2528ee633675c13f19e520f2ea9, [16 x i8] c"L\00\00\00\00\00\00\00]\08\00\00\09\00\00\00" }>, align 8, !guid !4
@alloc_ffa899b0b7811a4bd9801f918f44e7c5 = private unnamed_addr constant [3 x i8] c"old", align 1, !guid !5
@alloc_0686ccf25c0b72058902e9fc110d4ec6 = private unnamed_addr constant [3 x i8] c"new", align 1, !guid !6
@alloc_6d5dfae11655c9038bcd69f7662a4f25 = private unnamed_addr constant [17 x i8] c"\04x = \C0\06, s = \C0\01\0A\00", align 1, !guid !7
@alloc_fad0cd83b7d1858a846a172eb260e593 = private unnamed_addr constant [42 x i8] c"is_aligned_to: align is not a power-of-two", align 1, !guid !8
@alloc_2d28cc5c4be98db4acf93c4c2ff57ac7 = private unnamed_addr constant [82 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/const_ptr.rs\00", align 1, !guid !9
@alloc_760306a28de449a225f3260ff7ce9568 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2d28cc5c4be98db4acf93c4c2ff57ac7, [16 x i8] c"Q\00\00\00\00\00\00\00N\05\00\00\0D\00\00\00" }>, align 8, !guid !10
@alloc_dc0173f1902aefeee3d0f1979639341f = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/alloc/src/raw_vec/mod.rs\00", align 1, !guid !11
@alloc_8885b799a31b9719a1c857d091e30b42 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_dc0173f1902aefeee3d0f1979639341f, [16 x i8] c"P\00\00\00\00\00\00\00\CA\01\00\00\15\00\00\00" }>, align 8, !guid !12
@alloc_57d70e9d94c65ecfc15225d29a5ed72b = private unnamed_addr constant [198 x i8] c"unsafe precondition(s) violated: Vec::set_len requires that new_len <= capacity()\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !13
@alloc_bd3468a7b96187f70c1ce98a3e7a63bf = private unnamed_addr constant [283 x i8] c"unsafe precondition(s) violated: ptr::copy_nonoverlapping requires that both pointer arguments are aligned and non-null and the specified memory ranges do not overlap\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !14
@alloc_64e308ef4babfeb8b6220184de794a17 = private unnamed_addr constant [221 x i8] c"unsafe precondition(s) violated: hint::assert_unchecked must never be called when the condition is false\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !15
@alloc_763310d78c99c2c1ad3f8a9821e942f3 = private unnamed_addr constant [61 x i8] c"is_nonoverlapping: `size_of::<T>() * count` overflows a usize", align 1, !guid !16

; <core::fmt::rt::Argument>::new_display::<alloc::string::String>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #0 !guid !22 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsq_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringNtNtCsiNekjdl96nZ_4core3fmt7Display3fmtCs6I4Ln7cDag5_4main, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs6I4Ln7cDag5_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !23 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<17, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj2_ECs6I4Ln7cDag5_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !24 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs6I4Ln7cDag5_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !25 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::ptr::drop_glue::<alloc::vec::Vec<u8>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs6I4Ln7cDag5_4main(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !26 {
start:
  %0 = alloca [16 x i8], align 8
; invoke <alloc::vec::Vec<u8> as core::ops::drop::Drop>::drop
  invoke void @_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup

bb3:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::raw_vec::RawVec<u8>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs6I4Ln7cDag5_4main(ptr align 8 %_1) #13
          to label %bb2 unwind label %terminate

cleanup:                                          ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  store ptr %2, ptr %0, align 8
  %4 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %3, ptr %4, align 8
  br label %bb3

bb4:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::raw_vec::RawVec<u8>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs6I4Ln7cDag5_4main(ptr align 8 %_1)
  ret void

terminate:                                        ; preds = %bb3
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #14
  unreachable

bb2:                                              ; preds = %bb3
  %6 = load ptr, ptr %0, align 8
  %7 = getelementptr inbounds i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1
  resume { ptr, i32 } %10
}

; core::ptr::drop_glue::<alloc::raw_vec::RawVec<u8>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs6I4Ln7cDag5_4main(ptr align 8 %_1) unnamed_addr #1 !guid !27 {
start:
; call <alloc::raw_vec::RawVec<u8> as core::ops::drop::Drop>::drop
  call void @_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::string::String>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr align 8 %_1) unnamed_addr #1 !guid !28 {
start:
; call core::ptr::drop_glue::<alloc::vec::Vec<u8>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs6I4Ln7cDag5_4main(ptr align 8 %_1)
  ret void
}

; core::hint::black_box::<alloc::string::String>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr sret([24 x i8]) align 8 %_0, ptr align 8 %dummy) unnamed_addr #0 !guid !29 {
start:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %dummy, i64 24, i1 false)
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !30
  ret void
}

; core::hint::black_box::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs6I4Ln7cDag5_4main(i32 %dummy) unnamed_addr #0 !guid !31 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !30
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs6I4Ln7cDag5_4main(ptr %f) unnamed_addr #2 !guid !32 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6I4Ln7cDag5_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !30
  ret void
}

; <u8 as <[_]>::to_vec_in::ConvertVec>::to_vec::<alloc::alloc::Global>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvXs_NvMNtCs5SeityxpVkl_5alloc5sliceSp9to_vec_inhNtB5_10ConvertVec6to_vecNtNtBa_5alloc6GlobalECs6I4Ln7cDag5_4main(ptr sret([24 x i8]) align 8 %v, ptr %s.0, i64 %s.1) unnamed_addr #0 !guid !33 {
start:
  %_17 = alloca [8 x i8], align 8
; call <alloc::raw_vec::RawVecInner>::with_capacity_in
  %0 = call { i64, ptr } @_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner16with_capacity_inCs6I4Ln7cDag5_4main(i64 %s.1, i64 1, i64 1)
  %_10.0 = extractvalue { i64, ptr } %0, 0
  %_10.1 = extractvalue { i64, ptr } %0, 1
  store i64 %_10.0, ptr %v, align 8
  %1 = getelementptr inbounds i8, ptr %v, i64 8
  store ptr %_10.1, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %v, i64 16
  store i64 0, ptr %2, align 8
  %_4 = icmp ugt i64 %s.1, 0
  br i1 %_4, label %bb1, label %bb2

bb2:                                              ; preds = %bb9, %start
  ret void

bb1:                                              ; preds = %start
  %3 = getelementptr inbounds i8, ptr %v, i64 8
  %_12 = load ptr, ptr %3, align 8
  br label %bb4

bb4:                                              ; preds = %bb1
; call core::ptr::copy_nonoverlapping::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19copy_nonoverlapping18precondition_checkCs6I4Ln7cDag5_4main(ptr %s.0, ptr %_12, i64 1, i64 1, i64 %s.1, ptr align 8 @alloc_60e22ba3f283f45248cb1c2af41735de) #15
  br label %bb6

bb6:                                              ; preds = %bb4
  %4 = mul nuw nsw i64 %s.1, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_12, ptr align 1 %s.0, i64 %4, i1 false)
  br label %bb7

bb7:                                              ; preds = %bb6
  br label %bb12

bb12:                                             ; preds = %bb7
  %self = load i64, ptr %v, align 8
  store i64 %self, ptr %_17, align 8
  br label %bb10

bb10:                                             ; preds = %bb12
  %5 = load i64, ptr %_17, align 8
; call <alloc::vec::Vec<_, _>>::set_len::precondition_check
  call void @_RNvNvMs_NtCs5SeityxpVkl_5alloc3vecINtB6_3VecppE7set_len18precondition_checkCs6I4Ln7cDag5_4main(i64 %s.1, i64 %5, ptr align 8 @alloc_c7c7022b40fef482edd45710b89e8deb) #15
  br label %bb9

bb9:                                              ; preds = %bb10
  %6 = getelementptr inbounds i8, ptr %v, i64 16
  store i64 %s.1, ptr %6, align 8
  br label %bb2

bb11:                                             ; No predecessors!
  unreachable
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6I4Ln7cDag5_4main(ptr align 8 %_1) unnamed_addr #0 !guid !34 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs6I4Ln7cDag5_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs6I4Ln7cDag5_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs6I4Ln7cDag5_4main(ptr %_1) unnamed_addr #0 !guid !35 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6I4Ln7cDag5_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs6I4Ln7cDag5_4main4main() unnamed_addr #1 personality ptr @rust_eh_personality !guid !36 {
start:
  %0 = alloca [16 x i8], align 8
  %_17 = alloca [16 x i8], align 8
  %_16 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %_9 = alloca [24 x i8], align 8
  %_8 = alloca [24 x i8], align 8
  %s = alloca [24 x i8], align 8
  %x = alloca [4 x i8], align 4
  store i32 1, ptr %x, align 4
; call core::hint::black_box::<i32>
  %_4 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxlECs6I4Ln7cDag5_4main(i32 42)
  call void @set_int(ptr align 4 %x, i32 %_4)
; call <alloc::string::String as core::convert::From<&str>>::from
  call void @_RNvXsK_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringINtNtCsiNekjdl96nZ_4core7convert4FromReE4fromCs6I4Ln7cDag5_4main(ptr sret([24 x i8]) align 8 %s, ptr @alloc_ffa899b0b7811a4bd9801f918f44e7c5, i64 3)
; invoke <alloc::string::String as core::convert::From<&str>>::from
  invoke void @_RNvXsK_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringINtNtCsiNekjdl96nZ_4core7convert4FromReE4fromCs6I4Ln7cDag5_4main(ptr sret([24 x i8]) align 8 %_9, ptr @alloc_0686ccf25c0b72058902e9fc110d4ec6, i64 3)
          to label %bb4 unwind label %cleanup

bb12:                                             ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::string::String>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr align 8 %s) #13
          to label %bb13 unwind label %terminate

cleanup:                                          ; preds = %bb9, %bb8, %bb7, %bb6, %bb5, %bb4, %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  store ptr %2, ptr %0, align 8
  %4 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %3, ptr %4, align 8
  br label %bb12

bb4:                                              ; preds = %start
; invoke core::hint::black_box::<alloc::string::String>
  invoke void @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr sret([24 x i8]) align 8 %_8, ptr align 8 %_9)
          to label %bb5 unwind label %cleanup

bb5:                                              ; preds = %bb4
  invoke void @set_string(ptr align 8 %s, ptr align 8 %_8)
          to label %bb6 unwind label %cleanup

bb6:                                              ; preds = %bb5
; invoke <core::fmt::rt::Argument>::new_display::<i32>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaylECs6I4Ln7cDag5_4main(ptr sret([16 x i8]) align 8 %_16, ptr align 4 %x)
          to label %bb7 unwind label %cleanup

bb7:                                              ; preds = %bb6
; invoke <core::fmt::rt::Argument>::new_display::<alloc::string::String>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr sret([16 x i8]) align 8 %_17, ptr align 8 %s)
          to label %bb8 unwind label %cleanup

bb8:                                              ; preds = %bb7
  %5 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %5, ptr align 8 %_16, i64 16, i1 false)
  %6 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %6, ptr align 8 %_17, i64 16, i1 false)
; invoke <core::fmt::Arguments>::new::<17, 2>
  %7 = invoke { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj11_Kj2_ECs6I4Ln7cDag5_4main(ptr @alloc_6d5dfae11655c9038bcd69f7662a4f25, ptr align 8 %args)
          to label %bb9 unwind label %cleanup

bb9:                                              ; preds = %bb8
  %_11.0 = extractvalue { ptr, ptr } %7, 0
  %_11.1 = extractvalue { ptr, ptr } %7, 1
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_11.0, ptr %_11.1)
          to label %bb10 unwind label %cleanup

bb10:                                             ; preds = %bb9
; call core::ptr::drop_glue::<alloc::string::String>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr align 8 %s)
  ret void

terminate:                                        ; preds = %bb12
  %8 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #14
  unreachable

bb13:                                             ; preds = %bb12
  %9 = load ptr, ptr %0, align 8
  %10 = getelementptr inbounds i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1
  resume { ptr, i32 } %13
}

; <*const ()>::is_aligned_to
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCs6I4Ln7cDag5_4main(ptr %self, i64 %align) unnamed_addr #0 !guid !37 {
start:
  %0 = call i64 @llvm.ctpop.i64(i64 %align)
  %_9 = trunc i64 %0 to i32
  %_3 = icmp eq i32 %_9, 1
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_fad0cd83b7d1858a846a172eb260e593, ptr inttoptr (i64 85 to ptr), ptr align 8 @alloc_760306a28de449a225f3260ff7ce9568) #16
  unreachable

bb1:                                              ; preds = %start
  %_7 = ptrtoint ptr %self to i64
  %_8 = sub i64 %align, 1
  %_6 = and i64 %_7, %_8
  %_0 = icmp eq i64 %_6, 0
  ret i1 %_0
}

; <alloc::raw_vec::RawVecInner>::with_capacity_in
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, ptr } @_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner16with_capacity_inCs6I4Ln7cDag5_4main(i64 %capacity, i64 %elem_layout.0, i64 %elem_layout.1) unnamed_addr #0 !guid !38 {
start:
  %self = alloca [8 x i8], align 8
  %_4 = alloca [24 x i8], align 8
; call <alloc::raw_vec::RawVecInner>::try_allocate_in
  call void @_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCsiZc4kTrBQRD_5gimli(ptr sret([24 x i8]) align 8 %_4, i64 %capacity, i1 zeroext false, i64 %elem_layout.0, i64 %elem_layout.1)
  %_5 = load i64, ptr %_4, align 8
  %0 = trunc nuw i64 %_5 to i1
  br i1 %0, label %bb3, label %bb4

bb3:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %_4, i64 8
  %err.0 = load i64, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %1, i64 8
  %err.1 = load i64, ptr %2, align 8
; call alloc::raw_vec::handle_error
  call void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64 %err.0, i64 %err.1) #16
  unreachable

bb4:                                              ; preds = %start
  %3 = getelementptr inbounds i8, ptr %_4, i64 8
  %this.0 = load i64, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 8
  %this.1 = load ptr, ptr %4, align 8
  %5 = icmp eq i64 %elem_layout.1, 0
  br i1 %5, label %bb6, label %bb7

bb6:                                              ; preds = %bb4
  store i64 -1, ptr %self, align 8
  br label %bb5

bb7:                                              ; preds = %bb4
  store i64 %this.0, ptr %self, align 8
  br label %bb5

bb5:                                              ; preds = %bb7, %bb6
  %6 = load i64, ptr %self, align 8
  %_11 = sub i64 %6, 0
  %_7 = icmp ugt i64 %capacity, %_11
  %cond = xor i1 %_7, true
  br label %bb8

bb8:                                              ; preds = %bb5
; call core::hint::assert_unchecked::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core4hint16assert_unchecked18precondition_checkCs6I4Ln7cDag5_4main(i1 zeroext %cond, ptr align 8 @alloc_8885b799a31b9719a1c857d091e30b42) #15
  br label %bb9

bb9:                                              ; preds = %bb8
  %7 = insertvalue { i64, ptr } poison, i64 %this.0, 0
  %8 = insertvalue { i64, ptr } %7, ptr %this.1, 1
  ret { i64, ptr } %8

bb2:                                              ; No predecessors!
  unreachable
}

; core::intrinsics::cold_path
; Function Attrs: cold nounwind nonlazybind uwtable
define internal void @_RNvNtCsiNekjdl96nZ_4core10intrinsics9cold_pathCs6I4Ln7cDag5_4main() unnamed_addr #3 !guid !39 {
start:
  ret void
}

; <alloc::vec::Vec<_, _>>::set_len::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs_NtCs5SeityxpVkl_5alloc3vecINtB6_3VecppE7set_len18precondition_checkCs6I4Ln7cDag5_4main(i64 %new_len, i64 %capacity, ptr align 8 %0) unnamed_addr #4 !guid !40 {
start:
  %_3 = icmp ule i64 %new_len, %capacity
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_57d70e9d94c65ecfc15225d29a5ed72b, ptr inttoptr (i64 397 to ptr), i1 zeroext false, ptr align 8 %0) #17
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; core::ptr::copy_nonoverlapping::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19copy_nonoverlapping18precondition_checkCs6I4Ln7cDag5_4main(ptr %src, ptr %dst, i64 %size, i64 %align, i64 %count, ptr align 8 %0) unnamed_addr #4 personality ptr @rust_eh_personality !guid !41 {
start:
  %zero_size = alloca [1 x i8], align 1
  %1 = icmp eq i64 %count, 0
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %start
  store i8 1, ptr %zero_size, align 1
  br label %bb3

bb2:                                              ; preds = %start
  %2 = icmp eq i64 %size, 0
  %3 = zext i1 %2 to i8
  store i8 %3, ptr %zero_size, align 1
  br label %bb3

bb3:                                              ; preds = %bb2, %bb1
  %4 = load i8, ptr %zero_size, align 1
  %is_zst = trunc nuw i8 %4 to i1
; invoke <*const ()>::is_aligned_to
  %_15 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCs6I4Ln7cDag5_4main(ptr %src, i64 %align)
          to label %bb15 unwind label %terminate

terminate:                                        ; preds = %bb5, %bb4, %bb3
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #14
  unreachable

bb15:                                             ; preds = %bb3
  br i1 %_15, label %bb11, label %bb12

bb12:                                             ; preds = %bb15
  br label %bb7

bb11:                                             ; preds = %bb15
  br i1 %is_zst, label %bb13, label %bb14

bb7:                                              ; preds = %bb14, %bb12
  br label %bb8

bb14:                                             ; preds = %bb11
  %_17 = ptrtoint ptr %src to i64
  %_16 = icmp eq i64 %_17, 0
  %_8 = xor i1 %_16, true
  br i1 %_8, label %bb4, label %bb7

bb13:                                             ; preds = %bb11
  br label %bb4

bb4:                                              ; preds = %bb13, %bb14
; invoke <*const ()>::is_aligned_to
  %_18 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCs6I4Ln7cDag5_4main(ptr %dst, i64 %align)
          to label %bb20 unwind label %terminate

bb8:                                              ; preds = %bb6, %bb7
  br label %bb9

bb20:                                             ; preds = %bb4
  br i1 %_18, label %bb16, label %bb17

bb17:                                             ; preds = %bb20
  br label %bb6

bb16:                                             ; preds = %bb20
  %6 = load i8, ptr %zero_size, align 1
  %7 = trunc nuw i8 %6 to i1
  br i1 %7, label %bb18, label %bb19

bb6:                                              ; preds = %bb19, %bb17
  br label %bb8

bb19:                                             ; preds = %bb16
  %_20 = ptrtoint ptr %dst to i64
  %_19 = icmp eq i64 %_20, 0
  %_10 = xor i1 %_19, true
  br i1 %_10, label %bb5, label %bb6

bb18:                                             ; preds = %bb16
  br label %bb5

bb5:                                              ; preds = %bb18, %bb19
; invoke core::ub_checks::maybe_is_nonoverlapping::runtime
  %_6 = invoke zeroext i1 @_RNvNvNtCsiNekjdl96nZ_4core9ub_checks23maybe_is_nonoverlapping7runtimeCs6I4Ln7cDag5_4main(ptr %src, ptr %dst, i64 %size, i64 %count)
          to label %bb21 unwind label %terminate

bb9:                                              ; preds = %bb21, %bb8
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_bd3468a7b96187f70c1ce98a3e7a63bf, ptr inttoptr (i64 567 to ptr), i1 zeroext false, ptr align 8 %0) #17
  unreachable

bb21:                                             ; preds = %bb5
  br i1 %_6, label %bb10, label %bb9

bb10:                                             ; preds = %bb21
  ret void
}

; core::hint::assert_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core4hint16assert_unchecked18precondition_checkCs6I4Ln7cDag5_4main(i1 zeroext %cond, ptr align 8 %0) unnamed_addr #4 !guid !42 {
start:
  br i1 %cond, label %bb2, label %bb1

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_64e308ef4babfeb8b6220184de794a17, ptr inttoptr (i64 443 to ptr), i1 zeroext false, ptr align 8 %0) #17
  unreachable

bb2:                                              ; preds = %start
  ret void
}

; core::ub_checks::maybe_is_nonoverlapping::runtime
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvNvNtCsiNekjdl96nZ_4core9ub_checks23maybe_is_nonoverlapping7runtimeCs6I4Ln7cDag5_4main(ptr %src, ptr %dst, i64 %size, i64 %count) unnamed_addr #0 !guid !43 {
start:
  %diff = alloca [8 x i8], align 8
  %_9 = alloca [16 x i8], align 8
  %src_usize = ptrtoint ptr %src to i64
  %dst_usize = ptrtoint ptr %dst to i64
  %0 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %size, i64 %count)
  %_13.0 = extractvalue { i64, i1 } %0, 0
  %_13.1 = extractvalue { i64, i1 } %0, 1
  br i1 %_13.1, label %bb1, label %bb3

bb3:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %_9, i64 8
  store i64 %_13.0, ptr %1, align 8
  store i64 1, ptr %_9, align 8
  %2 = getelementptr inbounds i8, ptr %_9, i64 8
  %size1 = load i64, ptr %2, align 8
  %_21 = icmp ult i64 %src_usize, %dst_usize
  br i1 %_21, label %bb4, label %bb5

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking14panic_nounwind(ptr @alloc_763310d78c99c2c1ad3f8a9821e942f3, i64 61) #17
  unreachable

bb5:                                              ; preds = %bb3
  %3 = sub i64 %src_usize, %dst_usize
  store i64 %3, ptr %diff, align 8
  br label %bb6

bb4:                                              ; preds = %bb3
  %4 = sub i64 %dst_usize, %src_usize
  store i64 %4, ptr %diff, align 8
  br label %bb6

bb6:                                              ; preds = %bb4, %bb5
  %5 = load i64, ptr %diff, align 8
  %_0 = icmp uge i64 %5, %size1
  ret i1 %_0
}

; <alloc::string::String as core::convert::From<&str>>::from
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXsK_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringINtNtCsiNekjdl96nZ_4core7convert4FromReE4fromCs6I4Ln7cDag5_4main(ptr sret([24 x i8]) align 8 %_0, ptr %s.0, i64 %s.1) unnamed_addr #0 !guid !44 {
start:
  %bytes = alloca [24 x i8], align 8
; call <u8 as <[_]>::to_vec_in::ConvertVec>::to_vec::<alloc::alloc::Global>
  call void @_RINvXs_NvMNtCs5SeityxpVkl_5alloc5sliceSp9to_vec_inhNtB5_10ConvertVec6to_vecNtNtBa_5alloc6GlobalECs6I4Ln7cDag5_4main(ptr sret([24 x i8]) align 8 %bytes, ptr %s.0, i64 %s.1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %bytes, i64 24, i1 false)
  ret void
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs6I4Ln7cDag5_4main() unnamed_addr #0 !guid !45 {
start:
  ret i8 0
}

; <alloc::string::String as core::fmt::Display>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsq_NtCs5SeityxpVkl_5alloc6stringNtB5_6StringNtNtCsiNekjdl96nZ_4core3fmt7Display3fmtCs6I4Ln7cDag5_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #0 !guid !46 {
start:
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_8 = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %self, i64 16
  %_7 = load i64, ptr %1, align 8
; call <str as core::fmt::Display>::fmt
  %_0 = call zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr %_8, i64 %_7, ptr align 8 %f)
  ret i1 %_0
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6I4Ln7cDag5_4main(ptr %_1) unnamed_addr #0 !guid !47 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6I4Ln7cDag5_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !48 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6I4Ln7cDag5_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @set_int(ptr align 4 %x, i32 %v) unnamed_addr #2 !guid !49 {
start:
  store i32 %v, ptr %x, align 4
  ret void
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local void @set_string(ptr align 8 %s, ptr align 8 %v) unnamed_addr #2 personality ptr @rust_eh_personality !guid !50 {
start:
  %0 = alloca [16 x i8], align 8
; invoke core::ptr::drop_glue::<alloc::string::String>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr align 8 %s)
          to label %bb1 unwind label %cleanup

bb2:                                              ; preds = %cleanup
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %s, ptr align 8 %v, i64 24, i1 false)
  %1 = load ptr, ptr %0, align 8
  %2 = getelementptr inbounds i8, ptr %0, i64 8
  %3 = load i32, ptr %2, align 8
  %4 = insertvalue { ptr, i32 } poison, ptr %1, 0
  %5 = insertvalue { ptr, i32 } %4, i32 %3, 1
  resume { ptr, i32 } %5

cleanup:                                          ; preds = %start
  %6 = landingpad { ptr, i32 }
          cleanup
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  store ptr %7, ptr %0, align 8
  %9 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %8, ptr %9, align 8
  br label %bb2

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %s, ptr align 8 %v, i64 24, i1 false)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCsiNekjdl96nZ_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #6

; <alloc::vec::Vec<u8> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8) unnamed_addr #1

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #7

; <alloc::raw_vec::RawVec<u8> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #8

; core::panicking::panic_fmt
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr, ptr, ptr align 8) unnamed_addr #9

; <alloc::raw_vec::RawVecInner>::try_allocate_in
; Function Attrs: nonlazybind uwtable
declare void @_RNvMs8_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner15try_allocate_inCsiZc4kTrBQRD_5gimli(ptr sret([24 x i8]) align 8, i64, i1 zeroext, i64, i64) unnamed_addr #1

; alloc::raw_vec::handle_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc7raw_vec12handle_error(i64, i64) unnamed_addr #10

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #11

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() unnamed_addr #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; core::panicking::panic_nounwind
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking14panic_nounwind(ptr, i64) unnamed_addr #11

; <str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsi_NtCsiNekjdl96nZ_4core3fmteNtB5_7Display3fmt(ptr, i64, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 !guid !51 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs6I4Ln7cDag5_4main(ptr @_RNvCs6I4Ln7cDag5_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nonlazybind "target-cpu"="x86-64" }
attributes #13 = { cold }
attributes #14 = { cold noreturn nounwind }
attributes #15 = { nounwind }
attributes #16 = { noreturn }
attributes #17 = { noreturn nounwind }

!llvm.module.flags = !{!17, !18, !19, !20}
!llvm.ident = !{!21}

!0 = !{i64 6628434630642166780}
!1 = !{i64 -198360707881098577}
!2 = !{i64 -4924366493625687165}
!3 = !{i64 7557410816731179518}
!4 = !{i64 -2999544881262987228}
!5 = !{i64 6515195706969449112}
!6 = !{i64 -4995504856424994471}
!7 = !{i64 7290366991521062040}
!8 = !{i64 2214571178104820697}
!9 = !{i64 7347983238187404635}
!10 = !{i64 2710549191435369757}
!11 = !{i64 3200169420285220016}
!12 = !{i64 -2905934704544181941}
!13 = !{i64 -1305542847698194727}
!14 = !{i64 -451840146212799107}
!15 = !{i64 -8362362392556917183}
!16 = !{i64 889688650522448846}
!17 = !{i32 8, !"PIC Level", i32 2}
!18 = !{i32 7, !"PIE Level", i32 2}
!19 = !{i32 2, !"RtLibUseGOT", i32 1}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!22 = !{i64 8570045366662463341}
!23 = !{i64 -6385742409212519948}
!24 = !{i64 -903466160652346391}
!25 = !{i64 193652817804878786}
!26 = !{i64 -1930766115063582389}
!27 = !{i64 -19074435357461150}
!28 = !{i64 -7540953564646204080}
!29 = !{i64 489245595120276556}
!30 = !{i64 1308247038666165}
!31 = !{i64 2918244338546370437}
!32 = !{i64 -8766449766788279127}
!33 = !{i64 -7203759972841197814}
!34 = !{i64 3521268363485688318}
!35 = !{i64 991186501745092336}
!36 = !{i64 3452326371616355647}
!37 = !{i64 -8001214158115927629}
!38 = !{i64 8375222725819027824}
!39 = !{i64 7228583119942603538}
!40 = !{i64 4643402246184762205}
!41 = !{i64 -2705967547209124494}
!42 = !{i64 -4994344833603295015}
!43 = !{i64 7785373773919905219}
!44 = !{i64 -5951073010370680756}
!45 = !{i64 2006133221081408936}
!46 = !{i64 -7642959000272961243}
!47 = !{i64 -7964866087204780301}
!48 = !{i64 7532302259430655604}
!49 = !{i64 8995011285130580189}
!50 = !{i64 122438663700931854}
!51 = !{i64 -2624081020897602054}
