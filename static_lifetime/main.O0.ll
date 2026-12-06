; ModuleID = '25d85qq23q18xchxccc2hckdd'
source_filename = "25d85qq23q18xchxccc2hckdd"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::sync::atomic::Atomic<usize>" = type { %"core::cell::UnsafeCell<core::sync::atomic::private::Align8<usize>>" }
%"core::cell::UnsafeCell<core::sync::atomic::private::Align8<usize>>" = type { %"core::sync::atomic::private::Align8<usize>" }
%"core::sync::atomic::private::Align8<usize>" = type { i64 }
%"alloc::boxed::Box<dyn core::ops::function::FnOnce() + core::marker::Send>" = type { %"core::ptr::unique::Unique<dyn core::ops::function::FnOnce() + core::marker::Send>", %"alloc::alloc::Global" }
%"core::ptr::unique::Unique<dyn core::ops::function::FnOnce() + core::marker::Send>" = type { %"core::ptr::non_null::NonNull<dyn core::ops::function::FnOnce() + core::marker::Send>", %"core::marker::PhantomData<dyn core::ops::function::FnOnce() + core::marker::Send>" }
%"core::ptr::non_null::NonNull<dyn core::ops::function::FnOnce() + core::marker::Send>" = type { { { ptr, ptr } } }
%"core::marker::PhantomData<dyn core::ops::function::FnOnce() + core::marker::Send>" = type {}
%"alloc::alloc::Global" = type {}
%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5DZneFRTMCb_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5DZneFRTMCb_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5DZneFRTMCb_4main }>, align 8, !guid !0
@anon.f36e2695115ce7f0ff943f444e29ab66.0 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] zeroinitializer, [8 x i8] undef }>, align 8, !guid !1
@alloc_e3605bf48dd8479a638909176cc37fce = private unnamed_addr constant [22 x i8] c"failed to spawn thread", align 1, !guid !2
@alloc_466887cb2a6df6440cfd46ac3bf5c1af = private unnamed_addr constant [84 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/std/src/thread/functions.rs\00", align 1, !guid !3
@alloc_7d9e2cb7b488585fcab50ae03e94fea8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_466887cb2a6df6440cfd46ac3bf5c1af, [16 x i8] c"S\00\00\00\00\00\00\00\83\00\00\00\1D\00\00\00" }>, align 8, !guid !4
@alloc_e18f393eca49dfad54382b156a414d43 = private unnamed_addr constant [75 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/alloc/src/boxed.rs\00", align 1, !guid !5
@alloc_d8ecbdde5fa6580f87998eb9540b77ef = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_e18f393eca49dfad54382b156a414d43, [16 x i8] c"J\00\00\00\00\00\00\00 \06\00\00\12\00\00\00" }>, align 8, !guid !6
@vtable.1 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0EB1E_, [16 x i8] c"8\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableB17_ }>, align 8, !guid !7
@alloc_bd424c43394bf2f80d864600f5b84a5a = private unnamed_addr constant [79 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/unique.rs\00", align 1, !guid !8
@alloc_8fe5e7fba792cfd9e04bce3e1645cd68 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_bd424c43394bf2f80d864600f5b84a5a, [16 x i8] c"N\00\00\00\00\00\00\00X\00\00\00$\00\00\00" }>, align 8, !guid !9
@vtable.2 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNvNtNtB4_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrEECs5DZneFRTMCb_4main, [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCs5DZneFRTMCb_4main, ptr @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write10write_charCs5DZneFRTMCb_4main, ptr @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write9write_fmtCs5DZneFRTMCb_4main }>, align 8, !guid !10
@alloc_a439077caaee6bab9af745f1531d72a4 = private unnamed_addr constant [86 x i8] c"a formatting trait implementation returned an error when the underlying stream did not", align 1, !guid !11
@alloc_89daea6b4309e291d98cb3af5ea8445e = private unnamed_addr constant [77 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/io/write.rs\00", align 1, !guid !12
@alloc_856326d5b2864c527e4d82ab9ff9d00a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_89daea6b4309e291d98cb3af5ea8445e, [16 x i8] c"L\00\00\00\00\00\00\00\9B\01\00\00\11\00\00\00" }>, align 8, !guid !13
@alloc_9cd20c3e415f4d39f0ceb012cb758628 = private unnamed_addr constant [40 x i8] c"there is no such thing as a release load", align 1, !guid !14
@alloc_2c61ab4735fcc71e42973d99568c6f69 = private unnamed_addr constant [80 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/sync/atomic.rs\00", align 1, !guid !15
@alloc_38b4744ce812898f04c54f3952a713ad = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2c61ab4735fcc71e42973d99568c6f69, [16 x i8] c"O\00\00\00\00\00\00\00\E2\10\00\00\18\00\00\00" }>, align 8, !guid !16
@alloc_96ab912d0054b46da785b206a96c9a45 = private unnamed_addr constant [49 x i8] c"there is no such thing as an acquire-release load", align 1, !guid !17
@alloc_37b870a294c7be34e9b0559957ec4e56 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2c61ab4735fcc71e42973d99568c6f69, [16 x i8] c"O\00\00\00\00\00\00\00\E3\10\00\00\17\00\00\00" }>, align 8, !guid !18
@alloc_bf39103a6db665396aab4632362d9353 = private unnamed_addr constant [42 x i8] c"there is no such thing as an acquire store", align 1, !guid !19
@alloc_ba1332dfae589f27e88fdcc7b0e27bca = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2c61ab4735fcc71e42973d99568c6f69, [16 x i8] c"O\00\00\00\00\00\00\00\D2\10\00\00\18\00\00\00" }>, align 8, !guid !20
@alloc_00c0bce0fa6327f8ec8e69d6d765d508 = private unnamed_addr constant [50 x i8] c"there is no such thing as an acquire-release store", align 1, !guid !21
@alloc_2a7cdc29c147235e41a1e175242ee3fb = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2c61ab4735fcc71e42973d99568c6f69, [16 x i8] c"O\00\00\00\00\00\00\00\D3\10\00\00\17\00\00\00" }>, align 8, !guid !22
@alloc_5a43f8d94dd4505c1dba43832ce73af8 = private unnamed_addr constant [52 x i8] c"there is no such thing as a release failure ordering", align 1, !guid !23
@alloc_dbc66e0600fa81215a773fc671bd086e = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2c61ab4735fcc71e42973d99568c6f69, [16 x i8] c"O\00\00\00\00\00\00\00\\\11\00\00\1D\00\00\00" }>, align 8, !guid !24
@alloc_7adef5546d83b439c7829602020737c6 = private unnamed_addr constant [61 x i8] c"there is no such thing as an acquire-release failure ordering", align 1, !guid !25
@alloc_792eb31e1df74547aba1cf547133ba8a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2c61ab4735fcc71e42973d99568c6f69, [16 x i8] c"O\00\00\00\00\00\00\00[\11\00\00\1C\00\00\00" }>, align 8, !guid !26
@alloc_09238feefd6b1c19959fb1f67974c7df = private unnamed_addr constant [92 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/io/error/repr_bitpacked.rs\00", align 1, !guid !27
@alloc_8161f61f694b2723824e0114297f81e5 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_09238feefd6b1c19959fb1f67974c7df, [16 x i8] c"[\00\00\00\00\00\00\00\0B\01\00\00\1A\00\00\00" }>, align 8, !guid !28
@alloc_a500d906b91607583596fa15e63c2ada = private unnamed_addr constant [40 x i8] c"internal error: entered unreachable code", align 1, !guid !29
@alloc_b29b5cc2ee9f7abe1501474cdd493101 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_09238feefd6b1c19959fb1f67974c7df, [16 x i8] c"[\00\00\00\00\00\00\00\1C\01\00\00\0D\00\00\00" }>, align 8, !guid !30
@_RNvNCNvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_unchecked03MIN = external global %"core::sync::atomic::Atomic<usize>"
@alloc_7a0078e56453c84a4274ce689b2bb39a = private unnamed_addr constant [14 x i8] c"RUST_MIN_STACK", align 1, !guid !31
@alloc_5980b1868785df5320b0c1194c3692e8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_09238feefd6b1c19959fb1f67974c7df, [16 x i8] c"[\00\00\00\00\00\00\00\EC\00\00\00'\00\00\00" }>, align 8, !guid !32
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !33
@alloc_189200e99621941e1564853f811ba73b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\13\00\00\00!\00\00\00" }>, align 8, !guid !34
@alloc_b1b3cecaa6a7183967abcfd14f99ae78 = private unnamed_addr constant [7 x i8] c"\C0\01 \C0\01\0A\00", align 1, !guid !35
@alloc_1a2b9f3efbe1a8edd339fa75af2334ed = private unnamed_addr constant [5 x i8] c"hello", align 1, !guid !36
@alloc_740efbcd7be34da3a59b0df500843002 = private unnamed_addr constant [3 x i8] c"bye", align 1, !guid !37
@_RNvCs5DZneFRTMCb_4main9GREETINGS = internal constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_1a2b9f3efbe1a8edd339fa75af2334ed, [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @alloc_740efbcd7be34da3a59b0df500843002, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8, !guid !38
@vtable.3 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECs5DZneFRTMCb_4main, [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXNtNtCsiNekjdl96nZ_4core2io5errorNtB2_5ErrorNtNtB6_3fmt5Debug3fmt }>, align 8, !guid !39
@vtable.4 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main, [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXsn_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtBM_3fmt5Debug3fmtCs5DZneFRTMCb_4main }>, align 8, !guid !40
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant [43 x i8] c"called `Result::unwrap()` on an `Err` value", align 1, !guid !41
@alloc_fad0cd83b7d1858a846a172eb260e593 = private unnamed_addr constant [42 x i8] c"is_aligned_to: align is not a power-of-two", align 1, !guid !42
@alloc_2d28cc5c4be98db4acf93c4c2ff57ac7 = private unnamed_addr constant [82 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/const_ptr.rs\00", align 1, !guid !43
@alloc_760306a28de449a225f3260ff7ce9568 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2d28cc5c4be98db4acf93c4c2ff57ac7, [16 x i8] c"Q\00\00\00\00\00\00\00N\05\00\00\0D\00\00\00" }>, align 8, !guid !44
@alloc_78b6a49e36fe808e0ef950c2feb9fafc = private unnamed_addr constant [71 x i8] c"to_digit: invalid radix -- radix must be in the range 2 to 36 inclusive", align 1, !guid !45
@alloc_74ada004ffaa2f042fdd6f67e31aee68 = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/char/methods.rs\00", align 1, !guid !46
@alloc_bf3c803dc73f5a4096cfaa8e40a1120e = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_74ada004ffaa2f042fdd6f67e31aee68, [16 x i8] c"P\00\00\00\00\00\00\00\9A\01\00\00\09\00\00\00" }>, align 8, !guid !47
@anon.f36e2695115ce7f0ff943f444e29ab66.1 = private unnamed_addr constant <{ [4 x i8], [4 x i8] }> <{ [4 x i8] zeroinitializer, [4 x i8] undef }>, align 4, !guid !48
@alloc_11186f11f94bf489d7a2e6bc748026ed = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/non_null.rs\00", align 1, !guid !49
@alloc_6ef9b0f491675417e9d7bae7faa41a81 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_11186f11f94bf489d7a2e6bc748026ed, [16 x i8] c"P\00\00\00\00\00\00\00s\05\00\00\12\00\00\00" }>, align 8, !guid !50
@alloc_7a7b9d85317d0285dbd062b15f6664a2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_11186f11f94bf489d7a2e6bc748026ed, [16 x i8] c"P\00\00\00\00\00\00\00\1A\01\00\00\1B\00\00\00" }>, align 8, !guid !51
@alloc_987f9181f01088182face37be6d0a1cd = private unnamed_addr constant [41 x i8] c"threads should not terminate unexpectedly", align 1, !guid !52
@alloc_a36a7759fca5c6782d1fdd712aac1623 = private unnamed_addr constant [84 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/std/src/thread/lifecycle.rs\00", align 1, !guid !53
@alloc_d96a59810f00a78e6da9e371657e6ddd = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a36a7759fca5c6782d1fdd712aac1623, [16 x i8] c"S\00\00\00\00\00\00\00\E6\00\00\00\0E\00\00\00" }>, align 8, !guid !54
@alloc_19ebc0f2119043782fefeb97550997c4 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a36a7759fca5c6782d1fdd712aac1623, [16 x i8] c"S\00\00\00\00\00\00\00\EA\00\00\00\0E\00\00\00" }>, align 8, !guid !55
@alloc_8080792f62a18e25abbcf4d00a14f74d = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/fmt/mod.rs\00", align 1, !guid !56
@alloc_d01a8ec098150461c4b274f41cc638ab = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_8080792f62a18e25abbcf4d00a14f74d, [16 x i8] c"K\00\00\00\00\00\00\00q\03\00\00*\00\00\00" }>, align 8, !guid !57
@alloc_68c0183d9028596aa04207b58ff613c5 = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/num/mod.rs\00", align 1, !guid !58
@alloc_b2a91cae2e7628deed5b6c2393360288 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_68c0183d9028596aa04207b58ff613c5, [16 x i8] c"K\00\00\00\00\00\00\00]\07\00\00\01\00\00\00" }>, align 8, !guid !59
@alloc_a40895ec16203d66dcb8e211b48c1784 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_74ada004ffaa2f042fdd6f67e31aee68, [16 x i8] c"P\00\00\00\00\00\00\00\D8\09\00\00\0E\00\00\00" }>, align 8, !guid !60
@alloc_b083075a31546ab55ae2ded33e854e0c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_74ada004ffaa2f042fdd6f67e31aee68, [16 x i8] c"P\00\00\00\00\00\00\00\CB\09\00\00\09\00\00\00" }>, align 8, !guid !61
@alloc_929e9b2e7b7429614ca4fc017efff666 = private unnamed_addr constant [41 x i8] c"there is no such thing as a relaxed fence", align 1, !guid !62
@alloc_34fc6db196ca6a744fef3fcf9c275786 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2c61ab4735fcc71e42973d99568c6f69, [16 x i8] c"O\00\00\00\00\00\00\00\D6\12\00\00\18\00\00\00" }>, align 8, !guid !63
@alloc_0625062a5eee489a7813ee965a38d15a = private unnamed_addr constant [198 x i8] c"unsafe precondition(s) violated: Alignment::new_unchecked requires a power of two\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !64
@alloc_8cf3531fd3c828ab298b686071a40c17 = private unnamed_addr constant [259 x i8] c"unsafe precondition(s) violated: Layout::from_size_alignment_unchecked requires that the rounded-up allocation size does not exceed isize::MAX\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !65
@alloc_560a59ed819b9d9a5841f6e731c4c8e5 = private unnamed_addr constant [210 x i8] c"unsafe precondition(s) violated: NonNull::new_unchecked requires that the pointer is non-null\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !66
@alloc_75fb06c2453febd814e73f5f2e72ae38 = private unnamed_addr constant [199 x i8] c"unsafe precondition(s) violated: hint::unreachable_unchecked must never be reached\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !67
@alloc_a28e8c8fd5088943a8b5d44af697ff83 = private unnamed_addr constant [279 x i8] c"unsafe precondition(s) violated: slice::from_raw_parts requires the pointer to be aligned and non-null, and the total size of the slice not to exceed `isize::MAX`\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !68
@alloc_5c1a2f972552229672fc942406cfc298 = private unnamed_addr constant [283 x i8] c"unsafe precondition(s) violated: slice::from_raw_parts_mut requires the pointer to be aligned and non-null, and the total size of the slice not to exceed `isize::MAX`\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !69
@alloc_2800f9fd9aa1f3e24fde08ad5f3cf8ec = private unnamed_addr constant [71 x i8] c"\12encode_utf8: need \C0\13 bytes to encode U+\C3 \00\00i\04\00\15 but buffer has just \C0\00", align 1, !guid !70
@alloc_58f213f5b48e0bea76ba0b429606a6b5 = private unnamed_addr constant [62 x i8] c"fatal runtime error: thread result panicked on drop, aborting\0A", align 1, !guid !71
@alloc_96fba0c716eb51ad19765b07f7eae685 = private unnamed_addr constant [82 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/mem/alignment.rs\00", align 1, !guid !72
@alloc_36393010b8cf9b5eb6bfd9d184cd4568 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_96fba0c716eb51ad19765b07f7eae685, [16 x i8] c"Q\00\00\00\00\00\00\00\A1\00\00\00\12\00\00\00" }>, align 8, !guid !73
@alloc_bdcb46edc30d2942940ea5a6657fe31a = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/alloc/layout.rs\00", align 1, !guid !74
@alloc_ea0a7407f7811b555b2c623eacc92a18 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_bdcb46edc30d2942940ea5a6657fe31a, [16 x i8] c"P\00\00\00\00\00\00\00\07\01\00\00\12\00\00\00" }>, align 8, !guid !75
@alloc_8d68fcbc011419193bd208f22e2789d1 = private unnamed_addr constant [28 x i8] c"failed to write whole buffer", align 1, !guid !76
@alloc_0c6bd0c1dc63d8d7fb1eb0c800f5dec2 = private unnamed_addr constant <{ ptr, [9 x i8], [7 x i8] }> <{ ptr @alloc_8d68fcbc011419193bd208f22e2789d1, [9 x i8] c"\1C\00\00\00\00\00\00\00\17", [7 x i8] undef }>, align 8, !guid !77
@alloc_3b9a6259ff3c24aa4a5f2754aa856522 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_89daea6b4309e291d98cb3af5ea8445e, [16 x i8] c"L\00\00\00\00\00\00\00\DC\00\00\00$\00\00\00" }>, align 8, !guid !78
@alloc_9893aa3e53777b860df8e2deaa7e1d71 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\05\00\00\00" }>, align 8, !guid !79

; <std::thread::builder::Builder>::spawn_unchecked::<main::main::{closure#0}, usize>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvMNtNtCs6dJFaLZZr4u_3std6thread7builderNtB3_7Builder15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEB1c_(ptr sret([24 x i8]) align 8 %_0, ptr align 8 %self, ptr %f.0, i64 %f.1) unnamed_addr #0 !guid !85 {
start:
  %v = alloca [24 x i8], align 8
  %val = alloca [24 x i8], align 8
  %self1 = alloca [24 x i8], align 8
  %_7 = alloca [24 x i8], align 8
  %_6 = alloca [24 x i8], align 8
  %name = alloca [24 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %name, ptr align 8 %0, i64 24, i1 false)
  %stack_size.0 = load i64, ptr %self, align 8
  %1 = getelementptr inbounds i8, ptr %self, i64 8
  %stack_size.1 = load i64, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %self, i64 40
  %3 = load i8, ptr %2, align 8
  %no_hooks = trunc nuw i8 %3 to i1
; call std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEB10_(ptr sret([24 x i8]) align 8 %self1, ptr align 8 %name, i64 %stack_size.0, i64 %stack_size.1, i1 zeroext %no_hooks, ptr null, ptr %f.0, i64 %f.1)
  %4 = load ptr, ptr %self1, align 8
  %5 = ptrtoint ptr %4 to i64
  %6 = icmp eq i64 %5, 0
  %_11 = select i1 %6, i64 1, i64 0
  %7 = trunc nuw i64 %_11 to i1
  br i1 %7, label %bb4, label %bb5

bb4:                                              ; preds = %start
  %8 = getelementptr inbounds i8, ptr %self1, i64 8
  %e = load ptr, ptr %8, align 8
  %9 = getelementptr inbounds i8, ptr %_7, i64 8
  store ptr %e, ptr %9, align 8
  store ptr null, ptr %_7, align 8
  %10 = getelementptr inbounds i8, ptr %_7, i64 8
  %residual = load ptr, ptr %10, align 8
  %11 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %residual, ptr %11, align 8
  store ptr null, ptr %_0, align 8
  br label %bb3

bb5:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v, ptr align 8 %self1, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_7, ptr align 8 %v, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %val, ptr align 8 %_7, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_6, ptr align 8 %val, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_6, i64 24, i1 false)
  br label %bb3

bb3:                                              ; preds = %bb4, %bb5
  ret void

bb2:                                              ; No predecessors!
  unreachable
}

; <core::fmt::rt::Argument>::new_display::<&str>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayReECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #1 !guid !86 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCsf3RRM65UiN6_14rustc_demangle, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::rt::Argument>::new_display::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayjECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #1 !guid !87 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <core::fmt::Arguments>::new::<7, 2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj7_Kj2_ECs5DZneFRTMCb_4main(ptr %template, ptr align 8 %args) unnamed_addr #1 !guid !88 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs5DZneFRTMCb_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #0 !guid !89 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; std::env::var_os::<&str>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCs6dJFaLZZr4u_3std3env6var_osReECs5DZneFRTMCb_4main(ptr sret([24 x i8]) align 8 %_0, ptr %0, i64 %1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !90 {
start:
  %key = alloca [16 x i8], align 8
  store ptr %0, ptr %key, align 8
  %2 = getelementptr inbounds i8, ptr %key, i64 8
  store i64 %1, ptr %2, align 8
; call <&str as core::convert::AsRef<std::ffi::os_str::OsStr>>::as_ref
  %3 = call { ptr, i64 } @_RNvXNtCsiNekjdl96nZ_4core7convertReINtB2_5AsRefNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str5OsStrE6as_refCs5DZneFRTMCb_4main(ptr align 8 %key)
  %_2.0 = extractvalue { ptr, i64 } %3, 0
  %_2.1 = extractvalue { ptr, i64 } %3, 1
  br label %bb1

bb1:                                              ; preds = %start
; call std::sys::env::unix::getenv
  call void @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys3env4unix6getenv(ptr sret([24 x i8]) align 8 %_0, ptr %_2.0, i64 %_2.1)
  br label %bb2

bb2:                                              ; preds = %bb1
  ret void

bb4:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable
}

; core::intrinsics::is_val_statically_known::<bool>
; Function Attrs: nounwind nonlazybind uwtable
define internal zeroext i1 @_RINvNtCsiNekjdl96nZ_4core10intrinsics23is_val_statically_knownbECs5DZneFRTMCb_4main(i1 zeroext %_arg) unnamed_addr #2 !guid !91 {
start:
  ret i1 false
}

; core::ptr::drop_glue::<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_ECs5DZneFRTMCb_4main(ptr %_1.0, ptr align 8 %_1.1) unnamed_addr #0 !guid !92 {
start:
  %0 = getelementptr inbounds i8, ptr %_1.1, i64 0
  %1 = load ptr, ptr %0, align 8, !invariant.load !93
  %2 = icmp ne ptr %1, null
  br i1 %2, label %is_not_null, label %bb1

is_not_null:                                      ; preds = %start
  call void %1(ptr %_1.0)
  br label %bb1

bb1:                                              ; preds = %is_not_null, %start
  ret void
}

; core::ptr::drop_glue::<dyn core::any::Any + core::marker::Send>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_ECs5DZneFRTMCb_4main(ptr %_1.0, ptr align 8 %_1.1) unnamed_addr #0 !guid !94 {
start:
  %0 = getelementptr inbounds i8, ptr %_1.1, i64 0
  %1 = load ptr, ptr %0, align 8, !invariant.load !93
  %2 = icmp ne ptr %1, null
  br i1 %2, label %is_not_null, label %bb1

is_not_null:                                      ; preds = %start
  call void %1(ptr %_1.0)
  br label %bb1

bb1:                                              ; preds = %is_not_null, %start
  ret void
}

