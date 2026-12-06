; ModuleID = '0q62xrdxewrqkp06r5y5gvjlt'
source_filename = "0q62xrdxewrqkp06r5y5gvjlt"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>" = type { %"core::cell::UnsafeCell<core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>>", i8, [7 x i8] }
%"core::cell::UnsafeCell<core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>>" = type { %"core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>" }
%"core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>" = type { [2 x i64] }
%"core::mem::maybe_uninit::MaybeUninit<[u8; 8]>" = type { [8 x i8] }
%"core::fmt::rt::Argument<'_>" = type { %"core::fmt::rt::ArgumentType<'_>" }
%"core::fmt::rt::ArgumentType<'_>" = type { ptr, [1 x i64] }

@alloc_987b342d3070e8c86617ed4e49a245ac = private unnamed_addr constant [80 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/mut_ptr.rs\00", align 1, !guid !0
@alloc_967b5a36e8c7393c70669ead321085ee = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_987b342d3070e8c86617ed4e49a245ac, [16 x i8] c"O\00\00\00\00\00\00\00\CA\05\00\00\12\00\00\00" }>, align 8, !guid !1
@alloc_70165e1942fbf2cb7aee6a08556ee215 = private unnamed_addr constant [43 x i8] c"fatal runtime error: unreachable, aborting\0A", align 1, !guid !2
@alloc_bbdf2ccc76c4ff8333e9122d9dc78ed5 = private unnamed_addr constant [80 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/std/src/thread/local.rs\00", align 1, !guid !3
@alloc_60ed112598cee1d7c597f8dced695a92 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_bbdf2ccc76c4ff8333e9122d9dc78ed5, [16 x i8] c"O\00\00\00\00\00\00\00\AD\01\00\00\19\00\00\00" }>, align 8, !guid !4
@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBd_8RawTableTRemEE14reserve_rehashNCINvNtBf_3map11make_hasherBX_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTQNtBd_13RawTableInnerjEE9call_once6vtableCsfnerkZZtbHL_4main, ptr @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main, ptr @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main }>, align 8, !guid !5
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBd_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBf_3map14equivalent_keyBX_BX_mE0NCINvB1y_11make_hasherBX_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTjEE9call_once6vtableCsfnerkZZtbHL_4main, ptr @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main }>, align 8, !guid !6
@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRReNtB6_5Debug3fmtCsfnerkZZtbHL_4main }>, align 8, !guid !7
@vtable.3 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCsfnerkZZtbHL_4main }>, align 8, !guid !8
@anon.fb3dfbfca08dbb6026ea91fc1f320539.0 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] zeroinitializer, [8 x i8] undef }>, align 8, !guid !9
@anon.fb3dfbfca08dbb6026ea91fc1f320539.1 = private unnamed_addr constant <{ [8 x i8], [8 x i8] }> <{ [8 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF", [8 x i8] undef }>, align 8, !guid !10
@alloc_636592724c2c47b03510efd2d7d503d9 = private unnamed_addr constant [61 x i8] c"/cargo/registry/25cdd57fae9f0462/hashbrown-0.17.1/src/raw.rs\00", align 1, !guid !11
@alloc_20dec72f73caa560f22beb7c3c7f05f8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_636592724c2c47b03510efd2d7d503d9, [16 x i8] c"<\00\00\00\00\00\00\00\06\06\00\00\0D\00\00\00" }>, align 8, !guid !12
@alloc_d0776666182ad032bd1011cf266e2f3a = private unnamed_addr constant [16 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF", align 16, !guid !13
@anon.fb3dfbfca08dbb6026ea91fc1f320539.2 = private unnamed_addr constant <{ ptr, [24 x i8] }> <{ ptr @alloc_d0776666182ad032bd1011cf266e2f3a, [24 x i8] zeroinitializer }>, align 8, !guid !14
@vtable.4 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsfnerkZZtbHL_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfnerkZZtbHL_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfnerkZZtbHL_4main }>, align 8, !guid !15
@alloc_3d391fcad7c9051b379b2b9fbdb47b36 = private unnamed_addr constant [83 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/intrinsics/mod.rs\00", align 1, !guid !16
@alloc_e0606e344c9ca84801e5bffec04578ca = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3d391fcad7c9051b379b2b9fbdb47b36, [16 x i8] c"R\00\00\00\00\00\00\00}\0A\00\00\0E\00\00\00" }>, align 8, !guid !17
@alloc_82e779881394bda8798fbc6a352e1356 = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/mod.rs\00", align 1, !guid !18
@alloc_60e22ba3f283f45248cb1c2af41735de = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_82e779881394bda8798fbc6a352e1356, [16 x i8] c"K\00\00\00\00\00\00\00*\02\00\00\05\00\00\00" }>, align 8, !guid !19
@vtable.5 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNvNtNtB4_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrEECsfnerkZZtbHL_4main, [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCsfnerkZZtbHL_4main, ptr @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write10write_charCsfnerkZZtbHL_4main, ptr @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write9write_fmtCsfnerkZZtbHL_4main }>, align 8, !guid !20
@alloc_a439077caaee6bab9af745f1531d72a4 = private unnamed_addr constant [86 x i8] c"a formatting trait implementation returned an error when the underlying stream did not", align 1, !guid !21
@alloc_89daea6b4309e291d98cb3af5ea8445e = private unnamed_addr constant [77 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/io/write.rs\00", align 1, !guid !22
@alloc_856326d5b2864c527e4d82ab9ff9d00a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_89daea6b4309e291d98cb3af5ea8445e, [16 x i8] c"L\00\00\00\00\00\00\00\9B\01\00\00\11\00\00\00" }>, align 8, !guid !23
@alloc_09238feefd6b1c19959fb1f67974c7df = private unnamed_addr constant [92 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/io/error/repr_bitpacked.rs\00", align 1, !guid !24
@alloc_8161f61f694b2723824e0114297f81e5 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_09238feefd6b1c19959fb1f67974c7df, [16 x i8] c"[\00\00\00\00\00\00\00\0B\01\00\00\1A\00\00\00" }>, align 8, !guid !25
@alloc_a500d906b91607583596fa15e63c2ada = private unnamed_addr constant [40 x i8] c"internal error: entered unreachable code", align 1, !guid !26
@alloc_b29b5cc2ee9f7abe1501474cdd493101 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_09238feefd6b1c19959fb1f67974c7df, [16 x i8] c"[\00\00\00\00\00\00\00\1C\01\00\00\0D\00\00\00" }>, align 8, !guid !27
@alloc_00dff8439caad6372988b93e48984c22 = private unnamed_addr constant [79 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/iter/range.rs\00", align 1, !guid !28
@alloc_68af289211a740e148117975afea7a1e = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_00dff8439caad6372988b93e48984c22, [16 x i8] c"N\00\00\00\00\00\00\00$\02\00\00\01\00\00\00" }>, align 8, !guid !29
@_RNvNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBa_11RandomState3new4KEYS0s_023___RUST_STD_INTERNAL_VAL = external thread_local global %"std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>"
@alloc_5980b1868785df5320b0c1194c3692e8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_09238feefd6b1c19959fb1f67974c7df, [16 x i8] c"[\00\00\00\00\00\00\00\EC\00\00\00'\00\00\00" }>, align 8, !guid !30
@alloc_50229b0cc34f32bc323706c1c8e47205 = private unnamed_addr constant [6 x i8] c"result", align 1, !guid !31
@alloc_61247b90e1706a3f65e71312b599d3d1 = private unnamed_addr constant [4 x i8] c"\C0\01\0A\00", align 1, !guid !32
@alloc_fad0cd83b7d1858a846a172eb260e593 = private unnamed_addr constant [42 x i8] c"is_aligned_to: align is not a power-of-two", align 1, !guid !33
@alloc_2d28cc5c4be98db4acf93c4c2ff57ac7 = private unnamed_addr constant [82 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/const_ptr.rs\00", align 1, !guid !34
@alloc_760306a28de449a225f3260ff7ce9568 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2d28cc5c4be98db4acf93c4c2ff57ac7, [16 x i8] c"Q\00\00\00\00\00\00\00N\05\00\00\0D\00\00\00" }>, align 8, !guid !35
@alloc_995260547a3c19b459d1e025f91ae5b7 = private unnamed_addr constant ptr @_RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsfnerkZZtbHL_4main, align 8, !guid !36
@alloc_4aead6e2018a46d0df208d5729447de7 = private unnamed_addr constant [27 x i8] c"assertion failed: step != 0", align 1, !guid !37
@alloc_89e3ed7aa98777594d068000825334b5 = private unnamed_addr constant [90 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/iter/adapters/step_by.rs\00", align 1, !guid !38
@alloc_46219402667bbeeee2a7c6740aa3b5df = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_89e3ed7aa98777594d068000825334b5, [16 x i8] c"Y\00\00\00\00\00\00\00$\00\00\00\09\00\00\00" }>, align 8, !guid !39
@alloc_11186f11f94bf489d7a2e6bc748026ed = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/ptr/non_null.rs\00", align 1, !guid !40
@alloc_6ef9b0f491675417e9d7bae7faa41a81 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_11186f11f94bf489d7a2e6bc748026ed, [16 x i8] c"P\00\00\00\00\00\00\00s\05\00\00\12\00\00\00" }>, align 8, !guid !41
@alloc_7a7b9d85317d0285dbd062b15f6664a2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_11186f11f94bf489d7a2e6bc748026ed, [16 x i8] c"P\00\00\00\00\00\00\00\1A\01\00\00\1B\00\00\00" }>, align 8, !guid !42
@alloc_8080792f62a18e25abbcf4d00a14f74d = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/fmt/mod.rs\00", align 1, !guid !43
@alloc_d01a8ec098150461c4b274f41cc638ab = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_8080792f62a18e25abbcf4d00a14f74d, [16 x i8] c"K\00\00\00\00\00\00\00q\03\00\00*\00\00\00" }>, align 8, !guid !44
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1, !guid !45
@alloc_0d33a93ce02dd0e2abb57ca9f5f0a978 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\08\00\00\00\0D\00\00\00" }>, align 8, !guid !46
@alloc_7f268b48618b6710b343792577259711 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\08\00\00\00\09\00\00\00" }>, align 8, !guid !47
@alloc_68c0183d9028596aa04207b58ff613c5 = private unnamed_addr constant [76 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/num/mod.rs\00", align 1, !guid !48
@alloc_e0cc1b68b4968bf0c7c914a9b89775da = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_68c0183d9028596aa04207b58ff613c5, [16 x i8] c"K\00\00\00\00\00\00\00\B1\05\00\00\05\00\00\00" }>, align 8, !guid !49
@alloc_74ada004ffaa2f042fdd6f67e31aee68 = private unnamed_addr constant [81 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/char/methods.rs\00", align 1, !guid !50
@alloc_a40895ec16203d66dcb8e211b48c1784 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_74ada004ffaa2f042fdd6f67e31aee68, [16 x i8] c"P\00\00\00\00\00\00\00\D8\09\00\00\0E\00\00\00" }>, align 8, !guid !51
@alloc_b083075a31546ab55ae2ded33e854e0c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_74ada004ffaa2f042fdd6f67e31aee68, [16 x i8] c"P\00\00\00\00\00\00\00\CB\09\00\00\09\00\00\00" }>, align 8, !guid !52
@alloc_e14484f13edf975f9c01ecdc71263cfb = private unnamed_addr constant [77 x i8] c"/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/library/core/src/hash/sip.rs\00", align 1, !guid !53
@alloc_24cf12672f0f0edebe29ec63d511ed61 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_e14484f13edf975f9c01ecdc71263cfb, [16 x i8] c"L\00\00\00\00\00\00\00\8B\00\00\00\1F\00\00\00" }>, align 8, !guid !54
@alloc_560a59ed819b9d9a5841f6e731c4c8e5 = private unnamed_addr constant [210 x i8] c"unsafe precondition(s) violated: NonNull::new_unchecked requires that the pointer is non-null\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !55
@alloc_3e1ebac14318b612ab4efabc52799932 = private unnamed_addr constant [186 x i8] c"unsafe precondition(s) violated: usize::unchecked_add cannot overflow\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !56
@alloc_bd3468a7b96187f70c1ce98a3e7a63bf = private unnamed_addr constant [283 x i8] c"unsafe precondition(s) violated: ptr::copy_nonoverlapping requires that both pointer arguments are aligned and non-null and the specified memory ranges do not overlap\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !57
@alloc_2875d9f120b8cc0de1c30c014c7b6715 = private unnamed_addr constant [283 x i8] c"unsafe precondition(s) violated: ptr::swap_nonoverlapping requires that both pointer arguments are aligned and non-null and the specified memory ranges do not overlap\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !58
@alloc_5f856c9c5a649671acdbf03081b5c1d0 = private unnamed_addr constant [221 x i8] c"unsafe precondition(s) violated: ptr::replace requires that the pointer argument is aligned and non-null\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !59
@alloc_75fb06c2453febd814e73f5f2e72ae38 = private unnamed_addr constant [199 x i8] c"unsafe precondition(s) violated: hint::unreachable_unchecked must never be reached\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !60
@alloc_763310d78c99c2c1ad3f8a9821e942f3 = private unnamed_addr constant [61 x i8] c"is_nonoverlapping: `size_of::<T>() * count` overflows a usize", align 1, !guid !61
@alloc_a28e8c8fd5088943a8b5d44af697ff83 = private unnamed_addr constant [279 x i8] c"unsafe precondition(s) violated: slice::from_raw_parts requires the pointer to be aligned and non-null, and the total size of the slice not to exceed `isize::MAX`\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !62
@alloc_5c1a2f972552229672fc942406cfc298 = private unnamed_addr constant [283 x i8] c"unsafe precondition(s) violated: slice::from_raw_parts_mut requires the pointer to be aligned and non-null, and the total size of the slice not to exceed `isize::MAX`\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !63
@alloc_2800f9fd9aa1f3e24fde08ad5f3cf8ec = private unnamed_addr constant [71 x i8] c"\12encode_utf8: need \C0\13 bytes to encode U+\C3 \00\00i\04\00\15 but buffer has just \C0\00", align 1, !guid !64
@alloc_97d92cbf2a68a6ac45a1b13da79836e4 = private unnamed_addr constant [214 x i8] c"unsafe precondition(s) violated: slice::get_unchecked requires that the index is within the slice\0A\0AThis indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on for safety.", align 1, !guid !65
@alloc_ff6405aec2bd16b11a256b420fae3d09 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_89e3ed7aa98777594d068000825334b5, [16 x i8] c"Y\00\00\00\00\00\00\00m\02\00\00\05\00\00\00" }>, align 8, !guid !66
@alloc_8d68fcbc011419193bd208f22e2789d1 = private unnamed_addr constant [28 x i8] c"failed to write whole buffer", align 1, !guid !67
@alloc_0c6bd0c1dc63d8d7fb1eb0c800f5dec2 = private unnamed_addr constant <{ ptr, [9 x i8], [7 x i8] }> <{ ptr @alloc_8d68fcbc011419193bd208f22e2789d1, [9 x i8] c"\1C\00\00\00\00\00\00\00\17", [7 x i8] undef }>, align 8, !guid !68
@alloc_3b9a6259ff3c24aa4a5f2754aa856522 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_89daea6b4309e291d98cb3af5ea8445e, [16 x i8] c"L\00\00\00\00\00\00\00\DC\00\00\00$\00\00\00" }>, align 8, !guid !69
@alloc_be715994f4e870c0f67bf41499556f46 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\11\00\00\00\05\00\00\00" }>, align 8, !guid !70

; <core::fmt::rt::Argument>::new_debug::<std::collections::hash::map::HashMap<&str, u32>>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsfnerkZZtbHL_4main(ptr sret([16 x i8]) align 8 %_0, ptr align 8 %x) unnamed_addr #0 !guid !76 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8
  %0 = getelementptr inbounds i8, ptr %_2, i64 8
  store ptr @_RNvXs6_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_7HashMapRemENtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtCsfnerkZZtbHL_4main, ptr %0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false)
  ret void
}

; <std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>>::get_or_init::<<std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn>
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE11get_or_initNvNvNvMNtNtBe_4hash6randomNtB2d_11RandomState3new4KEYS27___rust_std_internal_init_fnECsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %i) unnamed_addr #0 personality ptr @rust_eh_personality !guid !77 {
start:
  %_0 = alloca [8 x i8], align 8
  %_12 = getelementptr inbounds i8, ptr %self, i64 16
  %0 = load i8, ptr %_12, align 1
  %_4 = trunc nuw i8 %0 to i1
  %_6 = zext i1 %_4 to i64
  %1 = icmp eq i64 %_6, 1
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %start
  store ptr %self, ptr %_0, align 8
  br label %bb4

bb2:                                              ; preds = %start
; call <std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>>::get_or_init_slow::<<std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn>
  %2 = call ptr @_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %i)
  store ptr %2, ptr %_0, align 8
  br label %bb3

bb4:                                              ; preds = %bb3, %bb1
  %3 = load ptr, ptr %_0, align 8
  ret ptr %3

bb3:                                              ; preds = %bb2
  br label %bb4

bb5:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable

bb7:                                              ; No predecessors!
  unreachable
}

; <std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>>::get_or_init_slow::<<std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn>
; Function Attrs: cold nonlazybind uwtable
define internal ptr @_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %0) unnamed_addr #1 !guid !78 {
start:
  %_34 = alloca [24 x i8], align 8
  %_23 = alloca [8 x i8], align 8
  %_22 = alloca [0 x i8], align 1
  %old_value = alloca [16 x i8], align 8
  %self1 = alloca [24 x i8], align 8
  %v = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 8
  %i = alloca [8 x i8], align 8
  store ptr %0, ptr %i, align 8
  %_30 = getelementptr inbounds i8, ptr %self, i64 16
  %1 = load i8, ptr %_30, align 1
  %_4 = trunc nuw i8 %1 to i1
  %_6 = zext i1 %_4 to i64
  switch i64 %_6, label %bb1 [
    i64 0, label %bb4
    i64 1, label %bb3
    i64 2, label %bb2
  ]

bb1:                                              ; preds = %bb19, %start
  unreachable

bb4:                                              ; preds = %start
  %2 = load ptr, ptr %i, align 8
  %3 = ptrtoint ptr %2 to i64
  %4 = icmp eq i64 %3, 0
  %_32 = select i1 %4, i64 0, i64 1
  %5 = trunc nuw i64 %_32 to i1
  br i1 %5, label %bb14, label %bb13

bb3:                                              ; preds = %start
  store ptr %self, ptr %_0, align 8
  br label %bb11

bb2:                                              ; preds = %start
  store ptr null, ptr %_0, align 8
  br label %bb11

bb14:                                             ; preds = %bb4
  %x = load ptr, ptr %i, align 8
  store i64 0, ptr %_34, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %self1, ptr align 8 %x, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %x, ptr align 8 %_34, i64 24, i1 false)
  %_35 = load i64, ptr %self1, align 8
  %6 = trunc nuw i64 %_35 to i1
  br i1 %6, label %bb17, label %bb16

bb13:                                             ; preds = %bb4
  store i64 0, ptr %self1, align 8
  br label %bb16

bb16:                                             ; preds = %bb14, %bb13
; call <<std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn as core::ops::function::FnOnce<()>>::call_once
  %7 = call { i64, i64 } @_RNvYNvNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB9_11RandomState3new4KEYS27___rust_std_internal_init_fnINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsfnerkZZtbHL_4main()
  %8 = extractvalue { i64, i64 } %7, 0
  %9 = extractvalue { i64, i64 } %7, 1
  store i64 %8, ptr %v, align 8
  %10 = getelementptr inbounds i8, ptr %v, i64 8
  store i64 %9, ptr %10, align 8
  br label %bb15

bb17:                                             ; preds = %bb14
  %11 = getelementptr inbounds i8, ptr %self1, i64 8
  %12 = load i64, ptr %11, align 8
  %13 = getelementptr inbounds i8, ptr %11, i64 8
  %14 = load i64, ptr %13, align 8
  store i64 %12, ptr %v, align 8
  %15 = getelementptr inbounds i8, ptr %v, i64 8
  store i64 %14, ptr %15, align 8
  br label %bb15

bb15:                                             ; preds = %bb17, %bb16
  %_38.0 = load i64, ptr %v, align 8
  %16 = getelementptr inbounds i8, ptr %v, i64 8
  %_38.1 = load i64, ptr %16, align 8
  br label %bb20

bb20:                                             ; preds = %bb15
; call core::ptr::replace::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr7replace18precondition_checkCsfnerkZZtbHL_4main(ptr %self, i64 8, i1 zeroext false, ptr align 8 @alloc_967b5a36e8c7393c70669ead321085ee) #24
  br label %bb22

bb22:                                             ; preds = %bb20
  br label %bb24

bb24:                                             ; preds = %bb22
  %17 = load i64, ptr %self, align 8
  %18 = getelementptr inbounds i8, ptr %self, i64 8
  %19 = load i64, ptr %18, align 8
  store i64 %17, ptr %old_value, align 8
  %20 = getelementptr inbounds i8, ptr %old_value, i64 8
  store i64 %19, ptr %20, align 8
  store i64 %_38.0, ptr %self, align 8
  %21 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %_38.1, ptr %21, align 8
  br label %bb19

bb19:                                             ; preds = %bb24
  %_42 = getelementptr inbounds i8, ptr %self, i64 16
  %22 = load i8, ptr %_42, align 1
  %_17 = trunc nuw i8 %22 to i1
  store i8 1, ptr %_42, align 1
  %_20 = zext i1 %_17 to i64
  switch i64 %_20, label %bb1 [
    i64 0, label %bb7
    i64 1, label %bb6
    i64 2, label %bb5
  ]

bb7:                                              ; preds = %bb19
; call <! as std::sys::thread_local::native::lazy::DestroyedState>::register_dtor::<core::cell::Cell<(u64, u64)>>
  call void @_RINvXNtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyzNtB3_14DestroyedState13register_dtorINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEECsfnerkZZtbHL_4main(ptr align 8 %self)
  br label %bb10

bb6:                                              ; preds = %bb19
  br label %bb10

bb5:                                              ; preds = %bb19
; call <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_fmt
  %23 = call ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_fmtCsfnerkZZtbHL_4main(ptr %_22, ptr @alloc_70165e1942fbf2cb7aee6a08556ee215, ptr inttoptr (i64 87 to ptr))
  store ptr %23, ptr %_23, align 8
; call core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECsfnerkZZtbHL_4main(ptr align 8 %_23)
; call std::process::abort
  call void @_RNvNtCs6dJFaLZZr4u_3std7process5abort() #25
  unreachable

bb10:                                             ; preds = %bb6, %bb7
  store ptr %self, ptr %_0, align 8
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %24 = load ptr, ptr %_0, align 8
  ret ptr %24

bb11:                                             ; preds = %bb2, %bb3
  br label %bb12

bb23:                                             ; No predecessors!
  unreachable
}

; <core::fmt::Arguments>::new::<4, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj4_Kj1_ECsfnerkZZtbHL_4main(ptr %template, ptr align 8 %args) unnamed_addr #0 !guid !79 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1
  ret { ptr, ptr } %1
}

; <std::thread::local::LocalKey<core::cell::Cell<(u64, u64)>>>::with::<<std::hash::random::RandomState>::new::{closure#0}, std::hash::random::RandomState>
; Function Attrs: nonlazybind uwtable
define internal { i64, i64 } @_RINvMs2_NtNtCs6dJFaLZZr4u_3std6thread5localINtB6_8LocalKeyINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEE4withNCNvMNtNtBa_4hash6randomNtB1I_11RandomState3new0B21_ECsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #2 !guid !80 {
start:
  %_3 = alloca [24 x i8], align 8
; call <std::thread::local::LocalKey<core::cell::Cell<(u64, u64)>>>::try_with::<<std::hash::random::RandomState>::new::{closure#0}, std::hash::random::RandomState>
  call void @_RINvMs2_NtNtCs6dJFaLZZr4u_3std6thread5localINtB6_8LocalKeyINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEE8try_withNCNvMNtNtBa_4hash6randomNtB1M_11RandomState3new0B25_ECsfnerkZZtbHL_4main(ptr sret([24 x i8]) align 8 %_3, ptr align 8 %self)
  %_4 = load i64, ptr %_3, align 8
  %0 = trunc nuw i64 %_4 to i1
  br i1 %0, label %bb3, label %bb4

bb3:                                              ; preds = %start
; call std::thread::local::panic_access_error
  call void @_RNvNtNtCs6dJFaLZZr4u_3std6thread5local18panic_access_error(ptr align 8 @alloc_60ed112598cee1d7c597f8dced695a92) #25
  unreachable

bb4:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %_3, i64 8
  %r.0 = load i64, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %1, i64 8
  %r.1 = load i64, ptr %2, align 8
  %3 = insertvalue { i64, i64 } poison, i64 %r.0, 0
  %4 = insertvalue { i64, i64 } %3, i64 %r.1, 1
  ret { i64, i64 } %4

bb2:                                              ; No predecessors!
  unreachable
}

; <std::thread::local::LocalKey<core::cell::Cell<(u64, u64)>>>::try_with::<<std::hash::random::RandomState>::new::{closure#0}, std::hash::random::RandomState>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMs2_NtNtCs6dJFaLZZr4u_3std6thread5localINtB6_8LocalKeyINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEE8try_withNCNvMNtNtBa_4hash6randomNtB1M_11RandomState3new0B25_ECsfnerkZZtbHL_4main(ptr sret([24 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #0 personality ptr @rust_eh_personality !guid !81 {
start:
  %_13 = alloca [1 x i8], align 1
  %self2 = alloca [8 x i8], align 8
  %self1 = alloca [8 x i8], align 8
  %_3 = alloca [8 x i8], align 8
  store i8 1, ptr %_13, align 1
  %_7 = load ptr, ptr %self, align 8
  %self3 = call ptr %_7(ptr align 8 null)
  br label %bb1

bb1:                                              ; preds = %start
  %_16 = ptrtoint ptr %self3 to i64
  %_14 = icmp eq i64 %_16, 0
  br i1 %_14, label %bb7, label %bb8

bb8:                                              ; preds = %bb1
  store ptr %self3, ptr %self2, align 8
  %v = load ptr, ptr %self2, align 8
  store ptr %v, ptr %self1, align 8
  %v4 = load ptr, ptr %self1, align 8
  store ptr %v4, ptr %_3, align 8
  %thread_local = load ptr, ptr %_3, align 8
  store i8 0, ptr %_13, align 1
; call <std::hash::random::RandomState>::new::{closure#0}
  %0 = call { i64, i64 } @_RNCNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB4_11RandomState3new0CsfnerkZZtbHL_4main(ptr align 8 %thread_local)
  %_10.0 = extractvalue { i64, i64 } %0, 0
  %_10.1 = extractvalue { i64, i64 } %0, 1
  br label %bb2

bb7:                                              ; preds = %bb1
  store ptr null, ptr %self2, align 8
  store ptr null, ptr %self1, align 8
  store i64 1, ptr %_0, align 8
  br label %bb3

bb2:                                              ; preds = %bb8
  %1 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %_10.0, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %1, i64 8
  store i64 %_10.1, ptr %2, align 8
  store i64 0, ptr %_0, align 8
  br label %bb3

bb3:                                              ; preds = %bb7, %bb2
  ret void

bb4:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
; Function Attrs: cold noinline nonlazybind uwtable
define internal { i64, i64 } @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE14reserve_rehashNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsfnerkZZtbHL_4main(ptr align 8 %self, i64 %additional, ptr align 8 %0, i1 zeroext %fallibility) unnamed_addr #3 personality ptr @rust_eh_personality !guid !82 {
start:
  %_20.i = alloca [2 x i8], align 2
  %self1.i1 = alloca [16 x i8], align 8
  %_2.i = alloca [16 x i8], align 8
  %1 = alloca [32 x i8], align 8
  %2 = alloca [16 x i8], align 8
  %v5.i.i = alloca [56 x i8], align 8
  %v.i.i = alloca [32 x i8], align 8
  %dropfn.i.i = alloca [24 x i8], align 8
  %_39.i.i = alloca [56 x i8], align 8
  %new_table4.i.i = alloca [32 x i8], align 8
  %self3.i.i = alloca [32 x i8], align 8
  %_35.i.i = alloca [32 x i8], align 8
  %nxt.i.i = alloca [16 x i8], align 8
  %iter.i.i = alloca [32 x i8], align 8
  %self2.i.i = alloca [32 x i8], align 8
  %val.i.i = alloca [56 x i8], align 8
  %self1.i.i = alloca [56 x i8], align 8
  %_8.i.i = alloca [56 x i8], align 8
  %new_table.i.i = alloca [56 x i8], align 8
  %_0.i.i = alloca [16 x i8], align 8
  %full_capacity.i = alloca [8 x i8], align 8
  %_10.i = alloca [16 x i8], align 8
  %_0.i = alloca [16 x i8], align 8
  %_11 = alloca [8 x i8], align 8
  %_9 = alloca [8 x i8], align 8
  %hasher = alloca [8 x i8], align 8
  store ptr %0, ptr %hasher, align 8
  %_6 = getelementptr inbounds i8, ptr %self, i64 32
  store ptr %hasher, ptr %_9, align 8
  br label %bb2

bb2:                                              ; preds = %start
  store ptr null, ptr %_11, align 8
  br label %bb3

bb3:                                              ; preds = %bb2
  %3 = load ptr, ptr %_11, align 8
  %4 = getelementptr inbounds i8, ptr %self, i64 24
  %self1.i = load i64, ptr %4, align 8
  %_21.0.i = add i64 %self1.i, %additional
  %_21.1.i = icmp ult i64 %_21.0.i, %self1.i
  br i1 %_21.1.i, label %bb8.i, label %bb10.i

bb10.i:                                           ; preds = %bb3
  %_22.i = add nuw i64 %self1.i, %additional
  %5 = getelementptr inbounds i8, ptr %_10.i, i64 8
  store i64 %_22.i, ptr %5, align 8
  store i64 1, ptr %_10.i, align 8
  %6 = getelementptr inbounds i8, ptr %_10.i, i64 8
  %new_items.i = load i64, ptr %6, align 8
  %7 = getelementptr inbounds i8, ptr %self, i64 8
  %8 = load i64, ptr %7, align 8
  store i64 %8, ptr %full_capacity.i, align 8
  %9 = load i64, ptr %full_capacity.i, align 8
  %_24.i = icmp ult i64 %9, 8
  br i1 %_24.i, label %bb11.i, label %bb12.i

bb8.i:                                            ; preds = %bb3
; call <hashbrown::raw::Fallibility>::capacity_overflow
  %10 = call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 zeroext %fallibility)
  %_8.0.i = extractvalue { i64, i64 } %10, 0
  %_8.1.i = extractvalue { i64, i64 } %10, 1
  store i64 %_8.0.i, ptr %_0.i, align 8
  %11 = getelementptr inbounds i8, ptr %_0.i, i64 8
  store i64 %_8.1.i, ptr %11, align 8
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit

bb12.i:                                           ; preds = %bb10.i
  %12 = load i64, ptr %full_capacity.i, align 8
  %_26.i = add i64 %12, 1
  %_25.i = udiv i64 %_26.i, 8
  %13 = mul i64 %_25.i, 7
  store i64 %13, ptr %full_capacity.i, align 8
  br label %bb13.i

bb11.i:                                           ; preds = %bb10.i
  br label %bb13.i

bb13.i:                                           ; preds = %bb11.i, %bb12.i
  %_15.i = load i64, ptr %full_capacity.i, align 8
  %_14.i = udiv i64 %_15.i, 2
  %_13.i = icmp ule i64 %new_items.i, %_14.i
  br i1 %_13.i, label %bb2.i, label %bb4.i

bb4.i:                                            ; preds = %bb13.i
  %14 = load i64, ptr %full_capacity.i, align 8
  %other.i = add i64 %14, 1
  %_18.i = call i64 @llvm.umax.i64(i64 %new_items.i, i64 %other.i)
; call <hashbrown::raw::RawTableInner>::fallible_with_capacity::<alloc::alloc::Global>
  call void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %self3.i.i, ptr %_6, i64 24, i64 16, i64 %_18.i, i1 zeroext %fallibility)
  %15 = load ptr, ptr %self3.i.i, align 8
  %16 = ptrtoint ptr %15 to i64
  %17 = icmp eq i64 %16, 0
  %_41.i.i = select i1 %17, i64 1, i64 0
  %18 = trunc nuw i64 %_41.i.i to i1
  br i1 %18, label %bb11.i.i, label %bb12.i.i

bb11.i.i:                                         ; preds = %bb4.i
  %19 = getelementptr inbounds i8, ptr %self3.i.i, i64 8
  %e.0.i.i = load i64, ptr %19, align 8
  %20 = getelementptr inbounds i8, ptr %19, i64 8
  %e.1.i.i = load i64, ptr %20, align 8
  %21 = getelementptr inbounds i8, ptr %_35.i.i, i64 8
  store i64 %e.0.i.i, ptr %21, align 8
  %22 = getelementptr inbounds i8, ptr %21, i64 8
  store i64 %e.1.i.i, ptr %22, align 8
  store ptr null, ptr %_35.i.i, align 8
  %23 = getelementptr inbounds i8, ptr %_35.i.i, i64 8
  %residual.0.i.i = load i64, ptr %23, align 8
  %24 = getelementptr inbounds i8, ptr %23, i64 8
  %residual.1.i.i = load i64, ptr %24, align 8
  %25 = getelementptr inbounds i8, ptr %self1.i.i, i64 8
  store i64 %residual.0.i.i, ptr %25, align 8
  %26 = getelementptr inbounds i8, ptr %25, i64 8
  store i64 %residual.1.i.i, ptr %26, align 8
  store ptr null, ptr %self1.i.i, align 8
  %27 = getelementptr inbounds i8, ptr %self1.i.i, i64 8
  %e.07.i.i = load i64, ptr %27, align 8
  %28 = getelementptr inbounds i8, ptr %27, i64 8
  %e.18.i.i = load i64, ptr %28, align 8
  %29 = getelementptr inbounds i8, ptr %_8.i.i, i64 8
  store i64 %e.07.i.i, ptr %29, align 8
  %30 = getelementptr inbounds i8, ptr %29, i64 8
  store i64 %e.18.i.i, ptr %30, align 8
  store ptr null, ptr %_8.i.i, align 8
  %31 = getelementptr inbounds i8, ptr %_8.i.i, i64 8
  %residual.09.i.i = load i64, ptr %31, align 8
  %32 = getelementptr inbounds i8, ptr %31, i64 8
  %residual.110.i.i = load i64, ptr %32, align 8
  store i64 %residual.09.i.i, ptr %_0.i.i, align 8
  %33 = getelementptr inbounds i8, ptr %_0.i.i, i64 8
  store i64 %residual.110.i.i, ptr %33, align 8
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner12resize_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit.i

bb12.i.i:                                         ; preds = %bb4.i
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v.i.i, ptr align 8 %self3.i.i, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_35.i.i, ptr align 8 %v.i.i, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %new_table4.i.i, ptr align 8 %_35.i.i, i64 32, i1 false)
  store ptr %_6, ptr %dropfn.i.i, align 8
  %34 = getelementptr inbounds i8, ptr %dropfn.i.i, i64 8
  store i64 24, ptr %34, align 8
  %35 = getelementptr inbounds i8, ptr %34, i64 8
  store i64 16, ptr %35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_39.i.i, ptr align 8 %dropfn.i.i, i64 24, i1 false)
  %36 = getelementptr inbounds i8, ptr %_39.i.i, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %36, ptr align 8 %new_table4.i.i, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %self1.i.i, ptr align 8 %_39.i.i, i64 56, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v5.i.i, ptr align 8 %self1.i.i, i64 56, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_8.i.i, ptr align 8 %v5.i.i, i64 56, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %val.i.i, ptr align 8 %_8.i.i, i64 56, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %new_table.i.i, ptr align 8 %val.i.i, i64 56, i1 false)
  %ctrl.i.i = load ptr, ptr %self, align 8
; invoke core::core_arch::x86::sse2::_mm_load_si128
  %self6.i.i = invoke <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_load_si128CsfnerkZZtbHL_4main(ptr %ctrl.i.i)
          to label %bb13.i.i unwind label %cleanup.i.i

