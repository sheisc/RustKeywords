; ModuleID = 'cu26l13r0lbvzcrx8eughbstr'
source_filename = "cu26l13r0lbvzcrx8eughbstr"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsevETM1x7Wz9_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsevETM1x7Wz9_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsevETM1x7Wz9_4main }>, align 8, !guid !0
@alloc_dab95c0413ba9b59bfee1a78b068a3df = private unnamed_addr constant [38 x i8] c"\C0\10 count(0..=255)=\C0\0E count(5..=4)=\C0\01\0A\00", align 1, !guid !1
@alloc_fad0cd83b7d1858a846a172eb260e593 = private unnamed_addr constant [42 x i8] c"is_aligned_to: align is not a power-of-two", align 1, !guid !2
@alloc_2d28cc5c4be98db4acf93c4c2ff57ac7 = private unnamed_addr constant [82 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/const_ptr.rs\00", align 1, !guid !3
@alloc_760306a28de449a225f3260ff7ce9568 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2d28cc5c4be98db4acf93c4c2ff57ac7, [16 x i8] c"Q\00\00\00\00\00\00\00N\05\00\00\0D\00\00\00" }>, align 8, !guid !4
@alloc_8080792f62a18e25abbcf4d00a14f74d = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/fmt/mod.rs\00", align 1, !guid !5
@alloc_d01a8ec098150461c4b274f41cc638ab = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_8080792f62a18e25abbcf4d00a14f74d, [16 x i8] c"K\00\00\00\00\00\00\00q\03\00\00*\00\00\00" }>, align 8, !guid !6
@anon.f80df52a4f32348f2c2c7fd790bafe00.0 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] zeroinitializer, [8 x i8] undef }>, align 8, !guid !7
@alloc_a28e8c8fd5088943a8b5d44af697ff83 = private unnamed_addr constant [279 x i8] c"unsafe precondition(s) violated: slice::from_raw_parts requires the pointer to be aligned and non-null, and the total size of the slice not to exceed `isize::MAX`\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !8
@alloc_fad8087ce9ba23e86b71d97267724fb0 = private unnamed_addr constant [3 x i8] c"..=", align 1, !guid !9
@alloc_63d0cdb2fdc8483ec3ebe6998db842cf = private unnamed_addr constant [12 x i8] c" (exhausted)", align 1, !guid !10
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !11
@alloc_361915a9124061409035f6a80af33ebb = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\13\00\00\00\09\00\00\00" }>, align 8, !guid !12

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECsevETM1x7Wz9_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !18 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_debug::<core::ops::range::RangeInclusive<u8>>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtNtB7_3ops5range14RangeInclusivehEECsevETM1x7Wz9_4main(ptr sret([16 x i8]) align 8 %_0, ptr %x) unnamed_addr #0 !guid !19 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs7_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusivehENtNtB9_3fmt5Debug3fmtCsevETM1x7Wz9_4main, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<38, 3>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj26_Kj3_ECsevETM1x7Wz9_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !20 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsevETM1x7Wz9_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !21 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::intrinsics::is_val_statically_known::<bool>
; Function Attrs: nounwind nonlazybind uwtable
define internal zeroext i1 @_RINvNtCsiNekjdl96nZ_4core10intrinsics23is_val_statically_knownbECsevETM1x7Wz9_4main(i1 zeroext %_arg) unnamed_addr #2 !guid !22 {
start:
  ret i1 false
}

; core::hint::black_box::<u8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsevETM1x7Wz9_4main(i8 %dummy) unnamed_addr #0 !guid !23 {
start:
  %_0 = alloca [1 x i8], align 1
  store i8 %dummy, ptr %_0, align 1
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !24
  %0 = load i8, ptr %_0, align 1
  ret i8 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsevETM1x7Wz9_4main(ptr %f) unnamed_addr #3 !guid !25 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsevETM1x7Wz9_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !24
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsevETM1x7Wz9_4main(ptr align 8 %_1) unnamed_addr #0 !guid !26 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsevETM1x7Wz9_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsevETM1x7Wz9_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsevETM1x7Wz9_4main(ptr %_1) unnamed_addr #0 !guid !27 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsevETM1x7Wz9_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsevETM1x7Wz9_4main4main() unnamed_addr #1 !guid !28 {
start:
  %0 = alloca [4 x i8], align 4
  %_19 = alloca [16 x i8], align 8
  %_18 = alloca [16 x i8], align 8
  %_17 = alloca [16 x i8], align 8
  %args1 = alloca [48 x i8], align 8
  %args = alloca [24 x i8], align 8
  %e = alloca [4 x i8], align 4
  %c = alloca [4 x i8], align 4
  %r = alloca [3 x i8], align 1
