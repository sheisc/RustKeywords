; ModuleID = '92ifqvd1uh96bme77inyjojr4'
source_filename = "92ifqvd1uh96bme77inyjojr4"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }
%"core::mem::maybe_uninit::MaybeUninit<&dyn Shape>" = type { [2 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs6F5aGUuq39d_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6F5aGUuq39d_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6F5aGUuq39d_4main }>, align 8, !guid !0
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @_RNvXCs6F5aGUuq39d_4mainNtB2_6SquareNtB2_5Shape4area }>, align 8, !guid !1
@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @_RNvXs_Cs6F5aGUuq39d_4mainNtB4_4RectNtB4_5Shape4area }>, align 8, !guid !2
@alloc_96f9c5a6f0870dd430108f28f1a14687 = private unnamed_addr constant [16 x i8] c"\0Bdescribe = \C0\01\0A\00", align 1, !guid !3
@anon.aee418897f3bd4bf36039095a8f981da.0 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] zeroinitializer, [8 x i8] undef }>, align 8, !guid !4
@alloc_9eb8eb72e2639781b42d654933b13338 = private unnamed_addr constant [84 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ops/index_range.rs\00", align 1, !guid !5
@alloc_419e9d73243351ffdf381b74ea76f0d0 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_9eb8eb72e2639781b42d654933b13338, [16 x i8] c"S\00\00\00\00\00\00\00?\00\00\00%\00\00\00" }>, align 8, !guid !6
@alloc_b784374ce64eed46a8943013de60587b = private unnamed_addr constant [90 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/array/iter/iter_inner.rs\00", align 1, !guid !7
@alloc_1468420c4f265da95c2c9fb84c1a8f9e = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_b784374ce64eed46a8943013de60587b, [16 x i8] c"Y\00\00\00\00\00\00\00\DB\00\00\00 \00\00\00" }>, align 8, !guid !8
@alloc_3e1ebac14318b612ab4efabc52799932 = private unnamed_addr constant [186 x i8] c"unsafe precondition(s) violated: usize::unchecked_add cannot overflow\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !9
@alloc_97d92cbf2a68a6ac45a1b13da79836e4 = private unnamed_addr constant [214 x i8] c"unsafe precondition(s) violated: slice::get_unchecked requires that the index is within the slice\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !10
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !11
@alloc_883158336f8854cb85f33c86f2cf7852 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\1D\00\00\00" }>, align 8, !guid !12
@alloc_fef47adce315d3a139b612a137fadad4 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0F\00\00\00\1D\00\00\00" }>, align 8, !guid !13
@alloc_4486a602fbe9b02bec7dd54e386cfb3b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\16\00\00\00\05\00\00\00" }>, align 8, !guid !14

; <core::fmt::rt::Argument>::new_display::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs6F5aGUuq39d_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !guid !20 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<16, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj10_Kj1_ECs6F5aGUuq39d_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !21 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs6F5aGUuq39d_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !guid !22 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::ptr::drop_glue::<core::array::iter::IntoIter<&dyn main::Shape, 2>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtB4_5array4iter8IntoIterRDNtCs6F5aGUuq39d_4main5ShapeEL_Kj2_EEB19_(ptr align 8 %_1) unnamed_addr #1 !guid !23 {
start:
; call <core::array::iter::IntoIter<&dyn main::Shape, 2> as core::ops::drop::Drop>::drop
  call void @_RNvXs5_NtNtCsiNekjdl96nZ_4core5array4iterINtB5_8IntoIterRDNtCs6F5aGUuq39d_4main5ShapeEL_Kj2_ENtNtNtB9_3ops4drop4Drop4dropBW_(ptr align 8 %_1)
  ret void
}