cleanup.i.i:                                      ; preds = %self6.i.noexc, %bb4.i2, %bb5.i.i, %bb3.i.i, %bb13.i.i, %bb12.i.i
  %37 = landingpad { ptr, i32 }
          cleanup
  %38 = extractvalue { ptr, i32 } %37, 0
  %39 = extractvalue { ptr, i32 } %37, 1
  store ptr %38, ptr %2, align 8
  %40 = getelementptr inbounds i8, ptr %2, i64 8
  store i32 %39, ptr %40, align 8
; invoke core::ptr::drop_glue::<hashbrown::scopeguard::ScopeGuard<hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::prepare_resize<alloc::alloc::Global>::{closure#0}>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown10scopeguard10ScopeGuardNtNtBG_3raw13RawTableInnerNCINvMsa_B1u_B1s_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0EECsfnerkZZtbHL_4main(ptr align 8 %new_table.i.i) #26
          to label %bb9.i.i unwind label %terminate.i.i

bb13.i.i:                                         ; preds = %bb12.i.i
; invoke core::core_arch::x86::sse2::_mm_movemask_epi8
  %_66.i.i = invoke i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %self6.i.i)
          to label %bb14.i.i unwind label %cleanup.i.i

bb14.i.i:                                         ; preds = %bb13.i.i
  %_65.i.i = trunc i32 %_66.i.i to i16
  %_64.i.i = xor i16 %_65.i.i, -1
  %41 = getelementptr inbounds i8, ptr %self, i64 24
  %_56.i.i = load i64, ptr %41, align 8
  %42 = getelementptr inbounds i8, ptr %self2.i.i, i64 24
  store i16 %_64.i.i, ptr %42, align 8
  %43 = getelementptr inbounds i8, ptr %self2.i.i, i64 8
  store i64 0, ptr %43, align 8
  store ptr %ctrl.i.i, ptr %self2.i.i, align 8
  %44 = getelementptr inbounds i8, ptr %self2.i.i, i64 16
  store i64 %_56.i.i, ptr %44, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %iter.i.i, ptr align 8 %self2.i.i, i64 32, i1 false)
  br label %bb2.i.i

bb2.i.i:                                          ; preds = %bb18.i.i, %bb14.i.i
  %45 = getelementptr inbounds i8, ptr %iter.i.i, i64 16
  %_70.i.i = load i64, ptr %45, align 8
  %46 = icmp eq i64 %_70.i.i, 0
  br i1 %46, label %bb15.i.i, label %bb16.i.i

bb15.i.i:                                         ; preds = %bb2.i.i
  store i64 0, ptr %nxt.i.i, align 8
  %47 = getelementptr inbounds i8, ptr %nxt.i.i, i64 8
  store i64 undef, ptr %47, align 8
  br label %bb4.i.i

bb16.i.i:                                         ; preds = %bb2.i.i
  br label %bb1.i

bb1.i:                                            ; preds = %_45.i.noexc, %bb16.i.i
  %48 = getelementptr inbounds i8, ptr %iter.i.i, i64 24
  %self2.i = load i16, ptr %48, align 8
  store i16 %self2.i, ptr %_20.i, align 2
  %49 = load i16, ptr %_20.i, align 2
  %50 = icmp eq i16 %49, 0
  %_21.i = select i1 %50, i64 0, i64 1
  %51 = trunc nuw i64 %_21.i to i1
  br i1 %51, label %_RNvMsv_NtCsgIrrxA641RM_9hashbrown3rawNtB5_18FullBucketsIndices9next_impl.exit, label %bb4.i2

bb4.i2:                                           ; preds = %bb1.i
  store i64 0, ptr %self1.i1, align 8
  %52 = getelementptr inbounds i8, ptr %self1.i1, i64 8
  store i64 undef, ptr %52, align 8
  %self4.i = load ptr, ptr %iter.i.i, align 8
  %ptr.i = getelementptr inbounds nuw i8, ptr %self4.i, i64 16
  store ptr %ptr.i, ptr %iter.i.i, align 8
  %self5.i = load ptr, ptr %iter.i.i, align 8
; invoke core::core_arch::x86::sse2::_mm_load_si128
  %self6.i4 = invoke <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_load_si128CsfnerkZZtbHL_4main(ptr %self5.i)
          to label %self6.i.noexc unwind label %cleanup.i.i

self6.i.noexc:                                    ; preds = %bb4.i2
; invoke core::core_arch::x86::sse2::_mm_movemask_epi8
  %_45.i5 = invoke i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %self6.i4)
          to label %_45.i.noexc unwind label %cleanup.i.i

_45.i.noexc:                                      ; preds = %self6.i.noexc
  %_44.i = trunc i32 %_45.i5 to i16
  %_43.i = xor i16 %_44.i, -1
  %53 = getelementptr inbounds i8, ptr %iter.i.i, i64 24
  store i16 %_43.i, ptr %53, align 8
  %54 = getelementptr inbounds i8, ptr %iter.i.i, i64 8
  %55 = getelementptr inbounds i8, ptr %iter.i.i, i64 8
  %56 = load i64, ptr %55, align 8
  %57 = add i64 %56, 16
  store i64 %57, ptr %54, align 8
  br label %bb1.i

_RNvMsv_NtCsgIrrxA641RM_9hashbrown3rawNtB5_18FullBucketsIndices9next_impl.exit: ; preds = %bb1.i
  %nonzero.i = load i16, ptr %_20.i, align 2
  %58 = call i16 @llvm.cttz.i16(i16 %nonzero.i, i1 true)
  %_26.i3 = zext i16 %58 to i32
  %_23.i = zext i32 %_26.i3 to i64
  %59 = getelementptr inbounds i8, ptr %self1.i1, i64 8
  store i64 %_23.i, ptr %59, align 8
  store i64 1, ptr %self1.i1, align 8
  %60 = getelementptr inbounds i8, ptr %self1.i1, i64 8
  %bit.i = load i64, ptr %60, align 8
  %61 = getelementptr inbounds i8, ptr %iter.i.i, i64 24
  %self3.i = load i16, ptr %61, align 8
  %_33.i = sub i16 %self3.i, 1
  %_32.i = and i16 %self3.i, %_33.i
  %62 = getelementptr inbounds i8, ptr %iter.i.i, i64 24
  store i16 %_32.i, ptr %62, align 8
  %63 = getelementptr inbounds i8, ptr %_2.i, i64 8
  store i64 %bit.i, ptr %63, align 8
  store i64 1, ptr %_2.i, align 8
  %64 = getelementptr inbounds i8, ptr %_2.i, i64 8
  %index.i = load i64, ptr %64, align 8
  %65 = getelementptr inbounds i8, ptr %iter.i.i, i64 8
  %_6.i = load i64, ptr %65, align 8
  %_5.i = add i64 %_6.i, %index.i
  %66 = insertvalue { i64, i64 } { i64 1, i64 poison }, i64 %_5.i, 1
  br label %bb17.i.i

bb4.i.i:                                          ; preds = %bb17.i.i, %bb15.i.i
  %67 = getelementptr inbounds i8, ptr %self, i64 24
  %_28.i.i = load i64, ptr %67, align 8
  %68 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %69 = getelementptr inbounds i8, ptr %68, i64 16
  %70 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %71 = getelementptr inbounds i8, ptr %70, i64 16
  %72 = load i64, ptr %71, align 8
  %73 = sub i64 %72, %_28.i.i
  store i64 %73, ptr %69, align 8
  %74 = getelementptr inbounds i8, ptr %self, i64 24
  %_30.i.i = load i64, ptr %74, align 8
  %75 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %76 = getelementptr inbounds i8, ptr %75, i64 24
  store i64 %_30.i.i, ptr %76, align 8
  %_107.i.i = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %self, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %self, ptr align 8 %_107.i.i, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_107.i.i, ptr align 8 %1, i64 32, i1 false)
  store i64 -1, ptr %_0.i.i, align 8
  %77 = getelementptr inbounds i8, ptr %_0.i.i, i64 8
  store i64 undef, ptr %77, align 8
; call core::ptr::drop_glue::<hashbrown::scopeguard::ScopeGuard<hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::prepare_resize<alloc::alloc::Global>::{closure#0}>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown10scopeguard10ScopeGuardNtNtBG_3raw13RawTableInnerNCINvMsa_B1u_B1s_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0EECsfnerkZZtbHL_4main(ptr align 8 %new_table.i.i)
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner12resize_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit.i

bb17.i.i:                                         ; preds = %_RNvMsv_NtCsgIrrxA641RM_9hashbrown3rawNtB5_18FullBucketsIndices9next_impl.exit
  %78 = extractvalue { i64, i64 } %66, 0
  %79 = extractvalue { i64, i64 } %66, 1
  store i64 %78, ptr %nxt.i.i, align 8
  %80 = getelementptr inbounds i8, ptr %nxt.i.i, i64 8
  store i64 %79, ptr %80, align 8
  %81 = getelementptr inbounds i8, ptr %iter.i.i, i64 16
  %82 = getelementptr inbounds i8, ptr %iter.i.i, i64 16
  %83 = load i64, ptr %82, align 8
  %84 = sub i64 %83, 1
  store i64 %84, ptr %81, align 8
  %_16.i.i = load i64, ptr %nxt.i.i, align 8
  %85 = getelementptr inbounds i8, ptr %nxt.i.i, i64 8
  %86 = load i64, ptr %85, align 8
  %87 = trunc nuw i64 %_16.i.i to i1
  br i1 %87, label %bb3.i.i, label %bb4.i.i

bb3.i.i:                                          ; preds = %bb17.i.i
  %88 = getelementptr inbounds i8, ptr %nxt.i.i, i64 8
  %full_byte_index.i.i = load i64, ptr %88, align 8
; invoke <hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0}
  %hash.i.i = invoke i64 @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main(ptr %_9, ptr align 8 %self, i64 %full_byte_index.i.i)
          to label %bb5.i.i unwind label %cleanup.i.i

bb5.i.i:                                          ; preds = %bb3.i.i
  %_73.i.i = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
; invoke <hashbrown::raw::RawTableInner>::find_insert_index
  %new_index.i.i = invoke i64 @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner17find_insert_indexCsfnerkZZtbHL_4main(ptr align 8 %_73.i.i, i64 %hash.i.i)
          to label %bb18.i.i unwind label %cleanup.i.i

bb18.i.i:                                         ; preds = %bb5.i.i
  %89 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %_77.i.i = load ptr, ptr %89, align 8
  %_75.i.i = getelementptr inbounds nuw i8, ptr %_77.i.i, i64 %new_index.i.i
  %old_ctrl.i.i = load i8, ptr %_75.i.i, align 1
  %_79.i.i = lshr i64 %hash.i.i, 57
  %_80.i.i = trunc i64 %_79.i.i to i8
  %_84.i.i = sub i64 %new_index.i.i, 16
  %90 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %91 = getelementptr inbounds i8, ptr %90, i64 8
  %_85.i.i = load i64, ptr %91, align 8
  %_83.i.i = and i64 %_84.i.i, %_85.i.i
  %_82.i.i = add i64 %_83.i.i, 16
  %92 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %_90.i.i = load ptr, ptr %92, align 8
  %_88.i.i = getelementptr inbounds nuw i8, ptr %_90.i.i, i64 %new_index.i.i
  store i8 %_80.i.i, ptr %_88.i.i, align 1
  %93 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %_93.i.i = load ptr, ptr %93, align 8
  %_91.i.i = getelementptr inbounds nuw i8, ptr %_93.i.i, i64 %_82.i.i
  store i8 %_80.i.i, ptr %_91.i.i, align 1
  %_97.i.i = load ptr, ptr %self, align 8
  %_96.i.i = add i64 %full_byte_index.i.i, 1
  %_95.i.i = mul i64 %_96.i.i, 24
  %_98.i.i = sub nsw i64 0, %_95.i.i
  %_23.i.i = getelementptr inbounds i8, ptr %_97.i.i, i64 %_98.i.i
  %94 = getelementptr inbounds i8, ptr %new_table.i.i, i64 24
  %_103.i.i = load ptr, ptr %94, align 8
  %_102.i.i = add i64 %new_index.i.i, 1
  %_101.i.i = mul i64 %_102.i.i, 24
  %_104.i.i = sub nsw i64 0, %_101.i.i
  %dst.i.i = getelementptr inbounds i8, ptr %_103.i.i, i64 %_104.i.i
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %dst.i.i, ptr align 1 %_23.i.i, i64 24, i1 false)
  br label %bb2.i.i

terminate.i.i:                                    ; preds = %cleanup.i.i
  %95 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #27
  unreachable

bb9.i.i:                                          ; preds = %cleanup.i.i
  %96 = load ptr, ptr %2, align 8
  %97 = getelementptr inbounds i8, ptr %2, i64 8
  %98 = load i32, ptr %97, align 8
  %99 = insertvalue { ptr, i32 } poison, ptr %96, 0
  %100 = insertvalue { ptr, i32 } %99, i32 %98, 1
  resume { ptr, i32 } %100

_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner12resize_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit.i: ; preds = %bb4.i.i, %bb11.i.i
  %101 = load i64, ptr %_0.i.i, align 8
  %102 = getelementptr inbounds i8, ptr %_0.i.i, i64 8
  %103 = load i64, ptr %102, align 8
  %104 = insertvalue { i64, i64 } poison, i64 %101, 0
  %105 = insertvalue { i64, i64 } %104, i64 %103, 1
  store i64 %101, ptr %_0.i, align 8
  %106 = getelementptr inbounds i8, ptr %_0.i, i64 8
  store i64 %103, ptr %106, align 8
  br label %bb6.i

bb2.i:                                            ; preds = %bb13.i
; call <hashbrown::raw::RawTableInner>::rehash_in_place
  call void @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_placeCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %_9, ptr align 8 @vtable.0, i64 24, ptr %3)
  store i64 -1, ptr %_0.i, align 8
  %107 = getelementptr inbounds i8, ptr %_0.i, i64 8
  store i64 undef, ptr %107, align 8
  br label %bb6.i

bb6.i:                                            ; preds = %bb2.i, %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner12resize_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit.i
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit

_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit: ; preds = %bb8.i, %bb6.i
  %108 = load i64, ptr %_0.i, align 8
  %109 = getelementptr inbounds i8, ptr %_0.i, i64 8
  %110 = load i64, ptr %109, align 8
  %111 = insertvalue { i64, i64 } poison, i64 %108, 0
  %112 = insertvalue { i64, i64 } %111, i64 %110, 1
  %_0.0 = extractvalue { i64, i64 } %112, 0
  %_0.1 = extractvalue { i64, i64 } %112, 1
  br label %bb4

bb4:                                              ; preds = %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main.exit
  %113 = insertvalue { i64, i64 } poison, i64 %_0.0, 0
  %114 = insertvalue { i64, i64 } %113, i64 %_0.1, 1
  ret { i64, i64 } %114

bb1:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable

bb7:                                              ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTable<(&str, u32)>>::find_or_find_insert_index::<hashbrown::map::equivalent_key<&str, &str, u32>::{closure#0}, hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, ptr } @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE25find_or_find_insert_indexNCINvNtB8_3map14equivalent_keyBQ_BQ_mE0NCINvB1r_11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsfnerkZZtbHL_4main(ptr align 8 %self, i64 %hash, ptr align 8 %0, ptr align 8 %hasher) unnamed_addr #0 personality ptr @rust_eh_personality !guid !83 {
start:
  %ptr = alloca [8 x i8], align 8
  %_10 = alloca [16 x i8], align 8
  %_6 = alloca [16 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %eq = alloca [8 x i8], align 8
  store ptr %0, ptr %eq, align 8
; call <hashbrown::raw::RawTable<(&str, u32)>>::reserve::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
  call void @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsfnerkZZtbHL_4main(ptr align 8 %self, i64 1, ptr align 8 %hasher)
  br label %bb1

bb1:                                              ; preds = %start
  store ptr %eq, ptr %_10, align 8
  %1 = getelementptr inbounds i8, ptr %_10, i64 8
  store ptr %self, ptr %1, align 8
; call <hashbrown::raw::RawTableInner>::find_or_find_insert_index_inner
  %2 = call { i64, i64 } @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner31find_or_find_insert_index_innerCsfnerkZZtbHL_4main(ptr align 8 %self, i64 %hash, ptr %_10, ptr align 8 @vtable.1)
  %3 = extractvalue { i64, i64 } %2, 0
  %4 = extractvalue { i64, i64 } %2, 1
  store i64 %3, ptr %_6, align 8
  %5 = getelementptr inbounds i8, ptr %_6, i64 8
  store i64 %4, ptr %5, align 8
  br label %bb2

bb2:                                              ; preds = %bb1
  %_13 = load i64, ptr %_6, align 8
  %6 = getelementptr inbounds i8, ptr %_6, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = trunc nuw i64 %_13 to i1
  br i1 %8, label %bb4, label %bb5

bb4:                                              ; preds = %bb2
  %9 = getelementptr inbounds i8, ptr %_6, i64 8
  %index1 = load i64, ptr %9, align 8
  %10 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %index1, ptr %10, align 8
  store i64 1, ptr %_0, align 8
  br label %bb6

bb5:                                              ; preds = %bb2
  %11 = getelementptr inbounds i8, ptr %_6, i64 8
  %index = load i64, ptr %11, align 8
  %_22 = load ptr, ptr %self, align 8
  br label %bb11

bb11:                                             ; preds = %bb5
  br label %bb15

bb15:                                             ; preds = %bb11
  %_27 = sub nsw i64 0, %index
  %12 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %_22, i64 %_27
  store ptr %12, ptr %ptr, align 8
  br label %bb13

bb13:                                             ; preds = %bb15
  br label %bb12

bb12:                                             ; preds = %bb13
  %_26 = load ptr, ptr %ptr, align 8
  %13 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %_26, ptr %13, align 8
  store i64 0, ptr %_0, align 8
  br label %bb6

bb6:                                              ; preds = %bb4, %bb12
  %14 = load i64, ptr %_0, align 8
  %15 = getelementptr inbounds i8, ptr %_0, i64 8
  %16 = load ptr, ptr %15, align 8
  %17 = insertvalue { i64, ptr } poison, i64 %14, 0
  %18 = insertvalue { i64, ptr } %17, ptr %16, 1
  ret { i64, ptr } %18

bb3:                                              ; No predecessors!
  unreachable

bb8:                                              ; No predecessors!
  unreachable

bb9:                                              ; No predecessors!
  unreachable

bb10:                                             ; No predecessors!
  unreachable

bb14:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTable<(&str, u32)>>::reserve::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsfnerkZZtbHL_4main(ptr align 8 %self, i64 %additional, ptr align 8 %hasher) unnamed_addr #2 personality ptr @rust_eh_personality !guid !84 {
start:
  %0 = getelementptr inbounds i8, ptr %self, i64 16
  %_5 = load i64, ptr %0, align 8
  %b = icmp ugt i64 %additional, %_5
  br i1 %b, label %bb6, label %bb8

bb8:                                              ; preds = %start
  br label %bb2

bb6:                                              ; preds = %start
; call <hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
  %1 = call { i64, i64 } @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE14reserve_rehashNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsfnerkZZtbHL_4main(ptr align 8 %self, i64 %additional, ptr align 8 %hasher, i1 zeroext true)
  %result.0 = extractvalue { i64, i64 } %1, 0
  %result.1 = extractvalue { i64, i64 } %1, 1
  br label %bb1

bb2:                                              ; preds = %bb1, %bb8
  ret void

bb1:                                              ; preds = %bb6
  %2 = icmp eq i64 %result.0, -1
  %_10 = select i1 %2, i64 0, i64 1
  %_12 = icmp eq i64 %_10, 0
  br label %bb2

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable
}

; <core::fmt::builders::DebugMap>::entries::<&&str, &u32, std::collections::hash::map::Iter<&str, u32>>
; Function Attrs: nonlazybind uwtable
define internal align 8 ptr @_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %entries) unnamed_addr #2 personality ptr @rust_eh_personality !guid !85 {
start:
  %v = alloca [8 x i8], align 8
  %k = alloca [8 x i8], align 8
  %_5 = alloca [16 x i8], align 8
  %iter = alloca [40 x i8], align 8
  %_3 = alloca [40 x i8], align 8
; call <std::collections::hash::map::Iter<&str, u32> as core::iter::traits::collect::IntoIterator>::into_iter
  call void @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterRemENtB2_12IntoIterator9into_iterCsfnerkZZtbHL_4main(ptr sret([40 x i8]) align 8 %_3, ptr align 8 %entries)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %iter, ptr align 8 %_3, i64 40, i1 false)
  br label %bb2

bb2:                                              ; preds = %bb9, %start
; call <std::collections::hash::map::Iter<&str, u32> as core::iter::traits::iterator::Iterator>::next
  %0 = call { ptr, ptr } @_RNvXsy_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsfnerkZZtbHL_4main(ptr align 8 %iter)
  %1 = extractvalue { ptr, ptr } %0, 0
  %2 = extractvalue { ptr, ptr } %0, 1
  store ptr %1, ptr %_5, align 8
  %3 = getelementptr inbounds i8, ptr %_5, i64 8
  store ptr %2, ptr %3, align 8
  br label %bb3

bb3:                                              ; preds = %bb2
  %4 = load ptr, ptr %_5, align 8
  %5 = getelementptr inbounds i8, ptr %_5, i64 8
  %6 = load ptr, ptr %5, align 8
  %7 = ptrtoint ptr %4 to i64
  %8 = icmp eq i64 %7, 0
  %_7 = select i1 %8, i64 0, i64 1
  %9 = trunc nuw i64 %_7 to i1
  br i1 %9, label %bb5, label %bb6

bb5:                                              ; preds = %bb3
  %10 = load ptr, ptr %_5, align 8
  store ptr %10, ptr %k, align 8, !captures !86
  %11 = getelementptr inbounds i8, ptr %_5, i64 8
  %12 = load ptr, ptr %11, align 8
  store ptr %12, ptr %v, align 8, !captures !86
; call <core::fmt::builders::DebugMap>::entry
  %_10 = call align 8 ptr @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap5entry(ptr align 8 %self, ptr %k, ptr align 8 @vtable.2, ptr %v, ptr align 8 @vtable.3)
  br label %bb7

bb6:                                              ; preds = %bb3
  ret ptr %self

bb7:                                              ; preds = %bb5
  br label %bb8

bb8:                                              ; preds = %bb7
  br label %bb9

bb9:                                              ; preds = %bb8
  br label %bb2

bb4:                                              ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable

bb12:                                             ; No predecessors!
  unreachable

bb13:                                             ; No predecessors!
  unreachable

bb14:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTableInner>::drop_elements::<(&str, u32)>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner13drop_elementsTRemEECsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #2 !guid !87 {
start:
  br label %bb8

bb8:                                              ; preds = %start
  ret void

bb1:                                              ; No predecessors!
  unreachable

bb2:                                              ; No predecessors!
  unreachable

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable

bb7:                                              ; No predecessors!
  unreachable

bb9:                                              ; No predecessors!
  unreachable

bb10:                                             ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable

bb12:                                             ; No predecessors!
  unreachable

bb13:                                             ; No predecessors!
  unreachable

bb14:                                             ; No predecessors!
  unreachable

bb15:                                             ; No predecessors!
  unreachable

bb16:                                             ; No predecessors!
  unreachable

bb17:                                             ; No predecessors!
  unreachable

bb18:                                             ; No predecessors!
  unreachable

bb19:                                             ; No predecessors!
  unreachable

bb20:                                             ; No predecessors!
  unreachable

bb21:                                             ; No predecessors!
  unreachable

bb22:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTableInner>::drop_inner_table::<(&str, u32), alloc::alloc::Global>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner16drop_inner_tableTRemENtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main(ptr align 8 %self, ptr %alloc, i64 %table_layout.0, i64 %table_layout.1) unnamed_addr #2 !guid !88 {
start:
  %option = alloca [24 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_6 = load i64, ptr %0, align 8
  %_4 = icmp eq i64 %_6, 0
  br i1 %_4, label %bb3, label %bb1

bb1:                                              ; preds = %start
; call <hashbrown::raw::RawTableInner>::drop_elements::<(&str, u32)>
  call void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner13drop_elementsTRemEECsfnerkZZtbHL_4main(ptr align 8 %self)
  %1 = getelementptr inbounds i8, ptr %self, i64 8
  %_16 = load i64, ptr %1, align 8
  %_10 = add i64 %_16, 1
; call <hashbrown::raw::TableLayout>::calculate_layout_for
  call void @_RNvMs1_NtCsgIrrxA641RM_9hashbrown3rawNtB5_11TableLayout20calculate_layout_forCsfnerkZZtbHL_4main(ptr sret([24 x i8]) align 8 %option, i64 %table_layout.0, i64 %table_layout.1, i64 %_10)
  %2 = load i64, ptr %option, align 8
  %3 = icmp eq i64 %2, 0
  %_17 = select i1 %3, i64 0, i64 1
  %_22 = icmp eq i64 %_17, 1
  %layout.0 = load i64, ptr %option, align 8
  %4 = getelementptr inbounds i8, ptr %option, i64 8
  %layout.1 = load i64, ptr %4, align 8
  %5 = getelementptr inbounds i8, ptr %option, i64 16
  %ctrl_offset = load i64, ptr %5, align 8
  %self1 = load ptr, ptr %self, align 8
  %_18 = sub nsw i64 0, %ctrl_offset
  %ptr = getelementptr inbounds i8, ptr %self1, i64 %_18
; call <alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCsfnerkZZtbHL_4main(ptr %alloc, ptr %ptr, i64 %layout.0, i64 %layout.1)
  br label %bb3

bb3:                                              ; preds = %bb1, %start
  ret void
}

; <hashbrown::raw::RawTableInner>::new_uninitialized::<alloc::alloc::Global>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner17new_uninitializedNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %_0, ptr %alloc, i64 %table_layout.0, i64 %table_layout.1, i64 %0, i1 zeroext %fallibility) unnamed_addr #2 !guid !89 {
start:
  %ctrl_offset = alloca [8 x i8], align 8
  %_29 = alloca [16 x i8], align 8
  %bucket_mask = alloca [8 x i8], align 8
  %_25 = alloca [32 x i8], align 8
  %option = alloca [24 x i8], align 8
  %_12 = alloca [16 x i8], align 8
  %_8 = alloca [24 x i8], align 8
  %buckets = alloca [8 x i8], align 8
  store i64 %0, ptr %buckets, align 8
  %_9 = load i64, ptr %buckets, align 8
; call <hashbrown::raw::TableLayout>::calculate_layout_for
  call void @_RNvMs1_NtCsgIrrxA641RM_9hashbrown3rawNtB5_11TableLayout20calculate_layout_forCsfnerkZZtbHL_4main(ptr sret([24 x i8]) align 8 %_8, i64 %table_layout.0, i64 %table_layout.1, i64 %_9)
  %1 = load i64, ptr %_8, align 8
  %2 = icmp eq i64 %1, 0
  %_10 = select i1 %2, i64 0, i64 1
  %3 = trunc nuw i64 %_10 to i1
  br i1 %3, label %bb3, label %bb4

bb3:                                              ; preds = %start
  %layout.0 = load i64, ptr %_8, align 8
  %4 = getelementptr inbounds i8, ptr %_8, i64 8
  %layout.1 = load i64, ptr %4, align 8
  %5 = getelementptr inbounds i8, ptr %_8, i64 16
  %6 = load i64, ptr %5, align 8
  store i64 %6, ptr %ctrl_offset, align 8
; call <alloc::alloc::Global as core::alloc::Allocator>::allocate
  %7 = call { ptr, i64 } @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator8allocateCsfnerkZZtbHL_4main(ptr %alloc, i64 %layout.0, i64 %layout.1)
  %8 = extractvalue { ptr, i64 } %7, 0
  %9 = extractvalue { ptr, i64 } %7, 1
  store ptr %8, ptr %_29, align 8
  %10 = getelementptr inbounds i8, ptr %_29, i64 8
  store i64 %9, ptr %10, align 8
  %11 = load ptr, ptr %_29, align 8
  %12 = getelementptr inbounds i8, ptr %_29, i64 8
  %13 = load i64, ptr %12, align 8
  %14 = ptrtoint ptr %11 to i64
  %15 = icmp eq i64 %14, 0
  %_30 = select i1 %15, i64 1, i64 0
  %16 = trunc nuw i64 %_30 to i1
  br i1 %16, label %bb13, label %bb14

bb4:                                              ; preds = %start
; call <hashbrown::raw::Fallibility>::capacity_overflow
  %17 = call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 zeroext %fallibility)
  %_6.0 = extractvalue { i64, i64 } %17, 0
  %_6.1 = extractvalue { i64, i64 } %17, 1
  %18 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %_6.0, ptr %18, align 8
  %19 = getelementptr inbounds i8, ptr %18, i64 8
  store i64 %_6.1, ptr %19, align 8
  store ptr null, ptr %_0, align 8
  br label %bb11

bb13:                                             ; preds = %bb3
; call <hashbrown::raw::Fallibility>::alloc_err
  %20 = call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility9alloc_err(i1 zeroext %fallibility, i64 %layout.0, i64 %layout.1)
  %_21.0 = extractvalue { i64, i64 } %20, 0
  %_21.1 = extractvalue { i64, i64 } %20, 1
  %21 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %_21.0, ptr %21, align 8
  %22 = getelementptr inbounds i8, ptr %21, i64 8
  store i64 %_21.1, ptr %22, align 8
  store ptr null, ptr %_0, align 8
  br label %bb11

bb14:                                             ; preds = %bb3
  %ptr.0 = load ptr, ptr %_29, align 8
  %23 = getelementptr inbounds i8, ptr %_29, i64 8
  %ptr.1 = load i64, ptr %23, align 8
  store ptr %ptr.0, ptr %_12, align 8
  %24 = getelementptr inbounds i8, ptr %_12, i64 8
  store i64 %ptr.1, ptr %24, align 8
  %block.0 = load ptr, ptr %_12, align 8
  %25 = getelementptr inbounds i8, ptr %_12, i64 8
  %block.1 = load i64, ptr %25, align 8
  %_14 = icmp ne i64 %block.1, %layout.1
  br i1 %_14, label %bb6, label %bb8

bb8:                                              ; preds = %bb14
  br label %bb9

bb6:                                              ; preds = %bb14
  %_34 = sub i64 %block.1, 16
  %_35 = add i64 %table_layout.0, 1
  %_36 = icmp eq i64 %_35, 0
  br i1 %_36, label %panic, label %bb15

bb9:                                              ; preds = %bb15, %bb8
  %26 = load i64, ptr %ctrl_offset, align 8
  %ptr = getelementptr inbounds nuw i8, ptr %block.0, i64 %26
  %_27 = load i64, ptr %buckets, align 8
  %_26 = sub i64 %_27, 1
  %27 = load i64, ptr %buckets, align 8
  %28 = sub i64 %27, 1
  store i64 %28, ptr %bucket_mask, align 8
  %29 = load i64, ptr %bucket_mask, align 8
  %_43 = icmp ult i64 %29, 8
  br i1 %_43, label %bb17, label %bb18

bb15:                                             ; preds = %bb6
  %x = udiv i64 %_34, %_35
  %30 = call i64 @llvm.ctlz.i64(i64 %x, i1 false)
  %_39 = trunc i64 %30 to i32
  %_38 = zext i32 %_39 to i64
  %_37 = sub i64 63, %_38
  %31 = and i64 %_37, 63
  %32 = shl i64 1, %31
  store i64 %32, ptr %buckets, align 8
  %33 = load i64, ptr %buckets, align 8
; call <hashbrown::raw::TableLayout>::calculate_layout_for
  call void @_RNvMs1_NtCsgIrrxA641RM_9hashbrown3rawNtB5_11TableLayout20calculate_layout_forCsfnerkZZtbHL_4main(ptr sret([24 x i8]) align 8 %option, i64 %table_layout.0, i64 %table_layout.1, i64 %33)
  %34 = load i64, ptr %option, align 8
  %35 = icmp eq i64 %34, 0
  %_41 = select i1 %35, i64 0, i64 1
  %_50 = icmp eq i64 %_41, 1
  %oversized_layout.0 = load i64, ptr %option, align 8
  %36 = getelementptr inbounds i8, ptr %option, i64 8
  %oversized_layout.1 = load i64, ptr %36, align 8
  %37 = getelementptr inbounds i8, ptr %option, i64 16
  %38 = load i64, ptr %37, align 8
  store i64 %38, ptr %ctrl_offset, align 8
  br label %bb9

panic:                                            ; preds = %bb6
; call core::panicking::panic_const::panic_const_div_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_div_by_zero(ptr align 8 @alloc_20dec72f73caa560f22beb7c3c7f05f8) #25
  unreachable

bb18:                                             ; preds = %bb9
  %39 = load i64, ptr %bucket_mask, align 8
  %_45 = add i64 %39, 1
  %_44 = udiv i64 %_45, 8
  %40 = mul i64 %_44, 7
  store i64 %40, ptr %bucket_mask, align 8
  br label %bb19

bb17:                                             ; preds = %bb9
  br label %bb19

bb19:                                             ; preds = %bb17, %bb18
  %41 = getelementptr inbounds i8, ptr %_25, i64 8
  store i64 %_26, ptr %41, align 8
  store ptr %ptr, ptr %_25, align 8
  %42 = load i64, ptr %bucket_mask, align 8
  %43 = getelementptr inbounds i8, ptr %_25, i64 16
  store i64 %42, ptr %43, align 8
  %44 = getelementptr inbounds i8, ptr %_25, i64 24
  store i64 0, ptr %44, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_25, i64 32, i1 false)
  br label %bb11

bb11:                                             ; preds = %bb4, %bb13, %bb19
  ret void

bb5:                                              ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTableInner>::fallible_with_capacity::<alloc::alloc::Global>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %_0, ptr %alloc, i64 %table_layout.0, i64 %table_layout.1, i64 %capacity, i1 zeroext %fallibility) unnamed_addr #0 !guid !90 {
start:
  %v = alloca [32 x i8], align 8
  %result = alloca [32 x i8], align 8
  %self2 = alloca [32 x i8], align 8
  %_11 = alloca [32 x i8], align 8
  %self1 = alloca [16 x i8], align 8
  %self = alloca [16 x i8], align 8
  %_5 = alloca [16 x i8], align 8
  %0 = icmp eq i64 %capacity, 0
  br i1 %0, label %bb1, label %bb2

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 @anon.fb3dfbfca08dbb6026ea91fc1f320539.2, i64 32, i1 false)
  br label %bb6

bb2:                                              ; preds = %start
; call hashbrown::raw::capacity_to_buckets
  %1 = call { i64, i64 } @_RNvNtCsgIrrxA641RM_9hashbrown3raw19capacity_to_bucketsCsfnerkZZtbHL_4main(i64 %capacity, i64 %table_layout.0, i64 %table_layout.1)
  %2 = extractvalue { i64, i64 } %1, 0
  %3 = extractvalue { i64, i64 } %1, 1
  store i64 %2, ptr %self1, align 8
  %4 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %3, ptr %4, align 8
  %_17 = load i64, ptr %self1, align 8
  %5 = getelementptr inbounds i8, ptr %self1, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = trunc nuw i64 %_17 to i1
  br i1 %7, label %bb10, label %bb9

bb6:                                              ; preds = %bb13, %bb1
  br label %bb8

bb10:                                             ; preds = %bb2
  %8 = getelementptr inbounds i8, ptr %self1, i64 8
  %v3 = load i64, ptr %8, align 8
  %9 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %v3, ptr %9, align 8
  store i64 -1, ptr %self, align 8
  %10 = getelementptr inbounds i8, ptr %self, i64 8
  %v4 = load i64, ptr %10, align 8
  %11 = getelementptr inbounds i8, ptr %_5, i64 8
  store i64 %v4, ptr %11, align 8
  store i64 -1, ptr %_5, align 8
  %12 = getelementptr inbounds i8, ptr %_5, i64 8
  %buckets = load i64, ptr %12, align 8
; call <hashbrown::raw::RawTableInner>::new_uninitialized::<alloc::alloc::Global>
  call void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner17new_uninitializedNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %self2, ptr %alloc, i64 %table_layout.0, i64 %table_layout.1, i64 %buckets, i1 zeroext %fallibility)
  %13 = load ptr, ptr %self2, align 8
  %14 = ptrtoint ptr %13 to i64
  %15 = icmp eq i64 %14, 0
  %_26 = select i1 %15, i64 1, i64 0
  %16 = trunc nuw i64 %_26 to i1
  br i1 %16, label %bb12, label %bb13