; core::ptr::drop_glue::<core::pin::Pin<alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !95 {
start:
; call core::ptr::drop_glue::<alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::cell::UnsafeCell<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !96 {
start:
; call core::ptr::drop_glue::<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !97 {
start:
  %_2 = load i64, ptr %_1, align 8
  %0 = icmp eq i64 %_2, 0
  br i1 %0, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
; call core::ptr::drop_glue::<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %1)
  br label %bb1
}

; core::ptr::drop_glue::<core::option::Option<alloc::sync::Arc<std::thread::scoped::ScopeData>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !98 {
start:
  %0 = load ptr, ptr %_1, align 8
  %1 = ptrtoint ptr %0 to i64
  %2 = icmp eq i64 %1, 0
  %_2 = select i1 %2, i64 0, i64 1
  %3 = icmp eq i64 %_2, 0
  br i1 %3, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::sync::Arc<std::thread::scoped::ScopeData>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<core::option::Option<alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !99 {
start:
  %0 = load ptr, ptr %_1, align 8
  %1 = ptrtoint ptr %0 to i64
  %2 = icmp eq i64 %1, 0
  %_2 = select i1 %2, i64 0, i64 1
  %3 = icmp eq i64 %_2, 0
  br i1 %3, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<core::option::Option<alloc::string::String>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionNtNtCs5SeityxpVkl_5alloc6string6StringEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !100 {
start:
  %0 = load i64, ptr %_1, align 8
  %1 = icmp eq i64 %0, -1
  %_2 = select i1 %1, i64 0, i64 1
  %2 = icmp eq i64 %_2, 0
  br i1 %2, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::string::String>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !101 {
start:
  %0 = load ptr, ptr %_1, align 8
  %1 = ptrtoint ptr %0 to i64
  %2 = icmp eq i64 %1, 0
  %_2 = select i1 %2, i64 0, i64 1
  %3 = icmp eq i64 %_2, 0
  br i1 %3, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<core::result::Result<(), alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !102 {
start:
  %0 = load ptr, ptr %_1, align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %2 = load ptr, ptr %1, align 8
  %3 = ptrtoint ptr %0 to i64
  %4 = icmp eq i64 %3, 0
  %_2 = select i1 %4, i64 0, i64 1
  %5 = icmp eq i64 %_2, 0
  br i1 %5, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !103 {
start:
  %0 = load ptr, ptr %_1, align 8
  %1 = ptrtoint ptr %0 to i64
  %2 = icmp eq i64 %1, 0
  %_2 = select i1 %2, i64 0, i64 1
  %3 = icmp eq i64 %_2, 0
  br i1 %3, label %bb1, label %bb2

bb1:                                              ; preds = %bb2, %start
  ret void

bb2:                                              ; preds = %start
; call core::ptr::drop_glue::<core::io::error::Error>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !104 {
start:
  %0 = alloca [16 x i8], align 8
; invoke <alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>> as core::ops::drop::Drop>::drop
  invoke void @_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB15_6marker4SendEL_EENtNtB13_4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup

bb3:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::raw_vec::RawVec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1) #23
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
; call core::ptr::drop_glue::<alloc::raw_vec::RawVec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void

terminate:                                        ; preds = %bb3
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb3
  %6 = load ptr, ptr %0, align 8
  %7 = getelementptr inbounds i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1
  resume { ptr, i32 } %10
}

; core::ptr::drop_glue::<alloc::vec::Vec<u8>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !105 {
start:
  %0 = alloca [16 x i8], align 8
; invoke <alloc::vec::Vec<u8> as core::ops::drop::Drop>::drop
  invoke void @_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup

bb3:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::raw_vec::RawVec<u8>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs5DZneFRTMCb_4main(ptr align 8 %_1) #23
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
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void

terminate:                                        ; preds = %bb3
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb3
  %6 = load ptr, ptr %0, align 8
  %7 = getelementptr inbounds i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1
  resume { ptr, i32 } %10
}

; core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !106 {
start:
; call <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>> as core::ops::drop::Drop>::drop
  call void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::sync::Arc<std::thread::scoped::ScopeData>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !107 {
start:
; call <alloc::sync::Arc<std::thread::scoped::ScopeData> as core::ops::drop::Drop>::drop
  call void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1f_5alloc6SystemEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !108 {
start:
; call <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System> as core::ops::drop::Drop>::drop
  call void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !109 {
start:
; call <alloc::sync::Arc<std::thread::spawnhook::SpawnHook> as core::ops::drop::Drop>::drop
  call void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::sync::Weak<std::thread::lifecycle::Packet<usize>, &alloc::alloc::Global>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !110 {
start:
; call <alloc::sync::Weak<std::thread::lifecycle::Packet<usize>, &alloc::alloc::Global> as core::ops::drop::Drop>::drop
  call void @_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::sync::Weak<std::thread::scoped::ScopeData, &alloc::alloc::Global>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !111 {
start:
; call <alloc::sync::Weak<std::thread::scoped::ScopeData, &alloc::alloc::Global> as core::ops::drop::Drop>::drop
  call void @_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::sync::ArcInner<std::thread::lifecycle::Packet<usize>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync8ArcInnerINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !112 {
start:
  %0 = getelementptr inbounds i8, ptr %_1, i64 16
; call core::ptr::drop_glue::<std::thread::lifecycle::Packet<usize>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEECs5DZneFRTMCb_4main(ptr align 8 %0)
  ret void
}

; core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !113 {
start:
  %0 = alloca [16 x i8], align 8
  %_6.0 = load ptr, ptr %_1, align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %_6.1 = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %_6.1, i64 0
  %3 = load ptr, ptr %2, align 8, !invariant.load !93
  %4 = icmp ne ptr %3, null
  br i1 %4, label %is_not_null, label %bb3

is_not_null:                                      ; preds = %start
  invoke void %3(ptr %_6.0)
          to label %bb3 unwind label %cleanup

bb3:                                              ; preds = %is_not_null, %start
; call <alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send> as core::ops::drop::Drop>::drop
  call void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void

bb4:                                              ; preds = %cleanup
; invoke <alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send> as core::ops::drop::Drop>::drop
  invoke void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1) #23
          to label %bb2 unwind label %terminate

cleanup:                                          ; preds = %is_not_null
  %5 = landingpad { ptr, i32 }
          cleanup
  %6 = extractvalue { ptr, i32 } %5, 0
  %7 = extractvalue { ptr, i32 } %5, 1
  store ptr %6, ptr %0, align 8
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %7, ptr %8, align 8
  br label %bb4

terminate:                                        ; preds = %bb4
  %9 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb4
  %10 = load ptr, ptr %0, align 8
  %11 = getelementptr inbounds i8, ptr %0, i64 8
  %12 = load i32, ptr %11, align 8
  %13 = insertvalue { ptr, i32 } poison, ptr %10, 0
  %14 = insertvalue { ptr, i32 } %13, i32 %12, 1
  resume { ptr, i32 } %14
}

; core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !114 {
start:
  %0 = alloca [16 x i8], align 8
  %_6.0 = load ptr, ptr %_1, align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %_6.1 = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %_6.1, i64 0
  %3 = load ptr, ptr %2, align 8, !invariant.load !93
  %4 = icmp ne ptr %3, null
  br i1 %4, label %is_not_null, label %bb3

is_not_null:                                      ; preds = %start
  invoke void %3(ptr %_6.0)
          to label %bb3 unwind label %cleanup

bb3:                                              ; preds = %is_not_null, %start
; call <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::ops::drop::Drop>::drop
  call void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void

bb4:                                              ; preds = %cleanup
; invoke <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::ops::drop::Drop>::drop
  invoke void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1) #23
          to label %bb2 unwind label %terminate

cleanup:                                          ; preds = %is_not_null
  %5 = landingpad { ptr, i32 }
          cleanup
  %6 = extractvalue { ptr, i32 } %5, 0
  %7 = extractvalue { ptr, i32 } %5, 1
  store ptr %6, ptr %0, align 8
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %7, ptr %8, align 8
  br label %bb4

terminate:                                        ; preds = %bb4
  %9 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb4
  %10 = load ptr, ptr %0, align 8
  %11 = getelementptr inbounds i8, ptr %0, i64 8
  %12 = load i32, ptr %11, align 8
  %13 = insertvalue { ptr, i32 } poison, ptr %10, 0
  %14 = insertvalue { ptr, i32 } %13, i32 %12, 1
  resume { ptr, i32 } %14
}

; core::ptr::drop_glue::<alloc::raw_vec::RawVec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !115 {
start:
; call <alloc::raw_vec::RawVec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>> as core::ops::drop::Drop>::drop
  call void @_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB1c_6marker4SendEL_EENtNtB1a_4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<alloc::raw_vec::RawVec<u8>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc7raw_vec6RawVechEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !116 {
start:
; call <alloc::raw_vec::RawVec<u8> as core::ops::drop::Drop>::drop
  call void @_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::io::error::ErrorData<core::io::error::CustomOwner>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtB4_2io5error9ErrorDataNtBE_11CustomOwnerEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !117 {
start:
  %0 = load i8, ptr %_1, align 8
  %_2 = zext i8 %0 to i64
  switch i64 %_2, label %bb2 [
    i64 0, label %bb1
    i64 1, label %bb1
    i64 2, label %bb1
  ]

bb2:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
; call core::ptr::drop_glue::<core::io::error::CustomOwner>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error11CustomOwnerECs5DZneFRTMCb_4main(ptr align 8 %1)
  br label %bb1

bb1:                                              ; preds = %bb2, %start, %start, %start
  ret void
}

; core::ptr::drop_glue::<std::thread::lifecycle::Packet<usize>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !118 {
start:
  %0 = alloca [16 x i8], align 8
; invoke <std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop
  invoke void @_RNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
          to label %bb6 unwind label %cleanup

bb4:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::option::Option<alloc::sync::Arc<std::thread::scoped::ScopeData>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECs5DZneFRTMCb_4main(ptr align 8 %_1) #23
          to label %bb3 unwind label %terminate

cleanup:                                          ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  store ptr %2, ptr %0, align 8
  %4 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %3, ptr %4, align 8
  br label %bb4

bb6:                                              ; preds = %start
; invoke core::ptr::drop_glue::<core::option::Option<alloc::sync::Arc<std::thread::scoped::ScopeData>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECs5DZneFRTMCb_4main(ptr align 8 %_1)
          to label %bb5 unwind label %cleanup1

bb3:                                              ; preds = %bb4, %cleanup1
  %5 = getelementptr inbounds i8, ptr %_1, i64 8
; invoke core::ptr::drop_glue::<core::cell::UnsafeCell<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECs5DZneFRTMCb_4main(ptr align 8 %5) #23
          to label %bb2 unwind label %terminate

cleanup1:                                         ; preds = %bb6
  %6 = landingpad { ptr, i32 }
          cleanup
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  store ptr %7, ptr %0, align 8
  %9 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %8, ptr %9, align 8
  br label %bb3

bb5:                                              ; preds = %bb6
  %10 = getelementptr inbounds i8, ptr %_1, i64 8
; call core::ptr::drop_glue::<core::cell::UnsafeCell<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_4cell10UnsafeCellINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEEECs5DZneFRTMCb_4main(ptr align 8 %10)
  ret void

terminate:                                        ; preds = %bb3, %bb4
  %11 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb3
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds i8, ptr %0, i64 8
  %14 = load i32, ptr %13, align 8
  %15 = insertvalue { ptr, i32 } poison, ptr %12, 0
  %16 = insertvalue { ptr, i32 } %15, i32 %14, 1
  resume { ptr, i32 } %16
}

; core::ptr::drop_glue::<core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNvNtNtB4_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrEECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !119 {
start:
  %0 = getelementptr inbounds i8, ptr %_1, i64 8
; call core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECs5DZneFRTMCb_4main(ptr align 8 %0)
  ret void
}

; core::ptr::drop_glue::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0EB1E_(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !120 {
start:
  %0 = alloca [16 x i8], align 8
; invoke core::ptr::drop_glue::<std::thread::spawnhook::ChildSpawnHooks>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15ChildSpawnHooksECs5DZneFRTMCb_4main(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup

bb3:                                              ; preds = %cleanup
  %1 = getelementptr inbounds i8, ptr %_1, i64 48
; invoke core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %1) #23
          to label %bb2 unwind label %terminate

cleanup:                                          ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb3

bb4:                                              ; preds = %start
  %6 = getelementptr inbounds i8, ptr %_1, i64 48
; call core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %6)
  ret void

terminate:                                        ; preds = %bb3
  %7 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb3
  %8 = load ptr, ptr %0, align 8
  %9 = getelementptr inbounds i8, ptr %0, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = insertvalue { ptr, i32 } poison, ptr %8, 0
  %12 = insertvalue { ptr, i32 } %11, i32 %10, 1
  resume { ptr, i32 } %12
}

; core::ptr::drop_glue::<alloc::string::String>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !121 {
start:
; call core::ptr::drop_glue::<alloc::vec::Vec<u8>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::io::error::CustomOwner>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error11CustomOwnerECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !122 {
start:
; call <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
  call void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::io::error::Error>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !123 {
start:
; call core::ptr::drop_glue::<core::io::error::repr::Repr>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<std::ffi::os_str::OsString>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str8OsStringECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !124 {
start:
; call core::ptr::drop_glue::<std::sys::os_str::bytes::Buf>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtCs6dJFaLZZr4u_3std3sys6os_str5bytes3BufECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<std::thread::scoped::ScopeData>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !125 {
start:
; call core::ptr::drop_glue::<std::thread::thread::Thread>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<std::thread::thread::Thread>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !126 {
start:
; call core::ptr::drop_glue::<core::pin::Pin<alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_3pin3PinINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtB1v_5alloc6SystemEEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<std::thread::lifecycle::ThreadInit>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !127 {
start:
  %0 = alloca [16 x i8], align 8
; invoke core::ptr::drop_glue::<std::thread::thread::Thread>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECs5DZneFRTMCb_4main(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup

bb3:                                              ; preds = %cleanup
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %1) #23
          to label %bb2 unwind label %terminate

cleanup:                                          ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb3

bb4:                                              ; preds = %start
  %6 = getelementptr inbounds i8, ptr %_1, i64 8
; call core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %6)
  ret void

terminate:                                        ; preds = %bb3
  %7 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb3
  %8 = load ptr, ptr %0, align 8
  %9 = getelementptr inbounds i8, ptr %0, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = insertvalue { ptr, i32 } poison, ptr %8, 0
  %12 = insertvalue { ptr, i32 } %11, i32 %10, 1
  resume { ptr, i32 } %12
}

; core::ptr::drop_glue::<std::thread::spawnhook::SpawnHooks>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook10SpawnHooksECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !128 {
start:
  %0 = alloca [16 x i8], align 8
; invoke <std::thread::spawnhook::SpawnHooks as core::ops::drop::Drop>::drop
  invoke void @_RNvXNtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB2_10SpawnHooksNtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup

bb3:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::option::Option<alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEEECs5DZneFRTMCb_4main(ptr align 8 %_1) #23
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
; call core::ptr::drop_glue::<core::option::Option<alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookEEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void

terminate:                                        ; preds = %bb3
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb3
  %6 = load ptr, ptr %0, align 8
  %7 = getelementptr inbounds i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1
  resume { ptr, i32 } %10
}

; core::ptr::drop_glue::<std::thread::spawnhook::ChildSpawnHooks>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15ChildSpawnHooksECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !129 {
start:
  %0 = alloca [16 x i8], align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 24
; invoke core::ptr::drop_glue::<std::thread::spawnhook::SpawnHooks>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook10SpawnHooksECs5DZneFRTMCb_4main(ptr align 8 %1)
          to label %bb4 unwind label %cleanup

bb3:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1) #23
          to label %bb2 unwind label %terminate

cleanup:                                          ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb3

bb4:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VecINtNtBG_5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2:                                              ; preds = %bb3
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = insertvalue { ptr, i32 } poison, ptr %7, 0
  %11 = insertvalue { ptr, i32 } %10, i32 %9, 1
  resume { ptr, i32 } %11
}

; core::ptr::drop_glue::<core::io::error::repr::Repr>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !130 {
start:
; call <core::io::error::repr::Repr as core::ops::drop::Drop>::drop
  call void @_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<std::sys::os_str::bytes::Buf>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtCs6dJFaLZZr4u_3std3sys6os_str5bytes3BufECs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #0 !guid !131 {
start:
; call core::ptr::drop_glue::<alloc::vec::Vec<u8>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc3vec3VechEECs5DZneFRTMCb_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<[alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>]>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueSINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_1.0, i64 %_1.1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !132 {
start:
  %0 = alloca [16 x i8], align 8
  %_3 = alloca [8 x i8], align 8
  store i64 0, ptr %_3, align 8
  br label %bb6

bb6:                                              ; preds = %bb5, %start
  %1 = load i64, ptr %_3, align 8
  %_7 = icmp eq i64 %1, %_1.1
  br i1 %_7, label %bb1, label %bb5

bb5:                                              ; preds = %bb6
  %2 = load i64, ptr %_3, align 8
  %_6 = getelementptr inbounds nuw %"alloc::boxed::Box<dyn core::ops::function::FnOnce() + core::marker::Send>", ptr %_1.0, i64 %2
  %3 = load i64, ptr %_3, align 8
  %4 = add i64 %3, 1
  store i64 %4, ptr %_3, align 8
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_6)
          to label %bb6 unwind label %cleanup

bb1:                                              ; preds = %bb6
  ret void

bb4:                                              ; preds = %bb3, %cleanup
  %5 = load i64, ptr %_3, align 8
  %_5 = icmp eq i64 %5, %_1.1
  br i1 %_5, label %bb2, label %bb3

cleanup:                                          ; preds = %bb5
  %6 = landingpad { ptr, i32 }
          cleanup
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  store ptr %7, ptr %0, align 8
  %9 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %8, ptr %9, align 8
  br label %bb4

bb3:                                              ; preds = %bb4
  %10 = load i64, ptr %_3, align 8
  %_4 = getelementptr inbounds nuw %"alloc::boxed::Box<dyn core::ops::function::FnOnce() + core::marker::Send>", ptr %_1.0, i64 %10
  %11 = load i64, ptr %_3, align 8
  %12 = add i64 %11, 1
  store i64 %12, ptr %_3, align 8
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_4) #23
          to label %bb4 unwind label %terminate

bb2:                                              ; preds = %bb4
  %13 = load ptr, ptr %0, align 8
  %14 = getelementptr inbounds i8, ptr %0, i64 8
  %15 = load i32, ptr %14, align 8
  %16 = insertvalue { ptr, i32 } poison, ptr %13, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17

terminate:                                        ; preds = %bb3
  %18 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable
}

; core::hint::black_box::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECs5DZneFRTMCb_4main(i64 %dummy) unnamed_addr #1 !guid !133 {
start:
  %_0 = alloca [8 x i8], align 8
  store i64 %dummy, ptr %_0, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !134
  %0 = load i64, ptr %_0, align 8
  ret i64 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5DZneFRTMCb_4main(ptr %f) unnamed_addr #3 !guid !135 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !134
  ret void
}

; std::sys::backtrace::__rust_begin_short_backtrace::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}::{closure#0}, ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_000uEB1Z_(ptr align 8 %f) unnamed_addr #3 !guid !136 {
start:
  %_2 = alloca [0 x i8], align 1
; call std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#1}::{closure#0}::{closure#0}
  call void @_RNCNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_000B16_(ptr align 8 %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !134
  ret void
}

; std::sys::backtrace::__rust_begin_short_backtrace::<main::main::{closure#0}, usize>
; Function Attrs: noinline nonlazybind uwtable
define internal i64 @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNvCs5DZneFRTMCb_4main4main0jEB1b_(ptr %f.0, i64 %f.1) unnamed_addr #3 !guid !137 {
start:
  %_2 = alloca [0 x i8], align 1
; call main::main::{closure#0}
  %result = call i64 @_RNCNvCs5DZneFRTMCb_4main4main0B3_(ptr %f.0, i64 %f.1)
  call void asm sideeffect "", "~{memory}"(), !srcloc !134
  ret i64 %result
}

; std::thread::functions::spawn::<main::main::{closure#0}, usize>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std6thread9functions5spawnNCNvCs5DZneFRTMCb_4main4main0jEBP_(ptr sret([24 x i8]) align 8 %_0, ptr %f.0, i64 %f.1) unnamed_addr #0 !guid !138 {
start:
  %_4 = alloca [24 x i8], align 8
  %self = alloca [48 x i8], align 8
  %_2 = alloca [24 x i8], align 8
  store i64 -1, ptr %_4, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %0, ptr align 8 %_4, i64 24, i1 false)
  %1 = load i64, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %2 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store i64 %1, ptr %self, align 8
  %3 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %2, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %self, i64 40
  store i8 0, ptr %4, align 8
; call <std::thread::builder::Builder>::spawn_unchecked::<main::main::{closure#0}, usize>
  call void @_RINvMNtNtCs6dJFaLZZr4u_3std6thread7builderNtB3_7Builder15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEB1c_(ptr sret([24 x i8]) align 8 %_2, ptr align 8 %self, ptr %f.0, i64 %f.1)
; call <core::result::Result<std::thread::join_handle::JoinHandle<usize>, core::io::error::Error>>::expect
  call void @_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCs5DZneFRTMCb_4main(ptr sret([24 x i8]) align 8 %_0, ptr align 8 %_2, ptr @alloc_e3605bf48dd8479a638909176cc37fce, i64 22, ptr align 8 @alloc_7d9e2cb7b488585fcab50ae03e94fea8)
  ret void
}

; std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEB10_(ptr sret([24 x i8]) align 8 %_0, ptr align 8 %name, i64 %0, i64 %1, i1 zeroext %no_hooks, ptr %2, ptr %f.0, i64 %f.1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !139 {
start:
  %3 = alloca [16 x i8], align 8
  %4 = alloca [16 x i8], align 8
  %5 = alloca [16 x i8], align 8
  %6 = alloca [16 x i8], align 8
  %_52 = alloca [8 x i8], align 8
  %_51 = alloca [48 x i8], align 8
  %_49 = alloca [24 x i8], align 8
  %_47 = alloca [1 x i8], align 1
  %_46 = alloca [1 x i8], align 1
  %_45 = alloca [1 x i8], align 1
  %_44 = alloca [1 x i8], align 1
  %_43 = alloca [1 x i8], align 1
  %self = alloca [16 x i8], align 8
  %_37 = alloca [16 x i8], align 8
  %_36 = alloca [24 x i8], align 8
  %_33 = alloca [24 x i8], align 8
  %_30 = alloca [56 x i8], align 8
  %rust_start = alloca [56 x i8], align 8
  %value = alloca [24 x i8], align 8
  %_15 = alloca [24 x i8], align 8
  %data = alloca [32 x i8], align 8
  %my_packet = alloca [8 x i8], align 8
  %hooks = alloca [32 x i8], align 8
  %_9 = alloca [24 x i8], align 8
  %thread = alloca [8 x i8], align 8
  %stack_size1 = alloca [8 x i8], align 8
  %scope_data = alloca [8 x i8], align 8
  %stack_size = alloca [16 x i8], align 8
  store i64 %0, ptr %stack_size, align 8
  %7 = getelementptr inbounds i8, ptr %stack_size, i64 8
  store i64 %1, ptr %7, align 8
  store ptr %2, ptr %scope_data, align 8
  store i8 1, ptr %_47, align 1
  store i8 1, ptr %_46, align 1
  store i8 1, ptr %_45, align 1
  %_48 = load i64, ptr %stack_size, align 8
  %8 = getelementptr inbounds i8, ptr %stack_size, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = trunc nuw i64 %_48 to i1
  br i1 %10, label %bb31, label %bb30

bb31:                                             ; preds = %start
  %11 = getelementptr inbounds i8, ptr %stack_size, i64 8
  %12 = load i64, ptr %11, align 8
  store i64 %12, ptr %stack_size1, align 8
  br label %bb29

bb30:                                             ; preds = %start
; invoke std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#0}
  %13 = invoke i64 @_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jE0B12_()
          to label %bb48 unwind label %cleanup

bb26:                                             ; preds = %bb17, %cleanup
  %14 = load i8, ptr %_45, align 1
  %15 = trunc nuw i8 %14 to i1
  br i1 %15, label %bb25, label %bb18

cleanup:                                          ; preds = %bb13, %bb1, %bb29, %bb30
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  %18 = extractvalue { ptr, i32 } %16, 1
  store ptr %17, ptr %6, align 8
  %19 = getelementptr inbounds i8, ptr %6, i64 8
  store i32 %18, ptr %19, align 8
  br label %bb26

bb48:                                             ; preds = %bb30
  store i64 %13, ptr %stack_size1, align 8
  br label %bb29

bb29:                                             ; preds = %bb31, %bb48
; invoke <std::thread::id::ThreadId>::new
  %id = invoke i64 @_RNvMNtNtCs6dJFaLZZr4u_3std6thread2idNtB2_8ThreadId3new()
          to label %bb1 unwind label %cleanup

bb1:                                              ; preds = %bb29
  store i8 0, ptr %_47, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_9, ptr align 8 %name, i64 24, i1 false)
; invoke <std::thread::thread::Thread>::new
  %20 = invoke ptr @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread6threadNtB4_6Thread3new(i64 %id, ptr align 8 %_9)
          to label %bb2 unwind label %cleanup

bb2:                                              ; preds = %bb1
  store ptr %20, ptr %thread, align 8
  br i1 %no_hooks, label %bb32, label %bb3

bb3:                                              ; preds = %bb2
; invoke std::thread::spawnhook::run_spawn_hooks
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15run_spawn_hooks(ptr sret([32 x i8]) align 8 %hooks, ptr align 8 %thread)
          to label %bb4 unwind label %cleanup2

bb32:                                             ; preds = %bb2
  store i64 0, ptr %_49, align 8
  %21 = getelementptr inbounds i8, ptr %_49, i64 8
  store ptr inttoptr (i64 8 to ptr), ptr %21, align 8
  %22 = getelementptr inbounds i8, ptr %_49, i64 16
  store i64 0, ptr %22, align 8
  %23 = getelementptr inbounds i8, ptr %hooks, i64 24
  store ptr null, ptr %23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %hooks, ptr align 8 %_49, i64 24, i1 false)
  store i8 1, ptr %_44, align 1
  br label %bb5

bb17:                                             ; preds = %bb23, %bb24, %cleanup2
; invoke core::ptr::drop_glue::<std::thread::thread::Thread>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECs5DZneFRTMCb_4main(ptr align 8 %thread) #23
          to label %bb26 unwind label %terminate

cleanup2:                                         ; preds = %bb3
  %24 = landingpad { ptr, i32 }
          cleanup
  %25 = extractvalue { ptr, i32 } %24, 0
  %26 = extractvalue { ptr, i32 } %24, 1
  store ptr %25, ptr %6, align 8
  %27 = getelementptr inbounds i8, ptr %6, i64 8
  store i32 %26, ptr %27, align 8
  br label %bb17

bb4:                                              ; preds = %bb3
  store i8 1, ptr %_44, align 1
  br label %bb5

bb5:                                              ; preds = %bb32, %bb4
  store i8 0, ptr %_46, align 1
  %_14 = load ptr, ptr %scope_data, align 8
  store i64 0, ptr %value, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_15, ptr align 8 %value, i64 24, i1 false)
  store ptr %_14, ptr %data, align 8
  %28 = getelementptr inbounds i8, ptr %data, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %28, ptr align 8 %_15, i64 24, i1 false)
  store i64 1, ptr %_52, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_51, ptr align 8 %_52, i64 8, i1 false)
  %29 = getelementptr inbounds i8, ptr %_51, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %29, ptr align 8 %_52, i64 8, i1 false)
  %30 = getelementptr inbounds i8, ptr %_51, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %30, ptr align 8 %data, i64 32, i1 false)
; invoke alloc::boxed::box_new_uninit
  %_3.i = invoke ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCs5DZneFRTMCb_4main(i64 8, i64 48)
          to label %_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxINtNtB4_4sync8ArcInnerINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEE3newCs5DZneFRTMCb_4main.exit unwind label %cleanup.i

cleanup.i:                                        ; preds = %bb5
  %31 = landingpad { ptr, i32 }
          cleanup
  %32 = extractvalue { ptr, i32 } %31, 0
  %33 = extractvalue { ptr, i32 } %31, 1
  store ptr %32, ptr %5, align 8
  %34 = getelementptr inbounds i8, ptr %5, i64 8
  store i32 %33, ptr %34, align 8
; invoke core::ptr::drop_glue::<alloc::sync::ArcInner<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync8ArcInnerINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %_51) #23
          to label %bb2.i unwind label %terminate.i

terminate.i:                                      ; preds = %cleanup.i
  %35 = landingpad { ptr, i32 }
          cleanup
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2.i:                                            ; preds = %cleanup.i
  %36 = load ptr, ptr %5, align 8
  %37 = getelementptr inbounds i8, ptr %5, i64 8
  %38 = load i32, ptr %37, align 8
  %39 = insertvalue { ptr, i32 } poison, ptr %36, 0
  %40 = insertvalue { ptr, i32 } %39, i32 %38, 1
  br label %cleanup3.body

_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxINtNtB4_4sync8ArcInnerINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEE3newCs5DZneFRTMCb_4main.exit: ; preds = %bb5
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3.i, ptr align 8 %_51, i64 48, i1 false)
  br label %bb33

bb24:                                             ; preds = %bb16, %cleanup3.body
  %41 = load i8, ptr %_44, align 1
  %42 = trunc nuw i8 %41 to i1
  br i1 %42, label %bb23, label %bb17

cleanup3:                                         ; preds = %bb46
  %43 = landingpad { ptr, i32 }
          cleanup
  br label %cleanup3.body

cleanup3.body:                                    ; preds = %bb2.i, %cleanup3
  %eh.lpad-body = phi { ptr, i32 } [ %43, %cleanup3 ], [ %40, %bb2.i ]
  %44 = extractvalue { ptr, i32 } %eh.lpad-body, 0
  %45 = extractvalue { ptr, i32 } %eh.lpad-body, 1
  store ptr %44, ptr %6, align 8
  %46 = getelementptr inbounds i8, ptr %6, i64 8
  store i32 %45, ptr %46, align 8
  br label %bb24

bb33:                                             ; preds = %_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxINtNtB4_4sync8ArcInnerINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEE3newCs5DZneFRTMCb_4main.exit
  br label %bb34

bb34:                                             ; preds = %bb33
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr %_3.i, ptr align 8 @alloc_d8ecbdde5fa6580f87998eb9540b77ef) #25
  br label %bb36

bb36:                                             ; preds = %bb34
  store ptr %_3.i, ptr %my_packet, align 8
  %_66 = load ptr, ptr %my_packet, align 8
  %old_size = atomicrmw add ptr %_66, i64 1 monotonic, align 8
  %_61 = icmp ugt i64 %old_size, 9223372036854775807
  br i1 %_61, label %bb37, label %bb38

bb38:                                             ; preds = %bb36
  %ptr = load ptr, ptr %my_packet, align 8
  store i8 0, ptr %_45, align 1
  store i8 0, ptr %_44, align 1
  store i8 1, ptr %_43, align 1
  %47 = getelementptr inbounds i8, ptr %rust_start, i64 32
  store ptr %f.0, ptr %47, align 8
  %48 = getelementptr inbounds i8, ptr %47, i64 8
  store i64 %f.1, ptr %48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %rust_start, ptr align 8 %hooks, i64 32, i1 false)
  %49 = getelementptr inbounds i8, ptr %rust_start, i64 48
  store ptr %ptr, ptr %49, align 8
  %_70 = load ptr, ptr %my_packet, align 8
  %50 = getelementptr inbounds i8, ptr %_70, i64 16
  %51 = load ptr, ptr %50, align 8
  %52 = ptrtoint ptr %51 to i64
  %53 = icmp eq i64 %52, 0
  %_23 = select i1 %53, i64 0, i64 1
  %54 = trunc nuw i64 %_23 to i1
  br i1 %54, label %bb6, label %bb8

bb37:                                             ; preds = %bb36
  call void @llvm.trap()
  unreachable

bb6:                                              ; preds = %bb38
  %55 = getelementptr inbounds i8, ptr %_70, i64 16
  %_72 = load ptr, ptr %55, align 8
  %_26 = getelementptr inbounds i8, ptr %_72, i64 16
; invoke <std::thread::scoped::ScopeData>::increment_num_running_threads
  invoke void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29increment_num_running_threads(ptr align 8 %_26)
          to label %bb7 unwind label %cleanup4

bb8:                                              ; preds = %bb7, %bb38
  store i8 0, ptr %_43, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_30, ptr align 8 %rust_start, i64 56, i1 false)
; invoke alloc::boxed::box_new_uninit
  %_3.i7 = invoke ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCs5DZneFRTMCb_4main(i64 8, i64 56)
          to label %_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0E3newB1H_.exit unwind label %cleanup.i8

cleanup.i8:                                       ; preds = %bb8
  %56 = landingpad { ptr, i32 }
          cleanup
  %57 = extractvalue { ptr, i32 } %56, 0
  %58 = extractvalue { ptr, i32 } %56, 1
  store ptr %57, ptr %4, align 8
  %59 = getelementptr inbounds i8, ptr %4, i64 8
  store i32 %58, ptr %59, align 8
; invoke core::ptr::drop_glue::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0EB1E_(ptr align 8 %_30) #23
          to label %bb2.i10 unwind label %terminate.i9

terminate.i9:                                     ; preds = %cleanup.i8
  %60 = landingpad { ptr, i32 }
          cleanup
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2.i10:                                          ; preds = %cleanup.i8
  %61 = load ptr, ptr %4, align 8
  %62 = getelementptr inbounds i8, ptr %4, i64 8
  %63 = load i32, ptr %62, align 8
  %64 = insertvalue { ptr, i32 } poison, ptr %61, 0
  %65 = insertvalue { ptr, i32 } %64, i32 %63, 1
  br label %cleanup4.body

_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0E3newB1H_.exit: ; preds = %bb8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3.i7, ptr align 8 %_30, i64 56, i1 false)
  br label %bb9

bb22:                                             ; preds = %cleanup4.body
  %66 = load i8, ptr %_43, align 1
  %67 = trunc nuw i8 %66 to i1
  br i1 %67, label %bb21, label %bb16

cleanup4:                                         ; preds = %bb10, %bb6
  %68 = landingpad { ptr, i32 }
          cleanup
  br label %cleanup4.body16

cleanup4.body16:                                  ; preds = %bb2.i15, %cleanup4
  %eh.lpad-body17 = phi { ptr, i32 } [ %68, %cleanup4 ], [ %83, %bb2.i15 ]
  br label %cleanup4.body

cleanup4.body:                                    ; preds = %bb2.i10, %cleanup4.body16
  %eh.lpad-body11 = phi { ptr, i32 } [ %eh.lpad-body17, %cleanup4.body16 ], [ %65, %bb2.i10 ]
  %69 = extractvalue { ptr, i32 } %eh.lpad-body11, 0
  %70 = extractvalue { ptr, i32 } %eh.lpad-body11, 1
  store ptr %69, ptr %6, align 8
  %71 = getelementptr inbounds i8, ptr %6, i64 8
  store i32 %70, ptr %71, align 8
  br label %bb22

bb7:                                              ; preds = %bb6
  br label %bb8

bb9:                                              ; preds = %_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0E3newB1H_.exit
  br label %bb40

bb40:                                             ; preds = %bb9
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr %_3.i7, ptr align 8 @alloc_8fe5e7fba792cfd9e04bce3e1645cd68) #25
  br label %bb42

bb42:                                             ; preds = %bb40
  %_90 = load ptr, ptr %thread, align 8
  %old_size5 = atomicrmw add ptr %_90, i64 1 monotonic, align 8
  %_85 = icmp ugt i64 %old_size5, 9223372036854775807
  br i1 %_85, label %bb43, label %bb44

bb44:                                             ; preds = %bb42
  %ptr6 = load ptr, ptr %thread, align 8
  store ptr %ptr6, ptr %_33, align 8
  %72 = getelementptr inbounds i8, ptr %_33, i64 8
  store ptr %_3.i7, ptr %72, align 8
  %73 = getelementptr inbounds i8, ptr %72, i64 8
  store ptr @vtable.1, ptr %73, align 8
; invoke alloc::boxed::box_new_uninit
  %_3.i12 = invoke ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCs5DZneFRTMCb_4main(i64 8, i64 24)
          to label %_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitE3newCs5DZneFRTMCb_4main.exit unwind label %cleanup.i13

cleanup.i13:                                      ; preds = %bb44
  %74 = landingpad { ptr, i32 }
          cleanup
  %75 = extractvalue { ptr, i32 } %74, 0
  %76 = extractvalue { ptr, i32 } %74, 1
  store ptr %75, ptr %3, align 8
  %77 = getelementptr inbounds i8, ptr %3, i64 8
  store i32 %76, ptr %77, align 8
; invoke core::ptr::drop_glue::<std::thread::lifecycle::ThreadInit>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitECs5DZneFRTMCb_4main(ptr align 8 %_33) #23
          to label %bb2.i15 unwind label %terminate.i14

terminate.i14:                                    ; preds = %cleanup.i13
  %78 = landingpad { ptr, i32 }
          cleanup
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb2.i15:                                          ; preds = %cleanup.i13
  %79 = load ptr, ptr %3, align 8
  %80 = getelementptr inbounds i8, ptr %3, i64 8
  %81 = load i32, ptr %80, align 8
  %82 = insertvalue { ptr, i32 } poison, ptr %79, 0
  %83 = insertvalue { ptr, i32 } %82, i32 %81, 1
  br label %cleanup4.body16

_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitE3newCs5DZneFRTMCb_4main.exit: ; preds = %bb44
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3.i12, ptr align 8 %_33, i64 24, i1 false)
  br label %bb10

bb43:                                             ; preds = %bb42
  call void @llvm.trap()
  unreachable

bb10:                                             ; preds = %_RNvMNtCs5SeityxpVkl_5alloc5boxedINtB2_3BoxNtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle10ThreadInitE3newCs5DZneFRTMCb_4main.exit
  %84 = load i64, ptr %stack_size1, align 8
; invoke <std::sys::thread::unix::Thread>::new
  %85 = invoke { i64, ptr } @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread3new(i64 %84, ptr align 8 %_3.i12)
          to label %bb11 unwind label %cleanup4

bb11:                                             ; preds = %bb10
  %86 = extractvalue { i64, ptr } %85, 0
  %87 = extractvalue { i64, ptr } %85, 1
  store i64 %86, ptr %self, align 8
  %88 = getelementptr inbounds i8, ptr %self, i64 8
  store ptr %87, ptr %88, align 8
  %_93 = load i64, ptr %self, align 8
  %89 = getelementptr inbounds i8, ptr %self, i64 8
  %90 = load ptr, ptr %89, align 8
  %91 = trunc nuw i64 %_93 to i1
  br i1 %91, label %bb46, label %bb47

bb46:                                             ; preds = %bb11
  %92 = getelementptr inbounds i8, ptr %self, i64 8
  %e = load ptr, ptr %92, align 8
  %93 = getelementptr inbounds i8, ptr %_37, i64 8
  store ptr %e, ptr %93, align 8
  store i64 1, ptr %_37, align 8
  %94 = getelementptr inbounds i8, ptr %_37, i64 8
  %residual = load ptr, ptr %94, align 8
  %95 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %residual, ptr %95, align 8
  store ptr null, ptr %_0, align 8
; invoke core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %my_packet)
          to label %bb13 unwind label %cleanup3

bb47:                                             ; preds = %bb11
  %96 = getelementptr inbounds i8, ptr %self, i64 8
  %v = load i64, ptr %96, align 8
  %97 = getelementptr inbounds i8, ptr %_37, i64 8
  store i64 %v, ptr %97, align 8
  store i64 0, ptr %_37, align 8
  %98 = getelementptr inbounds i8, ptr %_37, i64 8
  %val = load i64, ptr %98, align 8
  %_41 = load ptr, ptr %thread, align 8
  %_42 = load ptr, ptr %my_packet, align 8
  %99 = getelementptr inbounds i8, ptr %_36, i64 16
  store i64 %val, ptr %99, align 8
  store ptr %_41, ptr %_36, align 8
  %100 = getelementptr inbounds i8, ptr %_36, i64 8
  store ptr %_42, ptr %100, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_36, i64 24, i1 false)
  br label %bb15