; core::hint::black_box::<&dyn main::Shape>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRDNtCs6F5aGUuq39d_4main5ShapeEL_EBG_(ptr %dummy.0, ptr align 8 %dummy.1) unnamed_addr #0 !guid !24 {
start:
  %_0 = alloca [16 x i8], align 8
  store ptr %dummy.0, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %dummy.1, ptr %0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !25
  %1 = load ptr, ptr %_0, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  %3 = load ptr, ptr %2, align 8
  %4 = insertvalue { ptr, ptr } poison, ptr %1, 0
  %5 = insertvalue { ptr, ptr } %4, ptr %3, 1
  ret { ptr, ptr } %5
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs6F5aGUuq39d_4main(i32 %dummy) unnamed_addr #0 !guid !26 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !25
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs6F5aGUuq39d_4main(ptr %f) unnamed_addr #2 !guid !27 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6F5aGUuq39d_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !25
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6F5aGUuq39d_4main(ptr align 8 %_1) unnamed_addr #0 !guid !28 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs6F5aGUuq39d_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs6F5aGUuq39d_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs6F5aGUuq39d_4main(ptr %_1) unnamed_addr #0 !guid !29 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6F5aGUuq39d_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs6F5aGUuq39d_4main4main() unnamed_addr #1 personality ptr @rust_eh_personality !guid !30 {
start:
  %0 = alloca [16 x i8], align 8
  %1 = alloca [32 x i8], align 8
  %_23 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %_20 = alloca [4 x i8], align 4
  %_12 = alloca [16 x i8], align 8
  %iter = alloca [48 x i8], align 8
  %_10 = alloca [48 x i8], align 8
  %_8 = alloca [8 x i8], align 4
  %_4 = alloca [4 x i8], align 4
  %shapes = alloca [32 x i8], align 8
; call core::hint::black_box::<u32>
  %_5 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs6F5aGUuq39d_4main(i32 3)
  store i32 %_5, ptr %_4, align 4
; call core::hint::black_box::<u32>
  %_9 = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECs6F5aGUuq39d_4main(i32 4)
  store i32 %_9, ptr %_8, align 4
  %2 = getelementptr inbounds i8, ptr %_8, i64 4
  store i32 5, ptr %2, align 4
  %3 = getelementptr inbounds nuw { ptr, ptr }, ptr %shapes, i64 0
  store ptr %_4, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 8
  store ptr @vtable.1, ptr %4, align 8
  %5 = getelementptr inbounds nuw { ptr, ptr }, ptr %shapes, i64 1
  store ptr %_8, ptr %5, align 8
  %6 = getelementptr inbounds i8, ptr %5, i64 8
  store ptr @vtable.2, ptr %6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %shapes, i64 32, i1 false)
; call <[&dyn main::Shape; 2] as core::iter::traits::collect::IntoIterator>::into_iter
  call void @_RNvXs0_NtNtCsiNekjdl96nZ_4core5array4iterARDNtCs6F5aGUuq39d_4main5ShapeEL_j2_NtNtNtNtB9_4iter6traits7collect12IntoIterator9into_iterBI_(ptr sret([48 x i8]) align 8 %_10, ptr align 8 %1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %iter, ptr align 8 %_10, i64 48, i1 false)
  br label %bb4

bb4:                                              ; preds = %bb16, %start
; invoke <core::array::iter::IntoIter<&dyn main::Shape, 2> as core::iter::traits::iterator::Iterator>::next
  %7 = invoke { ptr, ptr } @_RNvXs3_NtNtCsiNekjdl96nZ_4core5array4iterINtB5_8IntoIterRDNtCs6F5aGUuq39d_4main5ShapeEL_Kj2_ENtNtNtNtB9_4iter6traits8iterator8Iterator4nextBW_(ptr align 8 %iter)
          to label %bb5 unwind label %cleanup

bb14:                                             ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::array::iter::IntoIter<&dyn main::Shape, 2>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtB4_5array4iter8IntoIterRDNtCs6F5aGUuq39d_4main5ShapeEL_Kj2_EEB19_(ptr align 8 %iter) #11
          to label %bb15 unwind label %terminate

cleanup:                                          ; preds = %bb12, %bb11, %bb10, %bb9, %bb7, %bb4
  %8 = landingpad { ptr, i32 }
          cleanup
  %9 = extractvalue { ptr, i32 } %8, 0
  %10 = extractvalue { ptr, i32 } %8, 1
  store ptr %9, ptr %0, align 8
  %11 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %10, ptr %11, align 8
  br label %bb14

bb5:                                              ; preds = %bb4
  %12 = extractvalue { ptr, ptr } %7, 0
  %13 = extractvalue { ptr, ptr } %7, 1
  store ptr %12, ptr %_12, align 8
  %14 = getelementptr inbounds i8, ptr %_12, i64 8
  store ptr %13, ptr %14, align 8
  %15 = load ptr, ptr %_12, align 8
  %16 = getelementptr inbounds i8, ptr %_12, i64 8
  %17 = load ptr, ptr %16, align 8
  %18 = ptrtoint ptr %15 to i64
  %19 = icmp eq i64 %18, 0
  %_14 = select i1 %19, i64 0, i64 1
  %20 = trunc nuw i64 %_14 to i1
  br i1 %20, label %bb7, label %bb8