bb9:                                              ; preds = %bb2
; call <hashbrown::raw::Fallibility>::capacity_overflow
  %17 = call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 zeroext %fallibility)
  %_19.0 = extractvalue { i64, i64 } %17, 0
  %_19.1 = extractvalue { i64, i64 } %17, 1
  store i64 %_19.0, ptr %self, align 8
  %18 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %_19.1, ptr %18, align 8
  %e.0 = load i64, ptr %self, align 8
  %19 = getelementptr inbounds i8, ptr %self, i64 8
  %e.1 = load i64, ptr %19, align 8
  store i64 %e.0, ptr %_5, align 8
  %20 = getelementptr inbounds i8, ptr %_5, i64 8
  store i64 %e.1, ptr %20, align 8
  %residual.0 = load i64, ptr %_5, align 8
  %21 = getelementptr inbounds i8, ptr %_5, i64 8
  %residual.1 = load i64, ptr %21, align 8
  %22 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %residual.0, ptr %22, align 8
  %23 = getelementptr inbounds i8, ptr %22, i64 8
  store i64 %residual.1, ptr %23, align 8
  store ptr null, ptr %_0, align 8
  br label %bb7

bb7:                                              ; preds = %bb12, %bb9
  br label %bb8

bb12:                                             ; preds = %bb10
  %24 = getelementptr inbounds i8, ptr %self2, i64 8
  %e.05 = load i64, ptr %24, align 8
  %25 = getelementptr inbounds i8, ptr %24, i64 8
  %e.16 = load i64, ptr %25, align 8
  %26 = getelementptr inbounds i8, ptr %_11, i64 8
  store i64 %e.05, ptr %26, align 8
  %27 = getelementptr inbounds i8, ptr %26, i64 8
  store i64 %e.16, ptr %27, align 8
  store ptr null, ptr %_11, align 8
  %28 = getelementptr inbounds i8, ptr %_11, i64 8
  %residual.07 = load i64, ptr %28, align 8
  %29 = getelementptr inbounds i8, ptr %28, i64 8
  %residual.18 = load i64, ptr %29, align 8
  %30 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %residual.07, ptr %30, align 8
  %31 = getelementptr inbounds i8, ptr %30, i64 8
  store i64 %residual.18, ptr %31, align 8
  store ptr null, ptr %_0, align 8
  br label %bb7

bb13:                                             ; preds = %bb10
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v, ptr align 8 %self2, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_11, ptr align 8 %v, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %result, ptr align 8 %_11, i64 32, i1 false)
  %_31 = load ptr, ptr %result, align 8
  %32 = getelementptr inbounds i8, ptr %result, i64 8
  %_34 = load i64, ptr %32, align 8
  %_33 = add i64 %_34, 1
  %count = add i64 %_33, 16
  %33 = mul i64 1, %count
  call void @llvm.memset.p0.i64(ptr align 1 %_31, i8 -1, i64 %33, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %result, i64 32, i1 false)
  br label %bb6

bb8:                                              ; preds = %bb7, %bb6
  ret void

bb4:                                              ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawIterRange<(&str, u32)>>::next_impl::<false>
; Function Attrs: nonlazybind uwtable
define internal ptr @_RINvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB6_12RawIterRangeTRemEE9next_implKb0_ECsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #2 !guid !91 {
start:
  %ptr2 = alloca [8 x i8], align 8
  %ptr = alloca [8 x i8], align 8
  %_22 = alloca [2 x i8], align 2
  %self1 = alloca [16 x i8], align 8
  %_2 = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 8
  br label %bb1

bb1:                                              ; preds = %bb21, %start
  %0 = getelementptr inbounds i8, ptr %self, i64 24
  %self3 = load i16, ptr %0, align 8
  store i16 %self3, ptr %_22, align 2
  %1 = load i16, ptr %_22, align 2
  %2 = icmp eq i16 %1, 0
  %_23 = select i1 %2, i64 0, i64 1
  %3 = trunc nuw i64 %_23 to i1
  br i1 %3, label %bb8, label %bb9

bb8:                                              ; preds = %bb1
  %nonzero = load i16, ptr %_22, align 2
  %4 = call i16 @llvm.cttz.i16(i16 %nonzero, i1 true)
  %_28 = zext i16 %4 to i32
  %_25 = zext i32 %_28 to i64
  %5 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %_25, ptr %5, align 8
  store i64 1, ptr %self1, align 8
  %6 = getelementptr inbounds i8, ptr %self1, i64 8
  %bit = load i64, ptr %6, align 8
  %7 = getelementptr inbounds i8, ptr %self, i64 24
  %self4 = load i16, ptr %7, align 8
  %_35 = sub i16 %self4, 1
  %_34 = and i16 %self4, %_35
  %8 = getelementptr inbounds i8, ptr %self, i64 24
  store i16 %_34, ptr %8, align 8
  %9 = getelementptr inbounds i8, ptr %_2, i64 8
  store i64 %bit, ptr %9, align 8
  store i64 1, ptr %_2, align 8
  %10 = getelementptr inbounds i8, ptr %_2, i64 8
  %index = load i64, ptr %10, align 8
  br label %bb12

bb9:                                              ; preds = %bb1
  %11 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %12 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %11, ptr %self1, align 8
  %13 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %12, ptr %13, align 8
  br label %bb5

bb12:                                             ; preds = %bb8
  %self5 = load ptr, ptr %self, align 8
  br label %bb16

bb16:                                             ; preds = %bb12
  %_48 = sub nsw i64 0, %index
  %14 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %self5, i64 %_48
  store ptr %14, ptr %ptr, align 8
  br label %bb14

bb14:                                             ; preds = %bb16
  br label %bb13

bb13:                                             ; preds = %bb14
  %_47 = load ptr, ptr %ptr, align 8
  store ptr %_47, ptr %_0, align 8
  br label %bb6

bb6:                                              ; preds = %bb13
  %15 = load ptr, ptr %_0, align 8
  ret ptr %15

bb5:                                              ; preds = %bb9
  %16 = getelementptr inbounds i8, ptr %self, i64 8
  %self6 = load ptr, ptr %16, align 8
; call core::core_arch::x86::sse2::_mm_load_si128
  %self7 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_load_si128CsfnerkZZtbHL_4main(ptr %self6)
; call core::core_arch::x86::sse2::_mm_movemask_epi8
  %_57 = call i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %self7)
  %_56 = trunc i32 %_57 to i16
  %_55 = xor i16 %_56, -1
  %17 = getelementptr inbounds i8, ptr %self, i64 24
  store i16 %_55, ptr %17, align 8
  br label %bb20

bb20:                                             ; preds = %bb5
  %self8 = load ptr, ptr %self, align 8
  br label %bb24

bb24:                                             ; preds = %bb20
  %18 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %self8, i64 -16
  store ptr %18, ptr %ptr2, align 8
  br label %bb22

bb22:                                             ; preds = %bb24
  br label %bb21

bb21:                                             ; preds = %bb22
  %_65 = load ptr, ptr %ptr2, align 8
  store ptr %_65, ptr %self, align 8
  %19 = getelementptr inbounds i8, ptr %self, i64 8
  %self9 = load ptr, ptr %19, align 8
  %_17 = getelementptr inbounds nuw i8, ptr %self9, i64 16
  %20 = getelementptr inbounds i8, ptr %self, i64 8
  store ptr %_17, ptr %20, align 8
  br label %bb1

bb7:                                              ; No predecessors!
  unreachable

bb2:                                              ; No predecessors!
  unreachable

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable

bb15:                                             ; No predecessors!
  unreachable

bb19:                                             ; No predecessors!
  unreachable

bb23:                                             ; No predecessors!
  unreachable
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsfnerkZZtbHL_4main(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #2 !guid !92 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.4, i64 %argc, ptr %argv, i8 %sigpipe)
  ret i64 %_0
}

; core::intrinsics::rotate_left::<u64>
; Function Attrs: nounwind nonlazybind uwtable
define internal i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %x, i32 %shift) unnamed_addr #4 personality ptr @rust_eh_personality !guid !93 {
start:
  %_3 = urem i32 %shift, 64
  %0 = zext i32 %_3 to i64
  %_0 = call i64 @llvm.fshl.i64(i64 %x, i64 %x, i64 %0)
  ret i64 %_0
}

; core::intrinsics::is_val_statically_known::<bool>
; Function Attrs: nounwind nonlazybind uwtable
define internal zeroext i1 @_RINvNtCsiNekjdl96nZ_4core10intrinsics23is_val_statically_knownbECsfnerkZZtbHL_4main(i1 zeroext %_arg) unnamed_addr #4 !guid !94 {
start:
  ret i1 false
}

; core::intrinsics::typed_swap_nonoverlapping::<hashbrown::raw::RawTableInner>
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core10intrinsics25typed_swap_nonoverlappingNtNtCsgIrrxA641RM_9hashbrown3raw13RawTableInnerECsfnerkZZtbHL_4main(ptr %x, ptr %y) unnamed_addr #5 personality ptr @rust_eh_personality !guid !95 {
start:
; invoke core::ptr::swap_nonoverlapping::<hashbrown::raw::RawTableInner>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr19swap_nonoverlappingNtNtCsgIrrxA641RM_9hashbrown3raw13RawTableInnerECsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 1, ptr align 8 @alloc_e0606e344c9ca84801e5bffec04578ca)
          to label %bb1 unwind label %terminate

terminate:                                        ; preds = %start
  %0 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #27
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; core::cmp::max::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core3cmp3maxmECsfnerkZZtbHL_4main(i32 %v1, i32 %v2) unnamed_addr #0 !guid !96 {
start:
; call <u32 as core::cmp::Ord>::max
  %_0 = call i32 @_RNvXs11_NtNtCsiNekjdl96nZ_4core3cmp5implsmNtB8_3Ord3maxCsfnerkZZtbHL_4main(i32 %v1, i32 %v2)
  ret i32 %_0
}

; core::ptr::swap_chunk::<1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj1_ECsfnerkZZtbHL_4main(ptr %x, ptr %y) unnamed_addr #0 !guid !97 {
start:
  %_4 = alloca [1 x i8], align 1
  %_3 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_3, ptr align 1 %x, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_4, ptr align 1 %y, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x, ptr align 1 %_4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %y, ptr align 1 %_3, i64 1, i1 false)
  ret void
}

; core::ptr::swap_chunk::<2>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj2_ECsfnerkZZtbHL_4main(ptr %x, ptr %y) unnamed_addr #0 !guid !98 {
start:
  %_4 = alloca [2 x i8], align 1
  %_3 = alloca [2 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_3, ptr align 1 %x, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_4, ptr align 1 %y, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x, ptr align 1 %_4, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %y, ptr align 1 %_3, i64 2, i1 false)
  ret void
}

; core::ptr::swap_chunk::<4>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj4_ECsfnerkZZtbHL_4main(ptr %x, ptr %y) unnamed_addr #0 !guid !99 {
start:
  %_4 = alloca [4 x i8], align 1
  %_3 = alloca [4 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_3, ptr align 1 %x, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_4, ptr align 1 %y, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x, ptr align 1 %_4, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %y, ptr align 1 %_3, i64 4, i1 false)
  ret void
}

; core::ptr::swap_chunk::<8>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsfnerkZZtbHL_4main(ptr %x, ptr %y) unnamed_addr #0 !guid !100 {
start:
  %_4 = alloca [8 x i8], align 1
  %_3 = alloca [8 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_3, ptr align 1 %x, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_4, ptr align 1 %y, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x, ptr align 1 %_4, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %y, ptr align 1 %_3, i64 8, i1 false)
  ret void
}

; core::ptr::swap_nonoverlapping::<hashbrown::raw::RawTableInner>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr19swap_nonoverlappingNtNtCsgIrrxA641RM_9hashbrown3raw13RawTableInnerECsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %count, ptr align 8 %0) unnamed_addr #0 !guid !101 {
start:
  %_10 = alloca [8 x i8], align 8
  br label %bb1

bb1:                                              ; preds = %start
; call core::ptr::swap_nonoverlapping::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19swap_nonoverlapping18precondition_checkCsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 32, i64 8, i64 %count, ptr align 8 %0) #24
  br label %bb3

bb3:                                              ; preds = %bb1
  %bytes = mul nuw nsw i64 %count, 32
  store i64 %bytes, ptr %_10, align 8
  %1 = load i64, ptr %_10, align 8
  %2 = icmp eq i64 %1, 0
  %_11 = select i1 %2, i64 0, i64 1
  %3 = trunc nuw i64 %_11 to i1
  br i1 %3, label %bb4, label %bb6

bb4:                                              ; preds = %bb3
  %bytes1 = load i64, ptr %_10, align 8
; call core::ptr::swap_nonoverlapping_bytes
  call void @_RNvNtCsiNekjdl96nZ_4core3ptr25swap_nonoverlapping_bytesCsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %bytes1)
  br label %bb7

bb6:                                              ; preds = %bb3
  br label %bb7

bb7:                                              ; preds = %bb6, %bb4
  ret void

bb9:                                              ; No predecessors!
  unreachable
}

; core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !102 {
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
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECsfnerkZZtbHL_4main(ptr align 8 %_1)
  br label %bb1
}

; core::ptr::drop_glue::<hashbrown::scopeguard::ScopeGuard<hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::prepare_resize<alloc::alloc::Global>::{closure#0}>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown10scopeguard10ScopeGuardNtNtBG_3raw13RawTableInnerNCINvMsa_B1u_B1s_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0EECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !103 {
start:
; call <hashbrown::scopeguard::ScopeGuard<hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::prepare_resize<alloc::alloc::Global>::{closure#0}> as core::ops::drop::Drop>::drop
  call void @_RNvXs1_NtCsgIrrxA641RM_9hashbrown10scopeguardINtB5_10ScopeGuardNtNtB7_3raw13RawTableInnerNCINvMsa_B11_BZ_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0ENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<hashbrown::scopeguard::ScopeGuard<&mut hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::rehash_in_place::{closure#0}>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown10scopeguard10ScopeGuardQNtNtBG_3raw13RawTableInnerNCNvMsa_B1v_B1t_15rehash_in_place0EECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !104 {
start:
; call <hashbrown::scopeguard::ScopeGuard<&mut hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::rehash_in_place::{closure#0}> as core::ops::drop::Drop>::drop
  call void @_RNvXs1_NtCsgIrrxA641RM_9hashbrown10scopeguardINtB5_10ScopeGuardQNtNtB7_3raw13RawTableInnerNCNvMsa_B12_B10_15rehash_in_place0ENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<hashbrown::map::HashMap<&str, u32, std::hash::random::RandomState>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !105 {
start:
; call core::ptr::drop_glue::<hashbrown::raw::RawTable<(&str, u32)>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3raw8RawTableTRemEEECsfnerkZZtbHL_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<hashbrown::raw::RawTable<(&str, u32)>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3raw8RawTableTRemEEECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !106 {
start:
; call <hashbrown::raw::RawTable<(&str, u32)> as core::ops::drop::Drop>::drop
  call void @_RNvXsg_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::io::error::ErrorData<core::io::error::CustomOwner>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtB4_2io5error9ErrorDataNtBE_11CustomOwnerEECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !107 {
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
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error11CustomOwnerECsfnerkZZtbHL_4main(ptr align 8 %1)
  br label %bb1

bb1:                                              ; preds = %bb2, %start, %start, %start
  ret void
}

; core::ptr::drop_glue::<std::collections::hash::map::HashMap<&str, u32>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !108 {
start:
; call core::ptr::drop_glue::<hashbrown::map::HashMap<&str, u32, std::hash::random::RandomState>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsfnerkZZtbHL_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNvNtNtB4_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrEECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !109 {
start:
  %0 = getelementptr inbounds i8, ptr %_1, i64 8
; call core::ptr::drop_glue::<core::result::Result<(), core::io::error::Error>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECsfnerkZZtbHL_4main(ptr align 8 %0)
  ret void
}

; core::ptr::drop_glue::<core::io::error::CustomOwner>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error11CustomOwnerECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !110 {
start:
; call <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
  call void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::io::error::Error>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !111 {
start:
; call core::ptr::drop_glue::<core::io::error::repr::Repr>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECsfnerkZZtbHL_4main(ptr align 8 %_1)
  ret void
}

; core::ptr::drop_glue::<core::io::error::repr::Repr>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtNtB4_2io5error4repr4ReprECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !112 {
start:
; call <core::io::error::repr::Repr as core::ops::drop::Drop>::drop
  call void @_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %_1)
  ret void
}

; core::hint::black_box::<u32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsfnerkZZtbHL_4main(i32 %dummy) unnamed_addr #0 !guid !113 {
start:
  %_0 = alloca [4 x i8], align 4
  store i32 %dummy, ptr %_0, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr %_0), !srcloc !114
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfnerkZZtbHL_4main(ptr %f) unnamed_addr #6 !guid !115 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsfnerkZZtbHL_4main(ptr %f)
  call void asm sideeffect "", "~{memory}"(), !srcloc !114
  ret void
}

; core::io::write::default_write_fmt::<std::sys::stdio::unix::Stderr>
; Function Attrs: nonlazybind uwtable
define internal ptr @_RINvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrECsfnerkZZtbHL_4main(ptr %this, ptr %args.0, ptr %args.1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !116 {
start:
  %0 = alloca [16 x i8], align 8
  %output = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 8
  store ptr %this, ptr %output, align 8
  %1 = getelementptr inbounds i8, ptr %output, i64 8
  store ptr null, ptr %1, align 8
; invoke core::fmt::write
  %_4 = invoke zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr %output, ptr align 8 @vtable.5, ptr %args.0, ptr %args.1)
          to label %bb1 unwind label %cleanup

bb8:                                              ; preds = %cleanup
; invoke core::ptr::drop_glue::<core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNvNtNtB4_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrEECsfnerkZZtbHL_4main(ptr align 8 %output) #26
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
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECsfnerkZZtbHL_4main(ptr align 8 %11)
  br label %bb7

bb7:                                              ; preds = %bb5, %bb4
  %12 = load ptr, ptr %_0, align 8
  ret ptr %12

bb6:                                              ; preds = %bb3
; invoke core::panicking::panic_fmt
  invoke void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_a439077caaee6bab9af745f1531d72a4, ptr inttoptr (i64 173 to ptr), ptr align 8 @alloc_856326d5b2864c527e4d82ab9ff9d00a) #25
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #27
  unreachable

bb9:                                              ; preds = %bb8
  %16 = load ptr, ptr %0, align 8
  %17 = getelementptr inbounds i8, ptr %0, i64 8
  %18 = load i32, ptr %17, align 8
  %19 = insertvalue { ptr, i32 } poison, ptr %16, 0
  %20 = insertvalue { ptr, i32 } %19, i32 %18, 1
  resume { ptr, i32 } %20
}

; core::io::error::repr::decode_repr::<core::io::error::CustomOwner, <core::io::error::repr::Repr as core::ops::drop::Drop>::drop::{closure#0}>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECsfnerkZZtbHL_4main(ptr sret([16 x i8]) align 8 %_0, ptr %ptr) unnamed_addr #0 personality ptr @rust_eh_personality !guid !117 {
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking5panic(ptr @alloc_a500d906b91607583596fa15e63c2ada, i64 40, ptr align 8 @alloc_b29b5cc2ee9f7abe1501474cdd493101) #25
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
  %1 = call i8 @_RNvMsf_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_9ErrorKind9from_primCsfnerkZZtbHL_4main(i32 %kind_bits)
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
  %_17 = call ptr @_RNCNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4ReprNtNtNtBd_3ops4drop4Drop4drop0CsfnerkZZtbHL_4main(ptr %_33)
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
  call void @_RNvNvNtCsiNekjdl96nZ_4core4hint21unreachable_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr align 8 @alloc_8161f61f694b2723824e0114297f81e5) #24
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
define internal void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprRNtB4_6CustomNCNvMs0_B2_NtB2_4Repr4data0ECsfnerkZZtbHL_4main(ptr sret([16 x i8]) align 8 %_0, ptr %ptr) unnamed_addr #0 personality ptr @rust_eh_personality !guid !118 {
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking5panic(ptr @alloc_a500d906b91607583596fa15e63c2ada, i64 40, ptr align 8 @alloc_b29b5cc2ee9f7abe1501474cdd493101) #25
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
  %1 = call i8 @_RNvMsf_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_9ErrorKind9from_primCsfnerkZZtbHL_4main(i32 %kind_bits)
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
  %_17 = call align 8 ptr @_RNCNvMs0_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4Repr4data0CsfnerkZZtbHL_4main(ptr %_33)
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
  call void @_RNvNvNtCsiNekjdl96nZ_4core4hint21unreachable_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr align 8 @alloc_8161f61f694b2723824e0114297f81e5) #24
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

; core::ptr::swap_nonoverlapping_bytes::swap_nonoverlapping_chunks::<8>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvNvNtCsiNekjdl96nZ_4core3ptr25swap_nonoverlapping_bytes26swap_nonoverlapping_chunksKj8_ECsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %chunks) unnamed_addr #2 !guid !119 {
start:
  %_6 = alloca [16 x i8], align 8
  %iter = alloca [16 x i8], align 8
  store i64 0, ptr %iter, align 8
  %0 = getelementptr inbounds i8, ptr %iter, i64 8
  store i64 %chunks, ptr %0, align 8
  br label %bb1

bb1:                                              ; preds = %bb6, %start
  %_19 = load i64, ptr %iter, align 8
  %1 = getelementptr inbounds i8, ptr %iter, i64 8
  %_20 = load i64, ptr %1, align 8
  %_14 = icmp ult i64 %_19, %_20
  br i1 %_14, label %bb3, label %bb4

bb4:                                              ; preds = %bb1
  ret void

bb3:                                              ; preds = %bb1
  %old = load i64, ptr %iter, align 8
  br label %bb5

bb5:                                              ; preds = %bb3
; call <usize>::unchecked_add::precondition_check
  call void @_RNvNvMs9_NtCsiNekjdl96nZ_4core3numj13unchecked_add18precondition_checkCsfnerkZZtbHL_4main(i64 %old, i64 1, ptr align 8 @alloc_68af289211a740e148117975afea7a1e) #24
  br label %bb6

bb6:                                              ; preds = %bb5
  %_18 = add nuw i64 %old, 1
  store i64 %_18, ptr %iter, align 8
  %2 = getelementptr inbounds i8, ptr %_6, i64 8
  store i64 %old, ptr %2, align 8
  store i64 1, ptr %_6, align 8
  %3 = getelementptr inbounds i8, ptr %_6, i64 8
  %i = load i64, ptr %3, align 8
  %_11 = getelementptr inbounds nuw %"core::mem::maybe_uninit::MaybeUninit<[u8; 8]>", ptr %x, i64 %i
  %_13 = getelementptr inbounds nuw %"core::mem::maybe_uninit::MaybeUninit<[u8; 8]>", ptr %y, i64 %i
; call core::ptr::swap_chunk::<8>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsfnerkZZtbHL_4main(ptr %_11, ptr %_13)
  br label %bb1
}

; <! as std::sys::thread_local::native::lazy::DestroyedState>::register_dtor::<core::cell::Cell<(u64, u64)>>
; Function Attrs: nonlazybind uwtable
define internal void @_RINvXNtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyzNtB3_14DestroyedState13register_dtorINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEECsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #2 !guid !120 {
start:
  ret void
}

; <str as core::hash::Hash>::hash::<std::hash::random::DefaultHasher>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvXs0_NtNtCsiNekjdl96nZ_4core4hash5implseNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsfnerkZZtbHL_4main(ptr %self.0, i64 %self.1, ptr align 8 %state) unnamed_addr #0 !guid !121 {
start:
; call <std::hash::random::DefaultHasher as core::hash::Hasher>::write_str
  call void @_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher9write_strCsfnerkZZtbHL_4main(ptr align 8 %state, ptr %self.0, i64 %self.1)
  ret void
}

; <&&str as core::hash::Hash>::hash::<std::hash::random::DefaultHasher>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsRReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %state) unnamed_addr #0 !guid !122 {
start:
  %_4 = load ptr, ptr %self, align 8
; call <&str as core::hash::Hash>::hash::<std::hash::random::DefaultHasher>
  call void @_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsfnerkZZtbHL_4main(ptr align 8 %_4, ptr align 8 %state)
  ret void
}

; <&str as core::hash::Hash>::hash::<std::hash::random::DefaultHasher>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %state) unnamed_addr #0 !guid !123 {
start:
  %_4.0 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_4.1 = load i64, ptr %0, align 8
; call <str as core::hash::Hash>::hash::<std::hash::random::DefaultHasher>
  call void @_RINvXs0_NtNtCsiNekjdl96nZ_4core4hash5implseNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsfnerkZZtbHL_4main(ptr %_4.0, i64 %_4.1, ptr align 8 %state)
  ret void
}

; <std::hash::random::RandomState as core::hash::BuildHasher>::hash_one::<&&str>
; Function Attrs: nonlazybind uwtable
define internal i64 @_RINvYNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher8hash_oneRReECsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !guid !124 {
start:
  %hasher = alloca [72 x i8], align 8
  %x = alloca [8 x i8], align 8
  store ptr %0, ptr %x, align 8
; call <std::hash::random::RandomState as core::hash::BuildHasher>::build_hasher
  call void @_RNvXs_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB4_11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher12build_hasherCsfnerkZZtbHL_4main(ptr sret([72 x i8]) align 8 %hasher, ptr align 8 %self)
  br label %bb1

bb1:                                              ; preds = %start
; call <&&str as core::hash::Hash>::hash::<std::hash::random::DefaultHasher>
  call void @_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsRReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsfnerkZZtbHL_4main(ptr align 8 %x, ptr align 8 %hasher)
  br label %bb2

bb2:                                              ; preds = %bb1
; call <std::hash::random::DefaultHasher as core::hash::Hasher>::finish
  %_0 = call i64 @_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher6finishCsfnerkZZtbHL_4main(ptr align 8 %hasher)
  br label %bb3

bb3:                                              ; preds = %bb2
  br label %bb4

bb4:                                              ; preds = %bb3
  ret i64 %_0

bb6:                                              ; No predecessors!
  unreachable

bb7:                                              ; No predecessors!
  unreachable

bb8:                                              ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main(ptr align 8 %_1, ptr align 8 %table, i64 %index) unnamed_addr #0 !guid !125 {
start:
  %_20 = alloca [8 x i8], align 8
  %ptr = alloca [8 x i8], align 8
  %_7 = load ptr, ptr %_1, align 8
  %_13 = load ptr, ptr %table, align 8
  br label %bb3

bb3:                                              ; preds = %start
  br label %bb7

bb7:                                              ; preds = %bb3
  %_18 = sub nsw i64 0, %index
  %0 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %_13, i64 %_18
  store ptr %0, ptr %ptr, align 8
  br label %bb5

bb5:                                              ; preds = %bb7
  br label %bb4

bb4:                                              ; preds = %bb5
  %self = load ptr, ptr %ptr, align 8
  br label %bb10

bb10:                                             ; preds = %bb4
  br label %bb13

bb13:                                             ; preds = %bb10
  %1 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %self, i64 -1
  store ptr %1, ptr %_20, align 8
  br label %bb11

bb11:                                             ; preds = %bb13
  br label %bb8

bb8:                                              ; preds = %bb11
  %_5 = load ptr, ptr %_20, align 8
; call hashbrown::map::make_hasher::<&str, u32, std::hash::random::RandomState>::{closure#0}
  %_0 = call i64 @_RNCINvNtCsgIrrxA641RM_9hashbrown3map11make_hasherRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0CsfnerkZZtbHL_4main(ptr align 8 %_7, ptr align 8 %_5)
  ret i64 %_0

bb2:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable

bb9:                                              ; No predecessors!
  unreachable

bb12:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTable<(&str, u32)>>::find_or_find_insert_index::<hashbrown::map::equivalent_key<&str, &str, u32>::{closure#0}, hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main(ptr align 8 %_1, i64 %index) unnamed_addr #0 !guid !126 {
start:
  %_20 = alloca [8 x i8], align 8
  %ptr = alloca [8 x i8], align 8
  %_6 = load ptr, ptr %_1, align 8
  %0 = getelementptr inbounds i8, ptr %_1, i64 8
  %self = load ptr, ptr %0, align 8
  %_13 = load ptr, ptr %self, align 8
  br label %bb3

bb3:                                              ; preds = %start
  br label %bb7

bb7:                                              ; preds = %bb3
  %_18 = sub nsw i64 0, %index
  %1 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %_13, i64 %_18
  store ptr %1, ptr %ptr, align 8
  br label %bb5

bb5:                                              ; preds = %bb7
  br label %bb4

bb4:                                              ; preds = %bb5
  %self1 = load ptr, ptr %ptr, align 8
  br label %bb10

bb10:                                             ; preds = %bb4
  br label %bb13

bb13:                                             ; preds = %bb10
  %2 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %self1, i64 -1
  store ptr %2, ptr %_20, align 8
  br label %bb11

bb11:                                             ; preds = %bb13
  br label %bb8

bb8:                                              ; preds = %bb11
  %_4 = load ptr, ptr %_20, align 8
; call hashbrown::map::equivalent_key::<&str, &str, u32>::{closure#0}
  %_0 = call zeroext i1 @_RNCINvNtCsgIrrxA641RM_9hashbrown3map14equivalent_keyReBO_mE0CsfnerkZZtbHL_4main(ptr align 8 %_6, ptr align 8 %_4)
  ret i1 %_0

bb2:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable

bb9:                                              ; No predecessors!
  unreachable

bb12:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTableInner>::prepare_resize::<alloc::alloc::Global>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB8_13RawTableInner14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0CsfnerkZZtbHL_4main(ptr align 8 %_1, ptr align 8 %self_) unnamed_addr #0 !guid !127 {
start:
  %option = alloca [24 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self_, i64 8
  %_6 = load i64, ptr %0, align 8
  %_3 = icmp eq i64 %_6, 0
  br i1 %_3, label %bb2, label %bb1

bb1:                                              ; preds = %start
  %alloc = load ptr, ptr %_1, align 8
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %table_layout.0 = load i64, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %1, i64 8
  %table_layout.1 = load i64, ptr %2, align 8
  %3 = getelementptr inbounds i8, ptr %self_, i64 8
  %_16 = load i64, ptr %3, align 8
  %_10 = add i64 %_16, 1
; call <hashbrown::raw::TableLayout>::calculate_layout_for
  call void @_RNvMs1_NtCsgIrrxA641RM_9hashbrown3rawNtB5_11TableLayout20calculate_layout_forCsfnerkZZtbHL_4main(ptr sret([24 x i8]) align 8 %option, i64 %table_layout.0, i64 %table_layout.1, i64 %_10)
  %4 = load i64, ptr %option, align 8
  %5 = icmp eq i64 %4, 0
  %_17 = select i1 %5, i64 0, i64 1
  %_22 = icmp eq i64 %_17, 1
  %layout.0 = load i64, ptr %option, align 8
  %6 = getelementptr inbounds i8, ptr %option, i64 8
  %layout.1 = load i64, ptr %6, align 8
  %7 = getelementptr inbounds i8, ptr %option, i64 16
  %ctrl_offset = load i64, ptr %7, align 8
  %self = load ptr, ptr %self_, align 8
  %_18 = sub nsw i64 0, %ctrl_offset
  %ptr = getelementptr inbounds i8, ptr %self, i64 %_18
; call <alloc::alloc::Global as core::alloc::Allocator>::deallocate
  call void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCsfnerkZZtbHL_4main(ptr %alloc, ptr %ptr, i64 %layout.0, i64 %layout.1)
  br label %bb2

bb2:                                              ; preds = %bb1, %start
  ret void
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfnerkZZtbHL_4main(ptr align 8 %_1) unnamed_addr #0 !guid !128 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsfnerkZZtbHL_4main(ptr %_4)
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsfnerkZZtbHL_4main()
  %_0 = zext i8 %self to i32
  ret i32 %_0
}

; hashbrown::map::make_hasher::<&str, u32, std::hash::random::RandomState>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNCINvNtCsgIrrxA641RM_9hashbrown3map11make_hasherRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0CsfnerkZZtbHL_4main(ptr align 8 %_1, ptr align 8 %val) unnamed_addr #0 !guid !129 {
start:
  %hash_builder = load ptr, ptr %_1, align 8
; call <std::hash::random::RandomState as core::hash::BuildHasher>::hash_one::<&&str>
  %_0 = call i64 @_RINvYNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher8hash_oneRReECsfnerkZZtbHL_4main(ptr align 8 %hash_builder, ptr align 8 %val)
  ret i64 %_0
}

; hashbrown::map::equivalent_key::<&str, &str, u32>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNCINvNtCsgIrrxA641RM_9hashbrown3map14equivalent_keyReBO_mE0CsfnerkZZtbHL_4main(ptr align 8 %_1, ptr align 8 %x) unnamed_addr #0 !guid !130 {
start:
  %_4 = load ptr, ptr %_1, align 8
; call <&str as hashbrown::Equivalent<&str>>::equivalent
  %_0 = call zeroext i1 @_RNvXCsgIrrxA641RM_9hashbrownReINtB2_10EquivalentBq_E10equivalentCsfnerkZZtbHL_4main(ptr align 8 %_4, ptr align 8 %x)
  ret i1 %_0
}

; <std::hash::random::RandomState>::new::KEYS::{K#0}::{closure#1}
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB8_11RandomState3new4KEYS0s_0CsfnerkZZtbHL_4main(ptr %_1, ptr align 8 %__rust_std_internal_init) unnamed_addr #0 !guid !131 {
start:
  %_3 = call ptr @llvm.threadlocal.address.p0(ptr @_RNvNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBa_11RandomState3new4KEYS0s_023___RUST_STD_INTERNAL_VAL)
; call <std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>>::get_or_init::<<std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn>
  %_0 = call ptr @_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE11get_or_initNvNvNvMNtNtBe_4hash6randomNtB2d_11RandomState3new4KEYS27___rust_std_internal_init_fnECsfnerkZZtbHL_4main(ptr align 8 %_3, ptr align 8 %__rust_std_internal_init)
  ret ptr %_0
}

; <std::hash::random::RandomState>::new::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNCNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB4_11RandomState3new0CsfnerkZZtbHL_4main(ptr align 8 %keys) unnamed_addr #0 !guid !132 {
start:
  %_9 = load i64, ptr %keys, align 8
  %0 = getelementptr inbounds i8, ptr %keys, i64 8
  %_10 = load i64, ptr %0, align 8
  %_4 = add i64 %_9, 1
  store i64 %_4, ptr %keys, align 8
  %1 = getelementptr inbounds i8, ptr %keys, i64 8
  store i64 %_10, ptr %1, align 8
  %2 = insertvalue { i64, i64 } poison, i64 %_9, 0
  %3 = insertvalue { i64, i64 } %2, i64 %_10, 1
  ret { i64, i64 } %3
}

; <core::io::error::repr::Repr>::data::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal align 8 ptr @_RNCNvMs0_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4Repr4data0CsfnerkZZtbHL_4main(ptr %c) unnamed_addr #0 !guid !133 {
start:
  ret ptr %c
}

; <hashbrown::raw::RawTableInner>::rehash_in_place::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNCNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB7_13RawTableInner15rehash_in_place0CsfnerkZZtbHL_4main(ptr align 8 %_1, ptr align 8 %self_) unnamed_addr #0 !guid !134 {
start:
  %bucket_mask = alloca [8 x i8], align 8
  %_5 = alloca [16 x i8], align 8
  %iter = alloca [16 x i8], align 8
  %self = load ptr, ptr %self_, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_26 = load i64, ptr %0, align 8
  %_4 = add i64 %_26, 1
  store i64 0, ptr %iter, align 8
  %1 = getelementptr inbounds i8, ptr %iter, i64 8
  store i64 %_4, ptr %1, align 8
  br label %bb1

bb1:                                              ; preds = %bb7, %start
  %_32 = load i64, ptr %iter, align 8
  %2 = getelementptr inbounds i8, ptr %iter, i64 8
  %_33 = load i64, ptr %2, align 8
  %_27 = icmp ult i64 %_32, %_33
  br i1 %_27, label %bb8, label %bb9