bb15:                                             ; preds = %bb14, %bb47
  ret void

bb13:                                             ; preds = %bb46
; invoke core::ptr::drop_glue::<std::thread::thread::Thread>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECs5DZneFRTMCb_4main(ptr align 8 %thread)
          to label %bb14 unwind label %cleanup

bb14:                                             ; preds = %bb13
  br label %bb15

bb16:                                             ; preds = %bb21, %bb22
; invoke core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %my_packet) #23
          to label %bb24 unwind label %terminate

bb21:                                             ; preds = %bb22
; invoke core::ptr::drop_glue::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0EB1E_(ptr align 8 %rust_start) #23
          to label %bb16 unwind label %terminate

terminate:                                        ; preds = %bb28, %bb27, %bb17, %bb23, %bb16, %bb21
  %101 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb23:                                             ; preds = %bb24
; invoke core::ptr::drop_glue::<std::thread::spawnhook::ChildSpawnHooks>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15ChildSpawnHooksECs5DZneFRTMCb_4main(ptr align 8 %hooks) #23
          to label %bb17 unwind label %terminate

bb18:                                             ; preds = %bb25, %bb26
  %102 = load i8, ptr %_46, align 1
  %103 = trunc nuw i8 %102 to i1
  br i1 %103, label %bb27, label %bb19

bb25:                                             ; preds = %bb26
  br label %bb18

bb19:                                             ; preds = %bb27, %bb18
  %104 = load i8, ptr %_47, align 1
  %105 = trunc nuw i8 %104 to i1
  br i1 %105, label %bb28, label %bb20

bb27:                                             ; preds = %bb18
; invoke core::ptr::drop_glue::<core::option::Option<alloc::sync::Arc<std::thread::scoped::ScopeData>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCs5SeityxpVkl_5alloc4sync3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataEEECs5DZneFRTMCb_4main(ptr align 8 %scope_data) #23
          to label %bb19 unwind label %terminate

bb20:                                             ; preds = %bb28, %bb19
  %106 = load ptr, ptr %6, align 8
  %107 = getelementptr inbounds i8, ptr %6, i64 8
  %108 = load i32, ptr %107, align 8
  %109 = insertvalue { ptr, i32 } poison, ptr %106, 0
  %110 = insertvalue { ptr, i32 } %109, i32 %108, 1
  resume { ptr, i32 } %110

bb28:                                             ; preds = %bb19
; invoke core::ptr::drop_glue::<core::option::Option<alloc::string::String>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionNtNtCs5SeityxpVkl_5alloc6string6StringEECs5DZneFRTMCb_4main(ptr align 8 %name) #23
          to label %bb20 unwind label %terminate

bb12:                                             ; No predecessors!
  unreachable
}

; core::io::write::default_write_fmt::<std::sys::stdio::unix::Stderr>
; Function Attrs: nonlazybind uwtable
define internal ptr @_RINvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrECs5DZneFRTMCb_4main(ptr %this, ptr %args.0, ptr %args.1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !140 {
start:
  %0 = alloca [16 x i8], align 8
  %output = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 8
  store ptr %this, ptr %output, align 8
  %1 = getelementptr inbounds i8, ptr %output, i64 8
  store ptr null, ptr %1, align 8
; invoke core::fmt::write
  %_4 = invoke zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr %output, ptr align 8 @vtable.2, ptr %args.0, ptr %args.1)
          to label %bb1 unwind label %cleanup

bb8:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNvNtNtB4_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrEECs5DZneFRTMCb_4main(ptr align 8 %output) #23
          to label %bb9 unwind label %terminate

cleanup:                                          ; preds = %bb6, %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb8

bb1:                                              ; preds = %start
  %_7 = zext i1 %_4 to i64
  %6 = trunc nuw i64 %_7 to i1
  br i1 %6, label %bb3, label %bb4

bb3:                                              ; preds = %bb1
  %7 = getelementptr inbounds i8, ptr %output, i64 8
  %8 = load ptr, ptr %7, align 8
  %9 = ptrtoint ptr %8 to i64
  %10 = icmp eq i64 %9, 0
  %_13 = select i1 %10, i64 0, i64 1
  %_12 = icmp eq i64 %_13, 0
  %_8 = xor i1 %_12, true
  br i1 %_8, label %bb5, label %bb6

bb4:                                              ; preds = %bb1
  store ptr null, ptr %_0, align 8
  %11 = getelementptr inbounds i8, ptr %output, i64 8
; call core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECs5DZneFRTMCb_4main(ptr align 8 %11)
  br label %bb7

bb7:                                              ; preds = %bb5, %bb4
  %12 = load ptr, ptr %_0, align 8
  ret ptr %12

bb6:                                              ; preds = %bb3
; invoke core::panicking::panic_fmt
  invoke void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_a439077caaee6bab9af745f1531d72a4, ptr inttoptr (i64 173 to ptr), ptr align 8 @alloc_856326d5b2864c527e4d82ab9ff9d00a) #26
          to label %unreachable unwind label %cleanup

bb5:                                              ; preds = %bb3
  %13 = getelementptr inbounds i8, ptr %output, i64 8
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %_0, align 8
  br label %bb7

unreachable:                                      ; preds = %bb6
  unreachable

bb2:                                              ; No predecessors!
  unreachable

terminate:                                        ; preds = %bb8
  %15 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb9:                                              ; preds = %bb8
  %16 = load ptr, ptr %0, align 8
  %17 = getelementptr inbounds i8, ptr %0, i64 8
  %18 = load i32, ptr %17, align 8
  %19 = insertvalue { ptr, i32 } poison, ptr %16, 0
  %20 = insertvalue { ptr, i32 } %19, i32 %18, 1
  resume { ptr, i32 } %20
}

; core::sync::atomic::atomic_load::<usize, false>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic11atomic_loadjKb0_ECs5DZneFRTMCb_4main(ptr %dst, i8 %order) unnamed_addr #1 !guid !141 {
start:
  %_0 = alloca [8 x i8], align 8
  %_3 = zext i8 %order to i64
  switch i64 %_3, label %bb1 [
    i64 0, label %bb6
    i64 1, label %bb3
    i64 2, label %bb5
    i64 3, label %bb2
    i64 4, label %bb4
  ]

bb1:                                              ; preds = %start
  unreachable

bb6:                                              ; preds = %start
  %0 = load atomic i64, ptr %dst monotonic, align 8
  store i64 %0, ptr %_0, align 8
  br label %bb7

bb3:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_9cd20c3e415f4d39f0ceb012cb758628, ptr inttoptr (i64 81 to ptr), ptr align 8 @alloc_38b4744ce812898f04c54f3952a713ad) #26
  unreachable

bb5:                                              ; preds = %start
  %1 = load atomic i64, ptr %dst acquire, align 8
  store i64 %1, ptr %_0, align 8
  br label %bb7

bb2:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_96ab912d0054b46da785b206a96c9a45, ptr inttoptr (i64 99 to ptr), ptr align 8 @alloc_37b870a294c7be34e9b0559957ec4e56) #26
  unreachable

bb4:                                              ; preds = %start
  %2 = load atomic i64, ptr %dst seq_cst, align 8
  store i64 %2, ptr %_0, align 8
  br label %bb7

bb7:                                              ; preds = %bb4, %bb5, %bb6
  %3 = load i64, ptr %_0, align 8
  ret i64 %3
}

; core::sync::atomic::atomic_store::<usize, false>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic12atomic_storejKb0_ECs5DZneFRTMCb_4main(ptr %dst, i64 %val, i8 %order) unnamed_addr #1 !guid !142 {
start:
  %_4 = zext i8 %order to i64
  switch i64 %_4, label %bb1 [
    i64 0, label %bb6
    i64 1, label %bb5
    i64 2, label %bb3
    i64 3, label %bb2
    i64 4, label %bb4
  ]

bb1:                                              ; preds = %start
  unreachable

bb6:                                              ; preds = %start
  store atomic i64 %val, ptr %dst monotonic, align 8
  br label %bb7

bb5:                                              ; preds = %start
  store atomic i64 %val, ptr %dst release, align 8
  br label %bb7

bb3:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_bf39103a6db665396aab4632362d9353, ptr inttoptr (i64 85 to ptr), ptr align 8 @alloc_ba1332dfae589f27e88fdcc7b0e27bca) #26
  unreachable

bb2:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_00c0bce0fa6327f8ec8e69d6d765d508, ptr inttoptr (i64 101 to ptr), ptr align 8 @alloc_2a7cdc29c147235e41a1e175242ee3fb) #26
  unreachable

bb4:                                              ; preds = %start
  store atomic i64 %val, ptr %dst seq_cst, align 8
  br label %bb7

bb7:                                              ; preds = %bb4, %bb5, %bb6
  ret void
}

; core::sync::atomic::atomic_compare_exchange::<usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic23atomic_compare_exchangejECs5DZneFRTMCb_4main(ptr %dst, i64 %old, i64 %new, i8 %success, i8 %failure) unnamed_addr #1 !guid !143 {
start:
  %_8 = alloca [16 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %_14 = zext i8 %success to i64
  switch i64 %_14, label %bb7 [
    i64 0, label %bb2
    i64 1, label %bb4
    i64 2, label %bb3
    i64 3, label %bb5
    i64 4, label %bb6
  ]

bb7:                                              ; preds = %start
  unreachable

bb2:                                              ; preds = %start
  %_9 = zext i8 %failure to i64
  switch i64 %_9, label %bb1 [
    i64 0, label %bb24
    i64 2, label %bb23
    i64 4, label %bb22
  ]

bb4:                                              ; preds = %start
  %_11 = zext i8 %failure to i64
  switch i64 %_11, label %bb1 [
    i64 0, label %bb18
    i64 2, label %bb17
    i64 4, label %bb16
  ]

bb3:                                              ; preds = %start
  %_10 = zext i8 %failure to i64
  switch i64 %_10, label %bb1 [
    i64 0, label %bb21
    i64 2, label %bb20
    i64 4, label %bb19
  ]

bb5:                                              ; preds = %start
  %_12 = zext i8 %failure to i64
  switch i64 %_12, label %bb1 [
    i64 0, label %bb15
    i64 2, label %bb14
    i64 4, label %bb13
  ]

bb6:                                              ; preds = %start
  %_13 = zext i8 %failure to i64
  switch i64 %_13, label %bb1 [
    i64 0, label %bb12
    i64 2, label %bb11
    i64 4, label %bb10
  ]

bb1:                                              ; preds = %bb6, %bb5, %bb3, %bb4, %bb2
  %_15 = zext i8 %failure to i64
  %0 = icmp eq i64 %_15, 1
  br i1 %0, label %bb8, label %bb9

bb24:                                             ; preds = %bb2
  %1 = cmpxchg ptr %dst, i64 %old, i64 %new monotonic monotonic, align 8
  %2 = extractvalue { i64, i1 } %1, 0
  %3 = extractvalue { i64, i1 } %1, 1
  store i64 %2, ptr %_8, align 8
  %4 = getelementptr inbounds i8, ptr %_8, i64 8
  %5 = zext i1 %3 to i8
  store i8 %5, ptr %4, align 8
  br label %bb25

bb23:                                             ; preds = %bb2
  %6 = cmpxchg ptr %dst, i64 %old, i64 %new monotonic acquire, align 8
  %7 = extractvalue { i64, i1 } %6, 0
  %8 = extractvalue { i64, i1 } %6, 1
  store i64 %7, ptr %_8, align 8
  %9 = getelementptr inbounds i8, ptr %_8, i64 8
  %10 = zext i1 %8 to i8
  store i8 %10, ptr %9, align 8
  br label %bb25

bb22:                                             ; preds = %bb2
  %11 = cmpxchg ptr %dst, i64 %old, i64 %new monotonic seq_cst, align 8
  %12 = extractvalue { i64, i1 } %11, 0
  %13 = extractvalue { i64, i1 } %11, 1
  store i64 %12, ptr %_8, align 8
  %14 = getelementptr inbounds i8, ptr %_8, i64 8
  %15 = zext i1 %13 to i8
  store i8 %15, ptr %14, align 8
  br label %bb25

bb25:                                             ; preds = %bb10, %bb11, %bb12, %bb13, %bb14, %bb15, %bb19, %bb20, %bb21, %bb16, %bb17, %bb18, %bb22, %bb23, %bb24
  %val = load i64, ptr %_8, align 8
  %16 = getelementptr inbounds i8, ptr %_8, i64 8
  %17 = load i8, ptr %16, align 8
  %ok = trunc nuw i8 %17 to i1
  br i1 %ok, label %bb26, label %bb27

bb18:                                             ; preds = %bb4
  %18 = cmpxchg ptr %dst, i64 %old, i64 %new release monotonic, align 8
  %19 = extractvalue { i64, i1 } %18, 0
  %20 = extractvalue { i64, i1 } %18, 1
  store i64 %19, ptr %_8, align 8
  %21 = getelementptr inbounds i8, ptr %_8, i64 8
  %22 = zext i1 %20 to i8
  store i8 %22, ptr %21, align 8
  br label %bb25

bb17:                                             ; preds = %bb4
  %23 = cmpxchg ptr %dst, i64 %old, i64 %new release acquire, align 8
  %24 = extractvalue { i64, i1 } %23, 0
  %25 = extractvalue { i64, i1 } %23, 1
  store i64 %24, ptr %_8, align 8
  %26 = getelementptr inbounds i8, ptr %_8, i64 8
  %27 = zext i1 %25 to i8
  store i8 %27, ptr %26, align 8
  br label %bb25

bb16:                                             ; preds = %bb4
  %28 = cmpxchg ptr %dst, i64 %old, i64 %new release seq_cst, align 8
  %29 = extractvalue { i64, i1 } %28, 0
  %30 = extractvalue { i64, i1 } %28, 1
  store i64 %29, ptr %_8, align 8
  %31 = getelementptr inbounds i8, ptr %_8, i64 8
  %32 = zext i1 %30 to i8
  store i8 %32, ptr %31, align 8
  br label %bb25

bb21:                                             ; preds = %bb3
  %33 = cmpxchg ptr %dst, i64 %old, i64 %new acquire monotonic, align 8
  %34 = extractvalue { i64, i1 } %33, 0
  %35 = extractvalue { i64, i1 } %33, 1
  store i64 %34, ptr %_8, align 8
  %36 = getelementptr inbounds i8, ptr %_8, i64 8
  %37 = zext i1 %35 to i8
  store i8 %37, ptr %36, align 8
  br label %bb25

bb20:                                             ; preds = %bb3
  %38 = cmpxchg ptr %dst, i64 %old, i64 %new acquire acquire, align 8
  %39 = extractvalue { i64, i1 } %38, 0
  %40 = extractvalue { i64, i1 } %38, 1
  store i64 %39, ptr %_8, align 8
  %41 = getelementptr inbounds i8, ptr %_8, i64 8
  %42 = zext i1 %40 to i8
  store i8 %42, ptr %41, align 8
  br label %bb25

bb19:                                             ; preds = %bb3
  %43 = cmpxchg ptr %dst, i64 %old, i64 %new acquire seq_cst, align 8
  %44 = extractvalue { i64, i1 } %43, 0
  %45 = extractvalue { i64, i1 } %43, 1
  store i64 %44, ptr %_8, align 8
  %46 = getelementptr inbounds i8, ptr %_8, i64 8
  %47 = zext i1 %45 to i8
  store i8 %47, ptr %46, align 8
  br label %bb25

bb15:                                             ; preds = %bb5
  %48 = cmpxchg ptr %dst, i64 %old, i64 %new acq_rel monotonic, align 8
  %49 = extractvalue { i64, i1 } %48, 0
  %50 = extractvalue { i64, i1 } %48, 1
  store i64 %49, ptr %_8, align 8
  %51 = getelementptr inbounds i8, ptr %_8, i64 8
  %52 = zext i1 %50 to i8
  store i8 %52, ptr %51, align 8
  br label %bb25

bb14:                                             ; preds = %bb5
  %53 = cmpxchg ptr %dst, i64 %old, i64 %new acq_rel acquire, align 8
  %54 = extractvalue { i64, i1 } %53, 0
  %55 = extractvalue { i64, i1 } %53, 1
  store i64 %54, ptr %_8, align 8
  %56 = getelementptr inbounds i8, ptr %_8, i64 8
  %57 = zext i1 %55 to i8
  store i8 %57, ptr %56, align 8
  br label %bb25

bb13:                                             ; preds = %bb5
  %58 = cmpxchg ptr %dst, i64 %old, i64 %new acq_rel seq_cst, align 8
  %59 = extractvalue { i64, i1 } %58, 0
  %60 = extractvalue { i64, i1 } %58, 1
  store i64 %59, ptr %_8, align 8
  %61 = getelementptr inbounds i8, ptr %_8, i64 8
  %62 = zext i1 %60 to i8
  store i8 %62, ptr %61, align 8
  br label %bb25

bb12:                                             ; preds = %bb6
  %63 = cmpxchg ptr %dst, i64 %old, i64 %new seq_cst monotonic, align 8
  %64 = extractvalue { i64, i1 } %63, 0
  %65 = extractvalue { i64, i1 } %63, 1
  store i64 %64, ptr %_8, align 8
  %66 = getelementptr inbounds i8, ptr %_8, i64 8
  %67 = zext i1 %65 to i8
  store i8 %67, ptr %66, align 8
  br label %bb25

bb11:                                             ; preds = %bb6
  %68 = cmpxchg ptr %dst, i64 %old, i64 %new seq_cst acquire, align 8
  %69 = extractvalue { i64, i1 } %68, 0
  %70 = extractvalue { i64, i1 } %68, 1
  store i64 %69, ptr %_8, align 8
  %71 = getelementptr inbounds i8, ptr %_8, i64 8
  %72 = zext i1 %70 to i8
  store i8 %72, ptr %71, align 8
  br label %bb25

bb10:                                             ; preds = %bb6
  %73 = cmpxchg ptr %dst, i64 %old, i64 %new seq_cst seq_cst, align 8
  %74 = extractvalue { i64, i1 } %73, 0
  %75 = extractvalue { i64, i1 } %73, 1
  store i64 %74, ptr %_8, align 8
  %76 = getelementptr inbounds i8, ptr %_8, i64 8
  %77 = zext i1 %75 to i8
  store i8 %77, ptr %76, align 8
  br label %bb25

bb27:                                             ; preds = %bb25
  %78 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %val, ptr %78, align 8
  store i64 1, ptr %_0, align 8
  br label %bb28

bb26:                                             ; preds = %bb25
  %79 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %val, ptr %79, align 8
  store i64 0, ptr %_0, align 8
  br label %bb28

bb28:                                             ; preds = %bb26, %bb27
  %80 = load i64, ptr %_0, align 8
  %81 = getelementptr inbounds i8, ptr %_0, i64 8
  %82 = load i64, ptr %81, align 8
  %83 = insertvalue { i64, i64 } poison, i64 %80, 0
  %84 = insertvalue { i64, i64 } %83, i64 %82, 1
  ret { i64, i64 } %84

bb8:                                              ; preds = %bb1
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_5a43f8d94dd4505c1dba43832ce73af8, ptr inttoptr (i64 105 to ptr), ptr align 8 @alloc_dbc66e0600fa81215a773fc671bd086e) #26
  unreachable

bb9:                                              ; preds = %bb1
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_7adef5546d83b439c7829602020737c6, ptr inttoptr (i64 123 to ptr), ptr align 8 @alloc_792eb31e1df74547aba1cf547133ba8a) #26
  unreachable
}

; core::io::error::repr::decode_repr::<core::io::error::CustomOwner, <core::io::error::repr::Repr as core::ops::drop::Drop>::drop::{closure#0}>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_0, ptr %ptr) unnamed_addr #1 personality ptr @rust_eh_personality !guid !144 {
start:
  %_21 = alloca [1 x i8], align 1
  %self = alloca [1 x i8], align 1
  store i8 1, ptr %_21, align 1
  %bits = ptrtoint ptr %ptr to i64
  %_5 = and i64 %bits, 3
  switch i64 %_5, label %bb1 [
    i64 2, label %bb5
    i64 3, label %bb4
    i64 0, label %bb3
    i64 1, label %bb2
  ]

bb1:                                              ; preds = %start
; call core::panicking::panic
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking5panic(ptr @alloc_a500d906b91607583596fa15e63c2ada, i64 40, ptr align 8 @alloc_b29b5cc2ee9f7abe1501474cdd493101) #26
  unreachable

bb5:                                              ; preds = %start
  %_7 = ashr i64 %bits, 32
  %code = trunc i64 %_7 to i32
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %code, ptr %0, align 4
  store i8 0, ptr %_0, align 8
  br label %bb16

bb4:                                              ; preds = %start
  %_10 = lshr i64 %bits, 32
  %kind_bits = trunc i64 %_10 to i32
; call <core::io::error::ErrorKind>::from_prim
  %1 = call i8 @_RNvMsf_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_9ErrorKind9from_primCs5DZneFRTMCb_4main(i32 %kind_bits)
  store i8 %1, ptr %self, align 1
  br label %bb6

bb3:                                              ; preds = %start
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %ptr, ptr %2, align 8
  store i8 2, ptr %_0, align 8
  br label %bb16

bb2:                                              ; preds = %start
  %_33 = getelementptr i8, ptr %ptr, i64 -1
  store i8 0, ptr %_21, align 1
; call <core::io::error::repr::Repr as core::ops::drop::Drop>::drop::{closure#0}
  %_17 = call ptr @_RNCNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4ReprNtNtNtBd_3ops4drop4Drop4drop0Cs5DZneFRTMCb_4main(ptr %_33)
  br label %bb7

bb16:                                             ; preds = %bb3, %bb14, %bb5
  br label %bb8

bb6:                                              ; preds = %bb4
  %3 = load i8, ptr %self, align 1
  %4 = icmp eq i8 %3, -1
  %_23 = select i1 %4, i64 0, i64 1
  %5 = trunc nuw i64 %_23 to i1
  br i1 %5, label %bb14, label %bb13

bb14:                                             ; preds = %bb6
  %kind = load i8, ptr %self, align 1
  %6 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 %kind, ptr %6, align 1
  store i8 1, ptr %_0, align 8
  br label %bb16

bb13:                                             ; preds = %bb6
; call core::hint::unreachable_unchecked::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core4hint21unreachable_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr align 8 @alloc_8161f61f694b2723824e0114297f81e5) #25
  br label %bb12

bb12:                                             ; preds = %bb13
  unreachable

bb8:                                              ; preds = %bb7, %bb16
  ret void

bb7:                                              ; preds = %bb2
  %7 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %_17, ptr %7, align 8
  store i8 3, ptr %_0, align 8
  br label %bb8

bb9:                                              ; No predecessors!
  unreachable

bb10:                                             ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable
}