bb7:                                              ; preds = %bb5
  %s.0 = load ptr, ptr %_12, align 8
  %21 = getelementptr inbounds i8, ptr %_12, i64 8
  %s.1 = load ptr, ptr %21, align 8
; invoke core::hint::black_box::<&dyn main::Shape>
  %22 = invoke { ptr, ptr } @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxRDNtCs6F5aGUuq39d_4main5ShapeEL_EBG_(ptr %s.0, ptr align 8 %s.1)
          to label %bb9 unwind label %cleanup

bb8:                                              ; preds = %bb5
; call core::ptr::drop_glue::<core::array::iter::IntoIter<&dyn main::Shape, 2>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtB4_5array4iter8IntoIterRDNtCs6F5aGUuq39d_4main5ShapeEL_Kj2_EEB19_(ptr align 8 %iter)
  ret void

bb9:                                              ; preds = %bb7
  %_21.0 = extractvalue { ptr, ptr } %22, 0
  %_21.1 = extractvalue { ptr, ptr } %22, 1
  %23 = invoke i32 @describe(ptr %_21.0, ptr align 8 %_21.1)
          to label %bb10 unwind label %cleanup

bb10:                                             ; preds = %bb9
  store i32 %23, ptr %_20, align 4
; invoke <core::fmt::rt::Argument>::new_display::<u32>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displaymECs6F5aGUuq39d_4main(ptr sret([16 x i8]) align 8 %_23, ptr align 4 %_20)
          to label %bb11 unwind label %cleanup

bb11:                                             ; preds = %bb10
  %24 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %24, ptr align 8 %_23, i64 16, i1 false)
; invoke <core::fmt::Arguments>::new::<16, 1>
  %25 = invoke { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj10_Kj1_ECs6F5aGUuq39d_4main(ptr @alloc_96f9c5a6f0870dd430108f28f1a14687, ptr align 8 %args)
          to label %bb12 unwind label %cleanup

bb12:                                             ; preds = %bb11
  %_17.0 = extractvalue { ptr, ptr } %25, 0
  %_17.1 = extractvalue { ptr, ptr } %25, 1
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_17.0, ptr %_17.1)
          to label %bb16 unwind label %cleanup

bb16:                                             ; preds = %bb12
  br label %bb4

bb6:                                              ; No predecessors!
  unreachable

terminate:                                        ; preds = %bb14
  %26 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #12
  unreachable

bb15:                                             ; preds = %bb14
  %27 = load ptr, ptr %0, align 8
  %28 = getelementptr inbounds i8, ptr %0, i64 8
  %29 = load i32, ptr %28, align 8
  %30 = insertvalue { ptr, i32 } poison, ptr %27, 0
  %31 = insertvalue { ptr, i32 } %30, i32 %29, 1
  resume { ptr, i32 } %31
}