bb9:                                              ; preds = %bb1
  %_19 = load ptr, ptr %self_, align 8
  %3 = getelementptr inbounds i8, ptr %_19, i64 8
  %4 = load i64, ptr %3, align 8
  store i64 %4, ptr %bucket_mask, align 8
  %5 = load i64, ptr %bucket_mask, align 8
  %_37 = icmp ult i64 %5, 8
  br i1 %_37, label %bb10, label %bb11

bb8:                                              ; preds = %bb1
  %old = load i64, ptr %iter, align 8
  %_31 = add nuw i64 %old, 1
  store i64 %_31, ptr %iter, align 8
  %6 = getelementptr inbounds i8, ptr %_5, i64 8
  store i64 %old, ptr %6, align 8
  store i64 1, ptr %_5, align 8
  %7 = getelementptr inbounds i8, ptr %_5, i64 8
  %i = load i64, ptr %7, align 8
  %self1 = load ptr, ptr %self_, align 8
  %_36 = load ptr, ptr %self1, align 8
  %_34 = getelementptr inbounds nuw i8, ptr %_36, i64 %i
  %_40 = load i8, ptr %_34, align 1
  %_8 = icmp eq i8 %_40, -128
  br i1 %_8, label %bb3, label %bb7

bb11:                                             ; preds = %bb9
  %8 = load i64, ptr %bucket_mask, align 8
  %_39 = add i64 %8, 1
  %_38 = udiv i64 %_39, 8
  %9 = mul i64 %_38, 7
  store i64 %9, ptr %bucket_mask, align 8
  br label %bb12

bb10:                                             ; preds = %bb9
  br label %bb12

bb12:                                             ; preds = %bb10, %bb11
  %_24 = load ptr, ptr %self_, align 8
  %10 = getelementptr inbounds i8, ptr %_24, i64 24
  %_16 = load i64, ptr %10, align 8
  %_25 = load ptr, ptr %self_, align 8
  %11 = getelementptr inbounds i8, ptr %_25, i64 16
  %12 = load i64, ptr %bucket_mask, align 8
  %13 = sub i64 %12, %_16
  store i64 %13, ptr %11, align 8
  ret void

bb7:                                              ; preds = %bb6, %bb8
  br label %bb1

bb3:                                              ; preds = %bb8
  %self2 = load ptr, ptr %self_, align 8
  %_43 = sub i64 %i, 16
  %14 = getelementptr inbounds i8, ptr %self2, i64 8
  %_44 = load i64, ptr %14, align 8
  %_42 = and i64 %_43, %_44
  %_41 = add i64 %_42, 16
  %_49 = load ptr, ptr %self2, align 8
  %_47 = getelementptr inbounds nuw i8, ptr %_49, i64 %i
  store i8 -1, ptr %_47, align 1
  %_52 = load ptr, ptr %self2, align 8
  %_50 = getelementptr inbounds nuw i8, ptr %_52, i64 %_41
  store i8 -1, ptr %_50, align 1
  %15 = load ptr, ptr %_1, align 8
  %16 = ptrtoint ptr %15 to i64
  %17 = icmp eq i64 %16, 0
  %_10 = select i1 %17, i64 0, i64 1
  %18 = trunc nuw i64 %_10 to i1
  br i1 %18, label %bb4, label %bb6

bb4:                                              ; preds = %bb3
  %drop = load ptr, ptr %_1, align 8
  %self3 = load ptr, ptr %self_, align 8
  %19 = getelementptr inbounds i8, ptr %_1, i64 8
  %size_of = load i64, ptr %19, align 8
  %_56 = load ptr, ptr %self3, align 8
  %_55 = add i64 %i, 1
  %_54 = mul i64 %_55, %size_of
  %_57 = sub nsw i64 0, %_54
  %_13 = getelementptr inbounds i8, ptr %_56, i64 %_57
  call void %drop(ptr %_13)
  br label %bb6

bb6:                                              ; preds = %bb4, %bb3
  %_22 = load ptr, ptr %self_, align 8
  %_23 = load ptr, ptr %self_, align 8
  %20 = getelementptr inbounds i8, ptr %_22, i64 24
  %21 = getelementptr inbounds i8, ptr %_23, i64 24
  %22 = load i64, ptr %21, align 8
  %23 = sub i64 %22, 1
  store i64 %23, ptr %20, align 8
  br label %bb7

bb2:                                              ; No predecessors!
  unreachable
}

; <core::io::error::repr::Repr as core::ops::drop::Drop>::drop::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RNCNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB7_4ReprNtNtNtBd_3ops4drop4Drop4drop0CsfnerkZZtbHL_4main(ptr %p) unnamed_addr #0 !guid !135 {
start:
  br label %bb1

bb1:                                              ; preds = %start
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr %p, ptr align 8 @alloc_5980b1868785df5320b0c1194c3692e8) #24
  br label %bb3

bb3:                                              ; preds = %bb1
  ret ptr %p
}

; <<hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(&mut hashbrown::raw::RawTableInner, usize)>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNSNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBd_8RawTableTRemEE14reserve_rehashNCINvNtBf_3map11make_hasherBX_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTQNtBd_13RawTableInnerjEE9call_once6vtableCsfnerkZZtbHL_4main(ptr %_1, ptr align 8 %0, i64 %1) unnamed_addr #0 !guid !136 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %0, ptr %_2, align 8
  %2 = getelementptr inbounds i8, ptr %_2, i64 8
  store i64 %1, ptr %2, align 8
  %3 = load ptr, ptr %_1, align 8
  %4 = load ptr, ptr %_2, align 8
  %5 = getelementptr inbounds i8, ptr %_2, i64 8
  %6 = load i64, ptr %5, align 8
; call <<hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(&mut hashbrown::raw::RawTableInner, usize)>>::call_once
  %_0 = call i64 @_RNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBb_8RawTableTRemEE14reserve_rehashNCINvNtBd_3map11make_hasherBV_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTQNtBb_13RawTableInnerjEE9call_onceCsfnerkZZtbHL_4main(ptr align 8 %3, ptr align 8 %4, i64 %6)
  ret i64 %_0
}

; <<hashbrown::raw::RawTable<(&str, u32)>>::find_or_find_insert_index<hashbrown::map::equivalent_key<&str, &str, u32>::{closure#0}, hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(usize,)>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNSNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBd_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBf_3map14equivalent_keyBX_BX_mE0NCINvB1y_11make_hasherBX_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTjEE9call_once6vtableCsfnerkZZtbHL_4main(ptr %_1, i64 %0) unnamed_addr #0 !guid !137 {
start:
  %_2 = alloca [8 x i8], align 8
  store i64 %0, ptr %_2, align 8
  %1 = load ptr, ptr %_1, align 8
  %2 = getelementptr inbounds i8, ptr %_1, i64 8
  %3 = load ptr, ptr %2, align 8
  %4 = load i64, ptr %_2, align 8
; call <<hashbrown::raw::RawTable<(&str, u32)>>::find_or_find_insert_index<hashbrown::map::equivalent_key<&str, &str, u32>::{closure#0}, hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(usize,)>>::call_once
  %_0 = call zeroext i1 @_RNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBb_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBd_3map14equivalent_keyBV_BV_mE0NCINvB1w_11make_hasherBV_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTjEE9call_onceCsfnerkZZtbHL_4main(ptr align 8 %1, ptr align 8 %3, i64 %4)
  ret i1 %_0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsfnerkZZtbHL_4main(ptr %_1) unnamed_addr #0 !guid !138 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsfnerkZZtbHL_4main(ptr %0)
  ret i32 %_0
}

; main::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCsfnerkZZtbHL_4main4main() unnamed_addr #2 personality ptr @rust_eh_personality !guid !139 {
start:
  %0 = alloca [16 x i8], align 8
  %_12 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %m = alloca [48 x i8], align 8
; call core::hint::black_box::<u32>
  %a = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsfnerkZZtbHL_4main(i32 3)
; call core::hint::black_box::<u32>
  %b = call i32 @_RINvNtCsiNekjdl96nZ_4core4hint9black_boxmECsfnerkZZtbHL_4main(i32 7)
; call <std::collections::hash::map::HashMap<&str, u32>>::new
  call void @_RNvMNtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB2_7HashMapRemE3newCsfnerkZZtbHL_4main(ptr sret([48 x i8]) align 8 %m)
  %_6 = invoke i32 @biggest(i32 %a, i32 %b)
          to label %bb4 unwind label %cleanup

bb10:                                             ; preds = %cleanup
; invoke core::ptr::drop_glue::<std::collections::hash::map::HashMap<&str, u32>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsfnerkZZtbHL_4main(ptr align 8 %m) #26
          to label %bb11 unwind label %terminate

cleanup:                                          ; preds = %bb7, %bb6, %bb5, %bb4, %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  store ptr %2, ptr %0, align 8
  %4 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %3, ptr %4, align 8
  br label %bb10

bb4:                                              ; preds = %start
; invoke <std::collections::hash::map::HashMap<&str, u32>>::insert
  %5 = invoke { i32, i32 } @_RNvMs2_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_7HashMapRemE6insertCsfnerkZZtbHL_4main(ptr align 8 %m, ptr @alloc_50229b0cc34f32bc323706c1c8e47205, i64 6, i32 %_6)
          to label %bb5 unwind label %cleanup

bb5:                                              ; preds = %bb4
  %_4.0 = extractvalue { i32, i32 } %5, 0
  %_4.1 = extractvalue { i32, i32 } %5, 1
; invoke <core::fmt::rt::Argument>::new_debug::<std::collections::hash::map::HashMap<&str, u32>>
  invoke void @_RINvMNtNtCsiNekjdl96nZ_4core3fmt2rtNtB3_8Argument9new_debugINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsfnerkZZtbHL_4main(ptr sret([16 x i8]) align 8 %_12, ptr align 8 %m)
          to label %bb6 unwind label %cleanup

bb6:                                              ; preds = %bb5
  %6 = getelementptr inbounds nuw %"core::fmt::rt::Argument<'_>", ptr %args, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %6, ptr align 8 %_12, i64 16, i1 false)
; invoke <core::fmt::Arguments>::new::<4, 1>
  %7 = invoke { ptr, ptr } @_RINvMs2_NtCsiNekjdl96nZ_4core3fmtNtB6_9Arguments3newKj4_Kj1_ECsfnerkZZtbHL_4main(ptr @alloc_61247b90e1706a3f65e71312b599d3d1, ptr align 8 %args)
          to label %bb7 unwind label %cleanup

bb7:                                              ; preds = %bb6
  %_8.0 = extractvalue { ptr, ptr } %7, 0
  %_8.1 = extractvalue { ptr, ptr } %7, 1
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr %_8.0, ptr %_8.1)
          to label %bb8 unwind label %cleanup

bb8:                                              ; preds = %bb7
; call core::ptr::drop_glue::<std::collections::hash::map::HashMap<&str, u32>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsfnerkZZtbHL_4main(ptr align 8 %m)
  ret void

terminate:                                        ; preds = %bb10
  %8 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #27
  unreachable

bb11:                                             ; preds = %bb10
  %9 = load ptr, ptr %0, align 8
  %10 = getelementptr inbounds i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1
  resume { ptr, i32 } %13
}

; <*const ()>::is_aligned_to
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %self, i64 %align) unnamed_addr #0 !guid !140 {
start:
  %0 = call i64 @llvm.ctpop.i64(i64 %align)
  %_9 = trunc i64 %0 to i32
  %_3 = icmp eq i32 %_9, 1
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_fad0cd83b7d1858a846a172eb260e593, ptr inttoptr (i64 85 to ptr), ptr align 8 @alloc_760306a28de449a225f3260ff7ce9568) #25
  unreachable

bb1:                                              ; preds = %start
  %_7 = ptrtoint ptr %self to i64
  %_8 = sub i64 %align, 1
  %_6 = and i64 %_7, %_8
  %_0 = icmp eq i64 %_6, 0
  ret i1 %_0
}

; <std::collections::hash::map::HashMap<&str, u32>>::new
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMNtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB2_7HashMapRemE3newCsfnerkZZtbHL_4main(ptr sret([48 x i8]) align 8 %_0) unnamed_addr #0 !guid !141 {
start:
  %_3 = alloca [32 x i8], align 8
  %_2 = alloca [48 x i8], align 8
; call <std::thread::local::LocalKey<core::cell::Cell<(u64, u64)>>>::with::<<std::hash::random::RandomState>::new::{closure#0}, std::hash::random::RandomState>
  %0 = call { i64, i64 } @_RINvMs2_NtNtCs6dJFaLZZr4u_3std6thread5localINtB6_8LocalKeyINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEE4withNCNvMNtNtBa_4hash6randomNtB1I_11RandomState3new0B21_ECsfnerkZZtbHL_4main(ptr align 8 @alloc_995260547a3c19b459d1e025f91ae5b7)
  %hash_builder.0 = extractvalue { i64, i64 } %0, 0
  %hash_builder.1 = extractvalue { i64, i64 } %0, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3, ptr align 8 @anon.fb3dfbfca08dbb6026ea91fc1f320539.2, i64 32, i1 false)
  %1 = getelementptr inbounds i8, ptr %_2, i64 32
  store i64 %hash_builder.0, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %1, i64 8
  store i64 %hash_builder.1, ptr %2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_2, ptr align 8 %_3, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 48, i1 false)
  ret void
}

; <hashbrown::control::group::sse2::Group>::convert_special_to_empty_and_full_to_deleted
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvMNtNtNtCsgIrrxA641RM_9hashbrown7control5group4sse2NtB2_5Group44convert_special_to_empty_and_full_to_deletedCsfnerkZZtbHL_4main(<2 x i64> %self) unnamed_addr #0 !guid !142 {
start:
; call core::core_arch::x86::sse2::_mm_setzero_si128
  %zero = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_setzero_si128CsfnerkZZtbHL_4main()
; call core::core_arch::x86::sse2::_mm_cmpgt_epi8
  %special = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_cmpgt_epi8CsfnerkZZtbHL_4main(<2 x i64> %zero, <2 x i64> %self)
; call core::core_arch::x86::sse2::_mm_set1_epi8
  %_6 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse213__mm_set1_epi8CsfnerkZZtbHL_4main(i8 -128)
; call core::core_arch::x86::sse2::_mm_or_si128
  %_5 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse212__mm_or_si128CsfnerkZZtbHL_4main(<2 x i64> %special, <2 x i64> %_6)
  ret <2 x i64> %_5
}

; <core::iter::adapters::step_by::StepBy<core::ops::range::Range<usize>>>::new
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMNtNtNtCsiNekjdl96nZ_4core4iter8adapters7step_byINtB2_6StepByINtNtNtB8_3ops5range5RangejEE3newCsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %_0, i64 %iter.0, i64 %iter.1, i64 %step) unnamed_addr #0 personality ptr @rust_eh_personality !guid !143 {
start:
  %_7 = alloca [1 x i8], align 1
  store i8 1, ptr %_7, align 1
  %0 = icmp eq i64 %step, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
; call core::panicking::panic
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking5panic(ptr @alloc_4aead6e2018a46d0df208d5729447de7, i64 27, ptr align 8 @alloc_46219402667bbeeee2a7c6740aa3b5df) #25
  unreachable

bb1:                                              ; preds = %start
  store i8 0, ptr %_7, align 1
; call <core::ops::range::Range<usize> as core::iter::adapters::step_by::SpecRangeSetup<core::ops::range::Range<usize>>>::setup
  %1 = call { i64, i64 } @_RNvXs6_NtNtNtNtCsiNekjdl96nZ_4core4iter8adapters7step_by12step_by_specINtNtNtBd_3ops5range5RangejEINtB7_14SpecRangeSetupB16_E5setupCsfnerkZZtbHL_4main(i64 %iter.0, i64 %iter.1, i64 %step)
  %iter.01 = extractvalue { i64, i64 } %1, 0
  %iter.12 = extractvalue { i64, i64 } %1, 1
  br label %bb3

bb3:                                              ; preds = %bb1
  %_6 = sub i64 %step, 1
  store i64 %iter.01, ptr %_0, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %iter.12, ptr %2, align 8
  %3 = getelementptr inbounds i8, ptr %_0, i64 16
  store i64 %_6, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %_0, i64 24
  store i8 1, ptr %4, align 8
  ret void

bb4:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable
}

; <alloc::alloc::Global>::alloc_impl_runtime
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvMs0_NtCs5SeityxpVkl_5alloc5allocNtB5_6Global18alloc_impl_runtimeCsfnerkZZtbHL_4main(i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #0 !guid !144 {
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
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr %_19, ptr align 8 @alloc_6ef9b0f491675417e9d7bae7faa41a81) #24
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
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #24
; call __rustc::__rust_alloc
  %2 = call ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 %layout.1, i64 %layout.0) #24
  store ptr %2, ptr %raw_ptr, align 8
  br label %bb5

bb3:                                              ; preds = %bb1
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #24
; call __rustc::__rust_alloc_zeroed
  %3 = call ptr @_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed(i64 %layout.1, i64 %layout.0) #24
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
  %5 = load ptr, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %6 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store ptr %5, ptr %_0, align 8
  %7 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %6, ptr %7, align 8
  br label %bb7

bb17:                                             ; preds = %bb16
  %_32 = load ptr, ptr %raw_ptr, align 8
; call <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr %_32, ptr align 8 @alloc_7a7b9d85317d0285dbd062b15f6664a2) #24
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
  call void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr %ptr, ptr align 8 @alloc_6ef9b0f491675417e9d7bae7faa41a81) #24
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

; <hashbrown::map::HashMap<&str, u32, std::hash::random::RandomState>>::iter
; Function Attrs: nonlazybind uwtable
define internal void @_RNvMs0_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE4iterCsfnerkZZtbHL_4main(ptr sret([40 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #2 !guid !145 {
start:
  %ptr = alloca [8 x i8], align 8
  %_7 = alloca [32 x i8], align 8
  %_2 = alloca [40 x i8], align 8
  %_12 = load ptr, ptr %self, align 8
  br label %bb3

bb3:                                              ; preds = %start
  store ptr %_12, ptr %ptr, align 8
  br label %bb4

bb4:                                              ; preds = %bb3
  %_14 = load ptr, ptr %ptr, align 8
  %self1 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_15 = load i64, ptr %0, align 8
  %_10 = add i64 %_15, 1
; call <hashbrown::raw::RawIterRange<(&str, u32)>>::new
  call void @_RNvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB5_12RawIterRangeTRemEE3newCsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %_7, ptr %self1, ptr %_14, i64 %_10)
  %1 = getelementptr inbounds i8, ptr %self, i64 24
  %_11 = load i64, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_2, ptr align 8 %_7, i64 32, i1 false)
  %2 = getelementptr inbounds i8, ptr %_2, i64 32
  store i64 %_11, ptr %2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 40, i1 false)
  ret void

bb2:                                              ; No predecessors!
  unreachable
}

; <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds>>::reset
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMs0_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsE5resetCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !146 {
start:
  %0 = getelementptr inbounds i8, ptr %self, i64 48
  store i64 0, ptr %0, align 8
  %1 = getelementptr inbounds i8, ptr %self, i64 32
  %_2 = load i64, ptr %1, align 8
  %2 = xor i64 %_2, 8317987319222330741
  store i64 %2, ptr %self, align 8
  %3 = getelementptr inbounds i8, ptr %self, i64 40
  %_3 = load i64, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %self, i64 16
  %5 = xor i64 %_3, 7237128888997146477
  store i64 %5, ptr %4, align 8
  %6 = getelementptr inbounds i8, ptr %self, i64 32
  %_4 = load i64, ptr %6, align 8
  %7 = getelementptr inbounds i8, ptr %self, i64 8
  %8 = xor i64 %_4, 7816392313619706465
  store i64 %8, ptr %7, align 8
  %9 = getelementptr inbounds i8, ptr %self, i64 40
  %_5 = load i64, ptr %9, align 8
  %10 = getelementptr inbounds i8, ptr %self, i64 24
  %11 = xor i64 %_5, 8387220255154660723
  store i64 %11, ptr %10, align 8
  %12 = getelementptr inbounds i8, ptr %self, i64 64
  store i64 0, ptr %12, align 8
  ret void
}

; <core::core_arch::x86::__m128i>::as_i8x16
; Function Attrs: inlinehint nonlazybind uwtable
define internal <16 x i8> @_RNvMs1K_NtNtCsiNekjdl96nZ_4core9core_arch3x86NtB6_7___m128i8as_i8x16CsfnerkZZtbHL_4main(<2 x i64> %self) unnamed_addr #0 !guid !147 {
start:
  %_0 = bitcast <2 x i64> %self to <16 x i8>
  ret <16 x i8> %_0
}

; <core::core_arch::simd::Simd<i8, 16>>::as_m128i
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvMs1P_NtNtCsiNekjdl96nZ_4core9core_arch3x86INtNtB8_4simd4SimdaKj10_E8as_m128iCsfnerkZZtbHL_4main(<16 x i8> %self) unnamed_addr #0 !guid !148 {
start:
  %_0 = bitcast <16 x i8> %self to <2 x i64>
  ret <2 x i64> %_0
}

; <hashbrown::map::HashMap<&str, u32, std::hash::random::RandomState>>::insert
; Function Attrs: nonlazybind uwtable
define internal { i32, i32 } @_RNvMs1_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE6insertCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %0, i64 %1, i32 %v) unnamed_addr #2 personality ptr @rust_eh_personality !guid !149 {
start:
  %_32 = alloca [8 x i8], align 8
  %_27 = alloca [1 x i8], align 1
  %_26 = alloca [1 x i8], align 1
  %value = alloca [24 x i8], align 8
  %_11 = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 4
  %k = alloca [16 x i8], align 8
  store ptr %0, ptr %k, align 8
  %2 = getelementptr inbounds i8, ptr %k, i64 8
  store i64 %1, ptr %2, align 8
  store i8 1, ptr %_26, align 1
  store i8 1, ptr %_27, align 1
  %hash_builder = getelementptr inbounds i8, ptr %self, i64 32
; call <std::hash::random::RandomState as core::hash::BuildHasher>::hash_one::<&&str>
  %hash = call i64 @_RINvYNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher8hash_oneRReECsfnerkZZtbHL_4main(ptr align 8 %hash_builder, ptr align 8 %k)
  br label %bb11

bb11:                                             ; preds = %start
  %hash_builder1 = getelementptr inbounds i8, ptr %self, i64 32
; call <hashbrown::raw::RawTable<(&str, u32)>>::find_or_find_insert_index::<hashbrown::map::equivalent_key<&str, &str, u32>::{closure#0}, hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
  %3 = call { i64, ptr } @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE25find_or_find_insert_indexNCINvNtB8_3map14equivalent_keyBQ_BQ_mE0NCINvB1r_11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsfnerkZZtbHL_4main(ptr align 8 %self, i64 %hash, ptr align 8 %k, ptr align 8 %hash_builder1)
  %4 = extractvalue { i64, ptr } %3, 0
  %5 = extractvalue { i64, ptr } %3, 1
  store i64 %4, ptr %_11, align 8
  %6 = getelementptr inbounds i8, ptr %_11, i64 8
  store ptr %5, ptr %6, align 8
  br label %bb1

bb1:                                              ; preds = %bb11
  %_13 = load i64, ptr %_11, align 8
  %7 = getelementptr inbounds i8, ptr %_11, i64 8
  %8 = load ptr, ptr %7, align 8
  %9 = trunc nuw i64 %_13 to i1
  br i1 %9, label %bb3, label %bb4

bb3:                                              ; preds = %bb1
  %10 = getelementptr inbounds i8, ptr %_11, i64 8
  %index = load i64, ptr %10, align 8
  store i8 0, ptr %_26, align 1
  %_24.0 = load ptr, ptr %k, align 8
  %11 = getelementptr inbounds i8, ptr %k, i64 8
  %_24.1 = load i64, ptr %11, align 8
  store i8 0, ptr %_27, align 1
  store ptr %_24.0, ptr %value, align 8
  %12 = getelementptr inbounds i8, ptr %value, i64 8
  store i64 %_24.1, ptr %12, align 8
  %13 = getelementptr inbounds i8, ptr %value, i64 16
  store i32 %v, ptr %13, align 8
  %_29 = lshr i64 %hash, 57
  %_31 = and i64 %_29, 127
  %_30 = trunc i64 %_31 to i8
; call <hashbrown::raw::RawTable<(&str, u32)>>::insert_tagged_at_index
  %_21 = call ptr @_RNvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEE22insert_tagged_at_indexCsfnerkZZtbHL_4main(ptr align 8 %self, i8 %_30, i64 %index, ptr align 8 %value)
  br label %bb12

bb4:                                              ; preds = %bb1
  %14 = getelementptr inbounds i8, ptr %_11, i64 8
  %bucket = load ptr, ptr %14, align 8
  br label %bb15

bb15:                                             ; preds = %bb4
  br label %bb18

bb18:                                             ; preds = %bb15
  %15 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %bucket, i64 -1
  store ptr %15, ptr %_32, align 8
  br label %bb16

bb16:                                             ; preds = %bb18
  br label %bb13

bb13:                                             ; preds = %bb16
  %_17 = load ptr, ptr %_32, align 8
  %16 = getelementptr inbounds i8, ptr %_17, i64 16
  %_15 = load i32, ptr %16, align 8
  %17 = getelementptr inbounds i8, ptr %_17, i64 16
  store i32 %v, ptr %17, align 8
  %18 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %_15, ptr %18, align 4
  store i32 1, ptr %_0, align 4
  br label %bb5

bb5:                                              ; preds = %bb12, %bb13
  %19 = load i32, ptr %_0, align 4
  %20 = getelementptr inbounds i8, ptr %_0, i64 4
  %21 = load i32, ptr %20, align 4
  %22 = insertvalue { i32, i32 } poison, i32 %19, 0
  %23 = insertvalue { i32, i32 } %22, i32 %21, 1
  ret { i32, i32 } %23

bb12:                                             ; preds = %bb3
  store i32 0, ptr %_0, align 4
  br label %bb5

bb2:                                              ; No predecessors!
  unreachable

bb6:                                              ; No predecessors!
  unreachable

bb7:                                              ; No predecessors!
  unreachable

bb8:                                              ; No predecessors!
  unreachable

bb9:                                              ; No predecessors!
  unreachable

bb10:                                             ; No predecessors!
  unreachable

bb14:                                             ; No predecessors!
  unreachable

bb17:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::TableLayout>::calculate_layout_for
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMs1_NtCsgIrrxA641RM_9hashbrown3rawNtB5_11TableLayout20calculate_layout_forCsfnerkZZtbHL_4main(ptr sret([24 x i8]) align 8 %_0, i64 %self.0, i64 %self.1, i64 %buckets) unnamed_addr #0 !guid !150 {
start:
  %_24 = alloca [24 x i8], align 8
  %self2 = alloca [16 x i8], align 8
  %_17 = alloca [16 x i8], align 8
  %self1 = alloca [16 x i8], align 8
  %_9 = alloca [16 x i8], align 8
  %self = alloca [16 x i8], align 8
  %_7 = alloca [16 x i8], align 8
  %0 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %self.0, i64 %buckets)
  %_28.0 = extractvalue { i64, i1 } %0, 0
  %_28.1 = extractvalue { i64, i1 } %0, 1
  br i1 %_28.1, label %bb7, label %bb9

bb9:                                              ; preds = %start
  %1 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %_28.0, ptr %1, align 8
  store i64 1, ptr %self1, align 8
  %2 = getelementptr inbounds i8, ptr %self1, i64 8
  %v = load i64, ptr %2, align 8
  %3 = getelementptr inbounds i8, ptr %_9, i64 8
  store i64 %v, ptr %3, align 8
  store i64 0, ptr %_9, align 8
  %4 = getelementptr inbounds i8, ptr %_9, i64 8
  %val = load i64, ptr %4, align 8
  %rhs = sub i64 %self.1, 1
  %_35.0 = add i64 %val, %rhs
  %_35.1 = icmp ult i64 %_35.0, %val
  br i1 %_35.1, label %bb10, label %bb12

bb7:                                              ; preds = %start
  %5 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %6 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %5, ptr %self1, align 8
  %7 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %6, ptr %7, align 8
  store i64 0, ptr %_0, align 8
  br label %bb4

bb12:                                             ; preds = %bb9
  %_36 = add nuw i64 %val, %rhs
  %8 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %_36, ptr %8, align 8
  store i64 1, ptr %self, align 8
  %9 = getelementptr inbounds i8, ptr %self, i64 8
  %v3 = load i64, ptr %9, align 8
  %10 = getelementptr inbounds i8, ptr %_7, i64 8
  store i64 %v3, ptr %10, align 8
  store i64 0, ptr %_7, align 8
  %11 = getelementptr inbounds i8, ptr %_7, i64 8
  %val4 = load i64, ptr %11, align 8
  %_16 = xor i64 %rhs, -1
  %ctrl_offset = and i64 %val4, %_16
  %rhs5 = add i64 %buckets, 16
  %_42.0 = add i64 %ctrl_offset, %rhs5
  %_42.1 = icmp ult i64 %_42.0, %ctrl_offset
  br i1 %_42.1, label %bb13, label %bb15

bb10:                                             ; preds = %bb9
  %12 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %13 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %12, ptr %self, align 8
  %14 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %13, ptr %14, align 8
  store i64 0, ptr %_0, align 8
  br label %bb4

bb15:                                             ; preds = %bb12
  %_43 = add nuw i64 %ctrl_offset, %rhs5
  %15 = getelementptr inbounds i8, ptr %self2, i64 8
  store i64 %_43, ptr %15, align 8
  store i64 1, ptr %self2, align 8
  %16 = getelementptr inbounds i8, ptr %self2, i64 8
  %v6 = load i64, ptr %16, align 8
  %17 = getelementptr inbounds i8, ptr %_17, i64 8
  store i64 %v6, ptr %17, align 8
  store i64 0, ptr %_17, align 8
  %18 = getelementptr inbounds i8, ptr %_17, i64 8
  %len = load i64, ptr %18, align 8
  %_23 = sub i64 9223372036854775807, %rhs
  %_22 = icmp ugt i64 %len, %_23
  br i1 %_22, label %bb1, label %bb2

bb13:                                             ; preds = %bb12
  %19 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %20 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %19, ptr %self2, align 8
  %21 = getelementptr inbounds i8, ptr %self2, i64 8
  store i64 %20, ptr %21, align 8
  store i64 0, ptr %_0, align 8
  br label %bb3

bb2:                                              ; preds = %bb15
  store i64 %self.1, ptr %_24, align 8
  %22 = getelementptr inbounds i8, ptr %_24, i64 8
  store i64 %len, ptr %22, align 8
  %23 = getelementptr inbounds i8, ptr %_24, i64 16
  store i64 %ctrl_offset, ptr %23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_24, i64 24, i1 false)
  br label %bb6

bb1:                                              ; preds = %bb15
  store i64 0, ptr %_0, align 8
  br label %bb3

bb6:                                              ; preds = %bb5, %bb2
  ret void

bb3:                                              ; preds = %bb13, %bb1
  br label %bb5

bb5:                                              ; preds = %bb4, %bb3
  br label %bb6

bb4:                                              ; preds = %bb7, %bb10
  br label %bb5
}

; <core::io::error::Error>::is_interrupted
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvMs1_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_5Error14is_interruptedCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !151 {
start:
  %_2 = alloca [16 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %_12 = load ptr, ptr %self, align 8
; call core::io::error::repr::decode_repr::<&core::io::error::Custom, <core::io::error::repr::Repr>::data::{closure#0}>
  call void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprRNtB4_6CustomNCNvMs0_B2_NtB2_4Repr4data0ECsfnerkZZtbHL_4main(ptr sret([16 x i8]) align 8 %_2, ptr %_12)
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

; <std::collections::hash::map::HashMap<&str, u32>>::insert
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @_RNvMs2_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_7HashMapRemE6insertCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %k.0, i64 %k.1, i32 %v) unnamed_addr #0 !guid !152 {
start:
; call <hashbrown::map::HashMap<&str, u32, std::hash::random::RandomState>>::insert
  %0 = call { i32, i32 } @_RNvMs1_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE6insertCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %k.0, i64 %k.1, i32 %v)
  %_0.0 = extractvalue { i32, i32 } %0, 0
  %_0.1 = extractvalue { i32, i32 } %0, 1
  %1 = insertvalue { i32, i32 } poison, i32 %_0.0, 0
  %2 = insertvalue { i32, i32 } %1, i32 %_0.1, 1
  ret { i32, i32 } %2
}

; <core::fmt::Arguments>::as_statically_known_str
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !153 {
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
  %2 = load ptr, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %3 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store ptr %2, ptr %s, align 8
  %4 = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %3, ptr %4, align 8
  br label %bb7

bb8:                                              ; preds = %bb5
; call core::slice::raw::from_raw_parts::precondition_check
  call void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw14from_raw_parts18precondition_checkCsfnerkZZtbHL_4main(ptr %self1, i64 1, i64 1, i64 %len, ptr align 8 @alloc_d01a8ec098150461c4b274f41cc638ab) #24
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
  %11 = load ptr, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %12 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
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

; <hashbrown::raw::RawTable<(&str, u32)>>::insert_tagged_at_index
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RNvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEE22insert_tagged_at_indexCsfnerkZZtbHL_4main(ptr align 8 %self, i8 %tag, i64 %index, ptr align 8 %value) unnamed_addr #0 !guid !154 {
start:
  %self1 = alloca [8 x i8], align 8
  %ptr = alloca [8 x i8], align 8
  %_11 = load ptr, ptr %self, align 8
  %_9 = getelementptr inbounds nuw i8, ptr %_11, i64 %index
  %old_ctrl = load i8, ptr %_9, align 1
  %_14 = and i8 %old_ctrl, 1
  %_13 = icmp ne i8 %_14, 0
  %_12 = zext i1 %_13 to i64
  %0 = getelementptr inbounds i8, ptr %self, i64 16
  %1 = getelementptr inbounds i8, ptr %self, i64 16
  %2 = load i64, ptr %1, align 8
  %3 = sub i64 %2, %_12
  store i64 %3, ptr %0, align 8
  %_17 = sub i64 %index, 16
  %4 = getelementptr inbounds i8, ptr %self, i64 8
  %_18 = load i64, ptr %4, align 8
  %_16 = and i64 %_17, %_18
  %_15 = add i64 %_16, 16
  %_23 = load ptr, ptr %self, align 8
  %_21 = getelementptr inbounds nuw i8, ptr %_23, i64 %index
  store i8 %tag, ptr %_21, align 1
  %_26 = load ptr, ptr %self, align 8
  %_24 = getelementptr inbounds nuw i8, ptr %_26, i64 %_15
  store i8 %tag, ptr %_24, align 1
  %5 = getelementptr inbounds i8, ptr %self, i64 24
  %6 = getelementptr inbounds i8, ptr %self, i64 24
  %7 = load i64, ptr %6, align 8
  %8 = add i64 %7, 1
  store i64 %8, ptr %5, align 8
  %_32 = load ptr, ptr %self, align 8
  br label %bb2

bb2:                                              ; preds = %start
  br label %bb6

bb6:                                              ; preds = %bb2
  %_37 = sub nsw i64 0, %index
  %9 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %_32, i64 %_37
  store ptr %9, ptr %ptr, align 8
  br label %bb4

bb4:                                              ; preds = %bb6
  br label %bb3

bb3:                                              ; preds = %bb4
  %self2 = load ptr, ptr %ptr, align 8
  br label %bb9

bb9:                                              ; preds = %bb3
  br label %bb12

bb12:                                             ; preds = %bb9
  %10 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %self2, i64 -1
  store ptr %10, ptr %self1, align 8
  br label %bb10

bb10:                                             ; preds = %bb12
  br label %bb7

bb7:                                              ; preds = %bb10
  %11 = load ptr, ptr %self1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %value, i64 24, i1 false)
  ret ptr %self2

bb1:                                              ; No predecessors!
  unreachable

bb5:                                              ; No predecessors!
  unreachable

bb8:                                              ; No predecessors!
  unreachable