; call core::hint::black_box::<u8>
  %_2 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsevETM1x7Wz9_4main(i8 1)
; call core::hint::black_box::<u8>
  %_3 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsevETM1x7Wz9_4main(i8 3)
  %1 = call i24 @make_range(i8 %_2, i8 %_3)
  store i24 %1, ptr %0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %r, ptr align 4 %0, i64 3, i1 false)
; call core::hint::black_box::<u8>
  %_5 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsevETM1x7Wz9_4main(i8 0)
; call core::hint::black_box::<u8>
  %_6 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsevETM1x7Wz9_4main(i8 -1)
  %2 = call i32 @count_incl(i8 %_5, i8 %_6)
  store i32 %2, ptr %c, align 4
; call core::hint::black_box::<u8>
  %_8 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsevETM1x7Wz9_4main(i8 5)
; call core::hint::black_box::<u8>
  %_9 = call i8 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxhECsevETM1x7Wz9_4main(i8 4)
  %3 = call i32 @count_incl(i8 %_8, i8 %_9)
  store i32 %3, ptr %e, align 4
  store ptr %r, ptr %args, align 8
  %4 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %c, ptr %4, align 8
  %5 = getelementptr inbounds i8, ptr %args, i64 16
  store ptr %e, ptr %5, align 8
  %_22 = load ptr, ptr %args, align 8
; call <core::fmt::rt::Argument>::new_debug::<core::ops::range::RangeInclusive<u8>>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtNtB7_3ops5range14RangeInclusivehEECsevETM1x7Wz9_4main(ptr sret([16 x i8]) align 8 %_17, ptr %_22)
  %6 = getelementptr inbounds i8, ptr %args, i64 8
  %_23 = load ptr, ptr %6, align 8
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECsevETM1x7Wz9_4main(ptr sret([16 x i8]) align 8 %_18, ptr align 4 %_23)
  %7 = getelementptr inbounds i8, ptr %args, i64 16
  %_24 = load ptr, ptr %7, align 8
; call <core::fmt::rt::Argument>::new_display::<u32>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECsevETM1x7Wz9_4main(ptr sret([16 x i8]) align 8 %_19, ptr align 4 %_24)
  %8 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %_17, i64 16, i1 false)
  %9 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %9, ptr align 8 %_18, i64 16, i1 false)
  %10 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args1, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 %_19, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<38, 3>
  %11 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj26_Kj3_ECsevETM1x7Wz9_4main(ptr @alloc_dab95c0413ba9b59bfee1a78b068a3df, ptr align 8 %args1)
  %_11.0 = extractvalue { ptr, ptr } %11, 0
  %_11.1 = extractvalue { ptr, ptr } %11, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_11.0, ptr %_11.1)
  ret void
}

; <*const ()>::is_aligned_to
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsevETM1x7Wz9_4main(ptr %self, i64 %align) unnamed_addr #0 !guid !29 {
start:
  %0 = call i64 @llvm.ctpop.i64(i64 %align)
  %_9 = trunc i64 %0 to i32
  %_3 = icmp eq i32 %_9, 1
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_fad0cd83b7d1858a846a172eb260e593, ptr inttoptr (i64 85 to ptr), ptr align 8 @alloc_760306a28de449a225f3260ff7ce9568) #12
  unreachable

bb1:                                              ; preds = %start
  %_7 = ptrtoint ptr %self to i64
  %_8 = sub i64 %align, 1
  %_6 = and i64 %_7, %_8
  %_0 = icmp eq i64 %_6, 0
  ret i1 %_0
}

; <core::fmt::Arguments>::as_statically_known_str
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCsevETM1x7Wz9_4main(ptr align 8 %self) unnamed_addr #0 !guid !30 {
start:
  %s = alloca [16 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_6 = load ptr, ptr %0, align 8
  %bits = ptrtoint ptr %_6 to i64
  %_7 = and i64 %bits, 1
  %1 = icmp eq i64 %_7, 1
  br i1 %1, label %bb5, label %bb6

bb5:                                              ; preds = %start
  %self1 = load ptr, ptr %self, align 8
  %len = lshr i64 %bits, 1
  br label %bb8

bb6:                                              ; preds = %start
  %2 = load ptr, ptr @anon.f80df52a4f32348f2c2c7fd790bafe00.0, align 8
  %3 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f80df52a4f32348f2c2c7fd790bafe00.0, i64 8), align 8
  store ptr %2, ptr %s, align 8
  %4 = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %3, ptr %4, align 8
  br label %bb7