; core::io::error::repr::decode_repr::<&core::io::error::Custom, <core::io::error::repr::Repr>::data::{closure#0}>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprRNtB4_6CustomNCNvMs0_B2_NtB2_4Repr4data0ECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_0, ptr %ptr) unnamed_addr #1 personality ptr @rust_eh_personality !guid !145 {
start:
  %_21 = alloca [1 x i8], align 1
  %self = alloca [1 x i8], align 1
  store i8 1, ptr %_21, align 1
  %bits = ptrtoint ptr %ptr to i64
  %_5 = and i64 %bits, 3
  switch i64 %_5, label %bb1 [
    i64 2, label %bb5
    i64 3, label %bb4
    i64 0, label %bb3
    i64 1, label %bb2
  ]

bb1:                                              ; preds = %start
; call core::panicking::panic
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking5panic(ptr @alloc_a500d906b91607583596fa15e63c2ada, i64 40, ptr align 8 @alloc_b29b5cc2ee9f7abe1501474cdd493101) #26
  unreachable

bb5:                                              ; preds = %start
  %_7 = ashr i64 %bits, 32
  %code = trunc i64 %_7 to i32
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %code, ptr %0, align 4
  store i8 0, ptr %_0, align 8
  br label %bb16

bb4:                                              ; preds = %start
  %_10 = lshr i64 %bits, 32
  %kind_bits = trunc i64 %_10 to i32
; call <core::io::error::ErrorKind>::from_prim
  %1 = call i8 @_RNvMsf_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_9ErrorKind9from_primCs5DZneFRTMCb_4main(i32 %kind_bits)
  store i8 %1, ptr %self, align 1
  br label %bb6

bb3:                                              ; preds = %start
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %ptr, ptr %2, align 8
  store i8 2, ptr %_0, align 8
  br label %bb16

bb2:                                              ; preds = %start
  %_33 = getelementptr i8, ptr %ptr, i64 -1
  store i8 0, ptr %_21, align 1
; call <core::io::error::repr::Repr>::data::{closure#0}
  %_17 = call align 8 ptr @_RNCNvMs0_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4Repr4data0Cs5DZneFRTMCb_4main(ptr %_33)
  br label %bb7

bb16:                                             ; preds = %bb3, %bb14, %bb5
  br label %bb8

bb6:                                              ; preds = %bb4
  %3 = load i8, ptr %self, align 1
  %4 = icmp eq i8 %3, -1
  %_23 = select i1 %4, i64 0, i64 1
  %5 = trunc nuw i64 %_23 to i1
  br i1 %5, label %bb14, label %bb13

bb14:                                             ; preds = %bb6
  %kind = load i8, ptr %self, align 1
  %6 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 %kind, ptr %6, align 1
  store i8 1, ptr %_0, align 8
  br label %bb16

bb13:                                             ; preds = %bb6
; call core::hint::unreachable_unchecked::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core4hint21unreachable_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr align 8 @alloc_8161f61f694b2723824e0114297f81e5) #25
  br label %bb12

bb12:                                             ; preds = %bb13
  unreachable

bb8:                                              ; preds = %bb7, %bb16
  ret void

bb7:                                              ; preds = %bb2
  %7 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %_17, ptr %7, align 8
  store i8 3, ptr %_0, align 8
  br label %bb8

bb9:                                              ; No predecessors!
  unreachable

bb10:                                             ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable
}

; std::panicking::catch_unwind::do_call::<core::panic::unwind_safe::AssertUnwindSafe<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}>, usize>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7do_callINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00EjEB2L_(ptr %data) unnamed_addr #1 !guid !146 {
start:
  %f = alloca [48 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %f, ptr align 8 %data, i64 48, i1 false)
; call <core::panic::unwind_safe::AssertUnwindSafe<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}> as core::ops::function::FnOnce<()>>::call_once
  %value = call i64 @_RNvXsl_NtNtCsiNekjdl96nZ_4core5panic11unwind_safeINtB5_16AssertUnwindSafeNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00EINtNtNtB9_3ops8function6FnOnceuE9call_onceB2e_(ptr align 8 %f)
  store i64 %value, ptr %data, align 8
  ret void
}

; std::panicking::catch_unwind::do_call::<core::panic::unwind_safe::AssertUnwindSafe<<std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0}>, ()>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7do_callINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNvXs0_NtNtB6_6thread9lifecycleINtB23_6PacketjENtNtNtB11_3ops4drop4Drop4drop0EuECs5DZneFRTMCb_4main(ptr %data) unnamed_addr #1 !guid !147 {
start:
  %f = load ptr, ptr %data, align 8
; call <core::panic::unwind_safe::AssertUnwindSafe<<std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0}> as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvXsl_NtNtCsiNekjdl96nZ_4core5panic11unwind_safeINtB5_16AssertUnwindSafeNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB1h_6PacketjENtNtNtB9_3ops4drop4Drop4drop0EINtNtB2e_8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr align 8 %f)
  ret void
}

; std::panicking::catch_unwind::do_catch::<core::panic::unwind_safe::AssertUnwindSafe<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}>, usize>
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind8do_catchINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00EjEB2M_(ptr %data, ptr %payload) unnamed_addr #4 personality ptr @rust_eh_personality !guid !148 {
start:
; invoke std::panicking::catch_unwind::cleanup
  %0 = invoke { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr %payload)
          to label %bb1 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #24
  unreachable

bb1:                                              ; preds = %start
  %obj.0 = extractvalue { ptr, ptr } %0, 0
  %obj.1 = extractvalue { ptr, ptr } %0, 1
  store ptr %obj.0, ptr %data, align 8
  %2 = getelementptr inbounds i8, ptr %data, i64 8
  store ptr %obj.1, ptr %2, align 8
  ret void
}

; std::panicking::catch_unwind::do_catch::<core::panic::unwind_safe::AssertUnwindSafe<<std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0}>, ()>
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind8do_catchINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNvXs0_NtNtB6_6thread9lifecycleINtB24_6PacketjENtNtNtB12_3ops4drop4Drop4drop0EuECs5DZneFRTMCb_4main(ptr %data, ptr %payload) unnamed_addr #4 personality ptr @rust_eh_personality !guid !149 {
start:
; invoke std::panicking::catch_unwind::cleanup
  %0 = invoke { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr %payload)
          to label %bb1 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #24
  unreachable

bb1:                                              ; preds = %start
  %obj.0 = extractvalue { ptr, ptr } %0, 0
  %obj.1 = extractvalue { ptr, ptr } %0, 1
  store ptr %obj.0, ptr %data, align 8
  %2 = getelementptr inbounds i8, ptr %data, i64 8
  store ptr %obj.1, ptr %2, align 8
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #1 !guid !150 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs5DZneFRTMCb_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs5DZneFRTMCb_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jE0B12_() unnamed_addr #1 !guid !151 {
start:
  %_12 = alloca [24 x i8], align 8
  %x = alloca [24 x i8], align 8
  %self1 = alloca [24 x i8], align 8
  %self = alloca [16 x i8], align 8
  %amt = alloca [8 x i8], align 8
; call core::sync::atomic::atomic_load::<usize, false>
  %n = call i64 @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic11atomic_loadjKb0_ECs5DZneFRTMCb_4main(ptr @_RNvNCNvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_unchecked03MIN, i8 0)
  %0 = icmp eq i64 %n, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
; call std::env::var_os::<&str>
  call void @_RINvNtCs6dJFaLZZr4u_3std3env6var_osReECs5DZneFRTMCb_4main(ptr sret([24 x i8]) align 8 %self1, ptr @alloc_7a0078e56453c84a4274ce689b2bb39a, i64 14)
  %1 = load i64, ptr %self1, align 8
  %2 = icmp eq i64 %1, -1
  %_10 = select i1 %2, i64 0, i64 1
  %3 = trunc nuw i64 %_10 to i1
  br i1 %3, label %bb8, label %bb7

bb1:                                              ; preds = %start
  %4 = sub i64 %n, 1
  store i64 %4, ptr %amt, align 8
  br label %bb4

bb8:                                              ; preds = %bb2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %x, ptr align 8 %self1, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_12, ptr align 8 %x, i64 24, i1 false)
; call std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#0}::{closure#0}
  %5 = call { i64, i64 } @_RNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jE00B14_(ptr align 8 %_12)
  %6 = extractvalue { i64, i64 } %5, 0
  %7 = extractvalue { i64, i64 } %5, 1
  store i64 %6, ptr %self, align 8
  %8 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %7, ptr %8, align 8
  %_13 = load i64, ptr %self, align 8
  %9 = getelementptr inbounds i8, ptr %self, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = trunc nuw i64 %_13 to i1
  br i1 %11, label %bb12, label %bb11

bb7:                                              ; preds = %bb2
  %12 = load i64, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %13 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store i64 %12, ptr %self, align 8
  %14 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %13, ptr %14, align 8
  br label %bb11

bb11:                                             ; preds = %bb8, %bb7
  store i64 2097152, ptr %amt, align 8
  br label %bb10

bb12:                                             ; preds = %bb8
  %15 = getelementptr inbounds i8, ptr %self, i64 8
  %16 = load i64, ptr %15, align 8
  store i64 %16, ptr %amt, align 8
  br label %bb10

bb10:                                             ; preds = %bb12, %bb11
  %_7 = load i64, ptr %amt, align 8
  %val = add i64 %_7, 1
; call core::sync::atomic::atomic_store::<usize, false>
  call void @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic12atomic_storejKb0_ECs5DZneFRTMCb_4main(ptr @_RNvNCNvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_unchecked03MIN, i64 %val, i8 0)
  br label %bb4

bb4:                                              ; preds = %bb1, %bb10
  %17 = load i64, ptr %amt, align 8
  ret i64 %17

bb6:                                              ; No predecessors!
  unreachable
}

; std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#1}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0B12_(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !152 {
start:
  %0 = alloca [16 x i8], align 8
  %_12 = alloca [48 x i8], align 8
  %data = alloca [48 x i8], align 8
  %_10 = alloca [1 x i8], align 1
  %_x = alloca [8 x i8], align 8
  %_5 = alloca [24 x i8], align 8
  %_4 = alloca [48 x i8], align 8
  %f = alloca [48 x i8], align 8
  %try_result = alloca [16 x i8], align 8
  store i8 1, ptr %_10, align 1
  %1 = getelementptr inbounds i8, ptr %_1, i64 32
  %f.0 = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %1, i64 8
  %f.1 = load i64, ptr %2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_4, ptr align 8 %_1, i64 32, i1 false)
  %3 = getelementptr inbounds i8, ptr %_4, i64 32
  store ptr %f.0, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 8
  store i64 %f.1, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %f, ptr align 8 %_4, i64 48, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_12, ptr align 8 %f, i64 48, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %data, ptr align 8 %_12, i64 48, i1 false)
  %_13 = call i1 @__rust_try(ptr @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7do_callINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00EjEB2L_, ptr %data, ptr @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind8do_catchINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00EjEB2M_)
  br i1 %_13, label %bb7, label %bb8

bb8:                                              ; preds = %start
  %slot = load i64, ptr %data, align 8
  %5 = getelementptr inbounds i8, ptr %try_result, i64 8
  store i64 %slot, ptr %5, align 8
  store ptr null, ptr %try_result, align 8
  br label %bb9

bb7:                                              ; preds = %start
  %slot.0 = load ptr, ptr %data, align 8
  %6 = getelementptr inbounds i8, ptr %data, i64 8
  %slot.1 = load ptr, ptr %6, align 8
  store ptr %slot.0, ptr %try_result, align 8
  %7 = getelementptr inbounds i8, ptr %try_result, i64 8
  store ptr %slot.1, ptr %7, align 8
  br label %bb9

bb9:                                              ; preds = %bb7, %bb8
  %8 = getelementptr inbounds i8, ptr %_5, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %try_result, i64 16, i1 false)
  store i64 1, ptr %_5, align 8
  %9 = getelementptr inbounds i8, ptr %_1, i64 48
  %_20 = load ptr, ptr %9, align 8
  %10 = getelementptr inbounds i8, ptr %_20, i64 16
  %_21 = getelementptr inbounds i8, ptr %10, i64 8
; invoke core::ptr::drop_glue::<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECs5DZneFRTMCb_4main(ptr align 8 %_21)
          to label %bb1 unwind label %cleanup

bb2:                                              ; preds = %cleanup
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_21, ptr align 8 %_5, i64 24, i1 false)
  br label %bb4

cleanup:                                          ; preds = %bb9
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = extractvalue { ptr, i32 } %11, 0
  %13 = extractvalue { ptr, i32 } %11, 1
  store ptr %12, ptr %0, align 8
  %14 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %13, ptr %14, align 8
  br label %bb2

bb1:                                              ; preds = %bb9
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_21, ptr align 8 %_5, i64 24, i1 false)
  store i8 0, ptr %_10, align 1
  %15 = getelementptr inbounds i8, ptr %_1, i64 48
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %_x, align 8
; invoke core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %_x)
          to label %bb10 unwind label %cleanup1

bb4:                                              ; preds = %bb2, %cleanup1
  %17 = load i8, ptr %_10, align 1
  %18 = trunc nuw i8 %17 to i1
  br i1 %18, label %bb5, label %bb3

cleanup1:                                         ; preds = %bb1
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  store ptr %20, ptr %0, align 8
  %22 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %21, ptr %22, align 8
  br label %bb4

bb10:                                             ; preds = %bb1
  ret void

bb3:                                              ; preds = %bb5, %bb4
  %23 = load ptr, ptr %0, align 8
  %24 = getelementptr inbounds i8, ptr %0, i64 8
  %25 = load i32, ptr %24, align 8
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1
  resume { ptr, i32 } %27

bb5:                                              ; preds = %bb4
  %28 = getelementptr inbounds i8, ptr %_1, i64 48
; invoke core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %28) #23
          to label %bb3 unwind label %terminate

terminate:                                        ; preds = %bb5
  %29 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable
}

; std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#0}::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jE00B14_(ptr align 8 %s) unnamed_addr #1 personality ptr @rust_eh_personality !guid !153 {
start:
  %0 = alloca [16 x i8], align 8
  %self2 = alloca [16 x i8], align 8
  %self1 = alloca [24 x i8], align 8
  %self = alloca [16 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %1 = getelementptr inbounds i8, ptr %s, i64 8
  %_10 = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %s, i64 16
  %_9 = load i64, ptr %2, align 8
; invoke core::str::converts::from_utf8
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core3str8converts9from_utf8(ptr sret([24 x i8]) align 8 %self1, ptr %_10, i64 %_9)
          to label %bb4 unwind label %cleanup

bb2:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<std::ffi::os_str::OsString>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str8OsStringECs5DZneFRTMCb_4main(ptr align 8 %s) #23
          to label %bb3 unwind label %terminate

cleanup:                                          ; preds = %bb7, %start
  %3 = landingpad { ptr, i32 }
          cleanup
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  store ptr %4, ptr %0, align 8
  %6 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %5, ptr %6, align 8
  br label %bb2

bb4:                                              ; preds = %start
  %_16 = load i64, ptr %self1, align 8
  %7 = trunc nuw i64 %_16 to i1
  br i1 %7, label %bb6, label %bb7

bb6:                                              ; preds = %bb4
  %8 = load ptr, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %9 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store ptr %8, ptr %self, align 8
  %10 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %9, ptr %10, align 8
  %11 = load i64, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %12 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store i64 %11, ptr %_0, align 8
  %13 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %12, ptr %13, align 8
  br label %bb8

bb7:                                              ; preds = %bb4
  %14 = getelementptr inbounds i8, ptr %self1, i64 8
  %x.0 = load ptr, ptr %14, align 8
  %15 = getelementptr inbounds i8, ptr %14, i64 8
  %x.1 = load i64, ptr %15, align 8
  store ptr %x.0, ptr %self, align 8
  %16 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %x.1, ptr %16, align 8
  %x.03 = load ptr, ptr %self, align 8
  %17 = getelementptr inbounds i8, ptr %self, i64 8
  %x.14 = load i64, ptr %17, align 8
; invoke <usize>::from_ascii_bytes_radix_impl
  invoke void @_RNvMsv_NtCsiNekjdl96nZ_4core3numj27from_ascii_bytes_radix_implCs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %self2, ptr %x.03, i64 %x.14, i32 10)
          to label %bb9 unwind label %cleanup

bb9:                                              ; preds = %bb7
  %18 = load i8, ptr %self2, align 8
  %19 = trunc nuw i8 %18 to i1
  %_21 = zext i1 %19 to i64
  %20 = trunc nuw i64 %_21 to i1
  br i1 %20, label %bb10, label %bb11

bb10:                                             ; preds = %bb9
  %21 = load i64, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %22 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store i64 %21, ptr %_0, align 8
  %23 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %22, ptr %23, align 8
  br label %bb12

bb11:                                             ; preds = %bb9
  %24 = getelementptr inbounds i8, ptr %self2, i64 8
  %x = load i64, ptr %24, align 8
  %25 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %x, ptr %25, align 8
  store i64 1, ptr %_0, align 8
  br label %bb12

bb12:                                             ; preds = %bb10, %bb11
  br label %bb8

bb8:                                              ; preds = %bb6, %bb12
; call core::ptr::drop_glue::<std::ffi::os_str::OsString>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str8OsStringECs5DZneFRTMCb_4main(ptr align 8 %s)
  %26 = load i64, ptr %_0, align 8
  %27 = getelementptr inbounds i8, ptr %_0, i64 8
  %28 = load i64, ptr %27, align 8
  %29 = insertvalue { i64, i64 } poison, i64 %26, 0
  %30 = insertvalue { i64, i64 } %29, i64 %28, 1
  ret { i64, i64 } %30

bb5:                                              ; No predecessors!
  unreachable

terminate:                                        ; preds = %bb2
  %31 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb3:                                              ; preds = %bb2
  %32 = load ptr, ptr %0, align 8
  %33 = getelementptr inbounds i8, ptr %0, i64 8
  %34 = load i32, ptr %33, align 8
  %35 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %36 = insertvalue { ptr, i32 } %35, i32 %34, 1
  resume { ptr, i32 } %36
}

; std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#1}::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00B14_(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !154 {
start:
  %_5 = alloca [1 x i8], align 1
  %_3 = alloca [32 x i8], align 8
  store i8 1, ptr %_5, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3, ptr align 8 %_1, i64 32, i1 false)
; call std::sys::backtrace::__rust_begin_short_backtrace::<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}::{closure#0}, ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNCINvNtNtB6_6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_000uEB1Z_(ptr align 8 %_3)
  br label %bb1

bb1:                                              ; preds = %start
  store i8 0, ptr %_5, align 1
  %0 = getelementptr inbounds i8, ptr %_1, i64 32
  %_4.0 = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %0, i64 8
  %_4.1 = load i64, ptr %1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<main::main::{closure#0}, usize>
  %_0 = call i64 @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceNCNvCs5DZneFRTMCb_4main4main0jEB1b_(ptr %_4.0, i64 %_4.1)
  br label %bb2

bb2:                                              ; preds = %bb1
  ret i64 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable
}

; std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#1}::{closure#0}::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_000B16_(ptr align 8 %_1) unnamed_addr #1 !guid !155 {
start:
  %_2 = alloca [32 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_2, ptr align 8 %_1, i64 32, i1 false)
; call <std::thread::spawnhook::ChildSpawnHooks>::inherit_and_run
  call void @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB4_15ChildSpawnHooks15inherit_and_run(ptr align 8 %_2)
  ret void
}

; main::main::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNCNvCs5DZneFRTMCb_4main4main0B3_(ptr %_1.0, i64 %_1.1) unnamed_addr #1 !guid !156 {
start:
; call <str>::len
  %_0 = call i64 @_RNvMNtCsiNekjdl96nZ_4core3stre3lenCs5DZneFRTMCb_4main(ptr %_1.0, i64 %_1.1)
  ret i64 %_0
}

; <core::io::error::repr::Repr>::data::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 8 ptr @_RNCNvMs0_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4Repr4data0Cs5DZneFRTMCb_4main(ptr %c) unnamed_addr #1 !guid !157 {
start:
  ret ptr %c
}

; <std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB7_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0Cs5DZneFRTMCb_4main(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !guid !158 {
start:
  %0 = alloca [16 x i8], align 8
  %_2 = alloca [24 x i8], align 8
  store i64 0, ptr %_2, align 8
  %self = load ptr, ptr %_1, align 8
; invoke core::ptr::drop_glue::<core::option::Option<core::result::Result<usize, alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtB4_6result6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEEECs5DZneFRTMCb_4main(ptr align 8 %self)
          to label %bb1 unwind label %cleanup

bb2:                                              ; preds = %cleanup
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %self, ptr align 8 %_2, i64 24, i1 false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %self, ptr align 8 %_2, i64 24, i1 false)
  ret void
}

; <core::io::error::repr::Repr as core::ops::drop::Drop>::drop::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RNCNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4ReprNtNtNtBd_3ops4drop4Drop4drop0Cs5DZneFRTMCb_4main(ptr %p) unnamed_addr #1 !guid !159 {
start:
  br label %bb1

bb1:                                              ; preds = %start
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr %p, ptr align 8 @alloc_5980b1868785df5320b0c1194c3692e8) #25
  br label %bb3

bb3:                                              ; preds = %bb1
  ret ptr %p
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCs5DZneFRTMCb_4main(ptr %_1) unnamed_addr #1 !guid !160 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr %0)
  ret i32 %_0
}

; <std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNSNvYNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableB17_(ptr %_1) unnamed_addr #1 !guid !161 {
start:
  %_2 = alloca [0 x i8], align 1
; call std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#1}
  call void @_RNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_0B12_(ptr align 8 %_1)
  ret void
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs5DZneFRTMCb_4main4main() unnamed_addr #0 personality ptr @rust_eh_personality !guid !162 {
start:
  %0 = alloca [16 x i8], align 8
  %e.i = alloca [16 x i8], align 8
  %1 = alloca [24 x i8], align 8
  %_14 = alloca [16 x i8], align 8
  %_13 = alloca [16 x i8], align 8
  %args = alloca [32 x i8], align 8
  %_10 = alloca [16 x i8], align 8
  %_9 = alloca [8 x i8], align 8
  %h = alloca [24 x i8], align 8
  %s = alloca [16 x i8], align 8
; call core::hint::black_box::<usize>
  %_2 = call i64 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxjECs5DZneFRTMCb_4main(i64 1)
  %2 = call { ptr, i64 } @pick_greeting(i64 %_2)
  %3 = extractvalue { ptr, i64 } %2, 0
  %4 = extractvalue { ptr, i64 } %2, 1
  store ptr %3, ptr %s, align 8
  %5 = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %4, ptr %5, align 8
  %_4.0 = load ptr, ptr %s, align 8
  %6 = getelementptr inbounds i8, ptr %s, i64 8
  %_4.1 = load i64, ptr %6, align 8
; call std::thread::functions::spawn::<main::main::{closure#0}, usize>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std6thread9functions5spawnNCNvCs5DZneFRTMCb_4main4main0jEBP_(ptr sret([24 x i8]) align 8 %h, ptr %_4.0, i64 %_4.1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %h, i64 24, i1 false)
; call <std::thread::join_handle::JoinHandle<usize>>::join
  call void @_RNvMs0_NtNtCs6dJFaLZZr4u_3std6thread11join_handleINtB5_10JoinHandlejE4joinCs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_10, ptr align 8 %1)
  %7 = load ptr, ptr %_10, align 8
  %8 = ptrtoint ptr %7 to i64
  %9 = icmp eq i64 %8, 0
  %_2.i = select i1 %9, i64 0, i64 1
  %10 = trunc nuw i64 %_2.i to i1
  br i1 %10, label %bb2.i, label %_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6unwrapCs5DZneFRTMCb_4main.exit

bb2.i:                                            ; preds = %start
  %11 = load ptr, ptr %_10, align 8
  %12 = getelementptr inbounds i8, ptr %_10, i64 8
  %13 = load ptr, ptr %12, align 8
  store ptr %11, ptr %e.i, align 8
  %14 = getelementptr inbounds i8, ptr %e.i, i64 8
  store ptr %13, ptr %14, align 8
; invoke core::result::unwrap_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6result13unwrap_failed(ptr @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 43, ptr %e.i, ptr align 8 @vtable.4, ptr align 8 @alloc_189200e99621941e1564853f811ba73b) #26
          to label %unreachable.i unwind label %cleanup.i

cleanup.i:                                        ; preds = %bb2.i
  %15 = landingpad { ptr, i32 }
          cleanup
  %16 = extractvalue { ptr, i32 } %15, 0
  %17 = extractvalue { ptr, i32 } %15, 1
  store ptr %16, ptr %0, align 8
  %18 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %17, ptr %18, align 8
; invoke core::ptr::drop_glue::<alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %e.i) #23
          to label %bb5.i unwind label %terminate.i

unreachable.i:                                    ; preds = %bb2.i
  unreachable

terminate.i:                                      ; preds = %cleanup.i
  %19 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb5.i:                                            ; preds = %cleanup.i
  %20 = load ptr, ptr %0, align 8
  %21 = getelementptr inbounds i8, ptr %0, i64 8
  %22 = load i32, ptr %21, align 8
  %23 = insertvalue { ptr, i32 } poison, ptr %20, 0
  %24 = insertvalue { ptr, i32 } %23, i32 %22, 1
  resume { ptr, i32 } %24

_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultjINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EE6unwrapCs5DZneFRTMCb_4main.exit: ; preds = %start
  %25 = getelementptr inbounds i8, ptr %_10, i64 8
  %t.i = load i64, ptr %25, align 8
  store i64 %t.i, ptr %_9, align 8
; call <core::fmt::rt::Argument>::new_display::<&str>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayReECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_13, ptr align 8 %s)
; call <core::fmt::rt::Argument>::new_display::<usize>
  call void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument11new_displayjECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_14, ptr align 8 %_9)
  %26 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %26, ptr align 8 %_13, i64 16, i1 false)
  %27 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %27, ptr align 8 %_14, i64 16, i1 false)
; call <core::fmt::Arguments>::new::<7, 2>
  %28 = call { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj7_Kj2_ECs5DZneFRTMCb_4main(ptr @alloc_b1b3cecaa6a7183967abcfd14f99ae78, ptr align 8 %args)
  %_6.0 = extractvalue { ptr, ptr } %28, 0
  %_6.1 = extractvalue { ptr, ptr } %28, 1
; call std::io::stdio::_print
  call void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_6.0, ptr %_6.1)
  ret void
}

; <str>::len
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvMNtCsiNekjdl96nZ_4core3stre3lenCs5DZneFRTMCb_4main(ptr %self.0, i64 %self.1) unnamed_addr #1 !guid !163 {
start:
  ret i64 %self.1
}

; <core::result::Result<std::thread::join_handle::JoinHandle<usize>, core::io::error::Error>>::expect
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMNtCsiNekjdl96nZ_4core6resultINtB2_6ResultINtNtNtCs6dJFaLZZr4u_3std6thread11join_handle10JoinHandlejENtNtNtB4_2io5error5ErrorE6expectCs5DZneFRTMCb_4main(ptr sret([24 x i8]) align 8 %t, ptr align 8 %self, ptr %msg.0, i64 %msg.1, ptr align 8 %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !164 {
start:
  %1 = alloca [16 x i8], align 8
  %e = alloca [8 x i8], align 8
  %2 = load ptr, ptr %self, align 8
  %3 = ptrtoint ptr %2 to i64
  %4 = icmp eq i64 %3, 0
  %_3 = select i1 %4, i64 1, i64 0
  %5 = trunc nuw i64 %_3 to i1
  br i1 %5, label %bb2, label %bb3

bb2:                                              ; preds = %start
  %6 = getelementptr inbounds i8, ptr %self, i64 8
  %7 = load ptr, ptr %6, align 8
  store ptr %7, ptr %e, align 8
; invoke core::result::unwrap_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6result13unwrap_failed(ptr %msg.0, i64 %msg.1, ptr %e, ptr align 8 @vtable.3, ptr align 8 %0) #26
          to label %unreachable unwind label %cleanup

bb3:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t, ptr align 8 %self, i64 24, i1 false)
  ret void

bb4:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::io::error::Error>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECs5DZneFRTMCb_4main(ptr align 8 %e) #23
          to label %bb5 unwind label %terminate

cleanup:                                          ; preds = %bb2
  %8 = landingpad { ptr, i32 }
          cleanup
  %9 = extractvalue { ptr, i32 } %8, 0
  %10 = extractvalue { ptr, i32 } %8, 1
  store ptr %9, ptr %1, align 8
  %11 = getelementptr inbounds i8, ptr %1, i64 8
  store i32 %10, ptr %11, align 8
  br label %bb4

unreachable:                                      ; preds = %bb2
  unreachable

terminate:                                        ; preds = %bb4
  %12 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb5:                                              ; preds = %bb4
  %13 = load ptr, ptr %1, align 8
  %14 = getelementptr inbounds i8, ptr %1, i64 8
  %15 = load i32, ptr %14, align 8
  %16 = insertvalue { ptr, i32 } poison, ptr %13, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17

bb1:                                              ; No predecessors!
  unreachable
}