bb11:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTableInner>::rehash_in_place
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_placeCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %hasher.0, ptr align 8 %hasher.1, i64 %size_of, ptr %drop) unnamed_addr #0 personality ptr @rust_eh_personality !guid !155 {
start:
  %0 = alloca [16 x i8], align 8
  %_148 = alloca [8 x i8], align 8
  %bucket_mask = alloca [8 x i8], align 8
  %_11 = alloca [16 x i8], align 8
  %iter = alloca [16 x i8], align 8
  %guard = alloca [24 x i8], align 8
; call <hashbrown::raw::RawTableInner>::prepare_rehash_in_place
  call void @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner23prepare_rehash_in_placeCsfnerkZZtbHL_4main(ptr align 8 %self)
  %1 = getelementptr inbounds i8, ptr %guard, i64 8
  store ptr %drop, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %1, i64 8
  store i64 %size_of, ptr %2, align 8
  store ptr %self, ptr %guard, align 8
  %self1 = load ptr, ptr %guard, align 8
  %3 = getelementptr inbounds i8, ptr %self1, i64 8
  %_59 = load i64, ptr %3, align 8
  %_9 = add i64 %_59, 1
  store i64 0, ptr %iter, align 8
  %4 = getelementptr inbounds i8, ptr %iter, i64 8
  store i64 %_9, ptr %4, align 8
  br label %bb2

bb2:                                              ; preds = %bb12, %start
  %_65 = load i64, ptr %iter, align 8
  %5 = getelementptr inbounds i8, ptr %iter, i64 8
  %_66 = load i64, ptr %5, align 8
  %_60 = icmp ult i64 %_65, %_66
  br i1 %_60, label %bb15, label %bb16

bb16:                                             ; preds = %bb2
  %_56 = load ptr, ptr %guard, align 8
  %6 = getelementptr inbounds i8, ptr %_56, i64 8
  %7 = load i64, ptr %6, align 8
  store i64 %7, ptr %bucket_mask, align 8
  %8 = load i64, ptr %bucket_mask, align 8
  %_152 = icmp ult i64 %8, 8
  br i1 %_152, label %bb25, label %bb26

bb15:                                             ; preds = %bb2
  %old = load i64, ptr %iter, align 8
  %_64 = add nuw i64 %old, 1
  store i64 %_64, ptr %iter, align 8
  %9 = getelementptr inbounds i8, ptr %_11, i64 8
  store i64 %old, ptr %9, align 8
  store i64 1, ptr %_11, align 8
  %10 = getelementptr inbounds i8, ptr %_11, i64 8
  %i = load i64, ptr %10, align 8
  %self4 = load ptr, ptr %guard, align 8
  %_69 = load ptr, ptr %self4, align 8
  %_67 = getelementptr inbounds nuw i8, ptr %_69, i64 %i
  %_71 = load i8, ptr %_67, align 1
  %_70 = icmp eq i8 %_71, -128
  %_14 = xor i1 %_70, true
  br i1 %_14, label %bb4, label %bb5

bb26:                                             ; preds = %bb16
  %11 = load i64, ptr %bucket_mask, align 8
  %_154 = add i64 %11, 1
  %_153 = udiv i64 %_154, 8
  %12 = mul i64 %_153, 7
  store i64 %12, ptr %bucket_mask, align 8
  br label %bb27

bb25:                                             ; preds = %bb16
  br label %bb27

bb27:                                             ; preds = %bb25, %bb26
  %_57 = load ptr, ptr %guard, align 8
  %13 = getelementptr inbounds i8, ptr %_57, i64 24
  %_43 = load i64, ptr %13, align 8
  %_58 = load ptr, ptr %guard, align 8
  %14 = getelementptr inbounds i8, ptr %_58, i64 16
  %15 = load i64, ptr %bucket_mask, align 8
  %16 = sub i64 %15, %_43
  store i64 %16, ptr %14, align 8
  %17 = getelementptr inbounds i8, ptr %guard, i64 8
  %t = load ptr, ptr %17, align 8
  %18 = getelementptr inbounds i8, ptr %guard, i64 8
  %19 = getelementptr inbounds i8, ptr %18, i64 8
  %t2 = load i64, ptr %19, align 8
  %t3 = load ptr, ptr %guard, align 8
  ret void

bb5:                                              ; preds = %bb15
  %self5 = load ptr, ptr %guard, align 8
  %_75 = load ptr, ptr %self5, align 8
  %_74 = add i64 %i, 1
  %_73 = mul i64 %_74, %size_of
  %_76 = sub nsw i64 0, %_73
  %i_p = getelementptr inbounds i8, ptr %_75, i64 %_76
  br label %bb6

bb4:                                              ; preds = %bb15
  br label %bb12

bb6:                                              ; preds = %bb23, %bb5
  %_49 = load ptr, ptr %guard, align 8
  %20 = getelementptr inbounds i8, ptr %hasher.1, i64 40
  %21 = load ptr, ptr %20, align 8, !invariant.load !156, !nonnull !156
  %hash = invoke i64 %21(ptr %hasher.0, ptr align 8 %_49, i64 %i)
          to label %bb7 unwind label %cleanup

bb14:                                             ; preds = %cleanup
; invoke core::ptr::drop_glue::<hashbrown::scopeguard::ScopeGuard<&mut hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::rehash_in_place::{closure#0}>>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown10scopeguard10ScopeGuardQNtNtBG_3raw13RawTableInnerNCNvMsa_B1v_B1t_15rehash_in_place0EECsfnerkZZtbHL_4main(ptr align 8 %guard) #26
          to label %bb13 unwind label %terminate

cleanup:                                          ; preds = %bb20, %bb7, %bb6
  %22 = landingpad { ptr, i32 }
          cleanup
  %23 = extractvalue { ptr, i32 } %22, 0
  %24 = extractvalue { ptr, i32 } %22, 1
  store ptr %23, ptr %0, align 8
  %25 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %24, ptr %25, align 8
  br label %bb14

bb7:                                              ; preds = %bb6
  %_50 = load ptr, ptr %guard, align 8
; invoke <hashbrown::raw::RawTableInner>::find_insert_index
  %new_i = invoke i64 @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner17find_insert_indexCsfnerkZZtbHL_4main(ptr align 8 %_50, i64 %hash)
          to label %bb8 unwind label %cleanup

bb8:                                              ; preds = %bb7
  %self6 = load ptr, ptr %guard, align 8
  %26 = getelementptr inbounds i8, ptr %self6, i64 8
  %_82 = load i64, ptr %26, align 8
  %_80 = and i64 %hash, %_82
  %_84 = sub i64 %i, %_80
  %27 = getelementptr inbounds i8, ptr %self6, i64 8
  %_85 = load i64, ptr %27, align 8
  %_83 = and i64 %_84, %_85
  %_78 = udiv i64 %_83, 16
  %_87 = sub i64 %new_i, %_80
  %28 = getelementptr inbounds i8, ptr %self6, i64 8
  %_88 = load i64, ptr %28, align 8
  %_86 = and i64 %_87, %_88
  %_79 = udiv i64 %_86, 16
  %b = icmp eq i64 %_78, %_79
  br i1 %b, label %bb17, label %bb18

bb18:                                             ; preds = %bb8
  %self7 = load ptr, ptr %guard, align 8
  %_109 = load ptr, ptr %self7, align 8
  %_108 = add i64 %new_i, 1
  %_107 = mul i64 %_108, %size_of
  %_110 = sub nsw i64 0, %_107
  %new_i_p = getelementptr inbounds i8, ptr %_109, i64 %_110
  %self8 = load ptr, ptr %guard, align 8
  %_115 = load ptr, ptr %self8, align 8
  %_113 = getelementptr inbounds nuw i8, ptr %_115, i64 %new_i
  %prev_ctrl = load i8, ptr %_113, align 1
  %_117 = lshr i64 %hash, 57
  %_119 = and i64 %_117, 127
  %_118 = trunc i64 %_119 to i8
  %_122 = sub i64 %new_i, 16
  %29 = getelementptr inbounds i8, ptr %self8, i64 8
  %_123 = load i64, ptr %29, align 8
  %_121 = and i64 %_122, %_123
  %_120 = add i64 %_121, 16
  %_128 = load ptr, ptr %self8, align 8
  %_126 = getelementptr inbounds nuw i8, ptr %_128, i64 %new_i
  store i8 %_118, ptr %_126, align 1
  %_131 = load ptr, ptr %self8, align 8
  %_129 = getelementptr inbounds nuw i8, ptr %_131, i64 %_120
  store i8 %_118, ptr %_129, align 1
  %_32 = icmp eq i8 %prev_ctrl, -1
  br i1 %_32, label %bb9, label %bb10

bb17:                                             ; preds = %bb8
  %self11 = load ptr, ptr %guard, align 8
  %_91 = lshr i64 %hash, 57
  %_93 = and i64 %_91, 127
  %_92 = trunc i64 %_93 to i8
  %_96 = sub i64 %i, 16
  %30 = getelementptr inbounds i8, ptr %self11, i64 8
  %_97 = load i64, ptr %30, align 8
  %_95 = and i64 %_96, %_97
  %_94 = add i64 %_95, 16
  %_102 = load ptr, ptr %self11, align 8
  %_100 = getelementptr inbounds nuw i8, ptr %_102, i64 %i
  store i8 %_92, ptr %_100, align 1
  %_105 = load ptr, ptr %self11, align 8
  %_103 = getelementptr inbounds nuw i8, ptr %_105, i64 %_94
  store i8 %_92, ptr %_103, align 1
  br label %bb11

bb10:                                             ; preds = %bb18
  %bytes = mul nuw nsw i64 %size_of, 1
  store i64 %bytes, ptr %_148, align 8
  %31 = load i64, ptr %_148, align 8
  %32 = icmp eq i64 %31, 0
  %_149 = select i1 %32, i64 0, i64 1
  %33 = trunc nuw i64 %_149 to i1
  br i1 %33, label %bb20, label %bb22

bb9:                                              ; preds = %bb18
  %self10 = load ptr, ptr %guard, align 8
  %_135 = sub i64 %i, 16
  %34 = getelementptr inbounds i8, ptr %self10, i64 8
  %_136 = load i64, ptr %34, align 8
  %_134 = and i64 %_135, %_136
  %_133 = add i64 %_134, 16
  %_141 = load ptr, ptr %self10, align 8
  %_139 = getelementptr inbounds nuw i8, ptr %_141, i64 %i
  store i8 -1, ptr %_139, align 1
  %_144 = load ptr, ptr %self10, align 8
  %_142 = getelementptr inbounds nuw i8, ptr %_144, i64 %_133
  store i8 -1, ptr %_142, align 1
  %35 = mul nuw nsw i64 %size_of, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %new_i_p, ptr align 1 %i_p, i64 %35, i1 false)
  br label %bb11

bb20:                                             ; preds = %bb10
  %bytes9 = load i64, ptr %_148, align 8
; invoke core::ptr::swap_nonoverlapping_bytes
  invoke void @_RNvNtCsiNekjdl96nZ_4core3ptr25swap_nonoverlapping_bytesCsfnerkZZtbHL_4main(ptr %i_p, ptr %new_i_p, i64 %bytes9)
          to label %bb21 unwind label %cleanup

bb22:                                             ; preds = %bb10
  br label %bb23

bb21:                                             ; preds = %bb20
  br label %bb23

bb23:                                             ; preds = %bb22, %bb21
  br label %bb6

bb3:                                              ; No predecessors!
  unreachable

bb11:                                             ; preds = %bb17, %bb9
  br label %bb12

bb12:                                             ; preds = %bb4, %bb11
  br label %bb2

terminate:                                        ; preds = %bb14
  %36 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_in_cleanup
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #27
  unreachable

bb13:                                             ; preds = %bb14
  %37 = load ptr, ptr %0, align 8
  %38 = getelementptr inbounds i8, ptr %0, i64 8
  %39 = load i32, ptr %38, align 8
  %40 = insertvalue { ptr, i32 } poison, ptr %37, 0
  %41 = insertvalue { ptr, i32 } %40, i32 %39, 1
  resume { ptr, i32 } %41
}

; <hashbrown::raw::RawTableInner>::fix_insert_index
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_indexCsfnerkZZtbHL_4main(ptr align 8 %self, i64 %0) unnamed_addr #0 !guid !157 {
start:
  %_22 = alloca [2 x i8], align 2
  %self1 = alloca [16 x i8], align 8
  %index = alloca [8 x i8], align 8
  store i64 %0, ptr %index, align 8
  %index2 = load i64, ptr %index, align 8
  %_10 = load ptr, ptr %self, align 8
  %_8 = getelementptr inbounds nuw i8, ptr %_10, i64 %index2
  %_12 = load i8, ptr %_8, align 1
  %_11 = and i8 %_12, -128
  %b = icmp eq i8 %_11, 0
  br i1 %b, label %bb2, label %bb4

bb4:                                              ; preds = %start
  br label %bb1

bb2:                                              ; preds = %start
  %_14 = load ptr, ptr %self, align 8
; call core::core_arch::x86::sse2::_mm_load_si128
  %self3 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_load_si128CsfnerkZZtbHL_4main(ptr %_14)
; call core::core_arch::x86::sse2::_mm_movemask_epi8
  %_21 = call i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %self3)
  %self4 = trunc i32 %_21 to i16
  store i16 %self4, ptr %_22, align 2
  %1 = load i16, ptr %_22, align 2
  %2 = icmp eq i16 %1, 0
  %_23 = select i1 %2, i64 0, i64 1
  %3 = trunc nuw i64 %_23 to i1
  br i1 %3, label %bb8, label %bb9

bb1:                                              ; preds = %bb7, %bb4
  %_0 = load i64, ptr %index, align 8
  ret i64 %_0

bb8:                                              ; preds = %bb2
  %nonzero = load i16, ptr %_22, align 2
  %4 = call i16 @llvm.cttz.i16(i16 %nonzero, i1 true)
  %_28 = zext i16 %4 to i32
  %_25 = zext i32 %_28 to i64
  %5 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %_25, ptr %5, align 8
  store i64 1, ptr %self1, align 8
  br label %bb7

bb9:                                              ; preds = %bb2
  %6 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %7 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %6, ptr %self1, align 8
  %8 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %7, ptr %8, align 8
  br label %bb7

bb7:                                              ; preds = %bb9, %bb8
  %_33 = load i64, ptr %self1, align 8
  %9 = getelementptr inbounds i8, ptr %self1, i64 8
  %10 = load i64, ptr %9, align 8
  %_34 = icmp eq i64 %_33, 1
  %11 = getelementptr inbounds i8, ptr %self1, i64 8
  %12 = load i64, ptr %11, align 8
  store i64 %12, ptr %index, align 8
  br label %bb1

bb11:                                             ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTableInner>::find_insert_index
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner17find_insert_indexCsfnerkZZtbHL_4main(ptr align 8 %self, i64 %hash) unnamed_addr #0 !guid !158 {
start:
  %index = alloca [16 x i8], align 8
  %group = alloca [16 x i8], align 16
  %probe_seq = alloca [16 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_17 = load i64, ptr %0, align 8
  %_15 = and i64 %hash, %_17
  store i64 %_15, ptr %probe_seq, align 8
  %1 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  store i64 0, ptr %1, align 8
  br label %bb1

bb1:                                              ; preds = %bb6, %start
  %index1 = load i64, ptr %probe_seq, align 8
  %_20 = load ptr, ptr %self, align 8
  %_18 = getelementptr inbounds nuw i8, ptr %_20, i64 %index1
; call core::core_arch::x86::sse2::_mm_loadu_si128
  %_21 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse215__mm_loadu_si128CsfnerkZZtbHL_4main(ptr %_18)
  store <2 x i64> %_21, ptr %group, align 16
; call <hashbrown::raw::RawTableInner>::find_insert_index_in_group
  %2 = call { i64, i64 } @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner26find_insert_index_in_groupCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 16 %group, ptr align 8 %probe_seq)
  %3 = extractvalue { i64, i64 } %2, 0
  %4 = extractvalue { i64, i64 } %2, 1
  store i64 %3, ptr %index, align 8
  %5 = getelementptr inbounds i8, ptr %index, i64 8
  store i64 %4, ptr %5, align 8
  %_23 = load i64, ptr %index, align 8
  %6 = getelementptr inbounds i8, ptr %index, i64 8
  %7 = load i64, ptr %6, align 8
  %b = icmp eq i64 %_23, 1
  %8 = icmp eq i64 %_23, 1
  br i1 %8, label %bb5, label %bb6

bb5:                                              ; preds = %bb1
  %_26 = icmp eq i64 %_23, 1
  %9 = getelementptr inbounds i8, ptr %index, i64 8
  %val = load i64, ptr %9, align 8
; call <hashbrown::raw::RawTableInner>::fix_insert_index
  %_0 = call i64 @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_indexCsfnerkZZtbHL_4main(ptr align 8 %self, i64 %val)
  ret i64 %_0

bb6:                                              ; preds = %bb1
  %10 = getelementptr inbounds i8, ptr %self, i64 8
  %bucket_mask = load i64, ptr %10, align 8
  %11 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  %12 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  %13 = load i64, ptr %12, align 8
  %14 = add i64 %13, 16
  store i64 %14, ptr %11, align 8
  %15 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  %_25 = load i64, ptr %15, align 8
  %16 = load i64, ptr %probe_seq, align 8
  %17 = add i64 %16, %_25
  store i64 %17, ptr %probe_seq, align 8
  %18 = load i64, ptr %probe_seq, align 8
  %19 = and i64 %18, %bucket_mask
  store i64 %19, ptr %probe_seq, align 8
  br label %bb1
}

; <hashbrown::raw::RawTableInner>::prepare_rehash_in_place
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner23prepare_rehash_in_placeCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !159 {
start:
  %_33 = alloca [8 x i8], align 8
  %_5 = alloca [16 x i8], align 8
  %iter = alloca [32 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_22 = load i64, ptr %0, align 8
  %_4 = add i64 %_22, 1
; call <core::iter::adapters::step_by::StepBy<core::ops::range::Range<usize>>>::new
  call void @_RNvMNtNtNtCsiNekjdl96nZ_4core4iter8adapters7step_byINtB2_6StepByINtNtNtB8_3ops5range5RangejEE3newCsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %iter, i64 0, i64 %_4, i64 16)
  br label %bb1

bb1:                                              ; preds = %bb5, %start
  %1 = getelementptr inbounds i8, ptr %iter, i64 16
  %_32 = load i64, ptr %1, align 8
  %n = add nuw i64 %_32, 1
  store i64 %n, ptr %_33, align 8
  %2 = load i64, ptr %_33, align 8
  %3 = icmp eq i64 %2, 0
  %_34 = select i1 %3, i64 0, i64 1
  %_66 = icmp eq i64 %_34, 1
  %n1 = load i64, ptr %_33, align 8
  %4 = getelementptr inbounds i8, ptr %iter, i64 8
  %remaining = load i64, ptr %4, align 8
  %_28 = icmp ugt i64 %remaining, 0
  br i1 %_28, label %bb5, label %bb6

bb6:                                              ; preds = %bb1
  %5 = getelementptr inbounds i8, ptr %self, i64 8
  %_38 = load i64, ptr %5, align 8
  %_13 = add i64 %_38, 1
  %b = icmp ult i64 %_13, 16
  br i1 %b, label %bb9, label %bb11

bb5:                                              ; preds = %bb1
  %val = load i64, ptr %iter, align 8
  %_30 = add i64 %val, %n1
  store i64 %_30, ptr %iter, align 8
  %6 = getelementptr inbounds i8, ptr %iter, i64 8
  %7 = sub i64 %remaining, 1
  store i64 %7, ptr %6, align 8
  %8 = getelementptr inbounds i8, ptr %_5, i64 8
  store i64 %val, ptr %8, align 8
  store i64 1, ptr %_5, align 8
  %9 = getelementptr inbounds i8, ptr %_5, i64 8
  %i = load i64, ptr %9, align 8
  %_37 = load ptr, ptr %self, align 8
  %_35 = getelementptr inbounds nuw i8, ptr %_37, i64 %i
; call core::core_arch::x86::sse2::_mm_load_si128
  %_42 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_load_si128CsfnerkZZtbHL_4main(ptr %_35)
; call <hashbrown::control::group::sse2::Group>::convert_special_to_empty_and_full_to_deleted
  %group = call <2 x i64> @_RNvMNtNtNtCsgIrrxA641RM_9hashbrown7control5group4sse2NtB2_5Group44convert_special_to_empty_and_full_to_deletedCsfnerkZZtbHL_4main(<2 x i64> %_42)
  %_46 = load ptr, ptr %self, align 8
  %_44 = getelementptr inbounds nuw i8, ptr %_46, i64 %i
; call core::core_arch::x86::sse2::_mm_store_si128
  call void @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse215__mm_store_si128CsfnerkZZtbHL_4main(ptr %_44, <2 x i64> %group)
  br label %bb1

bb11:                                             ; preds = %bb6
  %_59 = load ptr, ptr %self, align 8
  %10 = getelementptr inbounds i8, ptr %self, i64 8
  %_60 = load i64, ptr %10, align 8
  %index = add i64 %_60, 1
  %_63 = load ptr, ptr %self, align 8
  %_61 = getelementptr inbounds nuw i8, ptr %_63, i64 %index
  call void @llvm.memmove.p0.p0.i64(ptr align 1 %_61, ptr align 1 %_59, i64 16, i1 false)
  br label %bb3

bb9:                                              ; preds = %bb6
  %_53 = load ptr, ptr %self, align 8
  %_56 = load ptr, ptr %self, align 8
  %_54 = getelementptr inbounds nuw i8, ptr %_56, i64 16
  %11 = getelementptr inbounds i8, ptr %self, i64 8
  %_57 = load i64, ptr %11, align 8
  %count = add i64 %_57, 1
  %12 = mul nuw nsw i64 1, %count
  call void @llvm.memmove.p0.p0.i64(ptr align 1 %_54, ptr align 1 %_53, i64 %12, i1 false)
  br label %bb3

bb3:                                              ; preds = %bb9, %bb11
  ret void
}

; <hashbrown::raw::RawTableInner>::find_insert_index_in_group
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner26find_insert_index_in_groupCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 16 %group, ptr align 8 %probe_seq) unnamed_addr #0 !guid !160 {
start:
  %_25 = alloca [8 x i8], align 8
  %_14 = alloca [2 x i8], align 2
  %b = alloca [1 x i8], align 1
  %bit = alloca [16 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %self1 = load <2 x i64>, ptr %group, align 16
; call core::core_arch::x86::sse2::_mm_movemask_epi8
  %_13 = call i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %self1)
  %self2 = trunc i32 %_13 to i16
  store i16 %self2, ptr %_14, align 2
  %0 = load i16, ptr %_14, align 2
  %1 = icmp eq i16 %0, 0
  %_15 = select i1 %1, i64 0, i64 1
  %2 = trunc nuw i64 %_15 to i1
  br i1 %2, label %bb3, label %bb4

bb3:                                              ; preds = %start
  %nonzero = load i16, ptr %_14, align 2
  %3 = call i16 @llvm.cttz.i16(i16 %nonzero, i1 true)
  %_20 = zext i16 %3 to i32
  %_17 = zext i32 %_20 to i64
  %4 = getelementptr inbounds i8, ptr %bit, i64 8
  store i64 %_17, ptr %4, align 8
  store i64 1, ptr %bit, align 8
  %5 = load i64, ptr %bit, align 8
  %6 = getelementptr inbounds i8, ptr %bit, i64 8
  %7 = load i64, ptr %6, align 8
  store i64 %5, ptr %_25, align 8
  %8 = load i64, ptr %_25, align 8
  %9 = icmp eq i64 %8, 1
  %10 = zext i1 %9 to i8
  store i8 %10, ptr %b, align 1
  %_9 = load i64, ptr %probe_seq, align 8
  %11 = getelementptr inbounds i8, ptr %bit, i64 8
  %val = load i64, ptr %11, align 8
  %_8 = add i64 %_9, %val
  %12 = getelementptr inbounds i8, ptr %self, i64 8
  %_11 = load i64, ptr %12, align 8
  %_7 = and i64 %_8, %_11
  %13 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %_7, ptr %13, align 8
  store i64 1, ptr %_0, align 8
  br label %bb1

bb4:                                              ; preds = %start
  %14 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %15 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %14, ptr %bit, align 8
  %16 = getelementptr inbounds i8, ptr %bit, i64 8
  store i64 %15, ptr %16, align 8
  %17 = load i64, ptr %bit, align 8
  %18 = getelementptr inbounds i8, ptr %bit, i64 8
  %19 = load i64, ptr %18, align 8
  store i64 %17, ptr %_25, align 8
  %20 = load i64, ptr %_25, align 8
  %21 = icmp eq i64 %20, 1
  %22 = zext i1 %21 to i8
  store i8 %22, ptr %b, align 1
  %23 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %24 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %23, ptr %_0, align 8
  %25 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %24, ptr %25, align 8
  br label %bb1

bb1:                                              ; preds = %bb4, %bb3
  %26 = load i64, ptr %_0, align 8
  %27 = getelementptr inbounds i8, ptr %_0, i64 8
  %28 = load i64, ptr %27, align 8
  %29 = insertvalue { i64, i64 } poison, i64 %26, 0
  %30 = insertvalue { i64, i64 } %29, i64 %28, 1
  ret { i64, i64 } %30

bb6:                                              ; No predecessors!
  unreachable
}

; <hashbrown::raw::RawTableInner>::find_or_find_insert_index_inner
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner31find_or_find_insert_index_innerCsfnerkZZtbHL_4main(ptr align 8 %self, i64 %hash, ptr %eq.0, ptr align 8 %eq.1) unnamed_addr #0 !guid !161 {
start:
  %_49 = alloca [2 x i8], align 2
  %self1 = alloca [16 x i8], align 8
  %insert_index = alloca [16 x i8], align 8
  %_10 = alloca [16 x i8], align 8
  %iter = alloca [2 x i8], align 2
  %group = alloca [16 x i8], align 16
  %probe_seq = alloca [16 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %0 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %1 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %0, ptr %insert_index, align 8
  %2 = getelementptr inbounds i8, ptr %insert_index, i64 8
  store i64 %1, ptr %2, align 8
  %_30 = lshr i64 %hash, 57
  %_32 = and i64 %_30, 127
  %tag_hash = trunc i64 %_32 to i8
  %3 = getelementptr inbounds i8, ptr %self, i64 8
  %_35 = load i64, ptr %3, align 8
  %_33 = and i64 %hash, %_35
  store i64 %_33, ptr %probe_seq, align 8
  %4 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  store i64 0, ptr %4, align 8
  br label %bb1

bb1:                                              ; preds = %bb9, %start
  %index = load i64, ptr %probe_seq, align 8
  %_38 = load ptr, ptr %self, align 8
  %_36 = getelementptr inbounds nuw i8, ptr %_38, i64 %index
; call core::core_arch::x86::sse2::_mm_loadu_si128
  %self2 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse215__mm_loadu_si128CsfnerkZZtbHL_4main(ptr %_36)
  store <2 x i64> %self2, ptr %group, align 16
; call core::core_arch::x86::sse2::_mm_set1_epi8
  %_42 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse213__mm_set1_epi8CsfnerkZZtbHL_4main(i8 %tag_hash)
; call core::core_arch::x86::sse2::_mm_cmpeq_epi8
  %cmp = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_cmpeq_epi8CsfnerkZZtbHL_4main(<2 x i64> %self2, <2 x i64> %_42)
; call core::core_arch::x86::sse2::_mm_movemask_epi8
  %_45 = call i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %cmp)
  %_44 = trunc i32 %_45 to i16
  store i16 %_44, ptr %iter, align 2
  br label %bb2

bb2:                                              ; preds = %bb19, %bb1
  %self3 = load i16, ptr %iter, align 2
  store i16 %self3, ptr %_49, align 2
  %5 = load i16, ptr %_49, align 2
  %6 = icmp eq i16 %5, 0
  %_50 = select i1 %6, i64 0, i64 1
  %7 = trunc nuw i64 %_50 to i1
  br i1 %7, label %bb15, label %bb16

bb15:                                             ; preds = %bb2
  %nonzero = load i16, ptr %_49, align 2
  %8 = call i16 @llvm.cttz.i16(i16 %nonzero, i1 true)
  %_55 = zext i16 %8 to i32
  %_52 = zext i32 %_55 to i64
  %9 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %_52, ptr %9, align 8
  store i64 1, ptr %self1, align 8
  %10 = getelementptr inbounds i8, ptr %self1, i64 8
  %bit = load i64, ptr %10, align 8
  %self4 = load i16, ptr %iter, align 2
  %_62 = sub i16 %self4, 1
  %_61 = and i16 %self4, %_62
  store i16 %_61, ptr %iter, align 2
  %11 = getelementptr inbounds i8, ptr %_10, i64 8
  store i64 %bit, ptr %11, align 8
  store i64 1, ptr %_10, align 8
  %12 = getelementptr inbounds i8, ptr %_10, i64 8
  %bit5 = load i64, ptr %12, align 8
  %_15 = load i64, ptr %probe_seq, align 8
  %_14 = add i64 %_15, %bit5
  %13 = getelementptr inbounds i8, ptr %self, i64 8
  %_16 = load i64, ptr %13, align 8
  %index6 = and i64 %_14, %_16
  %14 = getelementptr inbounds i8, ptr %eq.1, i64 32
  %15 = load ptr, ptr %14, align 8, !invariant.load !156, !nonnull !156
  %b = call zeroext i1 %15(ptr %eq.0, i64 %index6)
  br i1 %b, label %bb18, label %bb19

bb16:                                             ; preds = %bb2
  %16 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %17 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %16, ptr %self1, align 8
  %18 = getelementptr inbounds i8, ptr %self1, i64 8
  store i64 %17, ptr %18, align 8
  %_68 = load i64, ptr %insert_index, align 8
  %19 = getelementptr inbounds i8, ptr %insert_index, i64 8
  %20 = load i64, ptr %19, align 8
  %_67 = icmp eq i64 %_68, 1
  %b7 = xor i1 %_67, true
  br i1 %b7, label %bb21, label %bb22

bb19:                                             ; preds = %bb15
  br label %bb2

bb18:                                             ; preds = %bb15
  %21 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %index6, ptr %21, align 8
  store i64 0, ptr %_0, align 8
  br label %bb10

bb10:                                             ; preds = %bb27, %bb18
  %22 = load i64, ptr %_0, align 8
  %23 = getelementptr inbounds i8, ptr %_0, i64 8
  %24 = load i64, ptr %23, align 8
  %25 = insertvalue { i64, i64 } poison, i64 %22, 0
  %26 = insertvalue { i64, i64 } %25, i64 %24, 1
  ret { i64, i64 } %26

bb22:                                             ; preds = %bb16
  br label %bb6

bb21:                                             ; preds = %bb16
; call <hashbrown::raw::RawTableInner>::find_insert_index_in_group
  %27 = call { i64, i64 } @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner26find_insert_index_in_groupCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 16 %group, ptr align 8 %probe_seq)
  %28 = extractvalue { i64, i64 } %27, 0
  %29 = extractvalue { i64, i64 } %27, 1
  store i64 %28, ptr %insert_index, align 8
  %30 = getelementptr inbounds i8, ptr %insert_index, i64 8
  store i64 %29, ptr %30, align 8
  br label %bb6

bb6:                                              ; preds = %bb21, %bb22
  %_24 = load i64, ptr %insert_index, align 8
  %31 = getelementptr inbounds i8, ptr %insert_index, i64 8
  %32 = load i64, ptr %31, align 8
  %33 = trunc nuw i64 %_24 to i1
  br i1 %33, label %bb7, label %bb9

bb7:                                              ; preds = %bb6
  %34 = getelementptr inbounds i8, ptr %insert_index, i64 8
  %insert_index8 = load i64, ptr %34, align 8
; call core::core_arch::x86::sse2::_mm_set1_epi8
  %_72 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse213__mm_set1_epi8CsfnerkZZtbHL_4main(i8 -1)
; call core::core_arch::x86::sse2::_mm_cmpeq_epi8
  %cmp9 = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_cmpeq_epi8CsfnerkZZtbHL_4main(<2 x i64> %self2, <2 x i64> %_72)
; call core::core_arch::x86::sse2::_mm_movemask_epi8
  %_74 = call i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %cmp9)
  %self10 = trunc i32 %_74 to i16
  %b11 = icmp ne i16 %self10, 0
  %35 = icmp eq i16 %self10, 0
  br i1 %35, label %bb28, label %bb27

bb9:                                              ; preds = %bb28, %bb6
  %36 = getelementptr inbounds i8, ptr %self, i64 8
  %bucket_mask = load i64, ptr %36, align 8
  %37 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  %38 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  %39 = load i64, ptr %38, align 8
  %40 = add i64 %39, 16
  store i64 %40, ptr %37, align 8
  %41 = getelementptr inbounds i8, ptr %probe_seq, i64 8
  %_76 = load i64, ptr %41, align 8
  %42 = load i64, ptr %probe_seq, align 8
  %43 = add i64 %42, %_76
  store i64 %43, ptr %probe_seq, align 8
  %44 = load i64, ptr %probe_seq, align 8
  %45 = and i64 %44, %bucket_mask
  store i64 %45, ptr %probe_seq, align 8
  br label %bb1

bb28:                                             ; preds = %bb7
  br label %bb9

bb27:                                             ; preds = %bb7
; call <hashbrown::raw::RawTableInner>::fix_insert_index
  %_27 = call i64 @_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_indexCsfnerkZZtbHL_4main(ptr align 8 %self, i64 %insert_index8)
  %46 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %_27, ptr %46, align 8
  store i64 1, ptr %_0, align 8
  br label %bb10

bb3:                                              ; No predecessors!
  unreachable
}

; <core::core_arch::simd::Simd<i8, 16>>::splat
; Function Attrs: inlinehint nonlazybind uwtable
define internal <16 x i8> @_RNvMsb_NtNtCsiNekjdl96nZ_4core9core_arch4simdINtB5_4SimdaKj10_E5splatCsfnerkZZtbHL_4main(i8 %value) unnamed_addr #0 !guid !162 {
start:
  %0 = insertelement <16 x i8> poison, i8 %value, i32 0
  %_0 = shufflevector <16 x i8> %0, <16 x i8> poison, <16 x i32> zeroinitializer
  ret <16 x i8> %_0
}

; <core::io::error::ErrorKind>::from_prim
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvMsf_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_9ErrorKind9from_primCsfnerkZZtbHL_4main(i32 %ek) unnamed_addr #0 !guid !163 {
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

; <hashbrown::raw::RawIterRange<(&str, u32)>>::new
; Function Attrs: nonlazybind uwtable
define internal void @_RNvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB5_12RawIterRangeTRemEE3newCsfnerkZZtbHL_4main(ptr sret([32 x i8]) align 8 %_0, ptr %ctrl, ptr %data, i64 %len) unnamed_addr #2 !guid !164 {
start:
  %end = getelementptr inbounds nuw i8, ptr %ctrl, i64 %len
; call core::core_arch::x86::sse2::_mm_load_si128
  %self = call <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_load_si128CsfnerkZZtbHL_4main(ptr %ctrl)
; call core::core_arch::x86::sse2::_mm_movemask_epi8
  %_23 = call i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %self)
  %_22 = trunc i32 %_23 to i16
  %_21 = xor i16 %_22, -1
  %next_ctrl = getelementptr inbounds nuw i8, ptr %ctrl, i64 16
  %0 = getelementptr inbounds i8, ptr %_0, i64 24
  store i16 %_21, ptr %0, align 8
  store ptr %data, ptr %_0, align 8
  %1 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %next_ctrl, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %_0, i64 16
  store ptr %end, ptr %2, align 8
  ret void
}

; main::shapes::perimeter
; Function Attrs: nonlazybind uwtable
define internal i32 @_RNvNtCsfnerkZZtbHL_4main6shapes9perimeter(i32 %w, i32 %h) unnamed_addr #2 !guid !165 {
start:
  %_4.0 = add i32 %w, %h
  %_4.1 = icmp ult i32 %_4.0, %w
  br i1 %_4.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 2, i32 %_4.0)
  %_5.0 = extractvalue { i32, i1 } %0, 0
  %_5.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_5.1, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_0d33a93ce02dd0e2abb57ca9f5f0a978) #25
  unreachable