bb8:                                              ; preds = %bb5
; call core::slice::raw::from_raw_parts::precondition_check
  call void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw14from_raw_parts18precondition_checkCsevETM1x7Wz9_4main(ptr %self1, i64 1, i64 1, i64 %len, ptr align 8 @alloc_d01a8ec098150461c4b274f41cc638ab) #13
  br label %bb10

bb10:                                             ; preds = %bb8
  store ptr %self1, ptr %s, align 8
  %5 = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %len, ptr %5, align 8
  br label %bb7

bb7:                                              ; preds = %bb6, %bb10
  %6 = load ptr, ptr %s, align 8
  %7 = getelementptr inbounds i8, ptr %s, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = ptrtoint ptr %6 to i64
  %10 = icmp eq i64 %9, 0
  %_16 = select i1 %10, i64 0, i64 1
  %_3 = icmp eq i64 %_16, 1
  %_2 = call i1 @llvm.is.constant.i1(i1 %_3)
  br i1 %_2, label %bb2, label %bb3

bb3:                                              ; preds = %bb7
  %11 = load ptr, ptr @anon.f80df52a4f32348f2c2c7fd790bafe00.0, align 8
  %12 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f80df52a4f32348f2c2c7fd790bafe00.0, i64 8), align 8
  store ptr %11, ptr %s, align 8
  %13 = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %12, ptr %13, align 8
  br label %bb4

bb2:                                              ; preds = %bb7
  br label %bb4

bb4:                                              ; preds = %bb2, %bb3
  %14 = load ptr, ptr %s, align 8
  %15 = getelementptr inbounds i8, ptr %s, i64 8
  %16 = load i64, ptr %15, align 8
  %17 = insertvalue { ptr, i64 } poison, ptr %14, 0
  %18 = insertvalue { ptr, i64 } %17, i64 %16, 1
  ret { ptr, i64 } %18
}

; <core::ops::range::RangeInclusive<u8>>::new
; Function Attrs: inlinehint nonlazybind uwtable
define internal i24 @_RNvMs5_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusivehE3newCsevETM1x7Wz9_4main(i8 %start1, i8 %end) unnamed_addr #0 !guid !31 {
start:
  %_0 = alloca [4 x i8], align 1
  %0 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 %start1, ptr %0, align 1
  %1 = getelementptr inbounds i8, ptr %_0, i64 2
  store i8 %end, ptr %1, align 1
  store i8 0, ptr %_0, align 1
  %2 = load i24, ptr %_0, align 1
  ret i24 %2
}

; core::slice::raw::from_raw_parts::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw14from_raw_parts18precondition_checkCsevETM1x7Wz9_4main(ptr %data, i64 %size, i64 %align, i64 %len, ptr align 8 %0) unnamed_addr #4 personality ptr @rust_eh_personality !guid !32 {
start:
  %max_len = alloca [8 x i8], align 8
; invoke <*const ()>::is_aligned_to
  %_11 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsevETM1x7Wz9_4main(ptr %data, i64 %align)
          to label %bb8 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #14
  unreachable

bb8:                                              ; preds = %start
  br i1 %_11, label %bb6, label %bb7

bb7:                                              ; preds = %bb8
  br label %bb4

bb6:                                              ; preds = %bb8
  %_13 = ptrtoint ptr %data to i64
  %_12 = icmp eq i64 %_13, 0
  %_5 = xor i1 %_12, true
  br i1 %_5, label %bb1, label %bb4

bb4:                                              ; preds = %bb6, %bb7
  br label %bb5

bb1:                                              ; preds = %bb6
  %2 = icmp eq i64 %size, 0
  br i1 %2, label %bb9, label %bb10

bb5:                                              ; preds = %bb3, %bb4
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_a28e8c8fd5088943a8b5d44af697ff83, ptr inttoptr (i64 559 to ptr), i1 zeroext false, ptr align 8 %0) #15
  unreachable

bb9:                                              ; preds = %bb1
  store i64 -1, ptr %max_len, align 8
  br label %bb11

bb10:                                             ; preds = %bb1
  %3 = udiv i64 9223372036854775807, %size
  store i64 %3, ptr %max_len, align 8
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %4 = load i64, ptr %max_len, align 8
  %_7 = icmp ule i64 %len, %4
  br i1 %_7, label %bb2, label %bb3