; <core::array::iter::iter_inner::PolymorphicIter<[core::mem::maybe_uninit::MaybeUninit<&dyn main::Shape>]>>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNvMs8_NtNtNtCsiNekjdl96nZ_4core5array4iter10iter_innerINtB5_15PolymorphicIterSINtNtNtBb_3mem12maybe_uninit11MaybeUninitRDNtCs6F5aGUuq39d_4main5ShapeEL_EE4nextB1Y_(ptr align 8 %self.0, i64 %self.1) unnamed_addr #0 !guid !31 {
start:
  %f = alloca [16 x i8], align 8
  %_4 = alloca [16 x i8], align 8
  %self = alloca [16 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self.0, i64 8
  %_9 = load i64, ptr %0, align 8
  %_10 = load i64, ptr %self.0, align 8
  %_6 = sub nuw i64 %_9, %_10
  %_5 = icmp ugt i64 %_6, 0
  br i1 %_5, label %bb1, label %bb2

bb2:                                              ; preds = %start
  %1 = load i64, ptr @anon.aee418897f3bd4bf36039095a8f981da.0, align 8
  %2 = load i64, ptr getelementptr inbounds (i8, ptr @anon.aee418897f3bd4bf36039095a8f981da.0, i64 8), align 8
  store i64 %1, ptr %self, align 8
  %3 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %2, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %self.0, i64 16
  store ptr %4, ptr %_4, align 8
  %5 = getelementptr inbounds i8, ptr %_4, i64 8
  store i64 %self.1, ptr %5, align 8
  %6 = load ptr, ptr %_4, align 8
  %7 = getelementptr inbounds i8, ptr %_4, i64 8
  %8 = load i64, ptr %7, align 8
  store ptr %6, ptr %f, align 8, !captures !32
  %9 = getelementptr inbounds i8, ptr %f, i64 8
  store i64 %8, ptr %9, align 8
  store ptr null, ptr %_0, align 8
  br label %bb5

bb1:                                              ; preds = %start
  %value = load i64, ptr %self.0, align 8
  br label %bb3

bb5:                                              ; preds = %bb8, %bb2
  %10 = load ptr, ptr %_0, align 8
  %11 = getelementptr inbounds i8, ptr %_0, i64 8
  %12 = load ptr, ptr %11, align 8
  %13 = insertvalue { ptr, ptr } poison, ptr %10, 0
  %14 = insertvalue { ptr, ptr } %13, ptr %12, 1
  ret { ptr, ptr } %14

bb3:                                              ; preds = %bb1
; call <usize>::unchecked_add::precondition_check
  call void @_RNvNvMs9_NtCsiNekjdl96nZ_4core3numj13unchecked_add18precondition_checkCs6F5aGUuq39d_4main(i64 %value, i64 1, ptr align 8 @alloc_419e9d73243351ffdf381b74ea76f0d0) #13
  br label %bb4

bb4:                                              ; preds = %bb3
  %_11 = add nuw i64 %value, 1
  store i64 %_11, ptr %self.0, align 8
  %15 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %value, ptr %15, align 8
  store i64 1, ptr %self, align 8
  %16 = getelementptr inbounds i8, ptr %self.0, i64 16
  store ptr %16, ptr %_4, align 8
  %17 = getelementptr inbounds i8, ptr %_4, i64 8
  store i64 %self.1, ptr %17, align 8
  %18 = load ptr, ptr %_4, align 8
  %19 = getelementptr inbounds i8, ptr %_4, i64 8
  %20 = load i64, ptr %19, align 8
  store ptr %18, ptr %f, align 8, !captures !32
  %21 = getelementptr inbounds i8, ptr %f, i64 8
  store i64 %20, ptr %21, align 8
  %22 = getelementptr inbounds i8, ptr %self, i64 8
  %x = load i64, ptr %22, align 8
  %_23.0 = load ptr, ptr %_4, align 8
  %23 = getelementptr inbounds i8, ptr %_4, i64 8
  %_23.1 = load i64, ptr %23, align 8
  %self.01 = load ptr, ptr %_4, align 8
  %24 = getelementptr inbounds i8, ptr %_4, i64 8
  %self.12 = load i64, ptr %24, align 8
  br label %bb6

bb6:                                              ; preds = %bb4
  %25 = load ptr, ptr %_4, align 8
  %26 = getelementptr inbounds i8, ptr %_4, i64 8
  %_18 = load i64, ptr %26, align 8
; call <usize as core::slice::index::SliceIndex<[_]>>::get_unchecked::precondition_check
  call void @_RNvNvXs0_NtNtCsiNekjdl96nZ_4core5slice5indexjINtB7_10SliceIndexSpE13get_unchecked18precondition_checkCs6F5aGUuq39d_4main(i64 %x, i64 %_18, ptr align 8 @alloc_1468420c4f265da95c2c9fb84c1a8f9e) #13
  br label %bb8

bb8:                                              ; preds = %bb6
  %27 = load ptr, ptr %_4, align 8
  %28 = getelementptr inbounds i8, ptr %_4, i64 8
  %_20 = load i64, ptr %28, align 8
  %_19 = icmp ult i64 %x, %_20
  %29 = load ptr, ptr %_4, align 8
  %30 = getelementptr inbounds i8, ptr %_4, i64 8
  %31 = load i64, ptr %30, align 8
  %self3 = getelementptr inbounds nuw %"core::mem::maybe_uninit::MaybeUninit<&dyn Shape>", ptr %29, i64 %x
  %_14.0 = load ptr, ptr %self3, align 8
  %32 = getelementptr inbounds i8, ptr %self3, i64 8
  %_14.1 = load ptr, ptr %32, align 8
  store ptr %_14.0, ptr %_0, align 8
  %33 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %_14.1, ptr %33, align 8
  br label %bb5
}