; <*const ()>::is_aligned_to
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCs5DZneFRTMCb_4main(ptr %self, i64 %align) unnamed_addr #1 !guid !165 {
start:
  %0 = call i64 @llvm.ctpop.i64(i64 %align)
  %_9 = trunc i64 %0 to i32
  %_3 = icmp eq i32 %_9, 1
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_fad0cd83b7d1858a846a172eb260e593, ptr inttoptr (i64 85 to ptr), ptr align 8 @alloc_760306a28de449a225f3260ff7ce9568) #26
  unreachable

bb1:                                              ; preds = %start
  %_7 = ptrtoint ptr %self to i64
  %_8 = sub i64 %align, 1
  %_6 = and i64 %_7, %_8
  %_0 = icmp eq i64 %_6, 0
  ret i1 %_0
}

; <char>::to_digit
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RNvMNtNtCsiNekjdl96nZ_4core4char7methodsc8to_digitCs5DZneFRTMCb_4main(i32 %self, i32 %radix) unnamed_addr #1 !guid !166 {
start:
  %value = alloca [4 x i8], align 4
  %_0 = alloca [8 x i8], align 4
  %_3 = icmp uge i32 %radix, 2
  br i1 %_3, label %bb1, label %bb3

bb3:                                              ; preds = %bb1, %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_78b6a49e36fe808e0ef950c2feb9fafc, ptr inttoptr (i64 143 to ptr), ptr align 8 @alloc_bf3c803dc73f5a4096cfaa8e40a1120e) #26
  unreachable

bb1:                                              ; preds = %start
  %_4 = icmp ule i32 %radix, 36
  br i1 %_4, label %bb2, label %bb3

bb2:                                              ; preds = %bb1
  %_8 = icmp ugt i32 %self, 57
  br i1 %_8, label %bb4, label %bb6

bb6:                                              ; preds = %bb4, %bb2
  %0 = sub i32 %self, 48
  store i32 %0, ptr %value, align 4
  br label %bb7

bb4:                                              ; preds = %bb2
  %_9 = icmp ugt i32 %radix, 10
  br i1 %_9, label %bb5, label %bb6

bb5:                                              ; preds = %bb4
  %_11 = sub i32 %self, 65
  %_10 = and i32 %_11, -33
  %1 = add i32 %_10, 10
  store i32 %1, ptr %value, align 4
  br label %bb7

bb7:                                              ; preds = %bb5, %bb6
  %_15 = load i32, ptr %value, align 4
  %_14 = icmp ult i32 %_15, %radix
  br i1 %_14, label %bb8, label %bb9

bb9:                                              ; preds = %bb7
  %2 = load i32, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.1, align 4
  %3 = load i32, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.1, i64 4), align 4
  store i32 %2, ptr %_0, align 4
  %4 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %3, ptr %4, align 4
  br label %bb10

bb8:                                              ; preds = %bb7
  %5 = load i32, ptr %value, align 4
  %6 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %5, ptr %6, align 4
  store i32 1, ptr %_0, align 4
  br label %bb10

bb10:                                             ; preds = %bb8, %bb9
  %7 = load i32, ptr %_0, align 4
  %8 = getelementptr inbounds i8, ptr %_0, i64 4
  %9 = load i32, ptr %8, align 4
  %10 = insertvalue { i32, i32 } poison, i32 %7, 0
  %11 = insertvalue { i32, i32 } %10, i32 %9, 1
  ret { i32, i32 } %11
}

; <alloc::alloc::Global>::alloc_impl_runtime
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvMs0_NtCs5SeityxpVkl_5alloc5allocNtB5_6Global18alloc_impl_runtimeCs5DZneFRTMCb_4main(i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #1 !guid !167 {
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
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr %_19, ptr align 8 @alloc_6ef9b0f491675417e9d7bae7faa41a81) #25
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
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #25
; call __rustc::__rust_alloc
  %2 = call ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 %layout.1, i64 %layout.0) #25
  store ptr %2, ptr %raw_ptr, align 8
  br label %bb5

bb3:                                              ; preds = %bb1
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #25
; call __rustc::__rust_alloc_zeroed
  %3 = call ptr @_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed(i64 %layout.1, i64 %layout.0) #25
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
  %5 = load ptr, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %6 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store ptr %5, ptr %_0, align 8
  %7 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %6, ptr %7, align 8
  br label %bb7

bb17:                                             ; preds = %bb16
  %_32 = load ptr, ptr %raw_ptr, align 8
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr %_32, ptr align 8 @alloc_7a7b9d85317d0285dbd062b15f6664a2) #25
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
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr %ptr, ptr align 8 @alloc_6ef9b0f491675417e9d7bae7faa41a81) #25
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

; <std::thread::join_handle::JoinHandle<usize>>::join
; Function Attrs: nonlazybind uwtable
define internal void @_RNvMs0_NtNtCs6dJFaLZZr4u_3std6thread11join_handleINtB5_10JoinHandlejE4joinCs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #0 !guid !168 {
start:
  %_2 = alloca [24 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_2, ptr align 8 %self, i64 24, i1 false)
; call <std::thread::lifecycle::JoinInner<usize>>::join
  call void @_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %_2)
  ret void
}

; <std::thread::lifecycle::JoinInner<usize>>::join
; Function Attrs: nonlazybind uwtable
define internal void @_RNvMs1_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_9JoinInnerjE4joinCs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %val, ptr align 8 %self) unnamed_addr #0 personality ptr @rust_eh_personality !guid !169 {
start:
  %0 = alloca [16 x i8], align 8
  %_16 = alloca [24 x i8], align 8
  %self2 = alloca [8 x i8], align 8
  %self1 = alloca [24 x i8], align 8
  %1 = getelementptr inbounds i8, ptr %self, i64 16
  %_3 = load i64, ptr %1, align 8
; invoke <std::sys::thread::unix::Thread>::join
  invoke void @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread4join(i64 %_3)
          to label %bb1 unwind label %cleanup

bb7:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<std::thread::thread::Thread>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECs5DZneFRTMCb_4main(ptr align 8 %self) #23
          to label %bb6 unwind label %terminate

cleanup:                                          ; preds = %bb12, %bb10, %bb1, %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb7

bb1:                                              ; preds = %start
  %_11 = getelementptr inbounds i8, ptr %self, i64 8
; invoke <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::is_unique
  %_10 = invoke zeroext i1 @_RNvMsD_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9is_uniqueCs5DZneFRTMCb_4main(ptr align 8 %_11)
          to label %bb8 unwind label %cleanup

bb8:                                              ; preds = %bb1
  br i1 %_10, label %bb9, label %bb10

bb10:                                             ; preds = %bb8
  store ptr null, ptr %self2, align 8
; invoke core::option::expect_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6option13expect_failed(ptr @alloc_987f9181f01088182face37be6d0a1cd, i64 41, ptr align 8 @alloc_d96a59810f00a78e6da9e371657e6ddd) #26
          to label %unreachable unwind label %cleanup

bb9:                                              ; preds = %bb8
  %6 = getelementptr inbounds i8, ptr %self, i64 8
  %_14 = load ptr, ptr %6, align 8
  %_12 = getelementptr inbounds i8, ptr %_14, i64 16
  store ptr %_12, ptr %self2, align 8
  %val3 = load ptr, ptr %self2, align 8
  store i64 0, ptr %_16, align 8
  %7 = getelementptr inbounds i8, ptr %val3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %self1, ptr align 8 %7, i64 24, i1 false)
  %8 = getelementptr inbounds i8, ptr %val3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %_16, i64 24, i1 false)
  %_17 = load i64, ptr %self1, align 8
  %9 = trunc nuw i64 %_17 to i1
  br i1 %9, label %bb13, label %bb12

unreachable:                                      ; preds = %bb12, %bb10
  unreachable

bb13:                                             ; preds = %bb9
  %10 = getelementptr inbounds i8, ptr %self1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %val, ptr align 8 %10, i64 16, i1 false)
; invoke core::ptr::drop_glue::<std::thread::thread::Thread>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6thread6ThreadECs5DZneFRTMCb_4main(ptr align 8 %self)
          to label %bb5 unwind label %cleanup4

bb12:                                             ; preds = %bb9
; invoke core::option::unwrap_failed
  invoke void @_RNvNtCsiNekjdl96nZ_4core6option13unwrap_failed(ptr align 8 @alloc_19ebc0f2119043782fefeb97550997c4) #26
          to label %unreachable unwind label %cleanup

bb4:                                              ; preds = %cleanup4
  %11 = getelementptr inbounds i8, ptr %self, i64 8
; invoke core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %11) #23
          to label %bb3 unwind label %terminate

cleanup4:                                         ; preds = %bb13
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  store ptr %13, ptr %0, align 8
  %15 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %14, ptr %15, align 8
  br label %bb4

bb5:                                              ; preds = %bb13
  %16 = getelementptr inbounds i8, ptr %self, i64 8
; call core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %16)
  ret void

terminate:                                        ; preds = %bb6, %bb7, %bb4
  %17 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb3:                                              ; preds = %bb6, %bb4
  %18 = load ptr, ptr %0, align 8
  %19 = getelementptr inbounds i8, ptr %0, i64 8
  %20 = load i32, ptr %19, align 8
  %21 = insertvalue { ptr, i32 } poison, ptr %18, 0
  %22 = insertvalue { ptr, i32 } %21, i32 %20, 1
  resume { ptr, i32 } %22

bb11:                                             ; No predecessors!
  unreachable

bb6:                                              ; preds = %bb7
  %23 = getelementptr inbounds i8, ptr %self, i64 8
; invoke core::ptr::drop_glue::<alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEEECs5DZneFRTMCb_4main(ptr align 8 %23) #23
          to label %bb3 unwind label %terminate
}

; <core::io::error::Error>::is_interrupted
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMs1_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_5Error14is_interruptedCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !170 {
start:
  %_2 = alloca [16 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %_12 = load ptr, ptr %self, align 8
; call core::io::error::repr::decode_repr::<&core::io::error::Custom, <core::io::error::repr::Repr>::data::{closure#0}>
  call void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprRNtB4_6CustomNCNvMs0_B2_NtB2_4Repr4data0ECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_2, ptr %_12)
  %0 = load i8, ptr %_2, align 8
  %_4 = zext i8 %0 to i64
  switch i64 %_4, label %bb1 [
    i64 0, label %bb5
    i64 1, label %bb3
    i64 2, label %bb2
    i64 3, label %bb4
  ]

bb1:                                              ; preds = %start
  unreachable

bb5:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %_2, i64 4
  %code = load i32, ptr %1, align 4
; call core::io::error::os_functions::get_os_functions
  %f = call align 8 ptr @_RNvNtNtNtCsiNekjdl96nZ_4core2io5error12os_functions16get_os_functions()
  %2 = getelementptr inbounds i8, ptr %f, i64 16
  %_17 = load ptr, ptr %2, align 8
  %3 = call zeroext i1 %_17(i32 %code)
  %4 = zext i1 %3 to i8
  store i8 %4, ptr %_0, align 1
  br label %bb6

bb3:                                              ; preds = %start
  %5 = getelementptr inbounds i8, ptr %_2, i64 1
  %kind = load i8, ptr %5, align 1
  %_14 = zext i8 %kind to i64
  %6 = icmp eq i64 %_14, 35
  %7 = zext i1 %6 to i8
  store i8 %7, ptr %_0, align 1
  br label %bb6

bb2:                                              ; preds = %start
  %8 = getelementptr inbounds i8, ptr %_2, i64 8
  %m = load ptr, ptr %8, align 8
  %9 = getelementptr inbounds i8, ptr %m, i64 16
  %10 = load i8, ptr %9, align 8
  %_13 = zext i8 %10 to i64
  %11 = icmp eq i64 %_13, 35
  %12 = zext i1 %11 to i8
  store i8 %12, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %start
  %13 = getelementptr inbounds i8, ptr %_2, i64 8
  %c = load ptr, ptr %13, align 8
  %14 = getelementptr inbounds i8, ptr %c, i64 32
  %15 = load i8, ptr %14, align 8
  %_15 = zext i8 %15 to i64
  %16 = icmp eq i64 %_15, 35
  %17 = zext i1 %16 to i8
  store i8 %17, ptr %_0, align 1
  br label %bb6

bb6:                                              ; preds = %bb4, %bb2, %bb3, %bb5
  %18 = load i8, ptr %_0, align 1
  %19 = trunc nuw i8 %18 to i1
  ret i1 %19
}

; <core::fmt::Arguments>::as_statically_known_str
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !171 {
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
  %2 = load ptr, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %3 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store ptr %2, ptr %s, align 8
  %4 = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %3, ptr %4, align 8
  br label %bb7

bb8:                                              ; preds = %bb5
; call core::slice::raw::from_raw_parts::precondition_check
  call void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw14from_raw_parts18precondition_checkCs5DZneFRTMCb_4main(ptr %self1, i64 1, i64 1, i64 %len, ptr align 8 @alloc_d01a8ec098150461c4b274f41cc638ab) #25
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
  %11 = load ptr, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %12 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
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

; <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::is_unique
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMsD_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9is_uniqueCs5DZneFRTMCb_4main(ptr align 8 %this) unnamed_addr #1 !guid !172 {
start:
  %unique = alloca [1 x i8], align 1
  %_10 = load ptr, ptr %this, align 8
  %_12 = getelementptr inbounds i8, ptr %_10, i64 8
; call core::sync::atomic::atomic_compare_exchange::<usize>
  %0 = call { i64, i64 } @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic23atomic_compare_exchangejECs5DZneFRTMCb_4main(ptr %_12, i64 1, i64 -1, i8 2, i8 0)
  %_4.0 = extractvalue { i64, i64 } %0, 0
  %_4.1 = extractvalue { i64, i64 } %0, 1
  %_2 = icmp eq i64 %_4.0, 0
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i8 0, ptr %unique, align 1
  br label %bb3

bb1:                                              ; preds = %start
  %_15 = load ptr, ptr %this, align 8
; call core::sync::atomic::atomic_load::<usize, false>
  %_6 = call i64 @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic11atomic_loadjKb0_ECs5DZneFRTMCb_4main(ptr %_15, i8 2)
  %1 = icmp eq i64 %_6, 1
  %2 = zext i1 %1 to i8
  store i8 %2, ptr %unique, align 1
  %_19 = load ptr, ptr %this, align 8
  %_22 = getelementptr inbounds i8, ptr %_19, i64 8
; call core::sync::atomic::atomic_store::<usize, false>
  call void @_RINvNtNtCsiNekjdl96nZ_4core4sync6atomic12atomic_storejKb0_ECs5DZneFRTMCb_4main(ptr %_22, i64 1, i8 1)
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %3 = load i8, ptr %unique, align 1
  %4 = trunc nuw i8 %3 to i1
  ret i1 %4
}

; <core::io::error::ErrorKind>::from_prim
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvMsf_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_9ErrorKind9from_primCs5DZneFRTMCb_4main(i32 %ek) unnamed_addr #1 !guid !173 {
start:
  %_0 = alloca [1 x i8], align 1
  %0 = icmp eq i32 %ek, 0
  br i1 %0, label %bb1, label %bb2

bb1:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb89

bb2:                                              ; preds = %start
  %1 = icmp eq i32 %ek, 1
  br i1 %1, label %bb3, label %bb4

bb89:                                             ; preds = %bb88, %bb87, %bb85, %bb83, %bb81, %bb79, %bb77, %bb75, %bb73, %bb71, %bb69, %bb67, %bb65, %bb63, %bb61, %bb59, %bb57, %bb55, %bb53, %bb51, %bb49, %bb47, %bb45, %bb43, %bb41, %bb39, %bb37, %bb35, %bb33, %bb31, %bb29, %bb27, %bb25, %bb23, %bb21, %bb19, %bb17, %bb15, %bb13, %bb11, %bb9, %bb7, %bb5, %bb3, %bb1
  %2 = load i8, ptr %_0, align 1
  ret i8 %2

bb3:                                              ; preds = %bb2
  store i8 1, ptr %_0, align 1
  br label %bb89

bb4:                                              ; preds = %bb2
  %3 = icmp eq i32 %ek, 2
  br i1 %3, label %bb5, label %bb6

bb5:                                              ; preds = %bb4
  store i8 2, ptr %_0, align 1
  br label %bb89

bb6:                                              ; preds = %bb4
  %4 = icmp eq i32 %ek, 3
  br i1 %4, label %bb7, label %bb8

bb7:                                              ; preds = %bb6
  store i8 3, ptr %_0, align 1
  br label %bb89

bb8:                                              ; preds = %bb6
  %5 = icmp eq i32 %ek, 4
  br i1 %5, label %bb9, label %bb10

bb9:                                              ; preds = %bb8
  store i8 4, ptr %_0, align 1
  br label %bb89

bb10:                                             ; preds = %bb8
  %6 = icmp eq i32 %ek, 5
  br i1 %6, label %bb11, label %bb12

bb11:                                             ; preds = %bb10
  store i8 5, ptr %_0, align 1
  br label %bb89

bb12:                                             ; preds = %bb10
  %7 = icmp eq i32 %ek, 6
  br i1 %7, label %bb13, label %bb14

bb13:                                             ; preds = %bb12
  store i8 6, ptr %_0, align 1
  br label %bb89

bb14:                                             ; preds = %bb12
  %8 = icmp eq i32 %ek, 7
  br i1 %8, label %bb15, label %bb16

bb15:                                             ; preds = %bb14
  store i8 7, ptr %_0, align 1
  br label %bb89

bb16:                                             ; preds = %bb14
  %9 = icmp eq i32 %ek, 8
  br i1 %9, label %bb17, label %bb18

bb17:                                             ; preds = %bb16
  store i8 8, ptr %_0, align 1
  br label %bb89

bb18:                                             ; preds = %bb16
  %10 = icmp eq i32 %ek, 9
  br i1 %10, label %bb19, label %bb20

bb19:                                             ; preds = %bb18
  store i8 9, ptr %_0, align 1
  br label %bb89

bb20:                                             ; preds = %bb18
  %11 = icmp eq i32 %ek, 10
  br i1 %11, label %bb21, label %bb22

bb21:                                             ; preds = %bb20
  store i8 10, ptr %_0, align 1
  br label %bb89

bb22:                                             ; preds = %bb20
  %12 = icmp eq i32 %ek, 11
  br i1 %12, label %bb23, label %bb24

bb23:                                             ; preds = %bb22
  store i8 11, ptr %_0, align 1
  br label %bb89

bb24:                                             ; preds = %bb22
  %13 = icmp eq i32 %ek, 12
  br i1 %13, label %bb25, label %bb26

bb25:                                             ; preds = %bb24
  store i8 12, ptr %_0, align 1
  br label %bb89

bb26:                                             ; preds = %bb24
  %14 = icmp eq i32 %ek, 13
  br i1 %14, label %bb27, label %bb28

bb27:                                             ; preds = %bb26
  store i8 13, ptr %_0, align 1
  br label %bb89

bb28:                                             ; preds = %bb26
  %15 = icmp eq i32 %ek, 14
  br i1 %15, label %bb29, label %bb30

bb29:                                             ; preds = %bb28
  store i8 14, ptr %_0, align 1
  br label %bb89

bb30:                                             ; preds = %bb28
  %16 = icmp eq i32 %ek, 15
  br i1 %16, label %bb31, label %bb32

bb31:                                             ; preds = %bb30
  store i8 15, ptr %_0, align 1
  br label %bb89

bb32:                                             ; preds = %bb30
  %17 = icmp eq i32 %ek, 16
  br i1 %17, label %bb33, label %bb34

bb33:                                             ; preds = %bb32
  store i8 16, ptr %_0, align 1
  br label %bb89

bb34:                                             ; preds = %bb32
  %18 = icmp eq i32 %ek, 17
  br i1 %18, label %bb35, label %bb36

bb35:                                             ; preds = %bb34
  store i8 17, ptr %_0, align 1
  br label %bb89

bb36:                                             ; preds = %bb34
  %19 = icmp eq i32 %ek, 18
  br i1 %19, label %bb37, label %bb38

bb37:                                             ; preds = %bb36
  store i8 18, ptr %_0, align 1
  br label %bb89

bb38:                                             ; preds = %bb36
  %20 = icmp eq i32 %ek, 19
  br i1 %20, label %bb39, label %bb40

bb39:                                             ; preds = %bb38
  store i8 19, ptr %_0, align 1
  br label %bb89

bb40:                                             ; preds = %bb38
  %21 = icmp eq i32 %ek, 20
  br i1 %21, label %bb41, label %bb42

bb41:                                             ; preds = %bb40
  store i8 20, ptr %_0, align 1
  br label %bb89

bb42:                                             ; preds = %bb40
  %22 = icmp eq i32 %ek, 21
  br i1 %22, label %bb43, label %bb44

bb43:                                             ; preds = %bb42
  store i8 21, ptr %_0, align 1
  br label %bb89

bb44:                                             ; preds = %bb42
  %23 = icmp eq i32 %ek, 22
  br i1 %23, label %bb45, label %bb46

bb45:                                             ; preds = %bb44
  store i8 22, ptr %_0, align 1
  br label %bb89

bb46:                                             ; preds = %bb44
  %24 = icmp eq i32 %ek, 23
  br i1 %24, label %bb47, label %bb48

bb47:                                             ; preds = %bb46
  store i8 23, ptr %_0, align 1
  br label %bb89

bb48:                                             ; preds = %bb46
  %25 = icmp eq i32 %ek, 24
  br i1 %25, label %bb49, label %bb50

bb49:                                             ; preds = %bb48
  store i8 24, ptr %_0, align 1
  br label %bb89

bb50:                                             ; preds = %bb48
  %26 = icmp eq i32 %ek, 25
  br i1 %26, label %bb51, label %bb52

bb51:                                             ; preds = %bb50
  store i8 25, ptr %_0, align 1
  br label %bb89

bb52:                                             ; preds = %bb50
  %27 = icmp eq i32 %ek, 26
  br i1 %27, label %bb53, label %bb54

bb53:                                             ; preds = %bb52
  store i8 26, ptr %_0, align 1
  br label %bb89

bb54:                                             ; preds = %bb52
  %28 = icmp eq i32 %ek, 27
  br i1 %28, label %bb55, label %bb56

bb55:                                             ; preds = %bb54
  store i8 27, ptr %_0, align 1
  br label %bb89

bb56:                                             ; preds = %bb54
  %29 = icmp eq i32 %ek, 28
  br i1 %29, label %bb57, label %bb58

bb57:                                             ; preds = %bb56
  store i8 28, ptr %_0, align 1
  br label %bb89

bb58:                                             ; preds = %bb56
  %30 = icmp eq i32 %ek, 29
  br i1 %30, label %bb59, label %bb60

bb59:                                             ; preds = %bb58
  store i8 29, ptr %_0, align 1
  br label %bb89

bb60:                                             ; preds = %bb58
  %31 = icmp eq i32 %ek, 30
  br i1 %31, label %bb61, label %bb62

bb61:                                             ; preds = %bb60
  store i8 30, ptr %_0, align 1
  br label %bb89

bb62:                                             ; preds = %bb60
  %32 = icmp eq i32 %ek, 31
  br i1 %32, label %bb63, label %bb64

bb63:                                             ; preds = %bb62
  store i8 31, ptr %_0, align 1
  br label %bb89

bb64:                                             ; preds = %bb62
  %33 = icmp eq i32 %ek, 32
  br i1 %33, label %bb65, label %bb66

bb65:                                             ; preds = %bb64
  store i8 32, ptr %_0, align 1
  br label %bb89

bb66:                                             ; preds = %bb64
  %34 = icmp eq i32 %ek, 33
  br i1 %34, label %bb67, label %bb68

bb67:                                             ; preds = %bb66
  store i8 33, ptr %_0, align 1
  br label %bb89

bb68:                                             ; preds = %bb66
  %35 = icmp eq i32 %ek, 34
  br i1 %35, label %bb69, label %bb70

bb69:                                             ; preds = %bb68
  store i8 34, ptr %_0, align 1
  br label %bb89

bb70:                                             ; preds = %bb68
  %36 = icmp eq i32 %ek, 35
  br i1 %36, label %bb71, label %bb72

bb71:                                             ; preds = %bb70
  store i8 35, ptr %_0, align 1
  br label %bb89

bb72:                                             ; preds = %bb70
  %37 = icmp eq i32 %ek, 42
  br i1 %37, label %bb73, label %bb74

bb73:                                             ; preds = %bb72
  store i8 42, ptr %_0, align 1
  br label %bb89

bb74:                                             ; preds = %bb72
  %38 = icmp eq i32 %ek, 37
  br i1 %38, label %bb75, label %bb76

bb75:                                             ; preds = %bb74
  store i8 37, ptr %_0, align 1
  br label %bb89

bb76:                                             ; preds = %bb74
  %39 = icmp eq i32 %ek, 36
  br i1 %39, label %bb77, label %bb78

bb77:                                             ; preds = %bb76
  store i8 36, ptr %_0, align 1
  br label %bb89

bb78:                                             ; preds = %bb76
  %40 = icmp eq i32 %ek, 38
  br i1 %40, label %bb79, label %bb80

bb79:                                             ; preds = %bb78
  store i8 38, ptr %_0, align 1
  br label %bb89

bb80:                                             ; preds = %bb78
  %41 = icmp eq i32 %ek, 39
  br i1 %41, label %bb81, label %bb82

bb81:                                             ; preds = %bb80
  store i8 39, ptr %_0, align 1
  br label %bb89

bb82:                                             ; preds = %bb80
  %42 = icmp eq i32 %ek, 40
  br i1 %42, label %bb83, label %bb84

bb83:                                             ; preds = %bb82
  store i8 40, ptr %_0, align 1
  br label %bb89

bb84:                                             ; preds = %bb82
  %43 = icmp eq i32 %ek, 41
  br i1 %43, label %bb85, label %bb86

bb85:                                             ; preds = %bb84
  store i8 41, ptr %_0, align 1
  br label %bb89

bb86:                                             ; preds = %bb84
  %44 = icmp eq i32 %ek, 43
  br i1 %44, label %bb87, label %bb88

bb87:                                             ; preds = %bb86
  store i8 43, ptr %_0, align 1
  br label %bb89

bb88:                                             ; preds = %bb86
  store i8 -1, ptr %_0, align 1
  br label %bb89
}

; <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #3 personality ptr @rust_eh_personality !guid !174 {
start:
  %0 = alloca [16 x i8], align 8
  %_weak = alloca [16 x i8], align 8
  %_3 = load ptr, ptr %self, align 8
  %_4 = getelementptr inbounds i8, ptr %self, i64 8
  store ptr %_3, ptr %_weak, align 8
  %1 = getelementptr inbounds i8, ptr %_weak, i64 8
  store ptr %_4, ptr %1, align 8
  %self1 = load ptr, ptr %self, align 8
  %_9 = getelementptr inbounds i8, ptr %self1, i64 16
; invoke core::ptr::drop_glue::<std::thread::lifecycle::Packet<usize>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEECs5DZneFRTMCb_4main(ptr align 8 %_9)
          to label %bb4 unwind label %cleanup

bb2:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::sync::Weak<std::thread::lifecycle::Packet<usize>, &alloc::alloc::Global>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECs5DZneFRTMCb_4main(ptr align 8 %_weak) #23
          to label %bb3 unwind label %terminate

cleanup:                                          ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb2

bb4:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::sync::Weak<std::thread::lifecycle::Packet<usize>, &alloc::alloc::Global>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtBG_5alloc6GlobalEECs5DZneFRTMCb_4main(ptr align 8 %_weak)
  ret void

terminate:                                        ; preds = %bb2
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb3:                                              ; preds = %bb2
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = insertvalue { ptr, i32 } poison, ptr %7, 0
  %11 = insertvalue { ptr, i32 } %10, i32 %9, 1
  resume { ptr, i32 } %11
}

; <alloc::sync::Arc<std::thread::scoped::ScopeData>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataE9drop_slowCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #3 personality ptr @rust_eh_personality !guid !175 {
start:
  %0 = alloca [16 x i8], align 8
  %_weak = alloca [16 x i8], align 8
  %_3 = load ptr, ptr %self, align 8
  %_4 = getelementptr inbounds i8, ptr %self, i64 8
  store ptr %_3, ptr %_weak, align 8
  %1 = getelementptr inbounds i8, ptr %_weak, i64 8
  store ptr %_4, ptr %1, align 8
  %self1 = load ptr, ptr %self, align 8
  %_9 = getelementptr inbounds i8, ptr %self1, i64 16
; invoke core::ptr::drop_glue::<std::thread::scoped::ScopeData>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataECs5DZneFRTMCb_4main(ptr align 8 %_9)
          to label %bb4 unwind label %cleanup

bb2:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<alloc::sync::Weak<std::thread::scoped::ScopeData, &alloc::alloc::Global>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECs5DZneFRTMCb_4main(ptr align 8 %_weak) #23
          to label %bb3 unwind label %terminate

cleanup:                                          ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  br label %bb2

bb4:                                              ; preds = %start
; call core::ptr::drop_glue::<alloc::sync::Weak<std::thread::scoped::ScopeData, &alloc::alloc::Global>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCs5SeityxpVkl_5alloc4sync4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtBG_5alloc6GlobalEECs5DZneFRTMCb_4main(ptr align 8 %_weak)
  ret void