bb2:                                              ; preds = %bb1
  ret i32 %_5.0

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_mul_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8 @alloc_7f268b48618b6710b343792577259711) #25
  unreachable
}

; hashbrown::raw::capacity_to_buckets
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvNtCsgIrrxA641RM_9hashbrown3raw19capacity_to_bucketsCsfnerkZZtbHL_4main(i64 %cap, i64 %table_layout.0, i64 %table_layout.1) unnamed_addr #0 !guid !166 {
start:
  %prod2 = alloca [8 x i8], align 8
  %buckets1 = alloca [8 x i8], align 8
  %prod = alloca [8 x i8], align 8
  %self = alloca [16 x i8], align 8
  %_19 = alloca [16 x i8], align 8
  %buckets = alloca [8 x i8], align 8
  %min_cap = alloca [8 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %_6 = icmp ult i64 %cap, 15
  br i1 %_6, label %bb1, label %bb15

bb15:                                             ; preds = %start
  %0 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %cap, i64 8)
  %_33.0 = extractvalue { i64, i1 } %0, 0
  %_33.1 = extractvalue { i64, i1 } %0, 1
  br i1 %_33.1, label %bb23, label %bb25

bb1:                                              ; preds = %start
  %_11 = icmp ule i64 0, %table_layout.0
  br i1 %_11, label %bb6, label %bb4

bb25:                                             ; preds = %bb15
  %1 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %_33.0, ptr %1, align 8
  store i64 1, ptr %self, align 8
  %2 = getelementptr inbounds i8, ptr %self, i64 8
  %v = load i64, ptr %2, align 8
  %3 = getelementptr inbounds i8, ptr %_19, i64 8
  store i64 %v, ptr %3, align 8
  store i64 0, ptr %_19, align 8
  %4 = getelementptr inbounds i8, ptr %_19, i64 8
  %val = load i64, ptr %4, align 8
  %adjusted_cap = udiv i64 %val, 7
  %m1 = call i64 @llvm.usub.sat.i64(i64 %adjusted_cap, i64 1)
  %_41 = icmp sge i64 %m1, 0
  br i1 %_41, label %bb28, label %bb29

bb23:                                             ; preds = %bb15
  %5 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %6 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %5, ptr %self, align 8
  %7 = getelementptr inbounds i8, ptr %self, i64 8
  store i64 %6, ptr %7, align 8
  %8 = load i64, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %9 = load i64, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store i64 %8, ptr %_0, align 8
  %10 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %9, ptr %10, align 8
  br label %bb16

bb29:                                             ; preds = %bb25
  br i1 true, label %panic, label %bb27

bb28:                                             ; preds = %bb25
  %11 = call i64 @llvm.ctlz.i64(i64 %m1, i1 false)
  %_45 = trunc i64 %11 to i32
  %exp = sub i32 64, %_45
  %12 = and i32 %exp, 63
  %13 = zext i32 %12 to i64
  %14 = shl i64 1, %13
  store i64 %14, ptr %buckets1, align 8
  br label %bb26

bb27:                                             ; preds = %bb29
  store i64 0, ptr %buckets1, align 8
  br label %bb26

panic:                                            ; preds = %bb29
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_e0cc1b68b4968bf0c7c914a9b89775da) #25
  unreachable

bb26:                                             ; preds = %bb28, %bb27
  %buckets3 = load i64, ptr %buckets1, align 8
  %15 = icmp eq i64 %table_layout.0, 0
  br i1 %15, label %bb33, label %bb32

bb33:                                             ; preds = %bb34, %bb36, %bb26
  %16 = load i64, ptr %buckets1, align 8
  %17 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %16, ptr %17, align 8
  store i64 1, ptr %_0, align 8
  br label %bb16

bb32:                                             ; preds = %bb26
  %18 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %table_layout.0, i64 %buckets3)
  %_49.0 = extractvalue { i64, i1 } %18, 0
  %_49.1 = extractvalue { i64, i1 } %18, 1
  store i64 %_49.0, ptr %prod2, align 8
  br i1 %_49.1, label %bb34, label %bb36

bb36:                                             ; preds = %bb32
  br label %bb33

bb34:                                             ; preds = %bb32
  store i64 -1, ptr %prod2, align 8
  br label %bb33

bb16:                                             ; preds = %bb19, %bb23, %bb33
  %19 = load i64, ptr %_0, align 8
  %20 = getelementptr inbounds i8, ptr %_0, i64 8
  %21 = load i64, ptr %20, align 8
  %22 = insertvalue { i64, i64 } poison, i64 %19, 0
  %23 = insertvalue { i64, i64 } %22, i64 %21, 1
  ret { i64, i64 } %23

bb4:                                              ; preds = %bb6, %bb1
  %_9 = icmp ule i64 2, %table_layout.0
  br i1 %_9, label %bb5, label %bb2

bb6:                                              ; preds = %bb1
  %_12 = icmp ule i64 %table_layout.0, 1
  br i1 %_12, label %bb3, label %bb4

bb3:                                              ; preds = %bb6
  store i64 14, ptr %min_cap, align 8
  br label %bb8

bb2:                                              ; preds = %bb5, %bb4
  store i64 3, ptr %min_cap, align 8
  br label %bb8

bb5:                                              ; preds = %bb4
  %_10 = icmp ule i64 %table_layout.0, 3
  br i1 %_10, label %bb7, label %bb2

bb7:                                              ; preds = %bb5
  store i64 7, ptr %min_cap, align 8
  br label %bb8

bb8:                                              ; preds = %bb3, %bb7, %bb2
  %24 = load i64, ptr %min_cap, align 8
  %cap4 = call i64 @llvm.umax.i64(i64 %24, i64 %cap)
  %_15 = icmp ult i64 %cap4, 4
  br i1 %_15, label %bb9, label %bb10

bb10:                                             ; preds = %bb8
  %_16 = icmp ult i64 %cap4, 8
  br i1 %_16, label %bb11, label %bb12

bb9:                                              ; preds = %bb8
  store i64 4, ptr %buckets, align 8
  br label %bb14

bb12:                                             ; preds = %bb10
  store i64 16, ptr %buckets, align 8
  br label %bb13

bb11:                                             ; preds = %bb10
  store i64 8, ptr %buckets, align 8
  br label %bb13

bb13:                                             ; preds = %bb11, %bb12
  br label %bb14

bb14:                                             ; preds = %bb9, %bb13
  %buckets5 = load i64, ptr %buckets, align 8
  %25 = icmp eq i64 %table_layout.0, 0
  br i1 %25, label %bb19, label %bb18

bb19:                                             ; preds = %bb20, %bb22, %bb14
  %26 = load i64, ptr %buckets, align 8
  %27 = getelementptr inbounds i8, ptr %_0, i64 8
  store i64 %26, ptr %27, align 8
  store i64 1, ptr %_0, align 8
  br label %bb16

bb18:                                             ; preds = %bb14
  %28 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %table_layout.0, i64 %buckets5)
  %_26.0 = extractvalue { i64, i1 } %28, 0
  %_26.1 = extractvalue { i64, i1 } %28, 1
  store i64 %_26.0, ptr %prod, align 8
  br i1 %_26.1, label %bb20, label %bb22

bb22:                                             ; preds = %bb18
  br label %bb19

bb20:                                             ; preds = %bb18
  store i64 -1, ptr %prod, align 8
  br label %bb19
}

; core::intrinsics::cold_path
; Function Attrs: cold nounwind nonlazybind uwtable
define internal void @_RNvNtCsiNekjdl96nZ_4core10intrinsics9cold_pathCsfnerkZZtbHL_4main() unnamed_addr #7 !guid !167 {
start:
  ret void
}

; core::ptr::swap_nonoverlapping_bytes
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvNtCsiNekjdl96nZ_4core3ptr25swap_nonoverlapping_bytesCsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %bytes) unnamed_addr #0 !guid !168 {
start:
  %_13 = alloca [8 x i8], align 8
  %_7 = alloca [8 x i8], align 8
  %chunks = udiv i64 %bytes, 8
  %tail = urem i64 %bytes, 8
  store i64 %chunks, ptr %_7, align 8
  %0 = load i64, ptr %_7, align 8
  %1 = icmp eq i64 %0, 0
  %_8 = select i1 %1, i64 0, i64 1
  %2 = trunc nuw i64 %_8 to i1
  br i1 %2, label %bb1, label %bb3

bb1:                                              ; preds = %start
  %chunks1 = load i64, ptr %_7, align 8
; call core::ptr::swap_nonoverlapping_bytes::swap_nonoverlapping_chunks::<8>
  call void @_RINvNvNtCsiNekjdl96nZ_4core3ptr25swap_nonoverlapping_bytes26swap_nonoverlapping_chunksKj8_ECsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %chunks1)
  br label %bb4

bb3:                                              ; preds = %start
  br label %bb4

bb4:                                              ; preds = %bb3, %bb1
  store i64 %tail, ptr %_13, align 8
  %3 = load i64, ptr %_13, align 8
  %4 = icmp eq i64 %3, 0
  %_14 = select i1 %4, i64 0, i64 1
  %5 = trunc nuw i64 %_14 to i1
  br i1 %5, label %bb5, label %bb7

bb5:                                              ; preds = %bb4
  %tail2 = load i64, ptr %_13, align 8
  %delta = mul i64 %chunks, 8
  %_18 = getelementptr inbounds nuw i8, ptr %x, i64 %delta
  %_19 = getelementptr inbounds nuw i8, ptr %y, i64 %delta
; call core::ptr::swap_nonoverlapping_bytes::swap_nonoverlapping_short
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr25swap_nonoverlapping_bytes25swap_nonoverlapping_shortCsfnerkZZtbHL_4main(ptr %_18, ptr %_19, i64 %tail2)
  br label %bb8

bb7:                                              ; preds = %bb4
  br label %bb8

bb8:                                              ; preds = %bb7, %bb5
  ret void

bb9:                                              ; No predecessors!
  unreachable
}

; core::char::methods::encode_utf8_raw
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_rawCsfnerkZZtbHL_4main(i32 %code, ptr %dst.0, i64 %dst.1) unnamed_addr #0 !guid !169 {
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
  call void @_RNvNtNtCsiNekjdl96nZ_4core4char7methods25encode_utf8_raw_uncheckedCsfnerkZZtbHL_4main(i32 %code, ptr %dst.0)
  br label %bb11

bb1:                                              ; preds = %bb4
  %0 = load i64, ptr %len, align 8
; call core::char::methods::encode_utf8_raw::do_panic::runtime
  call void @_RNvNvNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_raw8do_panic7runtimeCsfnerkZZtbHL_4main(i32 %code, i64 %0, i64 %dst.1, ptr align 8 @alloc_b083075a31546ab55ae2ded33e854e0c) #25
  unreachable

bb11:                                             ; preds = %bb2
  %1 = load i64, ptr %len, align 8
; call core::slice::raw::from_raw_parts_mut::precondition_check
  call void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw18from_raw_parts_mut18precondition_checkCsfnerkZZtbHL_4main(ptr %dst.0, i64 1, i64 1, i64 %1, ptr align 8 @alloc_a40895ec16203d66dcb8e211b48c1784) #24
  br label %bb13

bb13:                                             ; preds = %bb11
  %_18.1 = load i64, ptr %len, align 8
  %2 = insertvalue { ptr, i64 } poison, ptr %dst.0, 0
  %3 = insertvalue { ptr, i64 } %2, i64 %_18.1, 1
  ret { ptr, i64 } %3
}

; core::char::methods::encode_utf8_raw_unchecked
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvNtNtCsiNekjdl96nZ_4core4char7methods25encode_utf8_raw_uncheckedCsfnerkZZtbHL_4main(i32 %code, ptr %dst) unnamed_addr #0 !guid !170 {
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

; core::hash::sip::u8to64_le
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_leCsfnerkZZtbHL_4main(ptr %buf.0, i64 %buf.1, i64 %start1, i64 %len) unnamed_addr #0 !guid !171 {
start:
  %data2 = alloca [2 x i8], align 2
  %data = alloca [4 x i8], align 4
  %i = alloca [8 x i8], align 8
  %out = alloca [8 x i8], align 8
  store i64 0, ptr %i, align 8
  store i64 0, ptr %out, align 8
  %_7 = load i64, ptr %i, align 8
  %_6 = add i64 %_7, 3
  %_5 = icmp ult i64 %_6, %len
  br i1 %_5, label %bb1, label %bb2

bb2:                                              ; preds = %start
  br label %bb3

bb1:                                              ; preds = %start
  store i32 0, ptr %data, align 4
  %_12 = load i64, ptr %i, align 8
  %count = add i64 %start1, %_12
  %src = getelementptr inbounds nuw i8, ptr %buf.0, i64 %count
  br label %bb10

bb3:                                              ; preds = %bb12, %bb2
  %_18 = load i64, ptr %i, align 8
  %_17 = add i64 %_18, 1
  %_16 = icmp ult i64 %_17, %len
  br i1 %_16, label %bb4, label %bb5

bb10:                                             ; preds = %bb1
; call core::ptr::copy_nonoverlapping::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19copy_nonoverlapping18precondition_checkCsfnerkZZtbHL_4main(ptr %src, ptr %data, i64 1, i64 1, i64 4, ptr align 8 @alloc_60e22ba3f283f45248cb1c2af41735de) #24
  br label %bb12

bb12:                                             ; preds = %bb10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %data, ptr align 1 %src, i64 4, i1 false)
  %self = load i32, ptr %data, align 4
  %0 = zext i32 %self to i64
  store i64 %0, ptr %out, align 8
  %1 = load i64, ptr %i, align 8
  %2 = add i64 %1, 4
  store i64 %2, ptr %i, align 8
  br label %bb3

bb5:                                              ; preds = %bb3
  br label %bb6

bb4:                                              ; preds = %bb3
  store i16 0, ptr %data2, align 2
  %_25 = load i64, ptr %i, align 8
  %count3 = add i64 %start1, %_25
  %src4 = getelementptr inbounds nuw i8, ptr %buf.0, i64 %count3
  br label %bb13

bb6:                                              ; preds = %bb15, %bb5
  %_32 = load i64, ptr %i, align 8
  %_31 = icmp ult i64 %_32, %len
  br i1 %_31, label %bb7, label %bb8

bb13:                                             ; preds = %bb4
; call core::ptr::copy_nonoverlapping::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19copy_nonoverlapping18precondition_checkCsfnerkZZtbHL_4main(ptr %src4, ptr %data2, i64 1, i64 1, i64 2, ptr align 8 @alloc_60e22ba3f283f45248cb1c2af41735de) #24
  br label %bb15

bb15:                                             ; preds = %bb13
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %data2, ptr align 1 %src4, i64 2, i1 false)
  %self5 = load i16, ptr %data2, align 2
  %_20 = zext i16 %self5 to i64
  %_30 = load i64, ptr %i, align 8
  %_29 = mul i64 %_30, 8
  %3 = and i64 %_29, 63
  %_19 = shl i64 %_20, %3
  %4 = load i64, ptr %out, align 8
  %5 = or i64 %4, %_19
  store i64 %5, ptr %out, align 8
  %6 = load i64, ptr %i, align 8
  %7 = add i64 %6, 2
  store i64 %7, ptr %i, align 8
  br label %bb6

bb8:                                              ; preds = %bb6
  br label %bb9

bb7:                                              ; preds = %bb6
  %_37 = load i64, ptr %i, align 8
  %index = add i64 %start1, %_37
  br label %bb16

bb9:                                              ; preds = %bb18, %bb8
  %8 = load i64, ptr %out, align 8
  ret i64 %8

bb16:                                             ; preds = %bb7
; call <usize as core::slice::index::SliceIndex<[_]>>::get_unchecked::precondition_check
  call void @_RNvNvXs0_NtNtCsiNekjdl96nZ_4core5slice5indexjINtB7_10SliceIndexSpE13get_unchecked18precondition_checkCsfnerkZZtbHL_4main(i64 %index, i64 %buf.1, ptr align 8 @alloc_24cf12672f0f0edebe29ec63d511ed61) #24
  br label %bb18

bb18:                                             ; preds = %bb16
  %_54 = icmp ult i64 %index, %buf.1
  %_51 = getelementptr inbounds nuw i8, ptr %buf.0, i64 %index
  %_35 = load i8, ptr %_51, align 1
  %_34 = zext i8 %_35 to i64
  %_39 = load i64, ptr %i, align 8
  %_38 = mul i64 %_39, 8
  %9 = and i64 %_38, 63
  %_33 = shl i64 %_34, %9
  %10 = load i64, ptr %out, align 8
  %11 = or i64 %10, %_33
  store i64 %11, ptr %out, align 8
  %12 = load i64, ptr %i, align 8
  %13 = add i64 %12, 1
  store i64 %13, ptr %i, align 8
  br label %bb9
}

; core::core_arch::x86::sse2::_mm_or_si128
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse212__mm_or_si128CsfnerkZZtbHL_4main(<2 x i64> %a, <2 x i64> %b) unnamed_addr #8 !guid !172 {
start:
  %_0 = or <2 x i64> %a, %b
  ret <2 x i64> %_0
}

; core::core_arch::x86::sse2::_mm_set1_epi8
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse213__mm_set1_epi8CsfnerkZZtbHL_4main(i8 %a) unnamed_addr #8 !guid !173 {
start:
; call <core::core_arch::simd::Simd<i8, 16>>::splat
  %_2 = call <16 x i8> @_RNvMsb_NtNtCsiNekjdl96nZ_4core9core_arch4simdINtB5_4SimdaKj10_E5splatCsfnerkZZtbHL_4main(i8 %a)
; call <core::core_arch::simd::Simd<i8, 16>>::as_m128i
  %_0 = call <2 x i64> @_RNvMs1P_NtNtCsiNekjdl96nZ_4core9core_arch3x86INtNtB8_4simd4SimdaKj10_E8as_m128iCsfnerkZZtbHL_4main(<16 x i8> %_2)
  ret <2 x i64> %_0
}

; core::core_arch::x86::sse2::_mm_cmpeq_epi8
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_cmpeq_epi8CsfnerkZZtbHL_4main(<2 x i64> %a, <2 x i64> %b) unnamed_addr #8 !guid !174 {
start:
; call <core::core_arch::x86::__m128i>::as_i8x16
  %_4 = call <16 x i8> @_RNvMs1K_NtNtCsiNekjdl96nZ_4core9core_arch3x86NtB6_7___m128i8as_i8x16CsfnerkZZtbHL_4main(<2 x i64> %a)
; call <core::core_arch::x86::__m128i>::as_i8x16
  %_5 = call <16 x i8> @_RNvMs1K_NtNtCsiNekjdl96nZ_4core9core_arch3x86NtB6_7___m128i8as_i8x16CsfnerkZZtbHL_4main(<2 x i64> %b)
  %0 = icmp eq <16 x i8> %_4, %_5
  %_3 = sext <16 x i1> %0 to <16 x i8>
  %_0 = bitcast <16 x i8> %_3 to <2 x i64>
  ret <2 x i64> %_0
}

; core::core_arch::x86::sse2::_mm_cmpgt_epi8
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_cmpgt_epi8CsfnerkZZtbHL_4main(<2 x i64> %a, <2 x i64> %b) unnamed_addr #8 !guid !175 {
start:
; call <core::core_arch::x86::__m128i>::as_i8x16
  %_4 = call <16 x i8> @_RNvMs1K_NtNtCsiNekjdl96nZ_4core9core_arch3x86NtB6_7___m128i8as_i8x16CsfnerkZZtbHL_4main(<2 x i64> %a)
; call <core::core_arch::x86::__m128i>::as_i8x16
  %_5 = call <16 x i8> @_RNvMs1K_NtNtCsiNekjdl96nZ_4core9core_arch3x86NtB6_7___m128i8as_i8x16CsfnerkZZtbHL_4main(<2 x i64> %b)
  %0 = icmp sgt <16 x i8> %_4, %_5
  %_3 = sext <16 x i1> %0 to <16 x i8>
  %_0 = bitcast <16 x i8> %_3 to <2 x i64>
  ret <2 x i64> %_0
}

; core::core_arch::x86::sse2::_mm_load_si128
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse214__mm_load_si128CsfnerkZZtbHL_4main(ptr %mem_addr) unnamed_addr #8 !guid !176 {
start:
  %_0 = load <2 x i64>, ptr %mem_addr, align 16
  ret <2 x i64> %_0
}

; core::core_arch::x86::sse2::_mm_loadu_si128
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse215__mm_loadu_si128CsfnerkZZtbHL_4main(ptr %mem_addr) unnamed_addr #8 !guid !177 {
start:
  %dst = alloca [16 x i8], align 16
  store <2 x i64> zeroinitializer, ptr %dst, align 16
; call core::ptr::copy_nonoverlapping::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19copy_nonoverlapping18precondition_checkCsfnerkZZtbHL_4main(ptr %mem_addr, ptr %dst, i64 1, i64 1, i64 16, ptr align 8 @alloc_60e22ba3f283f45248cb1c2af41735de) #24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %dst, ptr align 1 %mem_addr, i64 16, i1 false)
  %_0 = load <2 x i64>, ptr %dst, align 16
  ret <2 x i64> %_0
}

; core::core_arch::x86::sse2::_mm_store_si128
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse215__mm_store_si128CsfnerkZZtbHL_4main(ptr %mem_addr, <2 x i64> %a) unnamed_addr #8 !guid !178 {
start:
  store <2 x i64> %a, ptr %mem_addr, align 16
  ret void
}

; core::core_arch::x86::sse2::_mm_movemask_epi8
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_movemask_epi8CsfnerkZZtbHL_4main(<2 x i64> %a) unnamed_addr #8 !guid !179 {
start:
; call <core::core_arch::x86::__m128i>::as_i8x16
  %_3 = call <16 x i8> @_RNvMs1K_NtNtCsiNekjdl96nZ_4core9core_arch3x86NtB6_7___m128i8as_i8x16CsfnerkZZtbHL_4main(<2 x i64> %a)
  %0 = icmp slt <16 x i8> %_3, zeroinitializer
  %m = sext <16 x i1> %0 to <16 x i8>
  %1 = lshr <16 x i8> %m, splat (i8 7)
  %2 = trunc <16 x i8> %1 to <16 x i1>
  %_5 = bitcast <16 x i1> %2 to i16
  %_4 = zext i16 %_5 to i32
  ret i32 %_4
}

; core::core_arch::x86::sse2::_mm_setzero_si128
; Function Attrs: inlinehint nonlazybind uwtable
define internal <2 x i64> @_RNvNtNtNtCsiNekjdl96nZ_4core9core_arch3x864sse217__mm_setzero_si128CsfnerkZZtbHL_4main() unnamed_addr #8 !guid !180 {
start:
  ret <2 x i64> zeroinitializer
}

; <core::ptr::non_null::NonNull<_>>::new_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs1_NtNtCsiNekjdl96nZ_4core3ptr8non_nullINtB7_7NonNullpE13new_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr %ptr, ptr align 8 %0) unnamed_addr #5 !guid !181 {
start:
  %_6 = ptrtoint ptr %ptr to i64
  %_2 = icmp eq i64 %_6, 0
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  ret void

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_560a59ed819b9d9a5841f6e731c4c8e5, ptr inttoptr (i64 421 to ptr), i1 zeroext false, ptr align 8 %0) #28
  unreachable
}

; <usize>::unchecked_add::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvMs9_NtCsiNekjdl96nZ_4core3numj13unchecked_add18precondition_checkCsfnerkZZtbHL_4main(i64 %lhs, i64 %rhs, ptr align 8 %0) unnamed_addr #5 !guid !182 {
start:
  %_7.0 = add i64 %lhs, %rhs
  %_7.1 = icmp ult i64 %_7.0, %lhs
  br i1 %_7.1, label %bb1, label %bb2

bb2:                                              ; preds = %start
  ret void

bb1:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_3e1ebac14318b612ab4efabc52799932, ptr inttoptr (i64 373 to ptr), i1 zeroext false, ptr align 8 %0) #28
  unreachable
}

; core::ptr::copy_nonoverlapping::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19copy_nonoverlapping18precondition_checkCsfnerkZZtbHL_4main(ptr %src, ptr %dst, i64 %size, i64 %align, i64 %count, ptr align 8 %0) unnamed_addr #5 personality ptr @rust_eh_personality !guid !183 {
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
  %_15 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %src, i64 %align)
          to label %bb15 unwind label %terminate

terminate:                                        ; preds = %bb5, %bb4, %bb3
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #27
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
  %_18 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %dst, i64 %align)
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
  %_6 = invoke zeroext i1 @_RNvNvNtCsiNekjdl96nZ_4core9ub_checks23maybe_is_nonoverlapping7runtimeCsfnerkZZtbHL_4main(ptr %src, ptr %dst, i64 %size, i64 %count)
          to label %bb21 unwind label %terminate

bb9:                                              ; preds = %bb21, %bb8
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_bd3468a7b96187f70c1ce98a3e7a63bf, ptr inttoptr (i64 567 to ptr), i1 zeroext false, ptr align 8 %0) #28
  unreachable

bb21:                                             ; preds = %bb5
  br i1 %_6, label %bb10, label %bb9

bb10:                                             ; preds = %bb21
  ret void
}

; core::ptr::swap_nonoverlapping::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19swap_nonoverlapping18precondition_checkCsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %size, i64 %align, i64 %count, ptr align 8 %0) unnamed_addr #5 personality ptr @rust_eh_personality !guid !184 {
start:
  %zero_size = alloca [1 x i8], align 1
  %1 = icmp eq i64 %size, 0
  br i1 %1, label %bb1, label %bb2

bb1:                                              ; preds = %start
  store i8 1, ptr %zero_size, align 1
  br label %bb3

bb2:                                              ; preds = %start
  %2 = icmp eq i64 %count, 0
  %3 = zext i1 %2 to i8
  store i8 %3, ptr %zero_size, align 1
  br label %bb3

bb3:                                              ; preds = %bb2, %bb1
  %4 = load i8, ptr %zero_size, align 1
  %is_zst = trunc nuw i8 %4 to i1
; invoke <*const ()>::is_aligned_to
  %_16 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %x, i64 %align)
          to label %bb15 unwind label %terminate

terminate:                                        ; preds = %bb5, %bb4, %bb3
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #27
  unreachable

bb15:                                             ; preds = %bb3
  br i1 %_16, label %bb11, label %bb12

bb12:                                             ; preds = %bb15
  br label %bb7

bb11:                                             ; preds = %bb15
  br i1 %is_zst, label %bb13, label %bb14

bb7:                                              ; preds = %bb14, %bb12
  br label %bb8

bb14:                                             ; preds = %bb11
  %_18 = ptrtoint ptr %x to i64
  %_17 = icmp eq i64 %_18, 0
  %_8 = xor i1 %_17, true
  br i1 %_8, label %bb4, label %bb7

bb13:                                             ; preds = %bb11
  br label %bb4

bb4:                                              ; preds = %bb13, %bb14
; invoke <*const ()>::is_aligned_to
  %_19 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %y, i64 %align)
          to label %bb20 unwind label %terminate

bb8:                                              ; preds = %bb6, %bb7
  br label %bb9

bb20:                                             ; preds = %bb4
  br i1 %_19, label %bb16, label %bb17

bb17:                                             ; preds = %bb20
  br label %bb6

bb16:                                             ; preds = %bb20
  %6 = load i8, ptr %zero_size, align 1
  %7 = trunc nuw i8 %6 to i1
  br i1 %7, label %bb18, label %bb19

bb6:                                              ; preds = %bb19, %bb17
  br label %bb8

bb19:                                             ; preds = %bb16
  %_21 = ptrtoint ptr %y to i64
  %_20 = icmp eq i64 %_21, 0
  %_11 = xor i1 %_20, true
  br i1 %_11, label %bb5, label %bb6

bb18:                                             ; preds = %bb16
  br label %bb5

bb5:                                              ; preds = %bb18, %bb19
; invoke core::ub_checks::maybe_is_nonoverlapping::runtime
  %_6 = invoke zeroext i1 @_RNvNvNtCsiNekjdl96nZ_4core9ub_checks23maybe_is_nonoverlapping7runtimeCsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %size, i64 %count)
          to label %bb21 unwind label %terminate

bb9:                                              ; preds = %bb21, %bb8
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_2875d9f120b8cc0de1c30c014c7b6715, ptr inttoptr (i64 567 to ptr), i1 zeroext false, ptr align 8 %0) #28
  unreachable

bb21:                                             ; preds = %bb5
  br i1 %_6, label %bb10, label %bb9

bb10:                                             ; preds = %bb21
  ret void
}

; core::ptr::swap_nonoverlapping_bytes::swap_nonoverlapping_short
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core3ptr25swap_nonoverlapping_bytes25swap_nonoverlapping_shortCsfnerkZZtbHL_4main(ptr %x, ptr %y, i64 %bytes) unnamed_addr #0 !guid !185 {
start:
  %i = alloca [8 x i8], align 8
  store i64 0, ptr %i, align 8
  %_6 = and i64 %bytes, 4
  %0 = icmp eq i64 %_6, 0
  br i1 %0, label %bb3, label %bb1

bb3:                                              ; preds = %start
  br label %bb4

bb1:                                              ; preds = %start
  %count = load i64, ptr %i, align 8
  %self = getelementptr inbounds nuw i8, ptr %x, i64 %count
  %count1 = load i64, ptr %i, align 8
  %self2 = getelementptr inbounds nuw i8, ptr %y, i64 %count1
; call core::ptr::swap_chunk::<4>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj4_ECsfnerkZZtbHL_4main(ptr %self, ptr %self2)
  %1 = load i64, ptr %i, align 8
  %2 = or i64 %1, 4
  store i64 %2, ptr %i, align 8
  br label %bb4

bb4:                                              ; preds = %bb1, %bb3
  %_16 = and i64 %bytes, 2
  %3 = icmp eq i64 %_16, 0
  br i1 %3, label %bb7, label %bb5

bb7:                                              ; preds = %bb4
  br label %bb8

bb5:                                              ; preds = %bb4
  %count3 = load i64, ptr %i, align 8
  %self4 = getelementptr inbounds nuw i8, ptr %x, i64 %count3
  %count5 = load i64, ptr %i, align 8
  %self6 = getelementptr inbounds nuw i8, ptr %y, i64 %count5
; call core::ptr::swap_chunk::<2>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj2_ECsfnerkZZtbHL_4main(ptr %self4, ptr %self6)
  %4 = load i64, ptr %i, align 8
  %5 = or i64 %4, 2
  store i64 %5, ptr %i, align 8
  br label %bb8

bb8:                                              ; preds = %bb5, %bb7
  %_26 = and i64 %bytes, 1
  %6 = icmp eq i64 %_26, 0
  br i1 %6, label %bb11, label %bb9

bb11:                                             ; preds = %bb8
  br label %bb12

bb9:                                              ; preds = %bb8
  %count7 = load i64, ptr %i, align 8
  %self8 = getelementptr inbounds nuw i8, ptr %x, i64 %count7
  %count9 = load i64, ptr %i, align 8
  %self10 = getelementptr inbounds nuw i8, ptr %y, i64 %count9
; call core::ptr::swap_chunk::<1>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj1_ECsfnerkZZtbHL_4main(ptr %self8, ptr %self10)
  %7 = load i64, ptr %i, align 8
  %8 = or i64 %7, 1
  store i64 %8, ptr %i, align 8
  br label %bb12

bb12:                                             ; preds = %bb9, %bb11
  ret void
}

; core::ptr::replace::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core3ptr7replace18precondition_checkCsfnerkZZtbHL_4main(ptr %addr, i64 %align, i1 zeroext %is_zst, ptr align 8 %0) unnamed_addr #5 personality ptr @rust_eh_personality !guid !186 {
start:
; invoke <*const ()>::is_aligned_to
  %_8 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %addr, i64 %align)
          to label %bb7 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #27
  unreachable

bb7:                                              ; preds = %start
  br i1 %_8, label %bb3, label %bb4

bb4:                                              ; preds = %bb7
  br label %bb2

bb3:                                              ; preds = %bb7
  br i1 %is_zst, label %bb5, label %bb6

bb2:                                              ; preds = %bb6, %bb4
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_5f856c9c5a649671acdbf03081b5c1d0, ptr inttoptr (i64 443 to ptr), i1 zeroext false, ptr align 8 %0) #28
  unreachable

bb6:                                              ; preds = %bb3
  %_10 = ptrtoint ptr %addr to i64
  %_9 = icmp eq i64 %_10, 0
  %_4 = xor i1 %_9, true
  br i1 %_4, label %bb1, label %bb2

bb5:                                              ; preds = %bb3
  br label %bb1

bb1:                                              ; preds = %bb5, %bb6
  ret void
}

; core::hint::unreachable_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtCsiNekjdl96nZ_4core4hint21unreachable_unchecked18precondition_checkCsfnerkZZtbHL_4main(ptr align 8 %0) unnamed_addr #5 !guid !187 {
start:
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_75fb06c2453febd814e73f5f2e72ae38, ptr inttoptr (i64 399 to ptr), i1 zeroext false, ptr align 8 %0) #28
  unreachable
}

; core::ub_checks::maybe_is_nonoverlapping::runtime
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvNvNtCsiNekjdl96nZ_4core9ub_checks23maybe_is_nonoverlapping7runtimeCsfnerkZZtbHL_4main(ptr %src, ptr %dst, i64 %size, i64 %count) unnamed_addr #0 !guid !188 {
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking14panic_nounwind(ptr @alloc_763310d78c99c2c1ad3f8a9821e942f3, i64 61) #28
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

; core::slice::raw::from_raw_parts::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw14from_raw_parts18precondition_checkCsfnerkZZtbHL_4main(ptr %data, i64 %size, i64 %align, i64 %len, ptr align 8 %0) unnamed_addr #5 personality ptr @rust_eh_personality !guid !189 {
start:
  %max_len = alloca [8 x i8], align 8
; invoke <*const ()>::is_aligned_to
  %_11 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %data, i64 %align)
          to label %bb8 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #27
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_a28e8c8fd5088943a8b5d44af697ff83, ptr inttoptr (i64 559 to ptr), i1 zeroext false, ptr align 8 %0) #28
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
define internal void @_RNvNvNtNtCsiNekjdl96nZ_4core5slice3raw18from_raw_parts_mut18precondition_checkCsfnerkZZtbHL_4main(ptr %data, i64 %size, i64 %align, i64 %len, ptr align 8 %0) unnamed_addr #5 personality ptr @rust_eh_personality !guid !190 {
start:
  %max_len = alloca [8 x i8], align 8
; invoke <*const ()>::is_aligned_to
  %_11 = invoke zeroext i1 @_RNvMNtNtCsiNekjdl96nZ_4core3ptr9const_ptrPu13is_aligned_toCsfnerkZZtbHL_4main(ptr %data, i64 %align)
          to label %bb8 unwind label %terminate

terminate:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #27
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_5c1a2f972552229672fc942406cfc298, ptr inttoptr (i64 567 to ptr), i1 zeroext false, ptr align 8 %0) #28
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

; <std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB6_11RandomState3new4KEYS27___rust_std_internal_init_fnCsfnerkZZtbHL_4main() unnamed_addr #0 !guid !191 {
start:
; call std::sys::random::linux::hashmap_random_keys
  %0 = call { i64, i64 } @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys6random5linux19hashmap_random_keys()
  %value.0 = extractvalue { i64, i64 } %0, 0
  %value.1 = extractvalue { i64, i64 } %0, 1
  %1 = insertvalue { i64, i64 } poison, i64 %value.0, 0
  %2 = insertvalue { i64, i64 } %1, i64 %value.1, 1
  ret { i64, i64 } %2
}

; core::char::methods::encode_utf8_raw::do_panic::runtime
; Function Attrs: inlinehint noreturn nonlazybind uwtable
define internal void @_RNvNvNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_raw8do_panic7runtimeCsfnerkZZtbHL_4main(i32 %0, i64 %1, i64 %2, ptr align 8 %3) unnamed_addr #9 !guid !192 {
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr @alloc_2800f9fd9aa1f3e24fde08ad5f3cf8ec, ptr %args, ptr align 8 %3) #25
  unreachable
}