bb3:                                              ; preds = %bb11
  br label %bb5

bb2:                                              ; preds = %bb11
  ret void
}

; <core::ops::range::RangeInclusive<u8> as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal i24 @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_3ops5range14RangeInclusivehENtB2_12IntoIterator9into_iterCsevETM1x7Wz9_4main(i24 %0) unnamed_addr #0 !guid !33 {
start:
  %_0 = alloca [4 x i8], align 1
  %1 = alloca [4 x i8], align 4
  %self = alloca [3 x i8], align 1
  store i24 %0, ptr %1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %self, ptr align 4 %1, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_0, ptr align 1 %self, i64 3, i1 false)
  %2 = load i24, ptr %_0, align 1
  ret i24 %2
}

; <core::ops::range::RangeInclusive<u8> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs7_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusivehENtNtB9_3fmt5Debug3fmtCsevETM1x7Wz9_4main(ptr %self, ptr align 8 %fmt) unnamed_addr #1 !guid !34 {
start:
  %_49 = alloca [16 x i8], align 8
  %_28 = alloca [16 x i8], align 8
  %fmt4 = alloca [16 x i8], align 8
  %self3 = alloca [1 x i8], align 1
  %fmt2 = alloca [16 x i8], align 8
  %self1 = alloca [1 x i8], align 1
  %_0 = alloca [1 x i8], align 1
  %_4 = getelementptr inbounds i8, ptr %self, i64 1
; call <u8 as core::fmt::Debug>::fmt
  %self5 = call zeroext i1 @_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmtCsevETM1x7Wz9_4main(ptr %_4, ptr align 8 %fmt)
  %_16 = zext i1 %self5 to i64
  %0 = trunc nuw i64 %_16 to i1
  br i1 %0, label %bb7, label %bb8

bb7:                                              ; preds = %start
  store i8 1, ptr %_0, align 1
  br label %bb6

bb8:                                              ; preds = %start
  store ptr @alloc_fad8087ce9ba23e86b71d97267724fb0, ptr %fmt2, align 8
  %1 = getelementptr inbounds i8, ptr %fmt2, i64 8
  store ptr inttoptr (i64 7 to ptr), ptr %1, align 8
; call <core::fmt::Arguments>::as_statically_known_str
  %2 = call { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCsevETM1x7Wz9_4main(ptr align 8 %fmt2)
  %3 = extractvalue { ptr, i64 } %2, 0
  %4 = extractvalue { ptr, i64 } %2, 1
  store ptr %3, ptr %_28, align 8
  %5 = getelementptr inbounds i8, ptr %_28, i64 8
  store i64 %4, ptr %5, align 8
  %6 = load ptr, ptr %_28, align 8
  %7 = getelementptr inbounds i8, ptr %_28, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = ptrtoint ptr %6 to i64
  %10 = icmp eq i64 %9, 0
  %_30 = select i1 %10, i64 0, i64 1
  %11 = trunc nuw i64 %_30 to i1
  br i1 %11, label %bb11, label %bb13

bb11:                                             ; preds = %bb8
  %s.0 = load ptr, ptr %_28, align 8
  %12 = getelementptr inbounds i8, ptr %_28, i64 8
  %s.1 = load i64, ptr %12, align 8
  %_32.0 = load ptr, ptr %fmt, align 8
  %13 = getelementptr inbounds i8, ptr %fmt, i64 8
  %_32.1 = load ptr, ptr %13, align 8
  %14 = getelementptr inbounds i8, ptr %_32.1, i64 24
  %15 = load ptr, ptr %14, align 8, !invariant.load !35, !nonnull !35
  %16 = call zeroext i1 %15(ptr %_32.0, ptr %s.0, i64 %s.1)
  %17 = zext i1 %16 to i8
  store i8 %17, ptr %self1, align 1
  br label %bb9

bb13:                                             ; preds = %bb8
  %_33.0 = load ptr, ptr %fmt, align 8
  %18 = getelementptr inbounds i8, ptr %fmt, i64 8
  %_33.1 = load ptr, ptr %18, align 8
  %19 = load ptr, ptr %fmt2, align 8
  %20 = getelementptr inbounds i8, ptr %fmt2, i64 8
  %21 = load ptr, ptr %20, align 8
; call core::fmt::write
  %22 = call zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr %_33.0, ptr align 8 %_33.1, ptr %19, ptr %21)
  %23 = zext i1 %22 to i8
  store i8 %23, ptr %self1, align 1
  br label %bb9