terminate:                                        ; preds = %bb2
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb3:                                              ; preds = %bb2
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = insertvalue { ptr, i32 } poison, ptr %7, 0
  %11 = insertvalue { ptr, i32 } %10, i32 %9, 1
  resume { ptr, i32 } %11
}

; <usize>::from_ascii_bytes_radix_impl
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMsv_NtCsiNekjdl96nZ_4core3numj27from_ascii_bytes_radix_implCs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_0, ptr %0, i64 %1, i32 %radix) unnamed_addr #1 !guid !176 {
start:
  %is_positive = alloca [1 x i8], align 1
  %_46 = alloca [16 x i8], align 8
  %result = alloca [8 x i8], align 8
  %value = alloca [4 x i8], align 4
  %_43 = alloca [8 x i8], align 8
  %_42 = alloca [1 x i8], align 1
  %_41 = alloca [4 x i8], align 4
  %_40 = alloca [8 x i8], align 4
  %x = alloca [8 x i8], align 8
  %mul = alloca [16 x i8], align 8
  %_18 = alloca [8 x i8], align 4
  %src = alloca [16 x i8], align 8
  store ptr %0, ptr %src, align 8
  %2 = getelementptr inbounds i8, ptr %src, i64 8
  store i64 %1, ptr %2, align 8
  %_3 = icmp ugt i32 2, %radix
  br i1 %_3, label %bb2, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp ugt i32 %radix, 36
  br i1 %_4, label %bb2, label %bb3

bb2:                                              ; preds = %bb1, %start
; call core::num::from_ascii_bytes_radix_panic
  call void @_RNvNtCsiNekjdl96nZ_4core3num28from_ascii_bytes_radix_panic(i32 %radix, ptr align 8 @alloc_b2a91cae2e7628deed5b6c2393360288) #26
  unreachable

bb3:                                              ; preds = %bb1
  %3 = load ptr, ptr %src, align 8
  %4 = getelementptr inbounds i8, ptr %src, i64 8
  %_59 = load i64, ptr %4, align 8
  %5 = icmp eq i64 %_59, 0
  br i1 %5, label %bb4, label %bb5

bb4:                                              ; preds = %bb3
  %6 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 0, ptr %6, align 1
  store i8 1, ptr %_0, align 8
  br label %bb29

bb5:                                              ; preds = %bb3
  %7 = icmp eq i64 %_59, 1
  br i1 %7, label %bb7, label %bb6

bb29:                                             ; preds = %bb28, %bb25, %bb4
  ret void

bb7:                                              ; preds = %bb5
  %8 = load ptr, ptr %src, align 8
  %9 = getelementptr inbounds i8, ptr %src, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 0
  %12 = load i8, ptr %11, align 1
  switch i8 %12, label %bb6 [
    i8 43, label %bb12
    i8 45, label %bb12
  ]

bb6:                                              ; preds = %bb7, %bb5
  %_6 = icmp uge i64 %_59, 1
  br i1 %_6, label %bb9, label %bb8

bb12:                                             ; preds = %bb7, %bb7
  %13 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 1, ptr %13, align 1
  store i8 1, ptr %_0, align 8
  br label %bb28

bb28:                                             ; preds = %bb27, %bb12
  br label %bb29

bb8:                                              ; preds = %bb10, %bb9, %bb6
  store i8 1, ptr %is_positive, align 1
  br label %bb13

bb9:                                              ; preds = %bb6
  %14 = load ptr, ptr %src, align 8
  %15 = getelementptr inbounds i8, ptr %src, i64 8
  %16 = load i64, ptr %15, align 8
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 0
  %18 = load i8, ptr %17, align 1
  switch i8 %18, label %bb8 [
    i8 43, label %bb11
    i8 45, label %bb10
  ]

bb11:                                             ; preds = %bb9
  %19 = load ptr, ptr %src, align 8
  %20 = getelementptr inbounds i8, ptr %src, i64 8
  %21 = load i64, ptr %20, align 8
  %rest.0 = getelementptr inbounds nuw i8, ptr %19, i64 1
  %rest.1 = sub i64 %21, 1
  store i8 1, ptr %is_positive, align 1
  store ptr %rest.0, ptr %src, align 8, !captures !177
  %22 = getelementptr inbounds i8, ptr %src, i64 8
  store i64 %rest.1, ptr %22, align 8
  br label %bb13

bb10:                                             ; preds = %bb9
  br label %bb8

bb13:                                             ; preds = %bb8, %bb11
  store i64 0, ptr %result, align 8
  %digits.0 = load ptr, ptr %src, align 8
  %23 = getelementptr inbounds i8, ptr %src, i64 8
  %digits.1 = load i64, ptr %23, align 8
  %_60 = icmp ule i32 %radix, 16
  br i1 %_60, label %bb30, label %bb31

bb31:                                             ; preds = %bb13
  br label %bb21

bb30:                                             ; preds = %bb13
  %_10 = icmp ule i64 %digits.1, 16
  br i1 %_10, label %bb14, label %bb21

bb21:                                             ; preds = %bb30, %bb31
  br label %bb22

bb14:                                             ; preds = %bb30
  br label %bb15

bb22:                                             ; preds = %bb37, %bb21
  %24 = load ptr, ptr %src, align 8
  %25 = getelementptr inbounds i8, ptr %src, i64 8
  %_33 = load i64, ptr %25, align 8
  %_34 = icmp uge i64 %_33, 1
  br i1 %_34, label %bb23, label %bb25

bb25:                                             ; preds = %bb15, %bb22
  %26 = load i64, ptr %result, align 8
  %27 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %26, ptr %27, align 8
  store i8 0, ptr %_0, align 8
  br label %bb29

bb23:                                             ; preds = %bb22
  %28 = load ptr, ptr %src, align 8
  %29 = getelementptr inbounds i8, ptr %src, i64 8
  %30 = load i64, ptr %29, align 8
  %c = getelementptr inbounds nuw i8, ptr %28, i64 0
  %31 = load ptr, ptr %src, align 8
  %32 = getelementptr inbounds i8, ptr %src, i64 8
  %33 = load i64, ptr %32, align 8
  %rest.01 = getelementptr inbounds nuw i8, ptr %31, i64 1
  %rest.12 = sub i64 %33, 1
  %rhs = zext i32 %radix to i64
  %_65 = load i64, ptr %result, align 8
  %34 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %_65, i64 %rhs)
  %_64.0 = extractvalue { i64, i1 } %34, 0
  %_64.1 = extractvalue { i64, i1 } %34, 1
  br i1 %_64.1, label %bb32, label %bb34

bb34:                                             ; preds = %bb23
  %35 = getelementptr inbounds i8, ptr %mul, i64 8
  store i64 %_64.0, ptr %35, align 8
  store i64 1, ptr %mul, align 8
  %36 = load i8, ptr %c, align 1
  store i8 %36, ptr %_42, align 1
  %37 = load i8, ptr %_42, align 1
  %38 = zext i8 %37 to i32
  store i32 %38, ptr %_41, align 4
  %39 = load i32, ptr %_41, align 4
; call <char>::to_digit
  %40 = call { i32, i32 } @_RNvMNtNtCsiNekjdl96nZ_4core4char7methodsc8to_digitCs5DZneFRTMCb_4main(i32 %39, i32 %radix)
  %41 = extractvalue { i32, i32 } %40, 0
  %42 = extractvalue { i32, i32 } %40, 1
  store i32 %41, ptr %_40, align 4
  %43 = getelementptr inbounds i8, ptr %_40, i64 4
  store i32 %42, ptr %43, align 4
  %44 = load i32, ptr %_40, align 4
  %45 = getelementptr inbounds i8, ptr %_40, i64 4
  %46 = load i32, ptr %45, align 4
  %47 = zext i32 %44 to i64
  store i64 %47, ptr %_43, align 8
  %48 = load i64, ptr %_43, align 8
  %49 = trunc nuw i64 %48 to i1
  br i1 %49, label %bb41, label %bb24

bb32:                                             ; preds = %bb23
  %50 = load i64, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %51 = load i64, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store i64 %50, ptr %mul, align 8
  %52 = getelementptr inbounds i8, ptr %mul, i64 8
  store i64 %51, ptr %52, align 8
  %53 = load i8, ptr %c, align 1
  store i8 %53, ptr %_42, align 1
  %54 = load i8, ptr %_42, align 1
  %55 = zext i8 %54 to i32
  store i32 %55, ptr %_41, align 4
  %56 = load i32, ptr %_41, align 4
; call <char>::to_digit
  %57 = call { i32, i32 } @_RNvMNtNtCsiNekjdl96nZ_4core4char7methodsc8to_digitCs5DZneFRTMCb_4main(i32 %56, i32 %radix)
  %58 = extractvalue { i32, i32 } %57, 0
  %59 = extractvalue { i32, i32 } %57, 1
  store i32 %58, ptr %_40, align 4
  %60 = getelementptr inbounds i8, ptr %_40, i64 4
  store i32 %59, ptr %60, align 4
  %61 = load i32, ptr %_40, align 4
  %62 = getelementptr inbounds i8, ptr %_40, i64 4
  %63 = load i32, ptr %62, align 4
  %64 = zext i32 %61 to i64
  store i64 %64, ptr %_43, align 8
  %65 = load i64, ptr %_43, align 8
  %66 = trunc nuw i64 %65 to i1
  br i1 %66, label %bb39, label %bb24

bb41:                                             ; preds = %bb34
  %67 = getelementptr inbounds i8, ptr %_40, i64 4
  %68 = load i32, ptr %67, align 4
  store i32 %68, ptr %value, align 4
  %69 = load i32, ptr %value, align 4
  %70 = zext i32 %69 to i64
  store i64 %70, ptr %x, align 8
  %71 = getelementptr inbounds i8, ptr %mul, i64 8
  %72 = load i64, ptr %71, align 8
  store i64 %72, ptr %result, align 8
  %rhs3 = load i64, ptr %x, align 8
  %73 = load i64, ptr %result, align 8
  %74 = load i64, ptr %x, align 8
  %_70.0 = add i64 %73, %74
  %_70.1 = icmp ult i64 %_70.0, %73
  br i1 %_70.1, label %bb35, label %bb37

bb24:                                             ; preds = %bb32, %bb34
  %75 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 1, ptr %75, align 1
  store i8 1, ptr %_0, align 8
  br label %bb26

bb37:                                             ; preds = %bb41
  %76 = load i64, ptr %result, align 8
  %77 = load i64, ptr %x, align 8
  %_71 = add nuw i64 %76, %77
  %78 = getelementptr inbounds i8, ptr %_46, i64 8
  store i64 %_71, ptr %78, align 8
  store i64 1, ptr %_46, align 8
  %79 = getelementptr inbounds i8, ptr %_46, i64 8
  %80 = load i64, ptr %79, align 8
  store i64 %80, ptr %result, align 8
  store ptr %rest.01, ptr %src, align 8, !captures !177
  %81 = getelementptr inbounds i8, ptr %src, i64 8
  store i64 %rest.12, ptr %81, align 8
  br label %bb22

bb35:                                             ; preds = %bb41
  %82 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 2, ptr %82, align 1
  store i8 1, ptr %_0, align 8
  br label %bb26

bb26:                                             ; preds = %bb39, %bb24, %bb35
  br label %bb27

bb39:                                             ; preds = %bb32
  %83 = getelementptr inbounds i8, ptr %_40, i64 4
  %84 = load i32, ptr %83, align 4
  store i32 %84, ptr %value, align 4
  %85 = load i32, ptr %value, align 4
  %86 = zext i32 %85 to i64
  store i64 %86, ptr %x, align 8
  %87 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 2, ptr %87, align 1
  store i8 1, ptr %_0, align 8
  br label %bb26

bb27:                                             ; preds = %bb19, %bb26
  br label %bb28

bb15:                                             ; preds = %bb20, %bb14
  %88 = load ptr, ptr %src, align 8
  %89 = getelementptr inbounds i8, ptr %src, i64 8
  %_12 = load i64, ptr %89, align 8
  %_13 = icmp uge i64 %_12, 1
  br i1 %_13, label %bb16, label %bb25

bb16:                                             ; preds = %bb15
  %90 = load ptr, ptr %src, align 8
  %91 = getelementptr inbounds i8, ptr %src, i64 8
  %92 = load i64, ptr %91, align 8
  %c4 = getelementptr inbounds nuw i8, ptr %90, i64 0
  %93 = load ptr, ptr %src, align 8
  %94 = getelementptr inbounds i8, ptr %src, i64 8
  %95 = load i64, ptr %94, align 8
  %rest.05 = getelementptr inbounds nuw i8, ptr %93, i64 1
  %rest.16 = sub i64 %95, 1
  %rhs7 = zext i32 %radix to i64
  %96 = load i64, ptr %result, align 8
  %_16 = mul i64 %96, %rhs7
  store i64 %_16, ptr %result, align 8
  %_20 = load i8, ptr %c4, align 1
  %_19 = zext i8 %_20 to i32
; call <char>::to_digit
  %97 = call { i32, i32 } @_RNvMNtNtCsiNekjdl96nZ_4core4char7methodsc8to_digitCs5DZneFRTMCb_4main(i32 %_19, i32 %radix)
  %98 = extractvalue { i32, i32 } %97, 0
  %99 = extractvalue { i32, i32 } %97, 1
  store i32 %98, ptr %_18, align 4
  %100 = getelementptr inbounds i8, ptr %_18, i64 4
  store i32 %99, ptr %100, align 4
  %101 = load i32, ptr %_18, align 4
  %102 = getelementptr inbounds i8, ptr %_18, i64 4
  %103 = load i32, ptr %102, align 4
  %_21 = zext i32 %101 to i64
  %104 = trunc nuw i64 %_21 to i1
  br i1 %104, label %bb20, label %bb19

bb20:                                             ; preds = %bb16
  %105 = getelementptr inbounds i8, ptr %_18, i64 4
  %x8 = load i32, ptr %105, align 4
  %rhs9 = zext i32 %x8 to i64
  %106 = load i64, ptr %result, align 8
  %_23 = add i64 %106, %rhs9
  store i64 %_23, ptr %result, align 8
  store ptr %rest.05, ptr %src, align 8, !captures !177
  %107 = getelementptr inbounds i8, ptr %src, i64 8
  store i64 %rest.16, ptr %107, align 8
  br label %bb15

bb19:                                             ; preds = %bb16
  %108 = getelementptr inbounds i8, ptr %_0, i64 1
  store i8 1, ptr %108, align 1
  store i8 1, ptr %_0, align 8
  br label %bb27

bb18:                                             ; No predecessors!
  unreachable
}

; alloc::boxed::box_new_uninit
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCs5DZneFRTMCb_4main(i64 %layout.0, i64 %layout.1) unnamed_addr #1 !guid !178 {
start:
  %_2 = alloca [16 x i8], align 8
; call <alloc::alloc::Global>::alloc_impl_runtime
  %0 = call { ptr, i64 } @_RNvMs0_NtCs5SeityxpVkl_5alloc5allocNtB5_6Global18alloc_impl_runtimeCs5DZneFRTMCb_4main(i64 %layout.0, i64 %layout.1, i1 zeroext false)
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
  call void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64 %layout.0, i64 %layout.1) #26
  unreachable

bb3:                                              ; preds = %start
  %ptr.0 = load ptr, ptr %_2, align 8
  %10 = getelementptr inbounds i8, ptr %_2, i64 8
  %ptr.1 = load i64, ptr %10, align 8
  ret ptr %ptr.0

bb1:                                              ; No predecessors!
  unreachable
}

; core::intrinsics::cold_path
; Function Attrs: cold nounwind nonlazybind uwtable
define internal void @_RNvNtCsiNekjdl96nZ_4core10intrinsics9cold_pathCs5DZneFRTMCb_4main() unnamed_addr #5 !guid !179 {
start:
  ret void
}

; core::char::methods::encode_utf8_raw
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_rawCs5DZneFRTMCb_4main(i32 %code, ptr %dst.0, i64 %dst.1) unnamed_addr #1 !guid !180 {
start:
  %len = alloca [8 x i8], align 8
  %_11 = icmp ult i32 %code, 128
  br i1 %_11, label %bb10, label %bb5

bb5:                                              ; preds = %start
  %_12 = icmp ult i32 %code, 2048
  br i1 %_12, label %bb9, label %bb6

bb10:                                             ; preds = %start
  store i64 1, ptr %len, align 8
  br label %bb4

bb6:                                              ; preds = %bb5
  %_13 = icmp ult i32 %code, 65536
  br i1 %_13, label %bb8, label %bb7

bb9:                                              ; preds = %bb5
  store i64 2, ptr %len, align 8
  br label %bb4

bb7:                                              ; preds = %bb6
  store i64 4, ptr %len, align 8
  br label %bb4

bb8:                                              ; preds = %bb6
  store i64 3, ptr %len, align 8
  br label %bb4

bb4:                                              ; preds = %bb10, %bb9, %bb8, %bb7
  %_6 = load i64, ptr %len, align 8
  %_4 = icmp ult i64 %dst.1, %_6
  br i1 %_4, label %bb1, label %bb2

bb2:                                              ; preds = %bb4
; call core::char::methods::encode_utf8_raw_unchecked
  call void @_RNvNtNtCsiNekjdl96nZ_4core4char7methods25encode_utf8_raw_uncheckedCs5DZneFRTMCb_4main(i32 %code, ptr %dst.0)
  br label %bb11

bb1:                                              ; preds = %bb4
  %0 = load i64, ptr %len, align 8
; call core::char::methods::encode_utf8_raw::do_panic::runtime
  call void @_RNvNvNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_raw8do_panic7runtimeCs5DZneFRTMCb_4main(i32 %code, i64 %0, i64 %dst.1, ptr align 8 @alloc_b083075a31546ab55ae2ded33e854e0c) #26
  unreachable

bb11:                                             ; preds = %bb2
  %1 = load i64, ptr %len, align 8
; call core::slice::raw::from_raw_parts_mut::precondition_check
  call void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw18from_raw_parts_mut18precondition_checkCs5DZneFRTMCb_4main(ptr %dst.0, i64 1, i64 1, i64 %1, ptr align 8 @alloc_a40895ec16203d66dcb8e211b48c1784) #25
  br label %bb13

bb13:                                             ; preds = %bb11
  %_18.1 = load i64, ptr %len, align 8
  %2 = insertvalue { ptr, i64 } poison, ptr %dst.0, 0
  %3 = insertvalue { ptr, i64 } %2, i64 %_18.1, 1
  ret { ptr, i64 } %3
}

; core::char::methods::encode_utf8_raw_unchecked
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvNtNtCsiNekjdl96nZ_4core4char7methods25encode_utf8_raw_uncheckedCs5DZneFRTMCb_4main(i32 %code, ptr %dst) unnamed_addr #1 !guid !181 {
start:
  %len = alloca [8 x i8], align 8
  %_26 = icmp ult i32 %code, 128
  br i1 %_26, label %bb13, label %bb8

bb8:                                              ; preds = %start
  %_27 = icmp ult i32 %code, 2048
  br i1 %_27, label %bb12, label %bb9

bb13:                                             ; preds = %start
  store i64 1, ptr %len, align 8
  %0 = trunc i32 %code to i8
  store i8 %0, ptr %dst, align 1
  br label %bb6

bb9:                                              ; preds = %bb8
  %_28 = icmp ult i32 %code, 65536
  br i1 %_28, label %bb11, label %bb10

bb12:                                             ; preds = %bb8
  store i64 2, ptr %len, align 8
  br label %bb14

bb10:                                             ; preds = %bb9
  store i64 4, ptr %len, align 8
  br label %bb14

bb11:                                             ; preds = %bb9
  store i64 3, ptr %len, align 8
  br label %bb14

bb14:                                             ; preds = %bb12, %bb11, %bb10
  %_6 = and i32 %code, 63
  %_5 = trunc i32 %_6 to i8
  %last1 = or i8 %_5, -128
  %_10 = lshr i32 %code, 6
  %_9 = and i32 %_10, 63
  %_8 = trunc i32 %_9 to i8
  %last2 = or i8 %_8, -128
  %_14 = lshr i32 %code, 12
  %_13 = and i32 %_14, 63
  %_12 = trunc i32 %_13 to i8
  %last3 = or i8 %_12, -128
  %_18 = lshr i32 %code, 18
  %_17 = and i32 %_18, 63
  %_16 = trunc i32 %_17 to i8
  %last4 = or i8 %_16, -16
  %_19 = load i64, ptr %len, align 8
  %1 = icmp eq i64 %_19, 2
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %bb14
  %2 = or i8 %last2, -64
  store i8 %2, ptr %dst, align 1
  %_20 = getelementptr inbounds nuw i8, ptr %dst, i64 1
  store i8 %last1, ptr %_20, align 1
  br label %bb5

bb2:                                              ; preds = %bb14
  %3 = load i64, ptr %len, align 8
  %4 = icmp eq i64 %3, 3
  br i1 %4, label %bb3, label %bb4

bb5:                                              ; preds = %bb3, %bb1
  br label %bb6

bb3:                                              ; preds = %bb2
  %5 = or i8 %last3, -32
  store i8 %5, ptr %dst, align 1
  %_21 = getelementptr inbounds nuw i8, ptr %dst, i64 1
  store i8 %last2, ptr %_21, align 1
  %_22 = getelementptr inbounds nuw i8, ptr %dst, i64 2
  store i8 %last1, ptr %_22, align 1
  br label %bb5

bb4:                                              ; preds = %bb2
  store i8 %last4, ptr %dst, align 1
  %_23 = getelementptr inbounds nuw i8, ptr %dst, i64 1
  store i8 %last3, ptr %_23, align 1
  %_24 = getelementptr inbounds nuw i8, ptr %dst, i64 2
  store i8 %last2, ptr %_24, align 1
  %_25 = getelementptr inbounds nuw i8, ptr %dst, i64 3
  store i8 %last1, ptr %_25, align 1
  br label %bb7

bb6:                                              ; preds = %bb13, %bb5
  br label %bb7

bb7:                                              ; preds = %bb6, %bb4
  ret void
}

; core::sync::atomic::fence
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvNtNtCsiNekjdl96nZ_4core4sync6atomic5fenceCs5DZneFRTMCb_4main(i8 %order) unnamed_addr #1 !guid !182 {
start:
  %_2 = zext i8 %order to i64
  switch i64 %_2, label %bb1 [
    i64 0, label %bb2
    i64 1, label %bb5
    i64 2, label %bb6
    i64 3, label %bb4
    i64 4, label %bb3
  ]

bb1:                                              ; preds = %start
  unreachable

bb2:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_929e9b2e7b7429614ca4fc017efff666, ptr inttoptr (i64 83 to ptr), ptr align 8 @alloc_34fc6db196ca6a744fef3fcf9c275786) #26
  unreachable

bb5:                                              ; preds = %start
  fence release
  br label %bb7

bb6:                                              ; preds = %start
  fence acquire
  br label %bb7

bb4:                                              ; preds = %start
  fence acq_rel
  br label %bb7

bb3:                                              ; preds = %start
  fence seq_cst
  br label %bb7

bb7:                                              ; preds = %bb3, %bb4, %bb6, %bb5
  ret void
}

; <core::mem::alignment::Alignment>::new_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 %align, ptr align 8 %0) unnamed_addr #4 !guid !183 {
start:
  %1 = call i64 @llvm.ctpop.i64(i64 %align)
  %_6 = trunc i64 %1 to i32
  %_2 = icmp eq i32 %_6, 1
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_0625062a5eee489a7813ee965a38d15a, ptr inttoptr (i64 397 to ptr), i1 zeroext false, ptr align 8 %0) #27
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 %size, i64 %alignment, ptr align 8 %0) unnamed_addr #4 !guid !184 {
start:
  %_7 = sub nuw i64 -9223372036854775808, %alignment
  %_3 = icmp ule i64 %size, %_7
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_8cf3531fd3c828ab298b686071a40c17, ptr inttoptr (i64 519 to ptr), i1 zeroext false, ptr align 8 %0) #27
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr %ptr, ptr align 8 %0) unnamed_addr #4 !guid !185 {
start:
  %_6 = ptrtoint ptr %ptr to i64
  %_2 = icmp eq i64 %_6, 0
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  ret void

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_560a59ed819b9d9a5841f6e731c4c8e5, ptr inttoptr (i64 421 to ptr), i1 zeroext false, ptr align 8 %0) #27
  unreachable
}

; core::hint::unreachable_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core4hint21unreachable_unchecked18precondition_checkCs5DZneFRTMCb_4main(ptr align 8 %0) unnamed_addr #4 !guid !186 {
start:
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_75fb06c2453febd814e73f5f2e72ae38, ptr inttoptr (i64 399 to ptr), i1 zeroext false, ptr align 8 %0) #27
  unreachable
}

; core::slice::raw::from_raw_parts::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw14from_raw_parts18precondition_checkCs5DZneFRTMCb_4main(ptr %data, i64 %size, i64 %align, i64 %len, ptr align 8 %0) unnamed_addr #4 personality ptr @rust_eh_personality !guid !187 {
start:
  %max_len = alloca [8 x i8], align 8
; invoke <*const ()>::is_aligned_to
  %_11 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCs5DZneFRTMCb_4main(ptr %data, i64 %align)
          to label %bb8 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #24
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_a28e8c8fd5088943a8b5d44af697ff83, ptr inttoptr (i64 559 to ptr), i1 zeroext false, ptr align 8 %0) #27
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

; core::slice::raw::from_raw_parts_mut::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw18from_raw_parts_mut18precondition_checkCs5DZneFRTMCb_4main(ptr %data, i64 %size, i64 %align, i64 %len, ptr align 8 %0) unnamed_addr #4 personality ptr @rust_eh_personality !guid !188 {
start:
  %max_len = alloca [8 x i8], align 8
; invoke <*const ()>::is_aligned_to
  %_11 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCs5DZneFRTMCb_4main(ptr %data, i64 %align)
          to label %bb8 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #24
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_5c1a2f972552229672fc942406cfc298, ptr inttoptr (i64 567 to ptr), i1 zeroext false, ptr align 8 %0) #27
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

; core::char::methods::encode_utf8_raw::do_panic::runtime
; Function Attrs: inlinehint noreturn nonlazybind uwtable
define internal void @_RNvNvNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_raw8do_panic7runtimeCs5DZneFRTMCb_4main(i32 %0, i64 %1, i64 %2, ptr align 8 %3) unnamed_addr #6 !guid !189 {
start:
  %_24 = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %_14 = alloca [16 x i8], align 8
  %_12 = alloca [16 x i8], align 8
  %_11 = alloca [16 x i8], align 8
  %_10 = alloca [16 x i8], align 8
  %args = alloca [48 x i8], align 8
  %dst_len = alloca [8 x i8], align 8
  %len = alloca [8 x i8], align 8
  %code = alloca [4 x i8], align 4
  store i32 %0, ptr %code, align 4
  store i64 %1, ptr %len, align 8
  store i64 %2, ptr %dst_len, align 8
  store ptr %len, ptr %_14, align 8
  %4 = getelementptr inbounds i8, ptr %_14, i64 8
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_10, ptr align 8 %_14, i64 16, i1 false)
  store ptr %code, ptr %_19, align 8
  %5 = getelementptr inbounds i8, ptr %_19, i64 8
  store ptr @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt, ptr %5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_11, ptr align 8 %_19, i64 16, i1 false)
  store ptr %dst_len, ptr %_24, align 8
  %6 = getelementptr inbounds i8, ptr %_24, i64 8
  store ptr @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt, ptr %6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_12, ptr align 8 %_24, i64 16, i1 false)
  %7 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %7, ptr align 8 %_10, i64 16, i1 false)
  %8 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %_11, i64 16, i1 false)
  %9 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %9, ptr align 8 %_12, i64 16, i1 false)
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_2800f9fd9aa1f3e24fde08ad5f3cf8ec, ptr %args, ptr align 8 %3) #26
  unreachable
}

; <&str as core::convert::AsRef<std::ffi::os_str::OsStr>>::as_ref
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvXNtCsiNekjdl96nZ_4core7convertReINtB2_5AsRefNtNtNtCs6dJFaLZZr4u_3std3ffi6os_str5OsStrE6as_refCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !190 {
start:
  %_2.0 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_2.1 = load i64, ptr %0, align 8
; call <str as core::convert::AsRef<std::ffi::os_str::OsStr>>::as_ref
  %1 = call { ptr, i64 } @_RNvXsU_NtNtCs6dJFaLZZr4u_3std3ffi6os_streINtNtCsiNekjdl96nZ_4core7convert5AsRefNtB5_5OsStrE6as_refCs5DZneFRTMCb_4main(ptr %_2.0, i64 %_2.1)
  %_0.0 = extractvalue { ptr, i64 } %1, 0
  %_0.1 = extractvalue { ptr, i64 } %1, 1
  %2 = insertvalue { ptr, i64 } poison, ptr %_0.0, 0
  %3 = insertvalue { ptr, i64 } %2, i64 %_0.1, 1
  ret { ptr, i64 } %3
}