; <usize as core::slice::index::SliceIndex<[_]>>::get_unchecked::precondition_check
; Function Attrs: inlinehint nounwind nonlazybind uwtable
define internal void @_RNvNvXs0_NtNtCsiNekjdl96nZ_4core5slice5indexjINtB7_10SliceIndexSpE13get_unchecked18precondition_checkCsfnerkZZtbHL_4main(i64 %this, i64 %len, ptr align 8 %0) unnamed_addr #5 !guid !193 {
start:
  %_3 = icmp ult i64 %this, %len
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
; call core::panicking::panic_nounwind_fmt
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr @alloc_97d92cbf2a68a6ac45a1b13da79836e4, ptr inttoptr (i64 429 to ptr), i1 zeroext false, ptr align 8 %0) #28
  unreachable

bb1:                                              ; preds = %start
  ret void
}

; <&str as hashbrown::Equivalent<&str>>::equivalent
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXCsgIrrxA641RM_9hashbrownReINtB2_10EquivalentBq_E10equivalentCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %key) unnamed_addr #2 !guid !194 {
start:
; call <&str as core::borrow::Borrow<&str>>::borrow
  %_5 = call align 8 ptr @_RNvXNtCsiNekjdl96nZ_4core6borrowReINtB2_6BorrowBu_E6borrowCsfnerkZZtbHL_4main(ptr align 8 %key)
; call <&str as core::cmp::PartialEq>::eq
  %_0 = call zeroext i1 @_RNvXs7_NtNtCsiNekjdl96nZ_4core3cmp5implsReNtB7_9PartialEq2eqCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %_5)
  ret i1 %_0
}

; <&str as core::borrow::Borrow<&str>>::borrow
; Function Attrs: nonlazybind uwtable
define internal align 8 ptr @_RNvXNtCsiNekjdl96nZ_4core6borrowReINtB2_6BorrowBu_E6borrowCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #2 !guid !195 {
start:
  ret ptr %self
}

; <std::collections::hash::map::Iter<&str, u32> as core::iter::traits::collect::IntoIterator>::into_iter
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXNtNtNtCsiNekjdl96nZ_4core4iter6traits7collectINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterRemENtB2_12IntoIterator9into_iterCsfnerkZZtbHL_4main(ptr sret([40 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #0 !guid !196 {
start:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %self, i64 40, i1 false)
  ret void
}

; <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_str
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %s.0, i64 %s.1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !197 {
start:
  %0 = alloca [16 x i8], align 8
  %_3 = alloca [8 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %_7 = load ptr, ptr %self, align 8
; call <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_all
  %1 = call ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCsfnerkZZtbHL_4main(ptr %_7, ptr %s.0, i64 %s.1)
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
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtB4_6result6ResultuNtNtNtB4_2io5error5ErrorEECsfnerkZZtbHL_4main(ptr align 8 %6)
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

; <u32 as core::cmp::Ord>::max
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvXs11_NtNtCsiNekjdl96nZ_4core3cmp5implsmNtB8_3Ord3maxCsfnerkZZtbHL_4main(i32 %self, i32 %other) unnamed_addr #0 !guid !198 {
start:
  %_0 = call i32 @llvm.umax.i32(i32 %self, i32 %other)
  ret i32 %_0
}

; <alloc::alloc::Global as core::alloc::Allocator>::deallocate
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator10deallocateCsfnerkZZtbHL_4main(ptr %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #0 !guid !199 {
start:
  %0 = icmp eq i64 %layout.1, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %bb1, %start
  ret void

bb1:                                              ; preds = %start
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr %ptr, i64 %layout.1, i64 %layout.0) #24
  br label %bb2
}

; <alloc::alloc::Global as core::alloc::Allocator>::allocate
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator8allocateCsfnerkZZtbHL_4main(ptr %self, i64 %layout.0, i64 %layout.1) unnamed_addr #0 !guid !200 {
start:
; call <alloc::alloc::Global>::alloc_impl_runtime
  %0 = call { ptr, i64 } @_RNvMs0_NtCs5SeityxpVkl_5alloc5allocNtB5_6Global18alloc_impl_runtimeCsfnerkZZtbHL_4main(i64 %layout.0, i64 %layout.1, i1 zeroext false)
  %_0.0 = extractvalue { ptr, i64 } %0, 0
  %_0.1 = extractvalue { ptr, i64 } %0, 1
  %1 = insertvalue { ptr, i64 } poison, ptr %_0.0, 0
  %2 = insertvalue { ptr, i64 } %1, i64 %_0.1, 1
  ret { ptr, i64 } %2
}

; <hashbrown::scopeguard::ScopeGuard<hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::prepare_resize<alloc::alloc::Global>::{closure#0}> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtCsgIrrxA641RM_9hashbrown10scopeguardINtB5_10ScopeGuardNtNtB7_3raw13RawTableInnerNCINvMsa_B11_BZ_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0ENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !201 {
start:
  %_5 = getelementptr inbounds i8, ptr %self, i64 24
; call <hashbrown::raw::RawTableInner>::prepare_resize::<alloc::alloc::Global>::{closure#0}
  call void @_RNCINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB8_13RawTableInner14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0CsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %_5)
  ret void
}

; <hashbrown::scopeguard::ScopeGuard<&mut hashbrown::raw::RawTableInner, <hashbrown::raw::RawTableInner>::rehash_in_place::{closure#0}> as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtCsgIrrxA641RM_9hashbrown10scopeguardINtB5_10ScopeGuardQNtNtB7_3raw13RawTableInnerNCNvMsa_B12_B10_15rehash_in_place0ENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !202 {
start:
  %_3 = getelementptr inbounds i8, ptr %self, i64 8
; call <hashbrown::raw::RawTableInner>::rehash_in_place::{closure#0}
  call void @_RNCNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB7_13RawTableInner15rehash_in_place0CsfnerkZZtbHL_4main(ptr align 8 %_3, ptr align 8 %self)
  ret void
}

; <core::io::error::repr::Repr as core::ops::drop::Drop>::drop
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs1_NtNtNtCsiNekjdl96nZ_4core2io5error4reprNtB5_4ReprNtNtNtBb_3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !203 {
start:
  %_2 = alloca [16 x i8], align 8
  %_3 = load ptr, ptr %self, align 8
; call core::io::error::repr::decode_repr::<core::io::error::CustomOwner, <core::io::error::repr::Repr as core::ops::drop::Drop>::drop::{closure#0}>
  call void @_RINvNtNtNtCsiNekjdl96nZ_4core2io5error4repr11decode_reprNtB4_11CustomOwnerNCNvXs1_B2_NtB2_4ReprNtNtNtB8_3ops4drop4Drop4drop0ECsfnerkZZtbHL_4main(ptr sret([16 x i8]) align 8 %_2, ptr %_3)
; call core::ptr::drop_glue::<core::io::error::ErrorData<core::io::error::CustomOwner>>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtB4_2io5error9ErrorDataNtBE_11CustomOwnerEECsfnerkZZtbHL_4main(ptr align 8 %_2)
  ret void
}

; <&&str as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRReNtB6_5Debug3fmtCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #2 !guid !204 {
start:
  %_3 = load ptr, ptr %self, align 8
; call <&str as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtReNtB6_5Debug3fmtCsf3RRM65UiN6_14rustc_demangle(ptr align 8 %_3, ptr align 8 %f)
  ret i1 %_0
}

; <&u32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #2 !guid !205 {
start:
  %_3 = load ptr, ptr %self, align 8
; call <u32 as core::fmt::Debug>::fmt
  %_0 = call zeroext i1 @_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmtCsfnerkZZtbHL_4main(ptr align 4 %_3, ptr align 8 %f)
  ret i1 %_0
}

; <std::hash::random::DefaultHasher as core::hash::Hasher>::finish
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher6finishCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !206 {
start:
; call <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::finish
  %_0 = call i64 @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher6finishCsfnerkZZtbHL_4main(ptr align 8 %self)
  ret i64 %_0
}

; <std::hash::random::DefaultHasher as core::hash::Hasher>::write_str
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher9write_strCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %s.0, i64 %s.1) unnamed_addr #0 !guid !207 {
start:
; call <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write_str
  call void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher9write_strCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %s.0, i64 %s.1)
  ret void
}

; <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher5writeCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %msg.0, i64 %msg.1) unnamed_addr #0 !guid !208 {
start:
  %data = alloca [8 x i8], align 8
  %needed = alloca [8 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 48
  %1 = getelementptr inbounds i8, ptr %self, i64 48
  %2 = load i64, ptr %1, align 8
  %3 = add i64 %2, %msg.1
  store i64 %3, ptr %0, align 8
  store i64 0, ptr %needed, align 8
  %4 = getelementptr inbounds i8, ptr %self, i64 64
  %_5 = load i64, ptr %4, align 8
  %5 = icmp eq i64 %_5, 0
  br i1 %5, label %bb6, label %bb1

bb6:                                              ; preds = %start
  br label %bb7

bb1:                                              ; preds = %start
  %6 = getelementptr inbounds i8, ptr %self, i64 64
  %_6 = load i64, ptr %6, align 8
  %7 = sub i64 8, %_6
  store i64 %7, ptr %needed, align 8
  %v2 = load i64, ptr %needed, align 8
  %_9 = call i64 @llvm.umin.i64(i64 %msg.1, i64 %v2)
; call core::hash::sip::u8to64_le
  %_8 = call i64 @_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_leCsfnerkZZtbHL_4main(ptr %msg.0, i64 %msg.1, i64 0, i64 %_9)
  %8 = getelementptr inbounds i8, ptr %self, i64 64
  %_12 = load i64, ptr %8, align 8
  %_11 = mul i64 8, %_12
  %9 = and i64 %_11, 63
  %_7 = shl i64 %_8, %9
  %10 = getelementptr inbounds i8, ptr %self, i64 56
  %11 = getelementptr inbounds i8, ptr %self, i64 56
  %12 = load i64, ptr %11, align 8
  %13 = or i64 %12, %_7
  store i64 %13, ptr %10, align 8
  %_14 = load i64, ptr %needed, align 8
  %_13 = icmp ult i64 %msg.1, %_14
  br i1 %_13, label %bb3, label %bb4

bb7:                                              ; preds = %bb4, %bb6
  %_20 = load i64, ptr %needed, align 8
  %len = sub i64 %msg.1, %_20
  %left = and i64 %len, 7
  br label %bb8

bb4:                                              ; preds = %bb1
  %14 = getelementptr inbounds i8, ptr %self, i64 56
  %_15 = load i64, ptr %14, align 8
  %15 = getelementptr inbounds i8, ptr %self, i64 24
  %16 = getelementptr inbounds i8, ptr %self, i64 24
  %17 = load i64, ptr %16, align 8
  %18 = xor i64 %17, %_15
  store i64 %18, ptr %15, align 8
; call <core::hash::sip::Sip13Rounds as core::hash::sip::Sip>::c_rounds
  call void @_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_roundsCsfnerkZZtbHL_4main(ptr align 8 %self)
  %19 = getelementptr inbounds i8, ptr %self, i64 56
  %_18 = load i64, ptr %19, align 8
  %20 = load i64, ptr %self, align 8
  %21 = xor i64 %20, %_18
  store i64 %21, ptr %self, align 8
  %22 = getelementptr inbounds i8, ptr %self, i64 64
  store i64 0, ptr %22, align 8
  br label %bb7

bb3:                                              ; preds = %bb1
  %23 = getelementptr inbounds i8, ptr %self, i64 64
  %24 = getelementptr inbounds i8, ptr %self, i64 64
  %25 = load i64, ptr %24, align 8
  %26 = add i64 %25, %msg.1
  store i64 %26, ptr %23, align 8
  br label %bb13

bb8:                                              ; preds = %bb17, %bb7
  %_23 = load i64, ptr %needed, align 8
  %_24 = sub i64 %len, %left
  %_22 = icmp ult i64 %_23, %_24
  br i1 %_22, label %bb9, label %bb11

bb11:                                             ; preds = %bb8
  %27 = load i64, ptr %needed, align 8
; call core::hash::sip::u8to64_le
  %_34 = call i64 @_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_leCsfnerkZZtbHL_4main(ptr %msg.0, i64 %msg.1, i64 %27, i64 %left)
  %28 = getelementptr inbounds i8, ptr %self, i64 56
  store i64 %_34, ptr %28, align 8
  %29 = getelementptr inbounds i8, ptr %self, i64 64
  store i64 %left, ptr %29, align 8
  br label %bb13

bb9:                                              ; preds = %bb8
  store i64 0, ptr %data, align 8
  %count = load i64, ptr %needed, align 8
  %src = getelementptr inbounds nuw i8, ptr %msg.0, i64 %count
  br label %bb15

bb13:                                             ; preds = %bb3, %bb11
  ret void

bb15:                                             ; preds = %bb9
; call core::ptr::copy_nonoverlapping::precondition_check
  call void @_RNvNvNtCsiNekjdl96nZ_4core3ptr19copy_nonoverlapping18precondition_checkCsfnerkZZtbHL_4main(ptr %src, ptr %data, i64 1, i64 1, i64 8, ptr align 8 @alloc_60e22ba3f283f45248cb1c2af41735de) #24
  br label %bb17

bb17:                                             ; preds = %bb15
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %data, ptr align 1 %src, i64 8, i1 false)
  %mi = load i64, ptr %data, align 8
  %30 = getelementptr inbounds i8, ptr %self, i64 24
  %31 = getelementptr inbounds i8, ptr %self, i64 24
  %32 = load i64, ptr %31, align 8
  %33 = xor i64 %32, %mi
  store i64 %33, ptr %30, align 8
; call <core::hash::sip::Sip13Rounds as core::hash::sip::Sip>::c_rounds
  call void @_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_roundsCsfnerkZZtbHL_4main(ptr align 8 %self)
  %34 = load i64, ptr %self, align 8
  %35 = xor i64 %34, %mi
  store i64 %35, ptr %self, align 8
  %36 = load i64, ptr %needed, align 8
  %37 = add i64 %36, 8
  store i64 %37, ptr %needed, align 8
  br label %bb8
}

; <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::finish
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher6finishCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !209 {
start:
  %state = alloca [32 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %state, ptr align 8 %self, i64 32, i1 false)
  %0 = getelementptr inbounds i8, ptr %self, i64 48
  %_7 = load i64, ptr %0, align 8
  %_5 = and i64 %_7, 255
  %_4 = shl i64 %_5, 56
  %1 = getelementptr inbounds i8, ptr %self, i64 56
  %_8 = load i64, ptr %1, align 8
  %b = or i64 %_4, %_8
  %2 = getelementptr inbounds i8, ptr %state, i64 24
  %3 = getelementptr inbounds i8, ptr %state, i64 24
  %4 = load i64, ptr %3, align 8
  %5 = xor i64 %4, %b
  store i64 %5, ptr %2, align 8
; call <core::hash::sip::Sip13Rounds as core::hash::sip::Sip>::c_rounds
  call void @_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_roundsCsfnerkZZtbHL_4main(ptr align 8 %state)
  %6 = load i64, ptr %state, align 8
  %7 = xor i64 %6, %b
  store i64 %7, ptr %state, align 8
  %8 = getelementptr inbounds i8, ptr %state, i64 8
  %9 = getelementptr inbounds i8, ptr %state, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = xor i64 %10, 255
  store i64 %11, ptr %8, align 8
; call <core::hash::sip::Sip13Rounds as core::hash::sip::Sip>::d_rounds
  call void @_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8d_roundsCsfnerkZZtbHL_4main(ptr align 8 %state)
  %_15 = load i64, ptr %state, align 8
  %12 = getelementptr inbounds i8, ptr %state, i64 16
  %_16 = load i64, ptr %12, align 8
  %_14 = xor i64 %_15, %_16
  %13 = getelementptr inbounds i8, ptr %state, i64 8
  %_17 = load i64, ptr %13, align 8
  %_13 = xor i64 %_14, %_17
  %14 = getelementptr inbounds i8, ptr %state, i64 24
  %_18 = load i64, ptr %14, align 8
  %_0 = xor i64 %_13, %_18
  ret i64 %_0
}

; <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write_str
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher9write_strCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %s.0, i64 %s.1) unnamed_addr #0 !guid !210 {
start:
  %_8 = alloca [1 x i8], align 1
; call <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write
  call void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher5writeCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %s.0, i64 %s.1)
  %0 = getelementptr inbounds nuw i8, ptr %_8, i64 0
  store i8 -1, ptr %0, align 1
; call <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write
  call void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher5writeCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %_8, i64 1)
  ret void
}

; <core::hash::sip::Sip13Rounds as core::hash::sip::Sip>::c_rounds
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_roundsCsfnerkZZtbHL_4main(ptr align 8 %state) unnamed_addr #0 !guid !211 {
start:
  %self = load i64, ptr %state, align 8
  %0 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs = load i64, ptr %0, align 8
  %_2 = add i64 %self, %rhs
  store i64 %_2, ptr %state, align 8
  %1 = getelementptr inbounds i8, ptr %state, i64 8
  %self1 = load i64, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs2 = load i64, ptr %2, align 8
  %_5 = add i64 %self1, %rhs2
  %3 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_5, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %state, i64 16
  %self3 = load i64, ptr %4, align 8
; call core::intrinsics::rotate_left::<u64>
  %_8 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self3, i32 13) #24
  %5 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_8, ptr %5, align 8
  %_10 = load i64, ptr %state, align 8
  %6 = getelementptr inbounds i8, ptr %state, i64 16
  %7 = getelementptr inbounds i8, ptr %state, i64 16
  %8 = load i64, ptr %7, align 8
  %9 = xor i64 %8, %_10
  store i64 %9, ptr %6, align 8
  %10 = getelementptr inbounds i8, ptr %state, i64 24
  %self4 = load i64, ptr %10, align 8
; call core::intrinsics::rotate_left::<u64>
  %_11 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self4, i32 16) #24
  %11 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_11, ptr %11, align 8
  %12 = getelementptr inbounds i8, ptr %state, i64 8
  %_13 = load i64, ptr %12, align 8
  %13 = getelementptr inbounds i8, ptr %state, i64 24
  %14 = getelementptr inbounds i8, ptr %state, i64 24
  %15 = load i64, ptr %14, align 8
  %16 = xor i64 %15, %_13
  store i64 %16, ptr %13, align 8
  %self5 = load i64, ptr %state, align 8
; call core::intrinsics::rotate_left::<u64>
  %_14 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self5, i32 32) #24
  store i64 %_14, ptr %state, align 8
  %17 = getelementptr inbounds i8, ptr %state, i64 8
  %self6 = load i64, ptr %17, align 8
  %18 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs7 = load i64, ptr %18, align 8
  %_16 = add i64 %self6, %rhs7
  %19 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_16, ptr %19, align 8
  %self8 = load i64, ptr %state, align 8
  %20 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs9 = load i64, ptr %20, align 8
  %_19 = add i64 %self8, %rhs9
  store i64 %_19, ptr %state, align 8
  %21 = getelementptr inbounds i8, ptr %state, i64 16
  %self10 = load i64, ptr %21, align 8
; call core::intrinsics::rotate_left::<u64>
  %_22 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self10, i32 17) #24
  %22 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_22, ptr %22, align 8
  %23 = getelementptr inbounds i8, ptr %state, i64 8
  %_24 = load i64, ptr %23, align 8
  %24 = getelementptr inbounds i8, ptr %state, i64 16
  %25 = getelementptr inbounds i8, ptr %state, i64 16
  %26 = load i64, ptr %25, align 8
  %27 = xor i64 %26, %_24
  store i64 %27, ptr %24, align 8
  %28 = getelementptr inbounds i8, ptr %state, i64 24
  %self11 = load i64, ptr %28, align 8
; call core::intrinsics::rotate_left::<u64>
  %_25 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self11, i32 21) #24
  %29 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_25, ptr %29, align 8
  %_27 = load i64, ptr %state, align 8
  %30 = getelementptr inbounds i8, ptr %state, i64 24
  %31 = getelementptr inbounds i8, ptr %state, i64 24
  %32 = load i64, ptr %31, align 8
  %33 = xor i64 %32, %_27
  store i64 %33, ptr %30, align 8
  %34 = getelementptr inbounds i8, ptr %state, i64 8
  %self12 = load i64, ptr %34, align 8
; call core::intrinsics::rotate_left::<u64>
  %_28 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self12, i32 32) #24
  %35 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_28, ptr %35, align 8
  ret void
}

; <core::hash::sip::Sip13Rounds as core::hash::sip::Sip>::d_rounds
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8d_roundsCsfnerkZZtbHL_4main(ptr align 8 %state) unnamed_addr #0 !guid !212 {
start:
  %self = load i64, ptr %state, align 8
  %0 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs = load i64, ptr %0, align 8
  %_2 = add i64 %self, %rhs
  store i64 %_2, ptr %state, align 8
  %1 = getelementptr inbounds i8, ptr %state, i64 8
  %self1 = load i64, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs2 = load i64, ptr %2, align 8
  %_5 = add i64 %self1, %rhs2
  %3 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_5, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %state, i64 16
  %self3 = load i64, ptr %4, align 8
; call core::intrinsics::rotate_left::<u64>
  %_8 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self3, i32 13) #24
  %5 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_8, ptr %5, align 8
  %_10 = load i64, ptr %state, align 8
  %6 = getelementptr inbounds i8, ptr %state, i64 16
  %7 = getelementptr inbounds i8, ptr %state, i64 16
  %8 = load i64, ptr %7, align 8
  %9 = xor i64 %8, %_10
  store i64 %9, ptr %6, align 8
  %10 = getelementptr inbounds i8, ptr %state, i64 24
  %self4 = load i64, ptr %10, align 8
; call core::intrinsics::rotate_left::<u64>
  %_11 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self4, i32 16) #24
  %11 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_11, ptr %11, align 8
  %12 = getelementptr inbounds i8, ptr %state, i64 8
  %_13 = load i64, ptr %12, align 8
  %13 = getelementptr inbounds i8, ptr %state, i64 24
  %14 = getelementptr inbounds i8, ptr %state, i64 24
  %15 = load i64, ptr %14, align 8
  %16 = xor i64 %15, %_13
  store i64 %16, ptr %13, align 8
  %self5 = load i64, ptr %state, align 8
; call core::intrinsics::rotate_left::<u64>
  %_14 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self5, i32 32) #24
  store i64 %_14, ptr %state, align 8
  %17 = getelementptr inbounds i8, ptr %state, i64 8
  %self6 = load i64, ptr %17, align 8
  %18 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs7 = load i64, ptr %18, align 8
  %_16 = add i64 %self6, %rhs7
  %19 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_16, ptr %19, align 8
  %self8 = load i64, ptr %state, align 8
  %20 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs9 = load i64, ptr %20, align 8
  %_19 = add i64 %self8, %rhs9
  store i64 %_19, ptr %state, align 8
  %21 = getelementptr inbounds i8, ptr %state, i64 16
  %self10 = load i64, ptr %21, align 8
; call core::intrinsics::rotate_left::<u64>
  %_22 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self10, i32 17) #24
  %22 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_22, ptr %22, align 8
  %23 = getelementptr inbounds i8, ptr %state, i64 8
  %_24 = load i64, ptr %23, align 8
  %24 = getelementptr inbounds i8, ptr %state, i64 16
  %25 = getelementptr inbounds i8, ptr %state, i64 16
  %26 = load i64, ptr %25, align 8
  %27 = xor i64 %26, %_24
  store i64 %27, ptr %24, align 8
  %28 = getelementptr inbounds i8, ptr %state, i64 24
  %self11 = load i64, ptr %28, align 8
; call core::intrinsics::rotate_left::<u64>
  %_25 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self11, i32 21) #24
  %29 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_25, ptr %29, align 8
  %_27 = load i64, ptr %state, align 8
  %30 = getelementptr inbounds i8, ptr %state, i64 24
  %31 = getelementptr inbounds i8, ptr %state, i64 24
  %32 = load i64, ptr %31, align 8
  %33 = xor i64 %32, %_27
  store i64 %33, ptr %30, align 8
  %34 = getelementptr inbounds i8, ptr %state, i64 8
  %self12 = load i64, ptr %34, align 8
; call core::intrinsics::rotate_left::<u64>
  %_28 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self12, i32 32) #24
  %35 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_28, ptr %35, align 8
  %self13 = load i64, ptr %state, align 8
  %36 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs14 = load i64, ptr %36, align 8
  %_30 = add i64 %self13, %rhs14
  store i64 %_30, ptr %state, align 8
  %37 = getelementptr inbounds i8, ptr %state, i64 8
  %self15 = load i64, ptr %37, align 8
  %38 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs16 = load i64, ptr %38, align 8
  %_33 = add i64 %self15, %rhs16
  %39 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_33, ptr %39, align 8
  %40 = getelementptr inbounds i8, ptr %state, i64 16
  %self17 = load i64, ptr %40, align 8
; call core::intrinsics::rotate_left::<u64>
  %_36 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self17, i32 13) #24
  %41 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_36, ptr %41, align 8
  %_38 = load i64, ptr %state, align 8
  %42 = getelementptr inbounds i8, ptr %state, i64 16
  %43 = getelementptr inbounds i8, ptr %state, i64 16
  %44 = load i64, ptr %43, align 8
  %45 = xor i64 %44, %_38
  store i64 %45, ptr %42, align 8
  %46 = getelementptr inbounds i8, ptr %state, i64 24
  %self18 = load i64, ptr %46, align 8
; call core::intrinsics::rotate_left::<u64>
  %_39 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self18, i32 16) #24
  %47 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_39, ptr %47, align 8
  %48 = getelementptr inbounds i8, ptr %state, i64 8
  %_41 = load i64, ptr %48, align 8
  %49 = getelementptr inbounds i8, ptr %state, i64 24
  %50 = getelementptr inbounds i8, ptr %state, i64 24
  %51 = load i64, ptr %50, align 8
  %52 = xor i64 %51, %_41
  store i64 %52, ptr %49, align 8
  %self19 = load i64, ptr %state, align 8
; call core::intrinsics::rotate_left::<u64>
  %_42 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self19, i32 32) #24
  store i64 %_42, ptr %state, align 8
  %53 = getelementptr inbounds i8, ptr %state, i64 8
  %self20 = load i64, ptr %53, align 8
  %54 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs21 = load i64, ptr %54, align 8
  %_44 = add i64 %self20, %rhs21
  %55 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_44, ptr %55, align 8
  %self22 = load i64, ptr %state, align 8
  %56 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs23 = load i64, ptr %56, align 8
  %_47 = add i64 %self22, %rhs23
  store i64 %_47, ptr %state, align 8
  %57 = getelementptr inbounds i8, ptr %state, i64 16
  %self24 = load i64, ptr %57, align 8
; call core::intrinsics::rotate_left::<u64>
  %_50 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self24, i32 17) #24
  %58 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_50, ptr %58, align 8
  %59 = getelementptr inbounds i8, ptr %state, i64 8
  %_52 = load i64, ptr %59, align 8
  %60 = getelementptr inbounds i8, ptr %state, i64 16
  %61 = getelementptr inbounds i8, ptr %state, i64 16
  %62 = load i64, ptr %61, align 8
  %63 = xor i64 %62, %_52
  store i64 %63, ptr %60, align 8
  %64 = getelementptr inbounds i8, ptr %state, i64 24
  %self25 = load i64, ptr %64, align 8
; call core::intrinsics::rotate_left::<u64>
  %_53 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self25, i32 21) #24
  %65 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_53, ptr %65, align 8
  %_55 = load i64, ptr %state, align 8
  %66 = getelementptr inbounds i8, ptr %state, i64 24
  %67 = getelementptr inbounds i8, ptr %state, i64 24
  %68 = load i64, ptr %67, align 8
  %69 = xor i64 %68, %_55
  store i64 %69, ptr %66, align 8
  %70 = getelementptr inbounds i8, ptr %state, i64 8
  %self26 = load i64, ptr %70, align 8
; call core::intrinsics::rotate_left::<u64>
  %_56 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self26, i32 32) #24
  %71 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_56, ptr %71, align 8
  %self27 = load i64, ptr %state, align 8
  %72 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs28 = load i64, ptr %72, align 8
  %_58 = add i64 %self27, %rhs28
  store i64 %_58, ptr %state, align 8
  %73 = getelementptr inbounds i8, ptr %state, i64 8
  %self29 = load i64, ptr %73, align 8
  %74 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs30 = load i64, ptr %74, align 8
  %_61 = add i64 %self29, %rhs30
  %75 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_61, ptr %75, align 8
  %76 = getelementptr inbounds i8, ptr %state, i64 16
  %self31 = load i64, ptr %76, align 8
; call core::intrinsics::rotate_left::<u64>
  %_64 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self31, i32 13) #24
  %77 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_64, ptr %77, align 8
  %_66 = load i64, ptr %state, align 8
  %78 = getelementptr inbounds i8, ptr %state, i64 16
  %79 = getelementptr inbounds i8, ptr %state, i64 16
  %80 = load i64, ptr %79, align 8
  %81 = xor i64 %80, %_66
  store i64 %81, ptr %78, align 8
  %82 = getelementptr inbounds i8, ptr %state, i64 24
  %self32 = load i64, ptr %82, align 8
; call core::intrinsics::rotate_left::<u64>
  %_67 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self32, i32 16) #24
  %83 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_67, ptr %83, align 8
  %84 = getelementptr inbounds i8, ptr %state, i64 8
  %_69 = load i64, ptr %84, align 8
  %85 = getelementptr inbounds i8, ptr %state, i64 24
  %86 = getelementptr inbounds i8, ptr %state, i64 24
  %87 = load i64, ptr %86, align 8
  %88 = xor i64 %87, %_69
  store i64 %88, ptr %85, align 8
  %self33 = load i64, ptr %state, align 8
; call core::intrinsics::rotate_left::<u64>
  %_70 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self33, i32 32) #24
  store i64 %_70, ptr %state, align 8
  %89 = getelementptr inbounds i8, ptr %state, i64 8
  %self34 = load i64, ptr %89, align 8
  %90 = getelementptr inbounds i8, ptr %state, i64 16
  %rhs35 = load i64, ptr %90, align 8
  %_72 = add i64 %self34, %rhs35
  %91 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_72, ptr %91, align 8
  %self36 = load i64, ptr %state, align 8
  %92 = getelementptr inbounds i8, ptr %state, i64 24
  %rhs37 = load i64, ptr %92, align 8
  %_75 = add i64 %self36, %rhs37
  store i64 %_75, ptr %state, align 8
  %93 = getelementptr inbounds i8, ptr %state, i64 16
  %self38 = load i64, ptr %93, align 8
; call core::intrinsics::rotate_left::<u64>
  %_78 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self38, i32 17) #24
  %94 = getelementptr inbounds i8, ptr %state, i64 16
  store i64 %_78, ptr %94, align 8
  %95 = getelementptr inbounds i8, ptr %state, i64 8
  %_80 = load i64, ptr %95, align 8
  %96 = getelementptr inbounds i8, ptr %state, i64 16
  %97 = getelementptr inbounds i8, ptr %state, i64 16
  %98 = load i64, ptr %97, align 8
  %99 = xor i64 %98, %_80
  store i64 %99, ptr %96, align 8
  %100 = getelementptr inbounds i8, ptr %state, i64 24
  %self39 = load i64, ptr %100, align 8
; call core::intrinsics::rotate_left::<u64>
  %_81 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self39, i32 21) #24
  %101 = getelementptr inbounds i8, ptr %state, i64 24
  store i64 %_81, ptr %101, align 8
  %_83 = load i64, ptr %state, align 8
  %102 = getelementptr inbounds i8, ptr %state, i64 24
  %103 = getelementptr inbounds i8, ptr %state, i64 24
  %104 = load i64, ptr %103, align 8
  %105 = xor i64 %104, %_83
  store i64 %105, ptr %102, align 8
  %106 = getelementptr inbounds i8, ptr %state, i64 8
  %self40 = load i64, ptr %106, align 8
; call core::intrinsics::rotate_left::<u64>
  %_84 = call i64 @_RINvNtCsiNekjdl96nZ_4core10intrinsics11rotate_leftyECsfnerkZZtbHL_4main(i64 %self40, i32 32) #24
  %107 = getelementptr inbounds i8, ptr %state, i64 8
  store i64 %_84, ptr %107, align 8
  ret void
}

; <std::collections::hash::map::HashMap<&str, u32> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvXs6_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_7HashMapRemENtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %f) unnamed_addr #2 !guid !213 {
start:
  %_7 = alloca [40 x i8], align 8
  %_6 = alloca [40 x i8], align 8
  %_5 = alloca [16 x i8], align 8
; call <core::fmt::Formatter>::debug_map
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9debug_map(ptr sret([16 x i8]) align 8 %_5, ptr align 8 %f)
; call <hashbrown::map::HashMap<&str, u32, std::hash::random::RandomState>>::iter
  call void @_RNvMs0_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE4iterCsfnerkZZtbHL_4main(ptr sret([40 x i8]) align 8 %_7, ptr align 8 %self)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_6, ptr align 8 %_7, i64 40, i1 false)
; call <core::fmt::builders::DebugMap>::entries::<&&str, &u32, std::collections::hash::map::Iter<&str, u32>>
  %_3 = call align 8 ptr @_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsfnerkZZtbHL_4main(ptr align 8 %_5, ptr align 8 %_6)
; call <core::fmt::builders::DebugMap>::finish
  %_0 = call zeroext i1 @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap6finish(ptr align 8 %_3)
  ret i1 %_0
}

; <core::ops::range::Range<usize> as core::iter::adapters::step_by::SpecRangeSetup<core::ops::range::Range<usize>>>::setup
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvXs6_NtNtNtNtCsiNekjdl96nZ_4core4iter8adapters7step_by12step_by_specINtNtNtBd_3ops5range5RangejEINtB7_14SpecRangeSetupB16_E5setupCsfnerkZZtbHL_4main(i64 %0, i64 %1, i64 %step) unnamed_addr #0 !guid !214 {
start:
  %inner_len = alloca [8 x i8], align 8
  %yield_count = alloca [8 x i8], align 8
  %r = alloca [16 x i8], align 8
  store i64 %0, ptr %r, align 8
  %2 = getelementptr inbounds i8, ptr %r, i64 8
  store i64 %1, ptr %2, align 8
  %_11 = load i64, ptr %r, align 8
  %3 = getelementptr inbounds i8, ptr %r, i64 8
  %_12 = load i64, ptr %3, align 8
  %_6 = icmp ult i64 %_11, %_12
  br i1 %_6, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i64 0, ptr %inner_len, align 8
  br label %bb3

bb1:                                              ; preds = %start
  %_14 = load i64, ptr %r, align 8
  %4 = getelementptr inbounds i8, ptr %r, i64 8
  %_15 = load i64, ptr %4, align 8
  %_13 = icmp ule i64 %_14, %_15
  br i1 %_13, label %bb4, label %bb5

bb3:                                              ; preds = %bb6, %bb2
  %_18 = icmp eq i64 %step, 0
  br i1 %_18, label %panic, label %bb7

bb5:                                              ; preds = %bb1
  store i64 0, ptr %inner_len, align 8
  br label %bb6

bb4:                                              ; preds = %bb1
  %5 = sub i64 %_15, %_14
  store i64 %5, ptr %inner_len, align 8
  br label %bb6

bb6:                                              ; preds = %bb4, %bb5
  br label %bb3

bb7:                                              ; preds = %bb3
  %6 = load i64, ptr %inner_len, align 8
  %d = udiv i64 %6, %step
  br i1 %_18, label %panic1, label %bb8

panic:                                            ; preds = %bb3
; call core::panicking::panic_const::panic_const_div_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_div_by_zero(ptr align 8 @alloc_ff6405aec2bd16b11a256b420fae3d09) #25
  unreachable

bb8:                                              ; preds = %bb7
  %7 = load i64, ptr %inner_len, align 8
  %r2 = urem i64 %7, %step
  %_20 = icmp ugt i64 %r2, 0
  br i1 %_20, label %bb9, label %bb10

panic1:                                           ; preds = %bb7
; call core::panicking::panic_const::panic_const_rem_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr align 8 @alloc_ff6405aec2bd16b11a256b420fae3d09) #25
  unreachable

bb10:                                             ; preds = %bb8
  store i64 %d, ptr %yield_count, align 8
  br label %bb11

bb9:                                              ; preds = %bb8
  %8 = add i64 %d, 1
  store i64 %8, ptr %yield_count, align 8
  br label %bb11