bb9:                                              ; preds = %bb13, %bb11
  %24 = load i8, ptr %self1, align 1
  %25 = trunc nuw i8 %24 to i1
  %_34 = zext i1 %25 to i64
  %26 = trunc nuw i64 %_34 to i1
  br i1 %26, label %bb14, label %bb15

bb14:                                             ; preds = %bb9
  store i8 1, ptr %_0, align 1
  br label %bb6

bb15:                                             ; preds = %bb9
  %_10 = getelementptr inbounds i8, ptr %self, i64 2
; call <u8 as core::fmt::Debug>::fmt
  %self6 = call zeroext i1 @_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmtCsevETM1x7Wz9_4main(ptr %_10, ptr align 8 %fmt)
  %_37 = zext i1 %self6 to i64
  %27 = trunc nuw i64 %_37 to i1
  br i1 %27, label %bb16, label %bb17

bb16:                                             ; preds = %bb15
  store i8 1, ptr %_0, align 1
  br label %bb6

bb17:                                             ; preds = %bb15
  %28 = load i8, ptr %self, align 1
  %_12 = trunc nuw i8 %28 to i1
  br i1 %_12, label %bb4, label %bb5

bb5:                                              ; preds = %bb24, %bb17
  store i8 0, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %bb17
  store ptr @alloc_63d0cdb2fdc8483ec3ebe6998db842cf, ptr %fmt4, align 8
  %29 = getelementptr inbounds i8, ptr %fmt4, i64 8
  store ptr inttoptr (i64 25 to ptr), ptr %29, align 8
; call <core::fmt::Arguments>::as_statically_known_str
  %30 = call { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCsevETM1x7Wz9_4main(ptr align 8 %fmt4)
  %31 = extractvalue { ptr, i64 } %30, 0
  %32 = extractvalue { ptr, i64 } %30, 1
  store ptr %31, ptr %_49, align 8
  %33 = getelementptr inbounds i8, ptr %_49, i64 8
  store i64 %32, ptr %33, align 8
  %34 = load ptr, ptr %_49, align 8
  %35 = getelementptr inbounds i8, ptr %_49, i64 8
  %36 = load i64, ptr %35, align 8
  %37 = ptrtoint ptr %34 to i64
  %38 = icmp eq i64 %37, 0
  %_51 = select i1 %38, i64 0, i64 1
  %39 = trunc nuw i64 %_51 to i1
  br i1 %39, label %bb20, label %bb22

bb20:                                             ; preds = %bb4
  %s.07 = load ptr, ptr %_49, align 8
  %40 = getelementptr inbounds i8, ptr %_49, i64 8
  %s.18 = load i64, ptr %40, align 8
  %_53.0 = load ptr, ptr %fmt, align 8
  %41 = getelementptr inbounds i8, ptr %fmt, i64 8
  %_53.1 = load ptr, ptr %41, align 8
  %42 = getelementptr inbounds i8, ptr %_53.1, i64 24
  %43 = load ptr, ptr %42, align 8, !invariant.load !35, !nonnull !35
  %44 = call zeroext i1 %43(ptr %_53.0, ptr %s.07, i64 %s.18)
  %45 = zext i1 %44 to i8
  store i8 %45, ptr %self3, align 1
  br label %bb18

bb22:                                             ; preds = %bb4
  %_54.0 = load ptr, ptr %fmt, align 8
  %46 = getelementptr inbounds i8, ptr %fmt, i64 8
  %_54.1 = load ptr, ptr %46, align 8
  %47 = load ptr, ptr %fmt4, align 8
  %48 = getelementptr inbounds i8, ptr %fmt4, i64 8
  %49 = load ptr, ptr %48, align 8
; call core::fmt::write
  %50 = call zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr %_54.0, ptr align 8 %_54.1, ptr %47, ptr %49)
  %51 = zext i1 %50 to i8
  store i8 %51, ptr %self3, align 1
  br label %bb18

bb18:                                             ; preds = %bb22, %bb20
  %52 = load i8, ptr %self3, align 1
  %53 = trunc nuw i8 %52 to i1
  %_55 = zext i1 %53 to i64
  %54 = trunc nuw i64 %_55 to i1
  br i1 %54, label %bb23, label %bb24

bb23:                                             ; preds = %bb18
  store i8 1, ptr %_0, align 1
  br label %bb6

bb24:                                             ; preds = %bb18
  br label %bb5