; <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_str
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCs5DZneFRTMCb_4main(ptr align 8 %self, ptr %s.0, i64 %s.1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !191 {
start:
  %0 = alloca [16 x i8], align 8
  %_3 = alloca [8 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %_7 = load ptr, ptr %self, align 8
; call <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_all
  %1 = call ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCs5DZneFRTMCb_4main(ptr %_7, ptr %s.0, i64 %s.1)
  store ptr %1, ptr %_3, align 8
  %2 = load ptr, ptr %_3, align 8
  %3 = ptrtoint ptr %2 to i64
  %4 = icmp eq i64 %3, 0
  %_5 = select i1 %4, i64 0, i64 1
  %5 = trunc nuw i64 %_5 to i1
  br i1 %5, label %bb3, label %bb4

bb3:                                              ; preds = %start
  %e = load ptr, ptr %_3, align 8
  %6 = getelementptr inbounds i8, ptr %self, i64 8
; invoke core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECs5DZneFRTMCb_4main(ptr align 8 %6)
          to label %bb5 unwind label %cleanup

bb4:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb7

bb7:                                              ; preds = %bb5, %bb4
  %7 = load i8, ptr %_0, align 1
  %8 = trunc nuw i8 %7 to i1
  ret i1 %8

bb6:                                              ; preds = %cleanup
  %9 = getelementptr inbounds i8, ptr %self, i64 8
  %10 = load ptr, ptr %_3, align 8
  store ptr %10, ptr %9, align 8
  %11 = load ptr, ptr %0, align 8
  %12 = getelementptr inbounds i8, ptr %0, i64 8
  %13 = load i32, ptr %12, align 8
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1
  resume { ptr, i32 } %15

cleanup:                                          ; preds = %bb3
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  %18 = extractvalue { ptr, i32 } %16, 1
  store ptr %17, ptr %0, align 8
  %19 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %18, ptr %19, align 8
  br label %bb6

bb5:                                              ; preds = %bb3
  %20 = getelementptr inbounds i8, ptr %self, i64 8
  %21 = load ptr, ptr %_3, align 8
  store ptr %21, ptr %20, align 8
  store i8 1, ptr %_0, align 1
  br label %bb7

bb2:                                              ; No predecessors!
  unreachable
}

; <&alloc::alloc::Global as core::alloc::Allocator>::deallocate
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs0_NtCsiNekjdl96nZ_4core5allocRNtNtCs5SeityxpVkl_5alloc5alloc6GlobalNtB5_9Allocator10deallocateCs5DZneFRTMCb_4main(ptr align 8 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #1 !guid !192 {
start:
  %_4 = load ptr, ptr %self, align 8
; call <alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCs5DZneFRTMCb_4main(ptr %_4, ptr %ptr, i64 %layout.0, i64 %layout.1)
  ret void
}

; <std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB5_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #0 personality ptr @rust_eh_personality !guid !193 {
start:
  %0 = alloca [16 x i8], align 8
  %data = alloca [16 x i8], align 8
  %_12 = alloca [8 x i8], align 8
  %_11 = alloca [0 x i8], align 1
  %_6 = alloca [16 x i8], align 8
  %unhandled_panic = alloca [1 x i8], align 1
  %1 = getelementptr inbounds i8, ptr %self, i64 8
  %_5 = load i64, ptr %1, align 8
  %2 = trunc nuw i64 %_5 to i1
  br i1 %2, label %bb2, label %bb1

bb2:                                              ; preds = %start
  %3 = getelementptr inbounds i8, ptr %self, i64 8
  %4 = getelementptr inbounds i8, ptr %3, i64 8
  %5 = load ptr, ptr %4, align 8
  %6 = ptrtoint ptr %5 to i64
  %7 = icmp eq i64 %6, 0
  %_4 = select i1 %7, i64 0, i64 1
  %8 = icmp eq i64 %_4, 1
  %9 = zext i1 %8 to i8
  store i8 %9, ptr %unhandled_panic, align 1
  br label %bb3

bb1:                                              ; preds = %start
  store i8 0, ptr %unhandled_panic, align 1
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %_9 = getelementptr inbounds i8, ptr %self, i64 8
  store ptr %_9, ptr %data, align 8
  %_22 = call i1 @__rust_try(ptr @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7do_callINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNvXs0_NtNtB6_6thread9lifecycleINtB23_6PacketjENtNtNtB11_3ops4drop4Drop4drop0EuECs5DZneFRTMCb_4main, ptr %data, ptr @_RINvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind8do_catchINtNtNtCsiNekjdl96nZ_4core5panic11unwind_safe16AssertUnwindSafeNCNvXs0_NtNtB6_6thread9lifecycleINtB24_6PacketjENtNtNtB12_3ops4drop4Drop4drop0EuECs5DZneFRTMCb_4main)
  br i1 %_22, label %bb15, label %bb16

bb16:                                             ; preds = %bb3
  %10 = load ptr, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, align 8
  %11 = load ptr, ptr getelementptr inbounds (i8, ptr @anon.f36e2695115ce7f0ff943f444e29ab66.0, i64 8), align 8
  store ptr %10, ptr %_6, align 8
  %12 = getelementptr inbounds i8, ptr %_6, i64 8
  store ptr %11, ptr %12, align 8
  br label %bb17

bb15:                                             ; preds = %bb3
  %slot.0 = load ptr, ptr %data, align 8
  %13 = getelementptr inbounds i8, ptr %data, i64 8
  %slot.1 = load ptr, ptr %13, align 8
  store ptr %slot.0, ptr %_6, align 8
  %14 = getelementptr inbounds i8, ptr %_6, i64 8
  store ptr %slot.1, ptr %14, align 8
  br label %bb17

bb17:                                             ; preds = %bb15, %bb16
  %15 = load ptr, ptr %_6, align 8
  %16 = getelementptr inbounds i8, ptr %_6, i64 8
  %17 = load ptr, ptr %16, align 8
  %18 = ptrtoint ptr %15 to i64
  %19 = icmp eq i64 %18, 0
  %_10 = select i1 %19, i64 0, i64 1
  %20 = trunc nuw i64 %_10 to i1
  br i1 %20, label %bb4, label %bb7

bb4:                                              ; preds = %bb17
; invoke <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_fmt
  %21 = invoke ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_fmtCs5DZneFRTMCb_4main(ptr %_11, ptr @alloc_58f213f5b48e0bea76ba0b429606a6b5, ptr inttoptr (i64 125 to ptr))
          to label %bb5 unwind label %cleanup

bb7:                                              ; preds = %bb17
; call core::ptr::drop_glue::<core::result::Result<(), alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_6)
  %22 = load ptr, ptr %self, align 8
  %23 = ptrtoint ptr %22 to i64
  %24 = icmp eq i64 %23, 0
  %_16 = select i1 %24, i64 0, i64 1
  %25 = trunc nuw i64 %_16 to i1
  br i1 %25, label %bb9, label %bb11

bb12:                                             ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::result::Result<(), alloc::boxed::Box<dyn core::any::Any + core::marker::Send>>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuINtNtCs5SeityxpVkl_5alloc5boxed3BoxDNtNtB4_3any3AnyNtNtB4_6marker4SendEL_EEECs5DZneFRTMCb_4main(ptr align 8 %_6) #23
          to label %bb13 unwind label %terminate

cleanup:                                          ; preds = %bb6, %bb5, %bb4
  %26 = landingpad { ptr, i32 }
          cleanup
  %27 = extractvalue { ptr, i32 } %26, 0
  %28 = extractvalue { ptr, i32 } %26, 1
  store ptr %27, ptr %0, align 8
  %29 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %28, ptr %29, align 8
  br label %bb12

bb5:                                              ; preds = %bb4
  store ptr %21, ptr %_12, align 8
; invoke core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECs5DZneFRTMCb_4main(ptr align 8 %_12)
          to label %bb6 unwind label %cleanup

bb6:                                              ; preds = %bb5
; invoke std::process::abort
  invoke void @_RNvNtCs6dJFaLZZr4u_3std7process5abort() #26
          to label %unreachable unwind label %cleanup

unreachable:                                      ; preds = %bb6
  unreachable

terminate:                                        ; preds = %bb12
  %30 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb13:                                             ; preds = %bb12
  %31 = load ptr, ptr %0, align 8
  %32 = getelementptr inbounds i8, ptr %0, i64 8
  %33 = load i32, ptr %32, align 8
  %34 = insertvalue { ptr, i32 } poison, ptr %31, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35

bb9:                                              ; preds = %bb7
  %_37 = load ptr, ptr %self, align 8
  %_19 = getelementptr inbounds i8, ptr %_37, i64 16
  %36 = load i8, ptr %unhandled_panic, align 1
  %37 = trunc nuw i8 %36 to i1
; call <std::thread::scoped::ScopeData>::decrement_num_running_threads
  call void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29decrement_num_running_threads(ptr align 8 %_19, i1 zeroext %37)
  br label %bb11

bb11:                                             ; preds = %bb9, %bb7
  ret void

bb18:                                             ; No predecessors!
  unreachable
}

; <alloc::alloc::Global as core::alloc::Allocator>::deallocate
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCs5DZneFRTMCb_4main(ptr %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #1 !guid !194 {
start:
  %0 = icmp eq i64 %layout.1, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %bb1, %start
  ret void

bb1:                                              ; preds = %start
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr %ptr, i64 %layout.1, i64 %layout.0) #25
  br label %bb2
}

; <core::io::error::repr::Repr as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !195 {
start:
  %_2 = alloca [16 x i8], align 8
  %_3 = load ptr, ptr %self, align 8
; call core::io::error::repr::decode_repr::<core::io::error::CustomOwner, <core::io::error::repr::Repr as core::ops::drop::Drop>::drop::{closure#0}>
  call void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECs5DZneFRTMCb_4main(ptr sret([16 x i8]) align 8 %_2, ptr %_3)
; call core::ptr::drop_glue::<core::io::error::ErrorData<core::io::error::CustomOwner>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtB4_2io5error9ErrorDataNtBE_11CustomOwnerEECs5DZneFRTMCb_4main(ptr align 8 %_2)
  ret void
}

; <alloc::raw_vec::RawVec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB1c_6marker4SendEL_EENtNtB1a_4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #0 !guid !196 {
start:
; call <alloc::raw_vec::RawVecInner>::deallocate
  call void @_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsiZc4kTrBQRD_5gimli(ptr align 8 %self, i64 8, i64 16)
  ret void
}

; <alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtBP_6marker4SendEL_ENtNtBN_4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !197 {
start:
  %ptr.0 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %ptr.1 = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %ptr.1, i64 8
  %size = load i64, ptr %1, align 8, !invariant.load !93
  %2 = getelementptr inbounds i8, ptr %ptr.1, i64 16
  %3 = load i64, ptr %2, align 8, !invariant.load !93
  %4 = getelementptr inbounds i8, ptr %ptr.1, i64 8
  %5 = load i64, ptr %4, align 8, !invariant.load !93
  %6 = getelementptr inbounds i8, ptr %ptr.1, i64 16
  %align = load i64, ptr %6, align 8, !invariant.load !93
  br label %bb6

bb6:                                              ; preds = %start
; call <core::mem::alignment::Alignment>::new_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 %align, ptr align 8 @alloc_36393010b8cf9b5eb6bfd9d184cd4568) #25
  br label %bb7

bb7:                                              ; preds = %bb6
  br label %bb8

bb8:                                              ; preds = %bb7
; call <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 %size, i64 %align, ptr align 8 @alloc_ea0a7407f7811b555b2c623eacc92a18) #25
  br label %bb9

bb9:                                              ; preds = %bb8
  %7 = icmp eq i64 %size, 0
  br i1 %7, label %bb3, label %bb1

bb3:                                              ; preds = %bb1, %bb9
  ret void

bb1:                                              ; preds = %bb9
  %_7 = getelementptr inbounds i8, ptr %self, i64 16
; call <alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCs5DZneFRTMCb_4main(ptr %_7, ptr %ptr.0, i64 %align, i64 %size)
  br label %bb3
}

; <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs8_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtNtBM_3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !198 {
start:
  %ptr.0 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %ptr.1 = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %ptr.1, i64 8
  %size = load i64, ptr %1, align 8, !invariant.load !93
  %2 = getelementptr inbounds i8, ptr %ptr.1, i64 16
  %3 = load i64, ptr %2, align 8, !invariant.load !93
  %4 = getelementptr inbounds i8, ptr %ptr.1, i64 8
  %5 = load i64, ptr %4, align 8, !invariant.load !93
  %6 = getelementptr inbounds i8, ptr %ptr.1, i64 16
  %align = load i64, ptr %6, align 8, !invariant.load !93
  br label %bb6

bb6:                                              ; preds = %start
; call <core::mem::alignment::Alignment>::new_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 %align, ptr align 8 @alloc_36393010b8cf9b5eb6bfd9d184cd4568) #25
  br label %bb7

bb7:                                              ; preds = %bb6
  br label %bb8

bb8:                                              ; preds = %bb7
; call <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 %size, i64 %align, ptr align 8 @alloc_ea0a7407f7811b555b2c623eacc92a18) #25
  br label %bb9

bb9:                                              ; preds = %bb8
  %7 = icmp eq i64 %size, 0
  br i1 %7, label %bb3, label %bb1

bb3:                                              ; preds = %bb1, %bb9
  ret void

bb1:                                              ; preds = %bb9
  %_7 = getelementptr inbounds i8, ptr %self, i64 16
; call <alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCs5DZneFRTMCb_4main(ptr %_7, ptr %ptr.0, i64 %align, i64 %size)
  br label %bb3
}

; <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !199 {
start:
  %_10 = load ptr, ptr %self, align 8
  %_2 = atomicrmw sub ptr %_10, i64 1 release, align 8
  %0 = icmp eq i64 %_2, 1
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
; call core::sync::atomic::fence
  call void @_RNvNtNtCsiNekjdl96nZ_4core4sync6atomic5fenceCs5DZneFRTMCb_4main(i8 2)
; call <alloc::sync::Arc<std::thread::lifecycle::Packet<usize>>>::drop_slow
  call void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjEE9drop_slowCs5DZneFRTMCb_4main(ptr align 8 %self)
  br label %bb4

bb1:                                              ; preds = %start
  br label %bb4

bb4:                                              ; preds = %bb1, %bb2
  ret void
}

; <alloc::sync::Arc<std::thread::scoped::ScopeData> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !200 {
start:
  %_10 = load ptr, ptr %self, align 8
  %_2 = atomicrmw sub ptr %_10, i64 1 release, align 8
  %0 = icmp eq i64 %_2, 1
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
; call core::sync::atomic::fence
  call void @_RNvNtNtCsiNekjdl96nZ_4core4sync6atomic5fenceCs5DZneFRTMCb_4main(i8 2)
; call <alloc::sync::Arc<std::thread::scoped::ScopeData>>::drop_slow
  call void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataE9drop_slowCs5DZneFRTMCb_4main(ptr align 8 %self)
  br label %bb4

bb1:                                              ; preds = %start
  br label %bb4

bb4:                                              ; preds = %bb1, %bb2
  ret void
}

; <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !201 {
start:
  %_10 = load ptr, ptr %self, align 8
  %_2 = atomicrmw sub ptr %_10, i64 1 release, align 8
  %0 = icmp eq i64 %_2, 1
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
; call core::sync::atomic::fence
  call void @_RNvNtNtCsiNekjdl96nZ_4core4sync6atomic5fenceCs5DZneFRTMCb_4main(i8 2)
; call <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
  call void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr align 8 %self)
  br label %bb4

bb1:                                              ; preds = %start
  br label %bb4

bb4:                                              ; preds = %bb1, %bb2
  ret void
}

; <alloc::sync::Arc<std::thread::spawnhook::SpawnHook> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXsE_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !202 {
start:
  %_10 = load ptr, ptr %self, align 8
  %_2 = atomicrmw sub ptr %_10, i64 1 release, align 8
  %0 = icmp eq i64 %_2, 1
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
; call core::sync::atomic::fence
  call void @_RNvNtNtCsiNekjdl96nZ_4core4sync6atomic5fenceCs5DZneFRTMCb_4main(i8 2)
; call <alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>::drop_slow
  call void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookE9drop_slowBM_(ptr align 8 %self)
  br label %bb4

bb1:                                              ; preds = %start
  br label %bb4

bb4:                                              ; preds = %bb1, %bb2
  ret void
}

; <alloc::sync::Weak<std::thread::lifecycle::Packet<usize>, &alloc::alloc::Global> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakINtNtNtCs6dJFaLZZr4u_3std6thread9lifecycle6PacketjERNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #0 !guid !203 {
start:
  %_2 = alloca [16 x i8], align 8
  %self1 = load ptr, ptr %self, align 8
  %_21 = ptrtoint ptr %self1 to i64
  %_16 = icmp eq i64 %_21, -1
  br i1 %_16, label %bb7, label %bb8

bb8:                                              ; preds = %start
  %_20 = getelementptr inbounds i8, ptr %self1, i64 8
  store ptr %_20, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr %self1, ptr %0, align 8
  %inner = load ptr, ptr %_2, align 8
  %1 = getelementptr inbounds i8, ptr %_2, i64 8
  %inner2 = load ptr, ptr %1, align 8
  %_3 = atomicrmw sub ptr %inner, i64 1 release, align 8
  %2 = icmp eq i64 %_3, 1
  br i1 %2, label %bb1, label %bb4

bb7:                                              ; preds = %start
  br label %bb6

bb1:                                              ; preds = %bb8
; call core::sync::atomic::fence
  call void @_RNvNtNtCsiNekjdl96nZ_4core4sync6atomic5fenceCs5DZneFRTMCb_4main(i8 2)
  %_8 = getelementptr inbounds i8, ptr %self, i64 8
  %self3 = load ptr, ptr %self, align 8
  %self4 = load ptr, ptr %self, align 8
  br label %bb12

bb4:                                              ; preds = %bb8
  br label %bb5

bb12:                                             ; preds = %bb1
; call <core::mem::alignment::Alignment>::new_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 8, ptr align 8 @alloc_36393010b8cf9b5eb6bfd9d184cd4568) #25
  br label %bb13

bb13:                                             ; preds = %bb12
  br label %bb14

bb14:                                             ; preds = %bb13
; call <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 48, i64 8, ptr align 8 @alloc_ea0a7407f7811b555b2c623eacc92a18) #25
  br label %bb15

bb15:                                             ; preds = %bb14
; call <&alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs0_NtCsiNekjdl96nZ_4core5allocRNtNtCs5SeityxpVkl_5alloc5alloc6GlobalNtB5_9Allocator10deallocateCs5DZneFRTMCb_4main(ptr align 8 %_8, ptr %self3, i64 8, i64 48)
  br label %bb5

bb5:                                              ; preds = %bb4, %bb15
  br label %bb6

bb6:                                              ; preds = %bb7, %bb5
  ret void
}

; <alloc::sync::Weak<std::thread::scoped::ScopeData, &alloc::alloc::Global> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXsO_NtCs5SeityxpVkl_5alloc4syncINtB5_4WeakNtNtNtCs6dJFaLZZr4u_3std6thread6scoped9ScopeDataRNtNtB7_5alloc6GlobalENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #0 !guid !204 {
start:
  %_2 = alloca [16 x i8], align 8
  %self1 = load ptr, ptr %self, align 8
  %_21 = ptrtoint ptr %self1 to i64
  %_16 = icmp eq i64 %_21, -1
  br i1 %_16, label %bb7, label %bb8

bb8:                                              ; preds = %start
  %_20 = getelementptr inbounds i8, ptr %self1, i64 8
  store ptr %_20, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr %self1, ptr %0, align 8
  %inner = load ptr, ptr %_2, align 8
  %1 = getelementptr inbounds i8, ptr %_2, i64 8
  %inner2 = load ptr, ptr %1, align 8
  %_3 = atomicrmw sub ptr %inner, i64 1 release, align 8
  %2 = icmp eq i64 %_3, 1
  br i1 %2, label %bb1, label %bb4

bb7:                                              ; preds = %start
  br label %bb6

bb1:                                              ; preds = %bb8
; call core::sync::atomic::fence
  call void @_RNvNtNtCsiNekjdl96nZ_4core4sync6atomic5fenceCs5DZneFRTMCb_4main(i8 2)
  %_8 = getelementptr inbounds i8, ptr %self, i64 8
  %self3 = load ptr, ptr %self, align 8
  %self4 = load ptr, ptr %self, align 8
  br label %bb12

bb4:                                              ; preds = %bb8
  br label %bb5

bb12:                                             ; preds = %bb1
; call <core::mem::alignment::Alignment>::new_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core3mem9alignmentNtB4_9Alignment13new_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 8, ptr align 8 @alloc_36393010b8cf9b5eb6bfd9d184cd4568) #25
  br label %bb13

bb13:                                             ; preds = %bb12
  br label %bb14

bb14:                                             ; preds = %bb13
; call <core::alloc::layout::Layout>::from_size_alignment_unchecked::precondition_check
  call void @_RNvNvMNtNtCsiNekjdl96nZ_4core5alloc6layoutNtB4_6Layout29from_size_alignment_unchecked18precondition_checkCs5DZneFRTMCb_4main(i64 40, i64 8, ptr align 8 @alloc_ea0a7407f7811b555b2c623eacc92a18) #25
  br label %bb15

bb15:                                             ; preds = %bb14
; call <&alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs0_NtCsiNekjdl96nZ_4core5allocRNtNtCs5SeityxpVkl_5alloc5alloc6GlobalNtB5_9Allocator10deallocateCs5DZneFRTMCb_4main(ptr align 8 %_8, ptr %self3, i64 8, i64 40)
  br label %bb5

bb5:                                              ; preds = %bb4, %bb15
  br label %bb6

bb6:                                              ; preds = %bb7, %bb5
  ret void
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCs5DZneFRTMCb_4main() unnamed_addr #1 !guid !205 {
start:
  ret i8 0
}

; <str as core::convert::AsRef<std::ffi::os_str::OsStr>>::as_ref
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvXsU_NtNtCs6dJFaLZZr4u_3std3ffi6os_streINtNtCsiNekjdl96nZ_4core7convert5AsRefNtB5_5OsStrE6as_refCs5DZneFRTMCb_4main(ptr %self.0, i64 %self.1) unnamed_addr #1 !guid !206 {
start:
  %0 = insertvalue { ptr, i64 } poison, ptr %self.0, 0
  %1 = insertvalue { ptr, i64 } %0, i64 %self.1, 1
  ret { ptr, i64 } %1
}

; <&mut core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write::write_fmt::SpecWriteFmt>::spec_write_fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXs_NvNtNtCsiNekjdl96nZ_4core3fmt5Write9write_fmtQINtNvNtNtBa_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtB4_12SpecWriteFmt14spec_write_fmtCs5DZneFRTMCb_4main(ptr align 8 %self, ptr %0, ptr %1) unnamed_addr #1 !guid !207 {
start:
  %_3 = alloca [16 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %args = alloca [16 x i8], align 8
  store ptr %0, ptr %args, align 8
  %2 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %1, ptr %2, align 8
; call <core::fmt::Arguments>::as_statically_known_str
  %3 = call { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCs5DZneFRTMCb_4main(ptr align 8 %args)
  %4 = extractvalue { ptr, i64 } %3, 0
  %5 = extractvalue { ptr, i64 } %3, 1
  store ptr %4, ptr %_3, align 8
  %6 = getelementptr inbounds i8, ptr %_3, i64 8
  store i64 %5, ptr %6, align 8
  %7 = load ptr, ptr %_3, align 8
  %8 = getelementptr inbounds i8, ptr %_3, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = ptrtoint ptr %7 to i64
  %11 = icmp eq i64 %10, 0
  %_5 = select i1 %11, i64 0, i64 1
  %12 = trunc nuw i64 %_5 to i1
  br i1 %12, label %bb2, label %bb4

bb2:                                              ; preds = %start
  %s.0 = load ptr, ptr %_3, align 8
  %13 = getelementptr inbounds i8, ptr %_3, i64 8
  %s.1 = load i64, ptr %13, align 8
; call <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_str
  %14 = call zeroext i1 @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCs5DZneFRTMCb_4main(ptr align 8 %self, ptr %s.0, i64 %s.1)
  %15 = zext i1 %14 to i8
  store i8 %15, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %start
  %16 = load ptr, ptr %args, align 8
  %17 = getelementptr inbounds i8, ptr %args, i64 8
  %18 = load ptr, ptr %17, align 8
; call core::fmt::write
  %19 = call zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr %self, ptr align 8 @vtable.2, ptr %16, ptr %18)
  %20 = zext i1 %19 to i8
  store i8 %20, ptr %_0, align 1
  br label %bb6

bb6:                                              ; preds = %bb4, %bb2
  %21 = load i8, ptr %_0, align 1
  %22 = trunc nuw i8 %21 to i1
  ret i1 %22

bb7:                                              ; No predecessors!
  unreachable
}

; <core::panic::unwind_safe::AssertUnwindSafe<std::thread::lifecycle::spawn_unchecked<main::main::{closure#0}, usize>::{closure#1}::{closure#0}> as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvXsl_NtNtCsiNekjdl96nZ_4core5panic11unwind_safeINtB5_16AssertUnwindSafeNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00EINtNtNtB9_3ops8function6FnOnceuE9call_onceB2e_(ptr align 8 %self) unnamed_addr #1 !guid !208 {
start:
  %_3 = alloca [48 x i8], align 8
  %_2 = alloca [0 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3, ptr align 8 %self, i64 48, i1 false)
; call std::thread::lifecycle::spawn_unchecked::<main::main::{closure#0}, usize>::{closure#1}::{closure#0}
  %_0 = call i64 @_RNCNCINvNtNtCs6dJFaLZZr4u_3std6thread9lifecycle15spawn_uncheckedNCNvCs5DZneFRTMCb_4main4main0jEs_00B14_(ptr align 8 %_3)
  ret i64 %_0
}

; <core::panic::unwind_safe::AssertUnwindSafe<<std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0}> as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXsl_NtNtCsiNekjdl96nZ_4core5panic11unwind_safeINtB5_16AssertUnwindSafeNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB1h_6PacketjENtNtNtB9_3ops4drop4Drop4drop0EINtNtB2e_8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #1 !guid !209 {
start:
  %_2 = alloca [0 x i8], align 1
; call <<std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtBa_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0INtNtB16_8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr align 8 %self)
  ret void
}

; <alloc::boxed::Box<dyn core::any::Any + core::marker::Send> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXsn_NtCs5SeityxpVkl_5alloc5boxedINtB5_3BoxDNtNtCsiNekjdl96nZ_4core3any3AnyNtNtBM_6marker4SendEL_ENtNtBM_3fmt5Debug3fmtCs5DZneFRTMCb_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #0 !guid !210 {
start:
  %_5.0 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_5.1 = load ptr, ptr %0, align 8
; call <dyn core::any::Any + core::marker::Send as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXs0_NtCsiNekjdl96nZ_4core3anyDNtB5_3AnyNtNtB7_6marker4SendEL_NtNtB7_3fmt5Debug3fmt(ptr %_5.0, ptr align 8 %_5.1, ptr align 8 %f)
  ret i1 %_0
}

; <alloc::vec::Vec<alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VecINtNtB7_5boxed3BoxDINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuEp6OutputuNtNtB15_6marker4SendEL_EENtNtB13_4drop4Drop4dropCs5DZneFRTMCb_4main(ptr align 8 %self) unnamed_addr #0 !guid !211 {
start:
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_5 = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %self, i64 16
  %len = load i64, ptr %1, align 8
; call core::ptr::drop_glue::<[alloc::boxed::Box<dyn core::ops::function::FnOnce<(), Output = ()> + core::marker::Send>]>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueSINtNtCs5SeityxpVkl_5alloc5boxed3BoxDINtNtNtB4_3ops8function6FnOnceuEp6OutputuNtNtB4_6marker4SendEL_EECs5DZneFRTMCb_4main(ptr align 8 %_5, i64 %len)
  ret void
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr %_1) unnamed_addr #1 !guid !212 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_char
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write10write_charCs5DZneFRTMCb_4main(ptr align 8 %self, i32 %c) unnamed_addr #0 !guid !213 {
start:
  %_6 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %_6, i8 0, i64 4, i1 false)
; call core::char::methods::encode_utf8_raw
  %0 = call { ptr, i64 } @_RNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_rawCs5DZneFRTMCb_4main(i32 %c, ptr %_6, i64 4)
  %v.0 = extractvalue { ptr, i64 } %0, 0
  %v.1 = extractvalue { ptr, i64 } %0, 1
; call <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_str
  %_0 = call zeroext i1 @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCs5DZneFRTMCb_4main(ptr align 8 %self, ptr %v.0, i64 %v.1)
  ret i1 %_0
}