; <usize>::unchecked_add::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs9_NtCsiNekjdl96nZ_4core3numj13unchecked_add18precondition_checkCs6F5aGUuq39d_4main(i64 %lhs, i64 %rhs, ptr align 8 %0) unnamed_addr #3 !guid !33 {
start:
  %_7.0 = add i64 %lhs, %rhs
  %_7.1 = icmp ult i64 %_7.0, %lhs
  br i1 %_7.1, label %bb1, label %bb2

bb2:                                              ; preds = %start
  ret void

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_3e1ebac14318b612ab4efabc52799932, ptr inttoptr (i64 373 to ptr), i1 zeroext false, ptr align 8 %0) #14
  unreachable
}

; <usize as core::slice::index::SliceIndex<[_]>>::get_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvXs0_NtNtCsiNekjdl96nZ_4core5slice5indexjINtB7_10SliceIndexSpE13get_unchecked18precondition_checkCs6F5aGUuq39d_4main(i64 %this, i64 %len, ptr align 8 %0) unnamed_addr #3 !guid !34 {
start:
  %_3 = icmp ult i64 %this, %len
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_97d92cbf2a68a6ac45a1b13da79836e4, ptr inttoptr (i64 429 to ptr), i1 zeroext false, ptr align 8 %0) #14
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <main::Square as main::Shape>::area
; Function Attrs: nonlazybind uwtable
define internal i32 @_RNvXCs6F5aGUuq39d_4mainNtB2_6SquareNtB2_5Shape4area(ptr align 4 %self) unnamed_addr #1 !guid !35 {
start:
  %_2 = load i32, ptr %self, align 4
  %_3 = load i32, ptr %self, align 4
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %_2, i32 %_3)
  %_4.0 = extractvalue { i32, i1 } %0, 0
  %_4.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_4.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_4.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_mul_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 @alloc_883158336f8854cb85f33c86f2cf7852) #15
  unreachable
}

; <[&dyn main::Shape; 2] as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs0_NtNtCsiNekjdl96nZ_4core5array4iterARDNtCs6F5aGUuq39d_4main5ShapeEL_j2_NtNtNtNtB9_4iter6traits7collect12IntoIterator9into_iterBI_(ptr sret([48 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #0 !guid !36 {
start:
  %_5 = alloca [48 x i8], align 8
  %_3 = alloca [48 x i8], align 8
  %_2 = alloca [32 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_2, ptr align 8 %self, i64 32, i1 false)
  store i64 0, ptr %_3, align 8
  %0 = getelementptr inbounds i8, ptr %_3, i64 8
  store i64 2, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %_3, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %_2, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_5, ptr align 8 %_3, i64 48, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_5, i64 48, i1 false)
  ret void
}

; <core::array::iter::IntoIter<&dyn main::Shape, 2> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNvXs3_NtNtCsiNekjdl96nZ_4core5array4iterINtB5_8IntoIterRDNtCs6F5aGUuq39d_4main5ShapeEL_Kj2_ENtNtNtNtB9_4iter6traits8iterator8Iterator4nextBW_(ptr align 8 %self) unnamed_addr #0 !guid !37 {
start:
; call <core::array::iter::iter_inner::PolymorphicIter<[core::mem::maybe_uninit::MaybeUninit<&dyn main::Shape>]>>::next
  %0 = call { ptr, ptr } @_RNvMs8_NtNtNtCsiNekjdl96nZ_4core5array4iter10iter_innerINtB5_15PolymorphicIterSINtNtNtBb_3mem12maybe_uninit11MaybeUninitRDNtCs6F5aGUuq39d_4main5ShapeEL_EE4nextB1Y_(ptr align 8 %self, i64 2)
  %_0.0 = extractvalue { ptr, ptr } %0, 0
  %_0.1 = extractvalue { ptr, ptr } %0, 1
  %1 = insertvalue { ptr, ptr } poison, ptr %_0.0, 0
  %2 = insertvalue { ptr, ptr } %1, ptr %_0.1, 1
  ret { ptr, ptr } %2
}

; <core::array::iter::IntoIter<&dyn main::Shape, 2> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs5_NtNtCsiNekjdl96nZ_4core5array4iterINtB5_8IntoIterRDNtCs6F5aGUuq39d_4main5ShapeEL_Kj2_ENtNtNtB9_3ops4drop4Drop4dropBW_(ptr align 8 %self) unnamed_addr #0 !guid !38 {
start:
  br label %bb2

bb2:                                              ; preds = %start
  ret void

bb1:                                              ; No predecessors!
  unreachable