bb6:                                              ; preds = %bb7, %bb14, %bb16, %bb23, %bb5
  %55 = load i8, ptr %_0, align 1
  %56 = trunc nuw i8 %55 to i1
  ret i1 %56

bb2:                                              ; No predecessors!
  unreachable
}

; <u8 as core::iter::range::Step>::forward_overflowing
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i8, i1 } @_RNvXsD_NtNtCsiNekjdl96nZ_4core4iter5rangehNtB5_4Step19forward_overflowingCsevETM1x7Wz9_4main(i8 %start1, i64 %n) unnamed_addr #0 !guid !36 {
start:
  %_3 = alloca [2 x i8], align 1
  %_0 = alloca [2 x i8], align 1
  %_7 = icmp ugt i64 %n, 255
  br i1 %_7, label %bb2, label %bb3

bb3:                                              ; preds = %start
  %_8 = trunc i64 %n to i8
  %0 = getelementptr inbounds i8, ptr %_3, i64 1
  store i8 %_8, ptr %0, align 1
  store i8 0, ptr %_3, align 1
  %1 = getelementptr inbounds i8, ptr %_3, i64 1
  %n2 = load i8, ptr %1, align 1
  %2 = add i8 %start1, %n2
  %3 = icmp ult i8 %2, %start1
  store i8 %2, ptr %_0, align 1
  %4 = getelementptr inbounds i8, ptr %_0, i64 1
  %5 = zext i1 %3 to i8
  store i8 %5, ptr %4, align 1
  br label %bb1

bb2:                                              ; preds = %start
  %rhs = trunc i64 %n to i8
  %_5 = add i8 %start1, %rhs
  store i8 %_5, ptr %_0, align 1
  %6 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 1, ptr %6, align 1
  br label %bb1

bb1:                                              ; preds = %bb2, %bb3
  %7 = load i8, ptr %_0, align 1
  %8 = getelementptr inbounds i8, ptr %_0, i64 1
  %9 = load i8, ptr %8, align 1
  %10 = trunc nuw i8 %9 to i1
  %11 = insertvalue { i8, i1 } poison, i8 %7, 0
  %12 = insertvalue { i8, i1 } %11, i1 %10, 1
  ret { i8, i1 } %12
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsevETM1x7Wz9_4main() unnamed_addr #0 !guid !37 {
start:
  ret i8 0
}

; <u8 as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsU_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_5Debug3fmtCsevETM1x7Wz9_4main(ptr %self, ptr align 8 %f) unnamed_addr #0 !guid !38 {
start:
  %_0 = alloca [1 x i8], align 1
  %0 = getelementptr inbounds i8, ptr %f, i64 16
  %_6 = load i32, ptr %0, align 8
  %_5 = and i32 %_6, 33554432
  %_3 = icmp ne i32 %_5, 0
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %f, i64 16
  %_8 = load i32, ptr %1, align 8
  %_7 = and i32 %_8, 67108864
  %_4 = icmp ne i32 %_7, 0
  br i1 %_4, label %bb3, label %bb4

bb1:                                              ; preds = %start
; call <u8 as core::fmt::LowerHex>::fmt
  %2 = call zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr %self, ptr align 8 %f)
  %3 = zext i1 %2 to i8
  store i8 %3, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %bb2
; call <u8 as core::fmt::Display>::fmt
  %4 = call zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr %self, ptr align 8 %f)
  %5 = zext i1 %4 to i8
  store i8 %5, ptr %_0, align 1
  br label %bb5

bb3:                                              ; preds = %bb2
; call <u8 as core::fmt::UpperHex>::fmt
  %6 = call zeroext i1 @_RNvXsg_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8UpperHex3fmt(ptr %self, ptr align 8 %f)
  %7 = zext i1 %6 to i8
  store i8 %7, ptr %_0, align 1
  br label %bb5

bb5:                                              ; preds = %bb3, %bb4
  br label %bb6

bb6:                                              ; preds = %bb1, %bb5
  %8 = load i8, ptr %_0, align 1
  %9 = trunc nuw i8 %8 to i1
  ret i1 %9
}

; <core::ops::range::RangeInclusive<u8> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i1, i8 } @_RNvXsd_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range14RangeInclusivehENtNtNtB7_6traits8iterator8Iterator4nextCsevETM1x7Wz9_4main(ptr %self) unnamed_addr #0 !guid !39 {
start:
  %_0 = alloca [2 x i8], align 1
  %0 = load i8, ptr %self, align 1
  %_10 = trunc nuw i8 %0 to i1
  br i1 %_10, label %bb6, label %bb7