bb11:                                             ; preds = %bb9, %bb10
  %9 = getelementptr inbounds i8, ptr %r, i64 8
  %10 = load i64, ptr %yield_count, align 8
  store i64 %10, ptr %9, align 8
  %_0.0 = load i64, ptr %r, align 8
  %11 = getelementptr inbounds i8, ptr %r, i64 8
  %_0.1 = load i64, ptr %11, align 8
  %12 = insertvalue { i64, i64 } poison, i64 %_0.0, 0
  %13 = insertvalue { i64, i64 } %12, i64 %_0.1, 1
  ret { i64, i64 } %13
}

; <&str as core::cmp::PartialEq>::eq
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXs7_NtNtCsiNekjdl96nZ_4core3cmp5implsReNtB7_9PartialEq2eqCsfnerkZZtbHL_4main(ptr align 8 %self, ptr align 8 %other) unnamed_addr #0 !guid !215 {
start:
  %_3.0 = load ptr, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %_3.1 = load i64, ptr %0, align 8
  %_4.0 = load ptr, ptr %other, align 8
  %1 = getelementptr inbounds i8, ptr %other, i64 8
  %_4.1 = load i64, ptr %1, align 8
; call <str as core::cmp::PartialEq>::eq
  %_0 = call zeroext i1 @_RNvXs_NtNtCsiNekjdl96nZ_4core3str6traitseNtNtB8_3cmp9PartialEq2eqCsfnerkZZtbHL_4main(ptr %_3.0, i64 %_3.1, ptr %_4.0, i64 %_4.1)
  ret i1 %_0
}

; <hashbrown::map::Iter<&str, u32> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: nonlazybind uwtable
define internal { ptr, ptr } @_RNvXsG_NtCsgIrrxA641RM_9hashbrown3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #2 !guid !216 {
start:
  %_14 = alloca [8 x i8], align 8
  %nxt = alloca [8 x i8], align 8
  %_0 = alloca [16 x i8], align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 32
  %_11 = load i64, ptr %0, align 8
  %1 = icmp eq i64 %_11, 0
  br i1 %1, label %bb5, label %bb6

bb5:                                              ; preds = %start
  store ptr null, ptr %nxt, align 8
  br label %bb2

bb6:                                              ; preds = %start
; call <hashbrown::raw::RawIterRange<(&str, u32)>>::next_impl::<false>
  %2 = call ptr @_RINvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB6_12RawIterRangeTRemEE9next_implKb0_ECsfnerkZZtbHL_4main(ptr align 8 %self)
  store ptr %2, ptr %nxt, align 8
  %3 = getelementptr inbounds i8, ptr %self, i64 32
  %4 = getelementptr inbounds i8, ptr %self, i64 32
  %5 = load i64, ptr %4, align 8
  %6 = sub i64 %5, 1
  store i64 %6, ptr %3, align 8
  %7 = load ptr, ptr %nxt, align 8
  %8 = ptrtoint ptr %7 to i64
  %9 = icmp eq i64 %8, 0
  %_4 = select i1 %9, i64 0, i64 1
  %10 = trunc nuw i64 %_4 to i1
  br i1 %10, label %bb3, label %bb2

bb2:                                              ; preds = %bb6, %bb5
  %11 = load ptr, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, align 8
  %12 = load ptr, ptr getelementptr inbounds (i8, ptr @anon.fb3dfbfca08dbb6026ea91fc1f320539.0, i64 8), align 8
  store ptr %11, ptr %_0, align 8
  %13 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %12, ptr %13, align 8
  br label %bb4

bb3:                                              ; preds = %bb6
  %x = load ptr, ptr %nxt, align 8
  br label %bb10

bb4:                                              ; preds = %bb8, %bb2
  %14 = load ptr, ptr %_0, align 8
  %15 = getelementptr inbounds i8, ptr %_0, i64 8
  %16 = load ptr, ptr %15, align 8
  %17 = insertvalue { ptr, ptr } poison, ptr %14, 0
  %18 = insertvalue { ptr, ptr } %17, ptr %16, 1
  ret { ptr, ptr } %18

bb10:                                             ; preds = %bb3
  br label %bb13

bb13:                                             ; preds = %bb10
  %19 = getelementptr inbounds { { ptr, i64 }, i32, [1 x i32] }, ptr %x, i64 -1
  store ptr %19, ptr %_14, align 8
  br label %bb11

bb11:                                             ; preds = %bb13
  br label %bb8

bb8:                                              ; preds = %bb11
  %r = load ptr, ptr %_14, align 8
  %_10 = getelementptr inbounds i8, ptr %r, i64 16
  store ptr %r, ptr %_0, align 8
  %20 = getelementptr inbounds i8, ptr %_0, i64 8
  store ptr %_10, ptr %20, align 8
  br label %bb4

bb1:                                              ; No predecessors!
  unreachable

bb9:                                              ; No predecessors!
  unreachable

bb12:                                             ; No predecessors!
  unreachable
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCs6dJFaLZZr4u_3std7processuNtB5_11Termination6reportCsfnerkZZtbHL_4main() unnamed_addr #0 !guid !217 {
start:
  ret i8 0
}

; <u32 as core::fmt::Debug>::fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmtCsfnerkZZtbHL_4main(ptr align 4 %self, ptr align 8 %f) unnamed_addr #0 !guid !218 {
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
; call <u32 as core::fmt::LowerHex>::fmt
  %2 = call zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr align 4 %self, ptr align 8 %f)
  %3 = zext i1 %2 to i8
  store i8 %3, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %bb2
; call <u32 as core::fmt::Display>::fmt
  %4 = call zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4 %self, ptr align 8 %f)
  %5 = zext i1 %4 to i8
  store i8 %5, ptr %_0, align 1
  br label %bb5

bb3:                                              ; preds = %bb2
; call <u32 as core::fmt::UpperHex>::fmt
  %6 = call zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr align 4 %self, ptr align 8 %f)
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

; <std::hash::random::RandomState as core::hash::BuildHasher>::build_hasher
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvXs_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB4_11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher12build_hasherCsfnerkZZtbHL_4main(ptr sret([72 x i8]) align 8 %_0, ptr align 8 %self) unnamed_addr #0 !guid !219 {
start:
  %_7 = alloca [32 x i8], align 8
  %state = alloca [72 x i8], align 8
  %_5 = alloca [72 x i8], align 8
  %_2 = alloca [72 x i8], align 8
  %key0 = load i64, ptr %self, align 8
  %0 = getelementptr inbounds i8, ptr %self, i64 8
  %key1 = load i64, ptr %0, align 8
  store i64 0, ptr %_7, align 8
  %1 = getelementptr inbounds i8, ptr %_7, i64 8
  store i64 0, ptr %1, align 8
  %2 = getelementptr inbounds i8, ptr %_7, i64 16
  store i64 0, ptr %2, align 8
  %3 = getelementptr inbounds i8, ptr %_7, i64 24
  store i64 0, ptr %3, align 8
  %4 = getelementptr inbounds i8, ptr %state, i64 32
  store i64 %key0, ptr %4, align 8
  %5 = getelementptr inbounds i8, ptr %state, i64 40
  store i64 %key1, ptr %5, align 8
  %6 = getelementptr inbounds i8, ptr %state, i64 48
  store i64 0, ptr %6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %state, ptr align 8 %_7, i64 32, i1 false)
  %7 = getelementptr inbounds i8, ptr %state, i64 56
  store i64 0, ptr %7, align 8
  %8 = getelementptr inbounds i8, ptr %state, i64 64
  store i64 0, ptr %8, align 8
; call <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds>>::reset
  call void @_RNvMs0_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsE5resetCsfnerkZZtbHL_4main(ptr align 8 %state)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_5, ptr align 8 %state, i64 72, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_2, ptr align 8 %_5, i64 72, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 72, i1 false)
  ret void
}

; <str as core::cmp::PartialEq>::eq
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXs_NtNtCsiNekjdl96nZ_4core3str6traitseNtNtB8_3cmp9PartialEq2eqCsfnerkZZtbHL_4main(ptr %self.0, i64 %self.1, ptr %other.0, i64 %other.1) unnamed_addr #0 !guid !220 {
start:
  %_0 = alloca [1 x i8], align 1
  %_8 = icmp eq i64 %self.1, %other.1
  br i1 %_8, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb3

bb1:                                              ; preds = %start
  %_14 = call i32 @memcmp(ptr %self.0, ptr %other.0, i64 %self.1)
  %0 = icmp eq i32 %_14, 0
  %1 = zext i1 %0 to i8
  store i8 %1, ptr %_0, align 1
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_0, align 1
  %3 = trunc nuw i8 %2 to i1
  ret i1 %3
}

; <&mut core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write::write_fmt::SpecWriteFmt>::spec_write_fmt
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvXs_NvNtNtCsiNekjdl96nZ_4core3fmt5Write9write_fmtQINtNvNtNtBa_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtB4_12SpecWriteFmt14spec_write_fmtCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %0, ptr %1) unnamed_addr #0 !guid !221 {
start:
  %_3 = alloca [16 x i8], align 8
  %_0 = alloca [1 x i8], align 1
  %args = alloca [16 x i8], align 8
  store ptr %0, ptr %args, align 8
  %2 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %1, ptr %2, align 8
; call <core::fmt::Arguments>::as_statically_known_str
  %3 = call { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCsfnerkZZtbHL_4main(ptr align 8 %args)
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
  %14 = call zeroext i1 @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %s.0, i64 %s.1)
  %15 = zext i1 %14 to i8
  store i8 %15, ptr %_0, align 1
  br label %bb6

bb4:                                              ; preds = %start
  %16 = load ptr, ptr %args, align 8
  %17 = getelementptr inbounds i8, ptr %args, i64 8
  %18 = load ptr, ptr %17, align 8
; call core::fmt::write
  %19 = call zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr %self, ptr align 8 @vtable.5, ptr %16, ptr %18)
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

; <hashbrown::raw::RawTable<(&str, u32)> as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
define internal void @_RNvXsg_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #2 !guid !222 {
start:
  %_4 = getelementptr inbounds i8, ptr %self, i64 32
; call <hashbrown::raw::RawTableInner>::drop_inner_table::<(&str, u32), alloc::alloc::Global>
  call void @_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner16drop_inner_tableTRemENtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsfnerkZZtbHL_4main(ptr align 8 %self, ptr %_4, i64 24, i64 16)
  ret void
}

; <std::collections::hash::map::Iter<&str, u32> as core::iter::traits::iterator::Iterator>::next
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RNvXsy_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsfnerkZZtbHL_4main(ptr align 8 %self) unnamed_addr #0 !guid !223 {
start:
; call <hashbrown::map::Iter<&str, u32> as core::iter::traits::iterator::Iterator>::next
  %0 = call { ptr, ptr } @_RNvXsG_NtCsgIrrxA641RM_9hashbrown3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsfnerkZZtbHL_4main(ptr align 8 %self)
  %_0.0 = extractvalue { ptr, ptr } %0, 0
  %_0.1 = extractvalue { ptr, ptr } %0, 1
  %1 = insertvalue { ptr, ptr } poison, ptr %_0.0, 0
  %2 = insertvalue { ptr, ptr } %1, ptr %_0.1, 1
  ret { ptr, ptr } %2
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsfnerkZZtbHL_4main(ptr %_1) unnamed_addr #0 !guid !224 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1()
  ret void
}

; <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_char
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write10write_charCsfnerkZZtbHL_4main(ptr align 8 %self, i32 %c) unnamed_addr #2 !guid !225 {
start:
  %_6 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %_6, i8 0, i64 4, i1 false)
; call core::char::methods::encode_utf8_raw
  %0 = call { ptr, i64 } @_RNvNtNtCsiNekjdl96nZ_4core4char7methods15encode_utf8_rawCsfnerkZZtbHL_4main(i32 %c, ptr %_6, i64 4)
  %v.0 = extractvalue { ptr, i64 } %0, 0
  %v.1 = extractvalue { ptr, i64 } %0, 1
; call <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_str
  %_0 = call zeroext i1 @_RNvXNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtINtB2_7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtB8_3fmt5Write9write_strCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %v.0, i64 %v.1)
  ret i1 %_0
}

; <core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write>::write_fmt
; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @_RNvYINtNvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtNtBb_3fmt5Write9write_fmtCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %args.0, ptr %args.1) unnamed_addr #2 !guid !226 {
start:
; call <&mut core::io::write::default_write_fmt::Adapter<std::sys::stdio::unix::Stderr> as core::fmt::Write::write_fmt::SpecWriteFmt>::spec_write_fmt
  %_0 = call zeroext i1 @_RNvXs_NvNtNtCsiNekjdl96nZ_4core3fmt5Write9write_fmtQINtNvNtNtBa_2io5write17default_write_fmt7AdapterNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrENtB4_12SpecWriteFmt14spec_write_fmtCsfnerkZZtbHL_4main(ptr align 8 %self, ptr %args.0, ptr %args.1)
  ret i1 %_0
}

; <<hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(&mut hashbrown::raw::RawTableInner, usize)>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_RNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBb_8RawTableTRemEE14reserve_rehashNCINvNtBd_3map11make_hasherBV_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTQNtBb_13RawTableInnerjEE9call_onceCsfnerkZZtbHL_4main(ptr align 8 %0, ptr align 8 %1, i64 %2) unnamed_addr #0 personality ptr @rust_eh_personality !guid !227 {
start:
  %_2 = alloca [16 x i8], align 8
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
  store ptr %1, ptr %_2, align 8
  %3 = getelementptr inbounds i8, ptr %_2, i64 8
  store i64 %2, ptr %3, align 8
  %4 = load ptr, ptr %_2, align 8
  %5 = getelementptr inbounds i8, ptr %_2, i64 8
  %6 = load i64, ptr %5, align 8
; call <hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0}
  %_0 = call i64 @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main(ptr align 8 %_1, ptr align 8 %4, i64 %6)
  br label %bb1

bb1:                                              ; preds = %start
  ret i64 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <<hashbrown::raw::RawTable<(&str, u32)>>::find_or_find_insert_index<hashbrown::map::equivalent_key<&str, &str, u32>::{closure#0}, hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(usize,)>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @_RNvYNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtBb_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBd_3map14equivalent_keyBV_BV_mE0NCINvB1w_11make_hasherBV_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTjEE9call_onceCsfnerkZZtbHL_4main(ptr align 8 %0, ptr align 8 %1, i64 %2) unnamed_addr #0 personality ptr @rust_eh_personality !guid !228 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [16 x i8], align 8
  store ptr %0, ptr %_1, align 8
  %3 = getelementptr inbounds i8, ptr %_1, i64 8
  store ptr %1, ptr %3, align 8
  store i64 %2, ptr %_2, align 8
  %4 = load i64, ptr %_2, align 8
; call <hashbrown::raw::RawTable<(&str, u32)>>::find_or_find_insert_index::<hashbrown::map::equivalent_key<&str, &str, u32>::{closure#0}, hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>::{closure#0}
  %_0 = call zeroext i1 @_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsfnerkZZtbHL_4main(ptr align 8 %_1, i64 %4)
  br label %bb1

bb1:                                              ; preds = %start
  ret i1 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsfnerkZZtbHL_4main(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !229 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsfnerkZZtbHL_4main(ptr align 8 %_1)
  br label %bb1

bb1:                                              ; preds = %start
  ret i32 %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <<std::hash::random::RandomState>::new::KEYS::{K#0}::{closure#1} as core::ops::function::FnOnce<(core::option::Option<&mut core::option::Option<core::cell::Cell<(u64, u64)>>>,)>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsfnerkZZtbHL_4main(ptr align 8 %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !230 {
start:
  %_2 = alloca [8 x i8], align 8
  %_1 = alloca [0 x i8], align 1
  store ptr %0, ptr %_2, align 8
  %1 = load ptr, ptr %_2, align 8
; call <std::hash::random::RandomState>::new::KEYS::{K#0}::{closure#1}
  %_0 = call ptr @_RNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB8_11RandomState3new4KEYS0s_0CsfnerkZZtbHL_4main(ptr %_1, ptr align 8 %1)
  br label %bb1

bb1:                                              ; preds = %start
  ret ptr %_0

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_all
; Function Attrs: nonlazybind uwtable
define internal ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCsfnerkZZtbHL_4main(ptr %self, ptr %0, i64 %1) unnamed_addr #2 personality ptr @rust_eh_personality !guid !231 {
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
  %_11 = invoke zeroext i1 @_RNvMs1_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_5Error14is_interruptedCsfnerkZZtbHL_4main(ptr align 8 %e)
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
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64 %n, i64 %_17, i64 %_17, ptr align 8 @alloc_3b9a6259ff3c24aa4a5f2754aa856522) #25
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
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECsfnerkZZtbHL_4main(ptr align 8 %33)
  br label %bb13

bb13:                                             ; preds = %bb17, %bb18
  br label %bb1

bb19:                                             ; preds = %bb20
  %34 = getelementptr inbounds i8, ptr %_5, i64 8
; invoke core::ptr::drop_glue::<core::io::error::Error>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtNtB4_2io5error5ErrorECsfnerkZZtbHL_4main(ptr align 8 %34) #26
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
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() #27
  unreachable

bb5:                                              ; No predecessors!
  unreachable
}

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write_fmt
; Function Attrs: nonlazybind uwtable
define internal ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_fmtCsfnerkZZtbHL_4main(ptr %self, ptr %0, ptr %1) unnamed_addr #2 !guid !232 {
start:
  %_3 = alloca [16 x i8], align 8
  %_0 = alloca [8 x i8], align 8
  %args = alloca [16 x i8], align 8
  store ptr %0, ptr %args, align 8
  %2 = getelementptr inbounds i8, ptr %args, i64 8
  store ptr %1, ptr %2, align 8
; call <core::fmt::Arguments>::as_statically_known_str
  %3 = call { ptr, i64 } @_RNvMs4_NtCsiNekjdl96nZ_4core3fmtNtB5_9Arguments23as_statically_known_strCsfnerkZZtbHL_4main(ptr align 8 %args)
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
  %14 = call ptr @_RNvYNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write9write_allCsfnerkZZtbHL_4main(ptr %self, ptr %s.0, i64 %s.1)
  store ptr %14, ptr %_0, align 8
  br label %bb5

bb4:                                              ; preds = %start
  %15 = load ptr, ptr %args, align 8
  %16 = getelementptr inbounds i8, ptr %args, i64 8
  %17 = load ptr, ptr %16, align 8
; call core::io::write::default_write_fmt::<std::sys::stdio::unix::Stderr>
  %18 = call ptr @_RINvNtNtCsiNekjdl96nZ_4core2io5write17default_write_fmtNtNtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unix6StderrECsfnerkZZtbHL_4main(ptr %self, ptr %15, ptr %17)
  store ptr %18, ptr %_0, align 8
  br label %bb5

bb5:                                              ; preds = %bb4, %bb2
  %19 = load ptr, ptr %_0, align 8
  ret ptr %19

bb6:                                              ; No predecessors!
  unreachable
}

; <<std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_RNvYNvNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB9_11RandomState3new4KEYS27___rust_std_internal_init_fnINtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_onceCsfnerkZZtbHL_4main() unnamed_addr #0 !guid !233 {
start:
  %_2 = alloca [0 x i8], align 1
; call <std::hash::random::RandomState>::new::KEYS::__rust_std_internal_init_fn
  %0 = call { i64, i64 } @_RNvNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB6_11RandomState3new4KEYS27___rust_std_internal_init_fnCsfnerkZZtbHL_4main()
  %_0.0 = extractvalue { i64, i64 } %0, 0
  %_0.1 = extractvalue { i64, i64 } %0, 1
  %1 = insertvalue { i64, i64 } poison, i64 %_0.0, 0
  %2 = insertvalue { i64, i64 } %1, i64 %_0.1, 1
  ret { i64, i64 } %2
}

; Function Attrs: noinline nonlazybind uwtable
define dso_local i32 @biggest(i32 %a, i32 %b) unnamed_addr #6 !guid !234 {
start:
; call core::cmp::max::<u32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core3cmp3maxmECsfnerkZZtbHL_4main(i32 %a, i32 %b)
; call main::shapes::perimeter
  %_4 = call i32 @_RNvNtCsfnerkZZtbHL_4main6shapes9perimeter(i32 %a, i32 %b)
  %_5.0 = add i32 %_3, %_4
  %_5.1 = icmp ult i32 %_5.0, %_3
  br i1 %_5.1, label %panic, label %bb3

bb3:                                              ; preds = %start
  ret i32 %_5.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_be715994f4e870c0f67bf41499556f46) #25
  unreachable
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #4

; std::process::abort
; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_RNvNtCs6dJFaLZZr4u_3std7process5abort() unnamed_addr #11

; std::thread::local::panic_access_error
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std6thread5local18panic_access_error(ptr align 8) unnamed_addr #12

; <core::fmt::builders::DebugMap>::entry
; Function Attrs: nonlazybind uwtable
declare align 8 ptr @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap5entry(ptr align 8, ptr, ptr align 8, ptr, ptr align 8) unnamed_addr #2

; core::panicking::panic_in_cleanup
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking16panic_in_cleanup() unnamed_addr #13

; core::panicking::panic_const::panic_const_div_by_zero
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_div_by_zero(ptr align 8) unnamed_addr #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #14

; <hashbrown::raw::Fallibility>::alloc_err
; Function Attrs: nonlazybind uwtable
declare { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility9alloc_err(i1 zeroext, i64, i64) unnamed_addr #2

; <hashbrown::raw::Fallibility>::capacity_overflow
; Function Attrs: nonlazybind uwtable
declare { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 zeroext) unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #15

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.cttz.i16(i16, i1 immarg) #14

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #15

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() unnamed_addr #13

; <core::io::error::CustomOwner as core::ops::drop::Drop>::drop
; Function Attrs: nonlazybind uwtable
declare void @_RNvXsd_NtNtCsiNekjdl96nZ_4core2io5errorNtB5_11CustomOwnerNtNtNtB9_3ops4drop4Drop4drop(ptr align 8) unnamed_addr #2

; core::fmt::write
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvNtCsiNekjdl96nZ_4core3fmt5write(ptr, ptr align 8, ptr, ptr) unnamed_addr #2

; core::panicking::panic_fmt
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking9panic_fmt(ptr, ptr, ptr align 8) unnamed_addr #12

; core::panicking::panic
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking5panic(ptr, i64, ptr align 8) unnamed_addr #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull) #14

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr, ptr) unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #15

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #4

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64, i64 allocalign) unnamed_addr #17

; __rustc::__rust_alloc_zeroed
; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #18

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #15

; core::io::error::os_functions::get_os_functions
; Function Attrs: nonlazybind uwtable
declare align 8 ptr @_RNvNtNtNtCsiNekjdl96nZ_4core2io5error12os_functions16get_os_functions() unnamed_addr #2

; Function Attrs: convergent nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.is.constant.i1(i1) #19

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #10

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #12

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32) #15

; core::panicking::panic_const::panic_const_mul_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_mul_overflow(ptr align 8) unnamed_addr #12

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #15

; core::panicking::panic_nounwind_fmt
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_nounwind_fmt(ptr, ptr, i1 zeroext, ptr align 8) unnamed_addr #20

; core::panicking::panic_nounwind
; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_RNvNtCsiNekjdl96nZ_4core9panicking14panic_nounwind(ptr, i64) unnamed_addr #20

; std::sys::random::linux::hashmap_random_keys
; Function Attrs: nonlazybind uwtable
declare { i64, i64 } @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys6random5linux19hashmap_random_keys() unnamed_addr #2

; <usize as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsi_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impjNtB9_7Display3fmt(ptr align 8, ptr align 8) unnamed_addr #2

; <u32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr align 4, ptr align 8) unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #15

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr captures(address), i64, i64) unnamed_addr #21

; <&str as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtReNtB6_5Debug3fmtCsf3RRM65UiN6_14rustc_demangle(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #15

; <core::fmt::Formatter>::debug_map
; Function Attrs: nonlazybind uwtable
declare void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9debug_map(ptr sret([16 x i8]) align 8, ptr align 8) unnamed_addr #2

; <core::fmt::builders::DebugMap>::finish
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap6finish(ptr align 8) unnamed_addr #2

; core::panicking::panic_const::panic_const_rem_by_zero
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_rem_by_zero(ptr align 8) unnamed_addr #12

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #2

; <u32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr align 4, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind
declare i32 @memcmp(ptr, ptr, i64) #22

; <std::sys::stdio::unix::Stderr as core::io::write::Write>::write
; Function Attrs: nonlazybind uwtable
declare { i64, ptr } @_RNvXs3_NtNtNtCs6dJFaLZZr4u_3std3sys5stdio4unixNtB5_6StderrNtNtNtCsiNekjdl96nZ_4core2io5write5Write5write(ptr, ptr, i64) unnamed_addr #2

; core::slice::index::slice_index_fail
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCsiNekjdl96nZ_4core5slice5index16slice_index_fail(i64, i64, i64, ptr align 8) unnamed_addr #12

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #23 !guid !235 {
top:
  %2 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %3 = call i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsfnerkZZtbHL_4main(ptr @_RNvCsfnerkZZtbHL_4main4main, i64 %2, ptr %1, i8 0)
  %4 = trunc i64 %3 to i32
  ret i32 %4
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { cold nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { inlinehint nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { cold nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" "target-features"="+sse,+sse2" }
attributes #9 = { inlinehint noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #13 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #14 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #17 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #18 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #19 = { convergent nocallback nofree nosync nounwind willreturn memory(none) }
attributes #20 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #21 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #22 = { nonlazybind }
attributes #23 = { nonlazybind "target-cpu"="x86-64" }
attributes #24 = { nounwind }
attributes #25 = { noreturn }
attributes #26 = { cold }
attributes #27 = { cold noreturn nounwind }
attributes #28 = { noreturn nounwind }

!llvm.module.flags = !{!71, !72, !73, !74}
!llvm.ident = !{!75}

!0 = !{i64 6309977372232803690}
!1 = !{i64 7259359996263162976}
!2 = !{i64 -5814399743949794515}
!3 = !{i64 3896997860896981}
!4 = !{i64 3545422751093251766}
!5 = !{i64 -6109133727017754411}
!6 = !{i64 1629084506670703407}
!7 = !{i64 5208724053840105667}
!8 = !{i64 5277947310226568576}
!9 = !{i64 8292771033403460943}
!10 = !{i64 8907337007170669609}
!11 = !{i64 2311092543274710541}
!12 = !{i64 5746845105442181403}
!13 = !{i64 -5785646674809057079}
!14 = !{i64 8271756167496338832}
!15 = !{i64 460459637043055860}
!16 = !{i64 3619432547532059580}
!17 = !{i64 -6031265267307837422}
!18 = !{i64 5971405627542125819}
!19 = !{i64 2910757810064295776}
!20 = !{i64 5201681734531045807}
!21 = !{i64 -5430853209309304654}
!22 = !{i64 4132772250257215958}
!23 = !{i64 7933706156390669986}
!24 = !{i64 -6506264123355983011}
!25 = !{i64 302043341995315029}
!26 = !{i64 -2626887525200757072}
!27 = !{i64 -6458897503417626793}
!28 = !{i64 -3652110600666499005}
!29 = !{i64 -4676804114784254492}
!30 = !{i64 -2909193100316726793}
!31 = !{i64 7595565200593615002}
!32 = !{i64 -3324449081689884114}
!33 = !{i64 -7597033670121133291}
!34 = !{i64 4360726686027688532}
!35 = !{i64 -7586833986929101225}
!36 = !{i64 4878921489244656907}
!37 = !{i64 3296001547166921863}
!38 = !{i64 -9218148641787475127}
!39 = !{i64 4471933266241346557}
!40 = !{i64 -4195219041702585317}
!41 = !{i64 -3219491714510669619}
!42 = !{i64 -8590820961647412520}
!43 = !{i64 7620184852227406777}
!44 = !{i64 8458935163158753121}
!45 = !{i64 -6314973797431445396}
!46 = !{i64 -9157065607745599161}
!47 = !{i64 7016855999349758439}
!48 = !{i64 1176778454203847960}
!49 = !{i64 4942860892547153569}
!50 = !{i64 -7514758648841621416}
!51 = !{i64 3436289301144004892}
!52 = !{i64 -3162548790240491935}
!53 = !{i64 4807753540727383367}
!54 = !{i64 -1634562980019116068}
!55 = !{i64 5761753232350544280}
!56 = !{i64 6710724094006734081}
!57 = !{i64 2822131732668090448}
!58 = !{i64 8932448604273434125}
!59 = !{i64 1424024098654931957}
!60 = !{i64 -2805571119891566637}
!61 = !{i64 8302967889733862928}
!62 = !{i64 -786721213626119564}
!63 = !{i64 8257417743719447734}
!64 = !{i64 6972625332048618954}
!65 = !{i64 7700522656459097559}
!66 = !{i64 -6091580528140194033}
!67 = !{i64 -2275568866796147879}
!68 = !{i64 4459614718621282626}
!69 = !{i64 -7663963937152453814}
!70 = !{i64 -3195480462372105213}
!71 = !{i32 8, !"PIC Level", i32 2}
!72 = !{i32 7, !"PIE Level", i32 2}
!73 = !{i32 2, !"RtLibUseGOT", i32 1}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!76 = !{i64 6705304741020476513}
!77 = !{i64 2221214358741076617}
!78 = !{i64 -2796026550250325500}
!79 = !{i64 3042219068940865034}
!80 = !{i64 8284122498071465823}
!81 = !{i64 5870543163503074318}
!82 = !{i64 -6430935646791560693}
!83 = !{i64 -6444886047780477906}
!84 = !{i64 6016530723418190131}
!85 = !{i64 -5418809048171933737}
!86 = !{!"address", !"read_provenance"}
!87 = !{i64 -5017088881389659323}
!88 = !{i64 -5104316078989399583}
!89 = !{i64 -3649720693503927107}
!90 = !{i64 -4040541237876918903}
!91 = !{i64 -2662032827145311261}
!92 = !{i64 2110325421090710023}
!93 = !{i64 -3190332668234552626}
!94 = !{i64 -7747682791293542678}
!95 = !{i64 1531683260020047487}
!96 = !{i64 -5435960137752231877}
!97 = !{i64 233613893844892685}
!98 = !{i64 -5752371776200381719}
!99 = !{i64 -1880711526530826880}
!100 = !{i64 -849193914883348393}
!101 = !{i64 -8766366205269204703}
!102 = !{i64 -4125678970258266560}
!103 = !{i64 8113360078496928187}
!104 = !{i64 -3375893294440529008}
!105 = !{i64 -4003729169766985169}
!106 = !{i64 2113648702986166672}
!107 = !{i64 -3986879003515010613}
!108 = !{i64 -4286597881008057095}
!109 = !{i64 -6549538151258338340}
!110 = !{i64 3604891322334806307}
!111 = !{i64 -5724737431338225254}
!112 = !{i64 -7547161073899352891}
!113 = !{i64 4766822740739302309}
!114 = !{i64 2142089169574933}
!115 = !{i64 -1303714848699054617}
!116 = !{i64 -6471349614114146179}
!117 = !{i64 -1681478198865286684}
!118 = !{i64 8190763190221777883}
!119 = !{i64 6371956986661581371}
!120 = !{i64 2524345232435044895}
!121 = !{i64 -8961777757431090732}
!122 = !{i64 4717735507802989224}
!123 = !{i64 2996039348539693139}
!124 = !{i64 -2349700252660031988}
!125 = !{i64 6077411968024776916}
!126 = !{i64 2061774027902563402}
!127 = !{i64 27586819534877021}
!128 = !{i64 8395947156066788607}
!129 = !{i64 8319800557557083984}
!130 = !{i64 9187788404897546014}
!131 = !{i64 -919032082935210213}
!132 = !{i64 -5509237066381774956}
!133 = !{i64 -3813325659934833389}
!134 = !{i64 7774786157609623160}
!135 = !{i64 -4902705041208839804}
!136 = !{i64 695371323222992446}
!137 = !{i64 -2307897096237162200}
!138 = !{i64 357463128746949203}
!139 = !{i64 3570998672946522364}
!140 = !{i64 -7440429018100445156}
!141 = !{i64 -8955083126946529764}
!142 = !{i64 -8896775938754890368}
!143 = !{i64 -5117360164878576073}
!144 = !{i64 -5669276714182381739}
!145 = !{i64 -1445306383086548188}
!146 = !{i64 5880044662873323136}
!147 = !{i64 -5432725193350444688}
!148 = !{i64 4270650197247308919}
!149 = !{i64 -6534794101405925296}
!150 = !{i64 7432680333925554688}
!151 = !{i64 3565958278850507618}
!152 = !{i64 -7535644399710820204}
!153 = !{i64 5190708840680297349}
!154 = !{i64 -7047384642205129433}
!155 = !{i64 -7172941738413227399}
!156 = !{}
!157 = !{i64 -8460802453107500557}
!158 = !{i64 3974097349540510614}
!159 = !{i64 4785406964210130611}
!160 = !{i64 7402009356931105976}
!161 = !{i64 6439958212065375822}
!162 = !{i64 -6108645551143649699}
!163 = !{i64 3371245966390967150}
!164 = !{i64 4734945259160366233}
!165 = !{i64 -2342391675263955497}
!166 = !{i64 -1160207628055962570}
!167 = !{i64 2765810845783251606}
!168 = !{i64 8977067966978102035}
!169 = !{i64 -1472842934276097147}
!170 = !{i64 9104042141508291263}
!171 = !{i64 -8283137089816661110}
!172 = !{i64 -8954978007368405478}
!173 = !{i64 -3193618734903329251}
!174 = !{i64 -4049486791634318223}
!175 = !{i64 2963849650807264515}
!176 = !{i64 -8682477434262258234}
!177 = !{i64 5079812822556430696}
!178 = !{i64 -4377315471379246638}
!179 = !{i64 -5171378976397169402}
!180 = !{i64 -306518291096681259}
!181 = !{i64 -516860257346678926}
!182 = !{i64 5391060547637509562}
!183 = !{i64 -5512717987509229992}
!184 = !{i64 -7569157387047996123}
!185 = !{i64 3767965237617811748}
!186 = !{i64 -228471589057262919}
!187 = !{i64 8568209057718104540}
!188 = !{i64 -6780253191522756094}
!189 = !{i64 -9180707584865174962}
!190 = !{i64 -4098710237473023087}
!191 = !{i64 -7061306592260005286}
!192 = !{i64 7214535203256053831}
!193 = !{i64 3153455414981332456}
!194 = !{i64 8621061876568948165}
!195 = !{i64 5228491323995567892}
!196 = !{i64 3590543237074565754}
!197 = !{i64 6593028899655519716}
!198 = !{i64 -4508050178543325011}
!199 = !{i64 7261419342288717164}
!200 = !{i64 -615215378520563780}
!201 = !{i64 -7505738560777549889}
!202 = !{i64 -933748564431393588}
!203 = !{i64 -6206507279653465008}
!204 = !{i64 2764716183691954913}
!205 = !{i64 4207815263636814710}
!206 = !{i64 4018378599511692513}
!207 = !{i64 -4830207795853490785}
!208 = !{i64 -5268244228440833781}
!209 = !{i64 3630785617369721008}
!210 = !{i64 2348658535592501425}
!211 = !{i64 -5705816683484918917}
!212 = !{i64 1164381819283852036}
!213 = !{i64 1577148482528854197}
!214 = !{i64 4502817551636538953}
!215 = !{i64 75535543441959385}
!216 = !{i64 -5780512340876709012}
!217 = !{i64 -6452744656047798504}
!218 = !{i64 3777964323560091267}
!219 = !{i64 -1234485685755375252}
!220 = !{i64 -5452948505287426774}
!221 = !{i64 3914470447743748968}
!222 = !{i64 -841813347597743298}
!223 = !{i64 8315874750610997149}
!224 = !{i64 5321838043016268916}
!225 = !{i64 -6616120264233152957}
!226 = !{i64 1722110030432927895}
!227 = !{i64 -6260570350583537907}
!228 = !{i64 671468583777146987}
!229 = !{i64 -6299072624030963122}
!230 = !{i64 6283639369354460636}
!231 = !{i64 -5630071395204536387}
!232 = !{i64 8368279839307015303}
!233 = !{i64 5551158029165062150}
!234 = !{i64 2151580987132118383}
!235 = !{i64 -2624081020897602054}