bb3:                                              ; No predecessors!
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs6F5aGUuq39d_4main() unnamed_addr #0 !guid !39 {
start:
  ret i8 0
}

; <main::Rect as main::Shape>::area
; Function Attrs: nonlazybind uwtable
define internal i32 @_RNvXs_Cs6F5aGUuq39d_4mainNtB4_4RectNtB4_5Shape4area(ptr align 4 %self) unnamed_addr #1 !guid !40 {
start:
  %_2 = load i32, ptr %self, align 4
  %0 = getelementptr inbounds i8, ptr %self, i64 4
  %_3 = load i32, ptr %0, align 4
  %1 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %_2, i32 %_3)
  %_4.0 = extractvalue { i32, i1 } %1, 0
  %_4.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_4.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_4.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_mul_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 @alloc_fef47adce315d3a139b612a137fadad4) #15
  unreachable
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6F5aGUuq39d_4main(ptr %_1) unnamed_addr #0 !guid !41 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs6F5aGUuq39d_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !42 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs6F5aGUuq39d_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @describe(ptr %s.0, ptr align 8 %s.1) unnamed_addr #2 !guid !43 {
start:
  %0 = getelementptr inbounds i8, ptr %s.1, i64 24
  %1 = load ptr, ptr %0, align 8, !invariant.load !44, !nonnull !44
  %_2 = call i32 %1(ptr %s.0)
  %_3.0 = add i32 %_2, 1
  %_3.1 = icmp ult i32 %_3.0, %_2
  br i1 %_3.1, label %panic, label %bb2

bb2:                                              ; preds = %start
  ret i32 %_3.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_4486a602fbe9b02bec7dd54e386cfb3b) #15
  unreachable
}

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #5

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #6

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32) #8

; core::panicking::panic_const::panic_const_mul_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8) unnamed_addr #9

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #9

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #10 !guid !45 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs6F5aGUuq39d_4main(ptr @_RNvCs6F5aGUuq39d_4main4main, i64 %2, ptr %1, i8 0)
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
attributes #7 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nonlazybind "target-cpu"="x86-64" }
attributes #11 = { cold }
attributes #12 = { cold noreturn nounwind }
attributes #13 = { nounwind }
attributes #14 = { noreturn nounwind }
attributes #15 = { noreturn }

!llvm.module.flags = !{!15, !16, !17, !18}
!llvm.ident = !{!19}

!0 = !{i64 -4427525835804360843}
!1 = !{i64 -607588433539917607}
!2 = !{i64 4953906365792557007}
!3 = !{i64 272102862928594112}
!4 = !{i64 2188415327991804028}
!5 = !{i64 1727897956282703602}
!6 = !{i64 2066491226208949766}
!7 = !{i64 -5429378491728959780}
!8 = !{i64 -3408927296544855884}
!9 = !{i64 7188028969269212566}
!10 = !{i64 4494662283629022930}
!11 = !{i64 6364566753043544593}
!12 = !{i64 -8805562816318590932}
!13 = !{i64 8995574291346500915}
!14 = !{i64 -8866124900750804173}
!15 = !{i32 8, !"PIC Level", i32 2}
!16 = !{i32 7, !"PIE Level", i32 2}
!17 = !{i32 2, !"RtLibUseGOT", i32 1}
!18 = !{i32 7, !"uwtable", i32 2}
!19 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!20 = !{i64 -315224415274794807}
!21 = !{i64 7050266663289678100}
!22 = !{i64 -8617053713396640536}
!23 = !{i64 -1433637717387492759}
!24 = !{i64 385182754751509822}
!25 = !{i64 1308766729709102}
!26 = !{i64 1091076898183238568}
!27 = !{i64 -8623732743241688435}
!28 = !{i64 3269378414390117420}
!29 = !{i64 -6157938855129069111}
!30 = !{i64 -6073670888934818157}
!31 = !{i64 1281772978152828476}
!32 = !{!"address", !"read_provenance"}
!33 = !{i64 2551893552903892717}
!34 = !{i64 2926230420781269202}
!35 = !{i64 -5688375476143228147}
!36 = !{i64 -1552126829932620561}
!37 = !{i64 7594031631264843615}
!38 = !{i64 -2542519937402542498}
!39 = !{i64 -6039346773413769587}
!40 = !{i64 8356857094423987222}
!41 = !{i64 7881285314832120719}
!42 = !{i64 7710103498131739144}
!43 = !{i64 -8671669404246534643}
!44 = !{}
!45 = !{i64 -2624081020897602054}