bb7:                                              ; preds = %start
  %_12 = getelementptr inbounds i8, ptr %self, i64 1
  %_13 = getelementptr inbounds i8, ptr %self, i64 2
  %_3.i = load i8, ptr %_12, align 1
  %_4.i = load i8, ptr %_13, align 1
  %_0.i = icmp ule i8 %_3.i, %_4.i
  %_2 = xor i1 %_0.i, true
  br i1 %_2, label %bb1, label %bb2

bb6:                                              ; preds = %start
  br label %bb1

bb2:                                              ; preds = %bb7
  %_7 = getelementptr inbounds i8, ptr %self, i64 1
  %_0.i1 = load i8, ptr %_7, align 1
; call <u8 as core::iter::range::Step>::forward_overflowing
  %1 = call { i8, i1 } @_RNvXsD_NtNtCsiNekjdl96nZ_4core4iter5rangehNtB5_4Step19forward_overflowingCsevETM1x7Wz9_4main(i8 %_0.i1, i64 1)
  %_5.0 = extractvalue { i8, i1 } %1, 0
  %_5.1 = extractvalue { i8, i1 } %1, 1
  %2 = zext i1 %_5.1 to i8
  store i8 %2, ptr %self, align 1
  %3 = getelementptr inbounds i8, ptr %self, i64 1
  %_8 = load i8, ptr %3, align 1
  %4 = getelementptr inbounds i8, ptr %self, i64 1
  store i8 %_5.0, ptr %4, align 1
  %5 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 %_8, ptr %5, align 1
  store i8 1, ptr %_0, align 1
  br label %bb5

bb1:                                              ; preds = %bb6, %bb7
  store i8 0, ptr %_0, align 1
  br label %bb5

bb5:                                              ; preds = %bb1, %bb2
  %6 = load i8, ptr %_0, align 1
  %7 = trunc nuw i8 %6 to i1
  %8 = getelementptr inbounds i8, ptr %_0, i64 1
  %9 = load i8, ptr %8, align 1
  %10 = insertvalue { i1, i8 } poison, i1 %7, 0
  %11 = insertvalue { i1, i8 } %10, i8 %9, 1
  ret { i1, i8 } %11
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsevETM1x7Wz9_4main(ptr %_1) unnamed_addr #0 !guid !40 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsevETM1x7Wz9_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !41 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsevETM1x7Wz9_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @count_incl(i8 %a, i8 %b) unnamed_addr #3 !guid !42 {
start:
  %0 = alloca [4 x i8], align 4
  %1 = alloca [4 x i8], align 4
  %2 = alloca [4 x i8], align 4
  %iter = alloca [3 x i8], align 1
  %_5 = alloca [3 x i8], align 1
  %_4 = alloca [3 x i8], align 1
  %n = alloca [4 x i8], align 4
  store i32 0, ptr %n, align 4
; call <core::ops::range::RangeInclusive<u8>>::new
  %3 = call i24 @_RNvMs5_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusivehE3newCsevETM1x7Wz9_4main(i8 %a, i8 %b)
  store i24 %3, ptr %2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_5, ptr align 4 %2, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1, ptr align 1 %_5, i64 3, i1 false)
  %4 = load i24, ptr %1, align 4
; call <core::ops::range::RangeInclusive<u8> as core::iter::traits::collect::IntoIterator>::into_iter
  %5 = call i24 @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtB8_3ops5range14RangeInclusivehENtB2_12IntoIterator9into_iterCsevETM1x7Wz9_4main(i24 %4)
  store i24 %5, ptr %0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_4, ptr align 4 %0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %iter, ptr align 1 %_4, i64 3, i1 false)
  br label %bb3

bb3:                                              ; preds = %bb8, %start
; call <core::ops::range::RangeInclusive<u8> as core::iter::traits::iterator::Iterator>::next
  %6 = call { i1, i8 } @_RNvXsd_NtNtCsiNekjdl96nZ_4core4iter5rangeINtNtNtB9_3ops5range14RangeInclusivehENtNtNtB7_6traits8iterator8Iterator4nextCsevETM1x7Wz9_4main(ptr %iter)
  %_7.0 = extractvalue { i1, i8 } %6, 0
  %_7.1 = extractvalue { i1, i8 } %6, 1
  %_9 = zext i1 %_7.0 to i64
  %7 = trunc nuw i64 %_9 to i1
  br i1 %7, label %bb6, label %bb7