; <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write9write_fmtCs5DZneFRTMCb_4main(ptr align 8 %self, ptr %args.0, ptr %args.1) unnamed_addr #0 !guid !214 {
start:
; call <&mut core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write::write_fmt::SpecWriteFmt>::spec_write_fmt
  %_0 = call zeroext i1 @_RNvXs_NvNtNtCsiNekjdl96nZ_4core3fmt5Write9write_fmtQINtNvNtNtBa_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtB4_12SpecWriteFmt14spec_write_fmtCs5DZneFRTMCb_4main(ptr align 8 %self, ptr %args.0, ptr %args.1)
  ret i1 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !215 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0Cs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <<std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtBa_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0INtNtB16_8function6FnOnceuE9call_onceCs5DZneFRTMCb_4main(ptr align 8 %0) unnamed_addr #1 personality ptr @rust_eh_personality !guid !216 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call <std::thread::lifecycle::Packet<usize> as core::ops::drop::Drop>::drop::{closure#0}
  call void @_RNCNvXs0_NtNtCs6dJFaLZZr4u_3std6thread9lifecycleINtB7_6PacketjENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop0Cs5DZneFRTMCb_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret void

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_all
; Function Attrs: nonlazybind uwtable
define internal ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCs5DZneFRTMCb_4main(ptr %self, ptr %0, i64 %1) unnamed_addr #0 personality ptr @rust_eh_personality !guid !217 {
start:
  %2 = alloca [16 x i8], align 8
  %_5 = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 8
  %buf = alloca [16 x i8], align 8
  store ptr %0, ptr %buf, align 8
  %3 = getelementptr inbounds i8, ptr %buf, i64 8
  store i64 %1, ptr %3, align 8
  br label %bb1

bb1:                                              ; preds = %bb13, %start
  %self.0 = load ptr, ptr %buf, align 8
  %4 = getelementptr inbounds i8, ptr %buf, i64 8
  %self.1 = load i64, ptr %4, align 8
  %_3 = icmp eq i64 %self.1, 0
  br i1 %_3, label %bb2, label %bb3

bb3:                                              ; preds = %bb1
  %_6.0 = load ptr, ptr %buf, align 8
  %5 = getelementptr inbounds i8, ptr %buf, i64 8
  %_6.1 = load i64, ptr %5, align 8
; call <std::sys::stdio::unix::Stderr as core::io::write::Write>::write
  %6 = call { i64, ptr } @_RNvXs3_NtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unixNtB5_6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write5write(ptr %self, ptr %_6.0, i64 %_6.1)
  %7 = extractvalue { i64, ptr } %6, 0
  %8 = extractvalue { i64, ptr } %6, 1
  store i64 %7, ptr %_5, align 8
  %9 = getelementptr inbounds i8, ptr %_5, i64 8
  store ptr %8, ptr %9, align 8
  %_7 = load i64, ptr %_5, align 8
  %10 = getelementptr inbounds i8, ptr %_5, i64 8
  %11 = load ptr, ptr %10, align 8
  %12 = trunc nuw i64 %_7 to i1
  br i1 %12, label %bb7, label %bb6

bb2:                                              ; preds = %bb1
  store ptr null, ptr %_0, align 8
  br label %bb15

bb7:                                              ; preds = %bb3
  %e = getelementptr inbounds i8, ptr %_5, i64 8
; invoke <core::io::error::Error>::is_interrupted
  %_11 = invoke zeroext i1 @_RNvMs1_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_5Error14is_interruptedCs5DZneFRTMCb_4main(ptr align 8 %e)
          to label %bb10 unwind label %cleanup

bb6:                                              ; preds = %bb3
  %13 = getelementptr inbounds i8, ptr %_5, i64 8
  %14 = load i64, ptr %13, align 8
  %15 = icmp eq i64 %14, 0
  br i1 %15, label %bb9, label %bb8

bb9:                                              ; preds = %bb6
  store ptr @alloc_0c6bd0c1dc63d8d7fb1eb0c800f5dec2, ptr %_0, align 8
  br label %bb14

bb8:                                              ; preds = %bb6
  %16 = getelementptr inbounds i8, ptr %_5, i64 8
  %n = load i64, ptr %16, align 8
  %17 = load ptr, ptr %buf, align 8
  %18 = getelementptr inbounds i8, ptr %buf, i64 8
  %_17 = load i64, ptr %18, align 8
  %_16 = icmp ugt i64 %n, %_17
  br i1 %_16, label %bb21, label %bb22

bb14:                                             ; preds = %bb12, %bb9
  br label %bb15

bb22:                                             ; preds = %bb8
  %new_len = sub nuw i64 %_17, %n
  %_21.0 = load ptr, ptr %buf, align 8
  %19 = getelementptr inbounds i8, ptr %buf, i64 8
  %_21.1 = load i64, ptr %19, align 8
  %_23 = getelementptr inbounds nuw i8, ptr %_21.0, i64 %n
  store ptr %_23, ptr %buf, align 8
  %20 = getelementptr inbounds i8, ptr %buf, i64 8
  store i64 %new_len, ptr %20, align 8
  br label %bb18

bb21:                                             ; preds = %bb8
; invoke core::slice::index::slice_index_fail
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64 %n, i64 %_17, i64 %_17, ptr align 8 @alloc_3b9a6259ff3c24aa4a5f2754aa856522) #26
          to label %unreachable unwind label %cleanup

bb18:                                             ; preds = %bb11, %bb22
  %_13 = load i64, ptr %_5, align 8
  %21 = getelementptr inbounds i8, ptr %_5, i64 8
  %22 = load ptr, ptr %21, align 8
  %23 = trunc nuw i64 %_13 to i1
  br i1 %23, label %bb17, label %bb13

bb20:                                             ; preds = %cleanup
  %_14 = load i64, ptr %_5, align 8
  %24 = getelementptr inbounds i8, ptr %_5, i64 8
  %25 = load ptr, ptr %24, align 8
  %26 = icmp eq i64 %_14, 1
  br i1 %26, label %bb19, label %bb16

cleanup:                                          ; preds = %bb7, %bb21
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  %29 = extractvalue { ptr, i32 } %27, 1
  store ptr %28, ptr %2, align 8
  %30 = getelementptr inbounds i8, ptr %2, i64 8
  store i32 %29, ptr %30, align 8
  br label %bb20

unreachable:                                      ; preds = %bb21
  unreachable

bb10:                                             ; preds = %bb7
  br i1 %_11, label %bb11, label %bb12

bb12:                                             ; preds = %bb10
  %31 = getelementptr inbounds i8, ptr %_5, i64 8
  %e1 = load ptr, ptr %31, align 8
  store ptr %e1, ptr %_0, align 8
  br label %bb14

bb11:                                             ; preds = %bb10
  br label %bb18

bb15:                                             ; preds = %bb2, %bb14
  %32 = load ptr, ptr %_0, align 8
  ret ptr %32

bb17:                                             ; preds = %bb18
  %33 = getelementptr inbounds i8, ptr %_5, i64 8
; call core::ptr::drop_glue::<core::io::error::Error>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECs5DZneFRTMCb_4main(ptr align 8 %33)
  br label %bb13

bb13:                                             ; preds = %bb17, %bb18
  br label %bb1

bb19:                                             ; preds = %bb20
  %34 = getelementptr inbounds i8, ptr %_5, i64 8
; invoke core::ptr::drop_glue::<core::io::error::Error>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECs5DZneFRTMCb_4main(ptr align 8 %34) #23
          to label %bb16 unwind label %terminate

bb16:                                             ; preds = %bb19, %bb20
  %35 = load ptr, ptr %2, align 8
  %36 = getelementptr inbounds i8, ptr %2, i64 8
  %37 = load i32, ptr %36, align 8
  %38 = insertvalue { ptr, i32 } poison, ptr %35, 0
  %39 = insertvalue { ptr, i32 } %38, i32 %37, 1
  resume { ptr, i32 } %39

terminate:                                        ; preds = %bb19
  %40 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #24
  unreachable

bb5:                                              ; No predecessors!
  unreachable
}

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_fmt
; Function Attrs: nonlazybind uwtable
define internal ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_fmtCs5DZneFRTMCb_4main(ptr %self, ptr %0, ptr %1) unnamed_addr #0 !guid !218 {
start:
  %_3 = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 8
  %args = alloca [16 x i8], align 8
  store ptr %0, ptr %args, align 8
  %2 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %1, ptr %2, align 8
; call <core::fmt::Arguments>::as_statically_known_str
  %3 = call { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCs5DZneFRTMCb_4main(ptr align 8 %args)
  %4 = extractvalue { ptr, i64 } %3, 0
  %5 = extractvalue { ptr, i64 } %3, 1
  store ptr %4, ptr %_3, align 8
  %6 = getelementptr inbounds i8, ptr %_3, i64 8
  store i64 %5, ptr %6, align 8
  %7 = load ptr, ptr %_3, align 8
  %8 = getelementptr inbounds i8, ptr %_3, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = ptrtoint ptr %7 to i64
  %11 = icmp eq i64 %10, 0
  %_5 = select i1 %11, i64 0, i64 1
  %12 = trunc nuw i64 %_5 to i1
  br i1 %12, label %bb2, label %bb4

bb2:                                              ; preds = %start
  %s.0 = load ptr, ptr %_3, align 8
  %13 = getelementptr inbounds i8, ptr %_3, i64 8
  %s.1 = load i64, ptr %13, align 8
; call <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_all
  %14 = call ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCs5DZneFRTMCb_4main(ptr %self, ptr %s.0, i64 %s.1)
  store ptr %14, ptr %_0, align 8
  br label %bb5

bb4:                                              ; preds = %start
  %15 = load ptr, ptr %args, align 8
  %16 = getelementptr inbounds i8, ptr %args, i64 8
  %17 = load ptr, ptr %16, align 8
; call core::io::write::default_write_fmt::<std::sys::stdio::unix::Stderr>
  %18 = call ptr @_RINvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrECs5DZneFRTMCb_4main(ptr %self, ptr %15, ptr %17)
  store ptr %18, ptr %_0, align 8
  br label %bb5

bb5:                                              ; preds = %bb4, %bb2
  %19 = load ptr, ptr %_0, align 8
  ret ptr %19

bb6:                                              ; No predecessors!
  unreachable
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local { ptr, i64 } @pick_greeting(i64 %i) unnamed_addr #3 !guid !219 {
start:
  %_3 = and i64 %i, 1
  %_4 = icmp ult i64 %_3, 2
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw { ptr, i64 }, ptr @_RNvCs5DZneFRTMCb_4main9GREETINGS, i64 %_3
  %_0.0 = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %0, i64 8
  %_0.1 = load i64, ptr %1, align 8
  %2 = insertvalue { ptr, i64 } poison, ptr %_0.0, 0
  %3 = insertvalue { ptr, i64 } %2, i64 %_0.1, 1
  ret { ptr, i64 } %3

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %_3, i64 2, ptr align 8 @alloc_9893aa3e53777b860df8e2deaa7e1d71) #26
  unreachable
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; <&str as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs1i_NtCsiNekjdl96nZ_4core3fmtReNtB6_7Display3fmtCsf3RRM65UiN6_14rustc_demangle(ptr align 8, ptr align 8) unnamed_addr #0

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #0

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #0

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; std::sys::env::unix::getenv
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys3env4unix6getenv(ptr sret([24 x i8]) align 8, ptr, i64) unnamed_addr #0

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #8

; <alloc::vec::Vec<u8> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXsp_NtCs5SeityxpVkl_5alloc3vecINtB5_3VechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8) unnamed_addr #0

; <alloc::raw_vec::RawVec<u8> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXs4_NtCs5SeityxpVkl_5alloc7raw_vecINtB5_6RawVechENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiZc4kTrBQRD_5gimli(ptr align 8) unnamed_addr #0

; <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr align 8) unnamed_addr #0

; <std::thread::spawnhook::SpawnHooks as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXNtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB2_10SpawnHooksNtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4drop(ptr align 8) unnamed_addr #0

; <std::thread::id::ThreadId>::new
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvMNtNtCs6dJFaLZZr4u_3std6thread2idNtB2_8ThreadId3new() unnamed_addr #0

; <std::thread::thread::Thread>::new
; Function Attrs: nonlazybind uwtable
declare ptr @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread6threadNtB4_6Thread3new(i64, ptr align 8) unnamed_addr #0

; std::thread::spawnhook::run_spawn_hooks
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std6thread9spawnhook15run_spawn_hooks(ptr sret([32 x i8]) align 8, ptr align 8) unnamed_addr #0

; <std::thread::scoped::ScopeData>::increment_num_running_threads
; Function Attrs: nonlazybind uwtable
declare void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29increment_num_running_threads(ptr align 8) unnamed_addr #0

; <std::sys::thread::unix::Thread>::new
; Function Attrs: nonlazybind uwtable
declare { i64, ptr } @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread3new(i64, ptr align 8) unnamed_addr #0

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #9

; core::fmt::write
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr, ptr align 8, ptr, ptr) unnamed_addr #0

; core::panicking::panic_fmt
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr, ptr, ptr align 8) unnamed_addr #10

; core::panicking::panic
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking5panic(ptr, i64, ptr align 8) unnamed_addr #10

; std::panicking::catch_unwind::cleanup
; Function Attrs: cold minsize nonlazybind optsize uwtable
declare { ptr, ptr } @_RNvNvNtCs6dJFaLZZr4u_3std9panicking12catch_unwind7cleanup(ptr) unnamed_addr #11

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() unnamed_addr #8

; Function Attrs: nonlazybind
define internal zeroext i1 @__rust_try(ptr %0, ptr %1, ptr %2) unnamed_addr #12 personality ptr @rust_eh_personality !guid !220 {
entry-block:
  invoke void %0(ptr %1)
          to label %then unwind label %catch

then:                                             ; preds = %entry-block
  ret i1 false

catch:                                            ; preds = %entry-block
  %3 = landingpad { ptr, i32 }
          catch ptr null
  %4 = extractvalue { ptr, i32 } %3, 0
  call void %2(ptr %1, ptr %4)
  ret i1 true
}

; core::str::converts::from_utf8
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core3str8converts9from_utf8(ptr sret([24 x i8]) align 8, ptr, i64) unnamed_addr #0

; <std::thread::spawnhook::ChildSpawnHooks>::inherit_and_run
; Function Attrs: nonlazybind uwtable
declare void @_RNvMs_NtNtCs6dJFaLZZr4u_3std6thread9spawnhookNtB4_15ChildSpawnHooks15inherit_and_run(ptr align 8) unnamed_addr #0

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #0

; <core::io::error::Error as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXNtNtCsiNekjdl96nZ_4core2io5errorNtB2_5ErrorNtNtB6_3fmt5Debug3fmt(ptr align 8, ptr align 8) unnamed_addr #0

; core::result::unwrap_failed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core6result13unwrap_failed(ptr, i64, ptr, ptr align 8, ptr align 8) unnamed_addr #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #13

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #2

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64, i64 allocalign) unnamed_addr #14

; __rustc::__rust_alloc_zeroed
; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #15

; <std::sys::thread::unix::Thread>::join
; Function Attrs: nonlazybind uwtable
declare void @_RNvMs0_NtNtNtCs6dJFaLZZr4u_3std3sys6thread4unixNtB5_6Thread4join(i64) unnamed_addr #0

; core::option::expect_failed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core6option13expect_failed(ptr, i64, ptr align 8) unnamed_addr #10

; core::option::unwrap_failed
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core6option13unwrap_failed(ptr align 8) unnamed_addr #10

; core::io::error::os_functions::get_os_functions
; Function Attrs: nonlazybind uwtable
declare align 8 ptr @_RNvNtNtNtCsiNekjdl96nZ_4core2io5error12os_functions16get_os_functions() unnamed_addr #0

; Function Attrs: convergent nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.is.constant.i1(i1) #16

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #13

; core::num::from_ascii_bytes_radix_panic
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core3num28from_ascii_bytes_radix_panic(i32, ptr align 8) unnamed_addr #10

; alloc::alloc::handle_alloc_error
; Function Attrs: cold minsize noreturn nonlazybind optsize uwtable
declare void @_RNvNtCs5SeityxpVkl_5alloc5alloc18handle_alloc_error(i64, i64) unnamed_addr #17

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #18

; <u32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr align 4, ptr align 8) unnamed_addr #0

; std::process::abort
; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_RNvNtCs6dJFaLZZr4u_3std7process5abort() unnamed_addr #19

; <std::thread::scoped::ScopeData>::decrement_num_running_threads
; Function Attrs: nonlazybind uwtable
declare void @_RNvMNtNtCs6dJFaLZZr4u_3std6thread6scopedNtB2_9ScopeData29decrement_num_running_threads(ptr align 8, i1 zeroext) unnamed_addr #0

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr captures(address), i64, i64) unnamed_addr #20

; <alloc::raw_vec::RawVecInner>::deallocate
; Function Attrs: nonlazybind uwtable
declare void @_RNvMs6_NtCs5SeityxpVkl_5alloc7raw_vecNtB5_11RawVecInner10deallocateCsiZc4kTrBQRD_5gimli(ptr align 8, i64, i64) unnamed_addr #0

; <alloc::sync::Arc<std::thread::thread::Inner, std::alloc::System>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
declare void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread6thread5InnerNtNtBM_5alloc6SystemE9drop_slowBM_(ptr align 8) unnamed_addr #3

; <alloc::sync::Arc<std::thread::spawnhook::SpawnHook>>::drop_slow
; Function Attrs: noinline nonlazybind uwtable
declare void @_RNvMsn_NtCs5SeityxpVkl_5alloc4syncINtB5_3ArcNtNtNtCs6dJFaLZZr4u_3std6thread9spawnhook9SpawnHookE9drop_slowBM_(ptr align 8) unnamed_addr #3

; <dyn core::any::Any + core::marker::Send as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs0_NtCsiNekjdl96nZ_4core3anyDNtB5_3AnyNtNtB7_6marker4SendEL_NtNtB7_3fmt5Debug3fmt(ptr, ptr align 8, ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #21

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write
; Function Attrs: nonlazybind uwtable
declare { i64, ptr } @_RNvXs3_NtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unixNtB5_6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write5write(ptr, ptr, i64) unnamed_addr #0

; core::slice::index::slice_index_fail
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64, i64, i64, ptr align 8) unnamed_addr #10

; core::panicking::panic_bounds_check
; Function Attrs: cold minsize noinline noreturn nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64, i64, ptr align 8) unnamed_addr #22

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 !guid !221 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECs5DZneFRTMCb_4main(ptr @_RNvCs5DZneFRTMCb_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { inlinehint noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #10 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { cold minsize nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nonlazybind "target-cpu"="x86-64" }
attributes #13 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #15 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #16 = { convergent nocallback nofree nosync nounwind willreturn memory(none) }
attributes #17 = { cold minsize noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #18 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #19 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #20 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #21 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #22 = { cold minsize noinline noreturn nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #23 = { cold }
attributes #24 = { cold noreturn nounwind }
attributes #25 = { nounwind }
attributes #26 = { noreturn }
attributes #27 = { noreturn nounwind }

!llvm.module.flags = !{!80, !81, !82, !83}
!llvm.ident = !{!84}

!0 = !{i64 -7999358121404970502}
!1 = !{i64 4205360100665459797}
!2 = !{i64 -165260413029041830}
!3 = !{i64 -3386797899040616791}
!4 = !{i64 6350920369871392753}
!5 = !{i64 -1687388228251069888}
!6 = !{i64 6898309375045352042}
!7 = !{i64 -2426761700991846008}
!8 = !{i64 -2911744107122150619}
!9 = !{i64 -9151585147309389228}
!10 = !{i64 -3039107346125201593}
!11 = !{i64 7267652384129506533}
!12 = !{i64 -5693540261118446841}
!13 = !{i64 -4428044519616301906}
!14 = !{i64 -6893961219475657098}
!15 = !{i64 1786117710033536359}
!16 = !{i64 -1169065563741795716}
!17 = !{i64 7094320968338486068}
!18 = !{i64 -1633312706501819508}
!19 = !{i64 -8329947079018440789}
!20 = !{i64 -7602436384309199388}
!21 = !{i64 -253086424316786308}
!22 = !{i64 3005107894307339775}
!23 = !{i64 8223007255913246299}
!24 = !{i64 6428981890966478290}
!25 = !{i64 -3307456507178145178}
!26 = !{i64 4515614707610224327}
!27 = !{i64 6867767369776126601}
!28 = !{i64 8212069270747906147}
!29 = !{i64 -1749718714258787668}
!30 = !{i64 8389851528189242289}
!31 = !{i64 726115532409838725}
!32 = !{i64 -2535710152317451810}
!33 = !{i64 8132577773677573610}
!34 = !{i64 -1004742478220961975}
!35 = !{i64 -517489480986596098}
!36 = !{i64 -7683486625615564154}
!37 = !{i64 -8030392608633481968}
!38 = !{i64 -8246542464948602463}
!39 = !{i64 7229180389918166733}
!40 = !{i64 675528889741074471}
!41 = !{i64 3526412311565954281}
!42 = !{i64 6861307147305813832}
!43 = !{i64 -5297222440503011796}
!44 = !{i64 3565676019619113958}
!45 = !{i64 8146418458256639109}
!46 = !{i64 -4692083043729804791}
!47 = !{i64 9076190974143582593}
!48 = !{i64 6273272422565318584}
!49 = !{i64 6152893100115384575}
!50 = !{i64 987264361493284415}
!51 = !{i64 -3424487139013279394}
!52 = !{i64 4162138420971822378}
!53 = !{i64 -2723429583839290699}
!54 = !{i64 -6081102600076328498}
!55 = !{i64 -6287983283112360590}
!56 = !{i64 2800193189069327939}
!57 = !{i64 547399079049448648}
!58 = !{i64 -5580582186770532054}
!59 = !{i64 -7741315580571633060}
!60 = !{i64 3353938330658065426}
!61 = !{i64 -1384066575968363403}
!62 = !{i64 -8173415168817106476}
!63 = !{i64 -5435208708276472647}
!64 = !{i64 2478986697982517533}
!65 = !{i64 8042581957135286777}
!66 = !{i64 -6257105984857081671}
!67 = !{i64 4901320886243147250}
!68 = !{i64 271869310182237531}
!69 = !{i64 6750724882256400502}
!70 = !{i64 -8078109299520016442}
!71 = !{i64 6380926656663518341}
!72 = !{i64 8076200178271186606}
!73 = !{i64 -4041314679486261789}
!74 = !{i64 4824042407700073013}
!75 = !{i64 6018001157488431546}
!76 = !{i64 600697268547834622}
!77 = !{i64 1040675851564635775}
!78 = !{i64 2548500840268403305}
!79 = !{i64 4252367208968116408}
!80 = !{i32 8, !"PIC Level", i32 2}
!81 = !{i32 7, !"PIE Level", i32 2}
!82 = !{i32 2, !"RtLibUseGOT", i32 1}
!83 = !{i32 7, !"uwtable", i32 2}
!84 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!85 = !{i64 -3587825777244889223}
!86 = !{i64 -614770668918627627}
!87 = !{i64 -6230485219828598256}
!88 = !{i64 7616605646339349600}
!89 = !{i64 -5155049938286341798}
!90 = !{i64 5809659960827888529}
!91 = !{i64 -7664805311648574183}
!92 = !{i64 8868057472431377974}
!93 = !{}
!94 = !{i64 8447290346620679839}
!95 = !{i64 6277287545282618351}
!96 = !{i64 -6458692250507636425}
!97 = !{i64 -5596094516992211650}
!98 = !{i64 -6623623219394960300}
!99 = !{i64 -626620525993769928}
!100 = !{i64 -5758036737609143851}
!101 = !{i64 -1107342296660492115}
!102 = !{i64 8211919127754792940}
!103 = !{i64 -5584617011566001461}
!104 = !{i64 4456012277360200836}
!105 = !{i64 8195818877359696626}
!106 = !{i64 7104458164450894392}
!107 = !{i64 -7856187434696582289}
!108 = !{i64 1206787766476543472}
!109 = !{i64 -7965186235082691555}
!110 = !{i64 -953361113100490688}
!111 = !{i64 -5594557152067476691}
!112 = !{i64 8776931408718779635}
!113 = !{i64 -3389444630990396950}
!114 = !{i64 270559320352305784}
!115 = !{i64 6537575032582185371}
!116 = !{i64 4153688570221865311}
!117 = !{i64 7570934737007755023}
!118 = !{i64 -1633308925728469387}
!119 = !{i64 -6631539887139899403}
!120 = !{i64 2043508430388198334}
!121 = !{i64 -251586573243019639}
!122 = !{i64 6806566715174319477}
!123 = !{i64 4107484502684120252}
!124 = !{i64 -1835858482292095856}
!125 = !{i64 849084364352149388}
!126 = !{i64 7597997551782196287}
!127 = !{i64 6773808993770303823}
!128 = !{i64 5105870653053390332}
!129 = !{i64 628785645499913430}
!130 = !{i64 -1261019491891466683}
!131 = !{i64 7791364872995177789}
!132 = !{i64 802381437362384631}
!133 = !{i64 -8883505919881119081}
!134 = !{i64 1685740304334089}
!135 = !{i64 -8206937561868102106}
!136 = !{i64 -2716557648503778605}
!137 = !{i64 -4562778531977930563}
!138 = !{i64 -1760508274266134269}
!139 = !{i64 -1764135390641338993}
!140 = !{i64 6333514716198765629}
!141 = !{i64 3553877298300073411}
!142 = !{i64 2281190758977529842}
!143 = !{i64 1125148472630320179}
!144 = !{i64 -238195394622751762}
!145 = !{i64 -1032154656970806245}
!146 = !{i64 1464032378309222300}
!147 = !{i64 -3883825899035541146}
!148 = !{i64 4623276065011547488}
!149 = !{i64 -7501600386021395927}
!150 = !{i64 8282213183397955066}
!151 = !{i64 4068969535369397872}
!152 = !{i64 671610185233184216}
!153 = !{i64 7969020708821677158}
!154 = !{i64 5332642219269874534}
!155 = !{i64 -3591176352371226704}
!156 = !{i64 -2877013644504225956}
!157 = !{i64 8563502096443613370}
!158 = !{i64 -7107636094423812853}
!159 = !{i64 -2157309851427849308}
!160 = !{i64 936734770262043072}
!161 = !{i64 -159582144833941960}
!162 = !{i64 6676916892458634061}
!163 = !{i64 -39179338917740040}
!164 = !{i64 -6744798625168623777}
!165 = !{i64 -3247045497964382366}
!166 = !{i64 -436001086981107801}
!167 = !{i64 9100660584377238325}
!168 = !{i64 -5046564369182582919}
!169 = !{i64 -6310749016257595170}
!170 = !{i64 4380781551300187984}
!171 = !{i64 199204694186669305}
!172 = !{i64 -3210218146333616080}
!173 = !{i64 -3060193208050165859}
!174 = !{i64 -2362260541667210891}
!175 = !{i64 -3795689539972601255}
!176 = !{i64 8953018213788677568}
!177 = !{!"address", !"read_provenance"}
!178 = !{i64 -8236661452826314140}
!179 = !{i64 5343610223498861652}
!180 = !{i64 8246253266360714214}
!181 = !{i64 4640894032276602363}
!182 = !{i64 -5951739478059142470}
!183 = !{i64 2932566692109135798}
!184 = !{i64 -8505298928006499156}
!185 = !{i64 -7607145031233595476}
!186 = !{i64 2881734769844458305}
!187 = !{i64 -846953742346616875}
!188 = !{i64 625601357880925065}
!189 = !{i64 9068212755152584594}
!190 = !{i64 -1485934976113833925}
!191 = !{i64 -9213214025711253630}
!192 = !{i64 -7071449000946570297}
!193 = !{i64 -183190413235255683}
!194 = !{i64 7333703810804239173}
!195 = !{i64 -4577726744103364508}
!196 = !{i64 3703739101256181441}
!197 = !{i64 2758169628800950253}
!198 = !{i64 -7798289404136986402}
!199 = !{i64 -3367055603240913748}
!200 = !{i64 4822839767989859866}
!201 = !{i64 4848063791460383445}
!202 = !{i64 7621190269450200952}
!203 = !{i64 -7008272855658089896}
!204 = !{i64 7774406905536717968}
!205 = !{i64 -2097005691534375141}
!206 = !{i64 6550208437660425664}
!207 = !{i64 300284040595765005}
!208 = !{i64 -4146273097979852189}
!209 = !{i64 -1183473434730697667}
!210 = !{i64 -8461013410250023678}
!211 = !{i64 -4804230761500410433}
!212 = !{i64 -3268702373979956791}
!213 = !{i64 4187562967724012817}
!214 = !{i64 8249444923833254041}
!215 = !{i64 -5818610526335572378}
!216 = !{i64 -2480064871524118989}
!217 = !{i64 3874369431824537535}
!218 = !{i64 -7869631736513656154}
!219 = !{i64 -6234517561458493196}
!220 = !{i64 2467669421288489898}
!221 = !{i64 -2624081020897602054}