bb6:                                              ; preds = %bb3
  %8 = load i32, ptr %n, align 4
  %_10.0 = add i32 %8, 1
  %_10.1 = icmp ult i32 %_10.0, %8
  br i1 %_10.1, label %panic, label %bb8

bb7:                                              ; preds = %bb3
  %_0 = load i32, ptr %n, align 4
  ret i32 %_0

bb8:                                              ; preds = %bb6
  store i32 %_10.0, ptr %n, align 4
  br label %bb3

panic:                                            ; preds = %bb6
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_361915a9124061409035f6a80af33ebb) #12
  unreachable

bb5:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i24 @make_range(i8 %a, i8 %b) unnamed_addr #3 !guid !43 {
start:
  %0 = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 1
; call <core::ops::range::RangeInclusive<u8>>::new
  %1 = call i24 @_RNvMs5_NtNtCsiNekjdl96nZ_4core3ops5rangeINtB5_14RangeInclusivehE3newCsevETM1x7Wz9_4main(i8 %a, i8 %b)
  store i24 %1, ptr %0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_0, ptr align 4 %0, i64 3, i1 false)
  %2 = load i24, ptr %_0, align 1
  ret i24 %2
}

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #6

; core::panicking::panic_fmt
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr, ptr, ptr align 8) unnamed_addr #7

; Function Attrs: convergent nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.is.constant.i1(i1) #8

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() unnamed_addr #9

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #10

; core::fmt::write
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr, ptr align 8, ptr, ptr) unnamed_addr #1

; <u8 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXNtNtNtCsiNekjdl96nZ_4core3fmt3num3imphNtB6_7Display3fmt(ptr, ptr align 8) unnamed_addr #1

; <u8 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsg_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8UpperHex3fmt(ptr, ptr align 8) unnamed_addr #1

; <u8 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXse_NtNtCsiNekjdl96nZ_4core3fmt3numhNtB7_8LowerHex3fmt(ptr, ptr align 8) unnamed_addr #1

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #7

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #11 !guid !44 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsevETM1x7Wz9_4main(ptr @_RNvCsevETM1x7Wz9_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { convergent nocallback nofree nosync nounwind willreturn memory(none) }
attributes #9 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nonlazybind "target-cpu"="x86-64" }
attributes #12 = { noreturn }
attributes #13 = { nounwind }
attributes #14 = { cold noreturn nounwind }
attributes #15 = { noreturn nounwind }

!llvm.module.flags = !{!13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = !{i64 5473209466259937841}
!1 = !{i64 -7283457965434437462}
!2 = !{i64 8175535348318330969}
!3 = !{i64 -656982951902502411}
!4 = !{i64 -1993032466584098262}
!5 = !{i64 8968067148440415206}
!6 = !{i64 -2446690435787552262}
!7 = !{i64 7198872873105308837}
!8 = !{i64 -1076843331882292436}
!9 = !{i64 -3446930793018855478}
!10 = !{i64 -8303430726800851352}
!11 = !{i64 6262793998197702348}
!12 = !{i64 8446253154539705143}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"PIE Level", i32 2}
!15 = !{i32 2, !"RtLibUseGOT", i32 1}
!16 = !{i32 7, !"uwtable", i32 2}
!17 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!18 = !{i64 -8692352008223261790}
!19 = !{i64 -6854080614207479864}
!20 = !{i64 2827209200937529849}
!21 = !{i64 -8549710839728498782}
!22 = !{i64 -9091219942184311576}
!23 = !{i64 849298432074338638}
!24 = !{i64 1309114622060159}
!25 = !{i64 2426433986004842123}
!26 = !{i64 5771153933351330218}
!27 = !{i64 -1055550504502953662}
!28 = !{i64 4192996899612956511}
!29 = !{i64 -6630607221230603146}
!30 = !{i64 7516138225378497942}
!31 = !{i64 -258296725401698352}
!32 = !{i64 3973913744617417692}
!33 = !{i64 5462401216368568634}
!34 = !{i64 -8507012394349327727}
!35 = !{}
!36 = !{i64 5747337210930554121}
!37 = !{i64 2304277629193944509}
!38 = !{i64 -908864285412863906}
!39 = !{i64 1106722091744668894}
!40 = !{i64 8411210097197865020}
!41 = !{i64 6252104456505385050}
!42 = !{i64 -5347634977360449441}
!43 = !{i64 3935006620175566776}
!44 = !{i64 -2624081020897602054}
