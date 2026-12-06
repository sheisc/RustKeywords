; ModuleID = 'main.d92895d7c801a425-cgu.0'
source_filename = "main.d92895d7c801a425-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>" = type { %"core::cell::UnsafeCell<core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>>", i8, [7 x i8] }
%"core::cell::UnsafeCell<core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>>" = type { %"core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>" }
%"core::mem::maybe_uninit::MaybeUninit<core::cell::Cell<(u64, u64)>>" = type { [2 x i64] }

@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRReNtB6_5Debug3fmtCsiDVE7SL2icj_4main }>, align 8, !guid !0
@vtable.3 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCsiDVE7SL2icj_4main }>, align 8, !guid !1
@alloc_d0776666182ad032bd1011cf266e2f3a = private unnamed_addr constant [16 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF", align 16, !guid !2
@anon.3ef087a2e25e11c240944b168c06c4ee.0 = private unnamed_addr constant <{ ptr, [24 x i8] }> <{ ptr @alloc_d0776666182ad032bd1011cf266e2f3a, [24 x i8] zeroinitializer }>, align 8, !guid !3
@vtable.4 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiDVE7SL2icj_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiDVE7SL2icj_4main, ptr @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiDVE7SL2icj_4main }>, align 8, !guid !4
@_RNvNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBa_11RandomState3new4KEYS0s_023___RUST_STD_INTERNAL_VAL = external thread_local local_unnamed_addr global %"std::sys::thread_local::native::lazy::Storage<core::cell::Cell<(u64, u64)>, !>"
@alloc_50229b0cc34f32bc323706c1c8e47205 = private unnamed_addr constant [6 x i8] c"result", align 1, !guid !5
@alloc_61247b90e1706a3f65e71312b599d3d1 = private unnamed_addr constant [4 x i8] c"\C0\01\0A\00", align 1, !guid !6

; <hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
; Function Attrs: cold noinline nonlazybind uwtable
define internal fastcc i64 @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE14reserve_rehashNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main(ptr noalias nofree noundef nonnull align 8 captures(none) dereferenceable(32) %self, ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(16) %0) unnamed_addr #0 personality ptr @rust_eh_personality !guid !12 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !13)
  %1 = getelementptr inbounds nuw i8, ptr %self, i64 24
  %self1.i = load i64, ptr %1, align 8, !alias.scope !13, !noalias !16, !noundef !18
  %_21.0.i = add i64 %self1.i, 1
  %_21.1.i = icmp eq i64 %self1.i, -1
  br i1 %_21.1.i, label %bb8.i, label %bb10.i, !prof !19

bb10.i:                                           ; preds = %start
  %2 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %3 = load i64, ptr %2, align 8, !alias.scope !13, !noalias !16, !noundef !18
  %_24.i = icmp ult i64 %3, 8
  %_26.i = add i64 %3, 1
  %_255.i = lshr i64 %_26.i, 3
  %4 = mul nuw i64 %_255.i, 7
  %full_capacity.sroa.0.0.i = select i1 %_24.i, i64 %3, i64 %4
  %_146.i = lshr i64 %full_capacity.sroa.0.0.i, 1
  %_13.not.i = icmp ugt i64 %_21.0.i, %_146.i
  br i1 %_13.not.i, label %bb4.i, label %bb2.i

bb8.i:                                            ; preds = %start
; call <hashbrown::raw::Fallibility>::capacity_overflow
  %5 = tail call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 noundef zeroext true), !noalias !20
  %_8.0.i = extractvalue { i64, i64 } %5, 0
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit

bb4.i:                                            ; preds = %bb10.i
  %other.i = add nuw i64 %full_capacity.sroa.0.0.i, 1
  %_18.i = tail call i64 @llvm.umax.i64(i64 %_21.0.i, i64 %other.i)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !21)
  %_6.i.i = icmp ult i64 %_18.i, 15
  br i1 %_6.i.i, label %bb8.i.i, label %bb15.i.i

bb15.i.i:                                         ; preds = %bb4.i
  %_33.1.i.i = icmp ugt i64 %_18.i, 2305843009213693951
  br i1 %_33.1.i.i, label %bb9.i, label %bb28.i.i, !prof !19

bb28.i.i:                                         ; preds = %bb15.i.i
  %_33.0.i.i = shl nuw i64 %_18.i, 3
  %adjusted_cap.i.i = udiv i64 %_33.0.i.i, 7
  %m19.i.i = add nsw i64 %adjusted_cap.i.i, -1
  %6 = tail call range(i64 2, 65) i64 @llvm.ctlz.i64(i64 %m19.i.i, i1 false)
  %exp.i.i = sub nuw nsw i64 64, %6
  %7 = shl nuw nsw i64 1, %exp.i.i
  br label %bb10.i4

bb8.i.i:                                          ; preds = %bb4.i
  %_15.i.i = icmp samesign ult i64 %_18.i, 4
  %8 = and i64 %_18.i, 8
  %..i.i = add nuw nsw i64 %8, 8
  %buckets.sroa.0.0.i.i = select i1 %_15.i.i, i64 4, i64 %..i.i
  br label %bb10.i4

bb10.i4:                                          ; preds = %bb8.i.i, %bb28.i.i
  %_0.sroa.4.0.i.ph.i = phi i64 [ %7, %bb28.i.i ], [ %buckets.sroa.0.0.i.i, %bb8.i.i ]
  %9 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %_0.sroa.4.0.i.ph.i, i64 24)
  %_28.1.i.i.i = extractvalue { i64, i1 } %9, 1
  br i1 %_28.1.i.i.i, label %bb4.i.i7, label %bb9.i.i.i, !prof !19

bb9.i.i.i:                                        ; preds = %bb10.i4
  %_28.0.i.i.i = extractvalue { i64, i1 } %9, 0
  %_35.0.i.i.i = add nuw i64 %_28.0.i.i.i, 8
  %ctrl_offset.i.i.i = and i64 %_35.0.i.i.i, -16
  %rhs5.i.i.i = add nuw nsw i64 %_0.sroa.4.0.i.ph.i, 16
  %_42.0.i.i.i = add i64 %ctrl_offset.i.i.i, %rhs5.i.i.i
  %_42.1.i.i.i = icmp ult i64 %_42.0.i.i.i, %ctrl_offset.i.i.i
  %_22.i.i.i = icmp ugt i64 %_42.0.i.i.i, 9223372036854775792
  %or.cond.i.i = or i1 %_42.1.i.i.i, %_22.i.i.i
  br i1 %or.cond.i.i, label %bb4.i.i7, label %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator8allocate.exit.i.i, !prof !24

_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator8allocate.exit.i.i: ; preds = %bb9.i.i.i
; call __rustc::__rust_no_alloc_shim_is_unstable_v2
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() #18, !noalias !25
; call __rustc::__rust_alloc
  %10 = tail call noundef align 16 ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef %_42.0.i.i.i, i64 noundef range(i64 1, -9223372036854775807) 16) #18, !noalias !25
  %11 = icmp eq ptr %10, null
  br i1 %11, label %bb13.i.i6, label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit

bb4.i.i7:                                         ; preds = %bb9.i.i.i, %bb10.i4
; call <hashbrown::raw::Fallibility>::capacity_overflow
  %12 = tail call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 noundef zeroext true), !noalias !25
  br label %bb11.i.i

bb13.i.i6:                                        ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator8allocate.exit.i.i
; call <hashbrown::raw::Fallibility>::alloc_err
  %13 = tail call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility9alloc_err(i1 noundef zeroext true, i64 noundef 16, i64 noundef %_42.0.i.i.i), !noalias !25
  br label %bb11.i.i

bb9.i:                                            ; preds = %bb15.i.i
; call <hashbrown::raw::Fallibility>::capacity_overflow
  %14 = tail call { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 noundef zeroext true), !noalias !30
  br label %bb11.i.i

_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit: ; preds = %_RNvXs1_NtCs5SeityxpVkl_5alloc5allocNtB5_6GlobalNtNtCsiNekjdl96nZ_4core5alloc9Allocator8allocate.exit.i.i
  %_43.i.i = icmp samesign ult i64 %_0.sroa.4.0.i.ph.i, 9
  %_26.i.i = add nsw i64 %_0.sroa.4.0.i.ph.i, -1
  %_447.i.i = lshr i64 %_0.sroa.4.0.i.ph.i, 3
  %15 = mul nuw nsw i64 %_447.i.i, 7
  %bucket_mask.sroa.0.0.i.i = select i1 %_43.i.i, i64 %_26.i.i, i64 %15
  %ptr.i.i = getelementptr inbounds nuw i8, ptr %10, i64 %ctrl_offset.i.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1) %ptr.i.i, i8 -1, i64 %rhs5.i.i.i, i1 false), !noalias !30
  %16 = ptrtoint ptr %ptr.i.i to i64
  %17 = icmp eq i64 %self1.i, 0
  br i1 %17, label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit.bb4.i.i_crit_edge, label %bb1.i.preheader.lr.ph

_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit.bb4.i.i_crit_edge: ; preds = %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit
  %_3.sroa.0.0.copyload.i.i.i.i.i.pre = load i64, ptr %self, align 8, !alias.scope !31, !noalias !34
  %_3.sroa.0.0.copyload.i.i.i.i.i.pre.ptr = inttoptr i64 %_3.sroa.0.0.copyload.i.i.i.i.i.pre to ptr
  br label %bb4.i.i

bb1.i.preheader.lr.ph:                            ; preds = %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit
  %ctrl.i.i = load ptr, ptr %self, align 8, !alias.scope !36, !noalias !37, !nonnull !18, !noundef !18
  %_0.i35 = load <16 x i8>, ptr %ctrl.i.i, align 16, !noalias !36
  %18 = icmp sgt <16 x i8> %_0.i35, splat (i8 -1)
  %_64.i.i = bitcast <16 x i1> %18 to i16
  br label %bb1.i.preheader

bb11.i.i:                                         ; preds = %bb4.i.i7, %bb13.i.i6, %bb9.i
  %.pn.i.pn = phi { i64, i64 } [ %14, %bb9.i ], [ %12, %bb4.i.i7 ], [ %13, %bb13.i.i6 ]
  %self3.i.i.sroa.7.033 = extractvalue { i64, i64 } %.pn.i.pn, 0
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit

bb1.i.preheader:                                  ; preds = %bb1.i.preheader.lr.ph, %bb18.i.i
  %iter.i.i.sroa.0.046 = phi ptr [ %ctrl.i.i, %bb1.i.preheader.lr.ph ], [ %iter.i.i.sroa.0.1.lcssa, %bb18.i.i ]
  %iter.i.i.sroa.5.045 = phi i64 [ 0, %bb1.i.preheader.lr.ph ], [ %iter.i.i.sroa.5.1.lcssa, %bb18.i.i ]
  %iter.i.i.sroa.9.044 = phi i64 [ %self1.i, %bb1.i.preheader.lr.ph ], [ %27, %bb18.i.i ]
  %iter.i.i.sroa.13.043 = phi i16 [ %_64.i.i, %bb1.i.preheader.lr.ph ], [ %_32.i, %bb18.i.i ]
  %.not.i38 = icmp eq i16 %iter.i.i.sroa.13.043, 0
  br i1 %.not.i38, label %_45.i.noexc, label %bb5.i.i

_45.i.noexc:                                      ; preds = %bb1.i.preheader, %_45.i.noexc
  %iter.i.i.sroa.0.140 = phi ptr [ %ptr.i, %_45.i.noexc ], [ %iter.i.i.sroa.0.046, %bb1.i.preheader ]
  %iter.i.i.sroa.5.139 = phi i64 [ %20, %_45.i.noexc ], [ %iter.i.i.sroa.5.045, %bb1.i.preheader ]
  call void @llvm.assume(i1 true) [ "nonnull"(ptr %iter.i.i.sroa.0.140) ]
  %ptr.i = getelementptr inbounds nuw i8, ptr %iter.i.i.sroa.0.140, i64 16
  %_0.i936 = load <16 x i8>, ptr %ptr.i, align 16
  %19 = icmp sgt <16 x i8> %_0.i936, splat (i8 -1)
  %_43.i = bitcast <16 x i1> %19 to i16
  %20 = add i64 %iter.i.i.sroa.5.139, 16
  %.not.i = icmp eq i16 %_43.i, 0
  br i1 %.not.i, label %_45.i.noexc, label %bb5.i.i

bb4.i.i:                                          ; preds = %bb18.i.i, %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit.bb4.i.i_crit_edge
  %_3.sroa.0.0.copyload.i.i.i.i.i.ptr = phi ptr [ %_3.sroa.0.0.copyload.i.i.i.i.i.pre.ptr, %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit.bb4.i.i_crit_edge ], [ %ctrl.i.i, %bb18.i.i ]
  %21 = sub i64 %bucket_mask.sroa.0.0.i.i, %self1.i
  store i64 %16, ptr %self, align 8, !alias.scope !31, !noalias !34
  store i64 %_26.i.i, ptr %2, align 8, !alias.scope !39, !noalias !41
  %_11.i.i.2.i.i = getelementptr inbounds nuw i8, ptr %self, i64 16
  store i64 %21, ptr %_11.i.i.2.i.i, align 8, !alias.scope !43, !noalias !45
  %_3.i.i.i = icmp eq i64 %3, 0
  br i1 %_3.i.i.i, label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit, label %bb1.i.i.i

bb1.i.i.i:                                        ; preds = %bb4.i.i
  %22 = mul i64 %3, 24
  %23 = add i64 %22, 24
  %_35.0.i.i.i.i = add i64 %22, 39
  %_35.1.i.i.i.i = icmp uge i64 %_35.0.i.i.i.i, %23
  tail call void @llvm.assume(i1 %_35.1.i.i.i.i)
  %ctrl_offset.i.i.i.i = and i64 %_35.0.i.i.i.i, -16
  %rhs5.i.i.i.i = add i64 %3, 17
  %_42.0.i.i.i.i = add i64 %rhs5.i.i.i.i, %ctrl_offset.i.i.i.i
  %_42.1.i.i.i.i = icmp uge i64 %_42.0.i.i.i.i, %ctrl_offset.i.i.i.i
  %_22.i.i.i.i = icmp ult i64 %_42.0.i.i.i.i, 9223372036854775793
  tail call void @llvm.assume(i1 %_42.1.i.i.i.i)
  tail call void @llvm.assume(i1 %_22.i.i.i.i)
  %24 = icmp eq i64 %_42.0.i.i.i.i, 0
  br i1 %24, label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit, label %bb1.i1.i.i.i

bb1.i1.i.i.i:                                     ; preds = %bb1.i.i.i
  %_18.i.i.i = sub nsw i64 0, %ctrl_offset.i.i.i.i
  %ptr.i.i.i = getelementptr inbounds i8, ptr %_3.sroa.0.0.copyload.i.i.i.i.i.ptr, i64 %_18.i.i.i
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.i.i.i, i64 noundef %_42.0.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) 16) #18, !noalias !47
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit

bb5.i.i:                                          ; preds = %_45.i.noexc, %bb1.i.preheader
  %iter.i.i.sroa.13.1.lcssa = phi i16 [ %iter.i.i.sroa.13.043, %bb1.i.preheader ], [ %_43.i, %_45.i.noexc ]
  %iter.i.i.sroa.5.1.lcssa = phi i64 [ %iter.i.i.sroa.5.045, %bb1.i.preheader ], [ %20, %_45.i.noexc ]
  %iter.i.i.sroa.0.1.lcssa = phi ptr [ %iter.i.i.sroa.0.046, %bb1.i.preheader ], [ %ptr.i, %_45.i.noexc ]
  %25 = add i16 %iter.i.i.sroa.13.1.lcssa, -1
  %26 = tail call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %iter.i.i.sroa.13.1.lcssa, i1 true)
  %_23.i = zext nneg i16 %26 to i64
  %_32.i = and i16 %25, %iter.i.i.sroa.13.1.lcssa
  %_5.i = add i64 %iter.i.i.sroa.5.1.lcssa, %_23.i
  %27 = add i64 %iter.i.i.sroa.9.044, -1
  %_18.i14 = sub nsw i64 0, %_5.i
  %28 = getelementptr inbounds [24 x i8], ptr %ctrl.i.i, i64 %_18.i14
  %29 = getelementptr inbounds i8, ptr %28, i64 -24
; call <std::hash::random::RandomState as core::hash::BuildHasher>::hash_one::<&&str>
  %_0.i.i15 = tail call fastcc noundef i64 @_RINvYNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher8hash_oneRReECsiDVE7SL2icj_4main(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(16) %0, ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(24) %29), !noalias !55
  %probe_seq.sroa.0.011.i = and i64 %_0.i.i15, %_26.i.i
  %_1812.i = getelementptr inbounds nuw i8, ptr %ptr.i.i, i64 %probe_seq.sroa.0.011.i
  %dst.sroa.0.0.copyload.i1013.i = load <16 x i8>, ptr %_1812.i, align 1, !noalias !61
  %30 = icmp slt <16 x i8> %dst.sroa.0.0.copyload.i1013.i, zeroinitializer
  %_5.i.i14.i = bitcast <16 x i1> %30 to i16
  %.not.i15.i = icmp eq i16 %_5.i.i14.i, 0
  br i1 %.not.i15.i, label %bb6.i, label %bb5.i, !prof !64

bb5.i:                                            ; preds = %bb6.i, %bb5.i.i
  %probe_seq.sroa.0.0.lcssa.i = phi i64 [ %probe_seq.sroa.0.011.i, %bb5.i.i ], [ %probe_seq.sroa.0.0.i, %bb6.i ]
  %_5.i.i.lcssa.i = phi i16 [ %_5.i.i14.i, %bb5.i.i ], [ %_5.i.i.i, %bb6.i ]
  %31 = tail call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %_5.i.i.lcssa.i, i1 true)
  %_17.i.i = zext nneg i16 %31 to i64
  %_8.i.i = add nuw nsw i64 %probe_seq.sroa.0.0.lcssa.i, %_17.i.i
  %_7.i.i = and i64 %_8.i.i, %_26.i.i
  %_8.i4.i = getelementptr inbounds nuw i8, ptr %ptr.i.i, i64 %_7.i.i
  %_12.i.i = load i8, ptr %_8.i4.i, align 1, !noalias !65, !noundef !18
  %b.i.i = icmp sgt i8 %_12.i.i, -1
  br i1 %b.i.i, label %bb2.i.i16, label %bb18.i.i, !prof !19

bb2.i.i16:                                        ; preds = %bb5.i
  %_0.i8.i.i = load <16 x i8>, ptr %ptr.i.i, align 16, !noalias !65
  %32 = icmp slt <16 x i8> %_0.i8.i.i, zeroinitializer
  %_5.i.i5.i = bitcast <16 x i1> %32 to i16
  %.not.i6.i = icmp ne i16 %_5.i.i5.i, 0
  %33 = tail call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %_5.i.i5.i, i1 true)
  %_25.i.i = zext nneg i16 %33 to i64
  tail call void @llvm.assume(i1 %.not.i6.i)
  br label %bb18.i.i

bb6.i:                                            ; preds = %bb5.i.i, %bb6.i
  %probe_seq.sroa.0.016.i = phi i64 [ %probe_seq.sroa.0.0.i, %bb6.i ], [ %probe_seq.sroa.0.011.i, %bb5.i.i ]
  %34 = phi i64 [ %35, %bb6.i ], [ 0, %bb5.i.i ]
  %35 = add i64 %34, 16
  %36 = add i64 %35, %probe_seq.sroa.0.016.i
  %probe_seq.sroa.0.0.i = and i64 %36, %_26.i.i
  %_18.i17 = getelementptr inbounds nuw i8, ptr %ptr.i.i, i64 %probe_seq.sroa.0.0.i
  %dst.sroa.0.0.copyload.i10.i = load <16 x i8>, ptr %_18.i17, align 1, !noalias !61
  %37 = icmp slt <16 x i8> %dst.sroa.0.0.copyload.i10.i, zeroinitializer
  %_5.i.i.i = bitcast <16 x i1> %37 to i16
  %.not.i.i = icmp eq i16 %_5.i.i.i, 0
  br i1 %.not.i.i, label %bb6.i, label %bb5.i, !prof !68

bb18.i.i:                                         ; preds = %bb2.i.i16, %bb5.i
  %index.sroa.0.0.i.i = phi i64 [ %_25.i.i, %bb2.i.i16 ], [ %_7.i.i, %bb5.i ]
  %_75.i.i = getelementptr inbounds nuw i8, ptr %ptr.i.i, i64 %index.sroa.0.0.i.i
  %_79.i.i = lshr i64 %_0.i.i15, 57
  %_80.i.i = trunc nuw nsw i64 %_79.i.i to i8
  %_84.i.i = add nsw i64 %index.sroa.0.0.i.i, -16
  %_83.i.i = and i64 %_84.i.i, %_26.i.i
  store i8 %_80.i.i, ptr %_75.i.i, align 1
  %38 = getelementptr i8, ptr %ptr.i.i, i64 %_83.i.i
  %_91.i.i = getelementptr i8, ptr %38, i64 16
  store i8 %_80.i.i, ptr %_91.i.i, align 1
  %.neg.i.i = mul i64 %_5.i, -24
  %39 = getelementptr i8, ptr %ctrl.i.i, i64 %.neg.i.i
  %_23.i.i = getelementptr i8, ptr %39, i64 -24
  %.neg22.i.i = mul i64 %index.sroa.0.0.i.i, -24
  %40 = getelementptr i8, ptr %ptr.i.i, i64 %.neg22.i.i
  %dst.i.i = getelementptr i8, ptr %40, i64 -24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %dst.i.i, ptr noundef nonnull align 1 dereferenceable(24) %_23.i.i, i64 24, i1 false)
  %41 = icmp eq i64 %27, 0
  br i1 %41, label %bb4.i.i, label %bb1.i.preheader

bb2.i:                                            ; preds = %bb10.i
  tail call void @llvm.experimental.noalias.scope.decl(metadata !69)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !72), !noalias !16
  %_28.not4.i.i = icmp eq i64 %_26.i, 0
  %_53.i.pre.pre.i = load ptr, ptr %self, align 8, !alias.scope !75, !noalias !16
  br i1 %_28.not4.i.i, label %_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_place.exit, label %bb5.lr.ph.i.i

bb5.lr.ph.i.i:                                    ; preds = %bb2.i
  %d9.i.i.i.i = lshr i64 %_26.i, 4
  %r2.i.i.i.i = and i64 %_26.i, 15
  %_20.not.i.i.i.i = icmp ne i64 %r2.i.i.i.i, 0
  %42 = zext i1 %_20.not.i.i.i.i to i64
  %yield_count.sroa.0.0.i.i.i.i = add nuw nsw i64 %d9.i.i.i.i, %42
  %xtraiter = and i64 %yield_count.sroa.0.0.i.i.i.i, 1
  %43 = icmp eq i64 %yield_count.sroa.0.0.i.i.i.i, 1
  br i1 %43, label %bb5.i.i18.epil.preheader, label %bb5.lr.ph.i.i.new

bb5.lr.ph.i.i.new:                                ; preds = %bb5.lr.ph.i.i
  %unroll_iter = and i64 %yield_count.sroa.0.0.i.i.i.i, 2305843009213693950
  br label %bb5.i.i18

bb6.i.i.unr-lcssa:                                ; preds = %bb5.i.i18
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %bb6.i.i, label %bb5.i.i18.epil.preheader

bb5.i.i18.epil.preheader:                         ; preds = %bb6.i.i.unr-lcssa, %bb5.lr.ph.i.i
  %iter.sroa.0.06.i.i.epil.init = phi i64 [ 0, %bb5.lr.ph.i.i ], [ %_30.i.i.1, %bb6.i.i.unr-lcssa ]
  %lcmp.mod3 = trunc i64 %yield_count.sroa.0.0.i.i.i.i to i1
  tail call void @llvm.assume(i1 %lcmp.mod3)
  %_35.i.i.epil = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %iter.sroa.0.06.i.i.epil.init
  %_0.i3.i.i.epil = load <16 x i8>, ptr %_35.i.i.epil, align 16, !noalias !76
  %_0.i.lobit.i.i.i.i.epil = ashr <16 x i8> %_0.i3.i.i.epil, splat (i8 7)
  %44 = bitcast <16 x i8> %_0.i.lobit.i.i.i.i.epil to <2 x i64>
  %_0.i1.i.i.i.epil = or <2 x i64> %44, splat (i64 -9187201950435737472)
  store <2 x i64> %_0.i1.i.i.i.epil, ptr %_35.i.i.epil, align 16, !noalias !76
  br label %bb6.i.i

bb6.i.i:                                          ; preds = %bb6.i.i.unr-lcssa, %bb5.i.i18.epil.preheader
  %._4.i.i = tail call i64 @llvm.umax.i64(i64 %_26.i, i64 16)
  %_4.i..i = tail call i64 @llvm.umin.i64(i64 %_26.i, i64 16)
  %_54.i.i = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %._4.i.i
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %_54.i.i, ptr nonnull align 1 %_53.i.pre.pre.i, i64 %_4.i..i, i1 false), !noalias !76
  br label %bb15.i

bb5.i.i18:                                        ; preds = %bb5.i.i18, %bb5.lr.ph.i.i.new
  %iter.sroa.0.06.i.i = phi i64 [ 0, %bb5.lr.ph.i.i.new ], [ %_30.i.i.1, %bb5.i.i18 ]
  %niter = phi i64 [ 0, %bb5.lr.ph.i.i.new ], [ %niter.next.1, %bb5.i.i18 ]
  %_35.i.i = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %iter.sroa.0.06.i.i
  %_0.i3.i.i = load <16 x i8>, ptr %_35.i.i, align 16, !noalias !76
  %_0.i.lobit.i.i.i.i = ashr <16 x i8> %_0.i3.i.i, splat (i8 7)
  %45 = bitcast <16 x i8> %_0.i.lobit.i.i.i.i to <2 x i64>
  %_0.i1.i.i.i = or <2 x i64> %45, splat (i64 -9187201950435737472)
  store <2 x i64> %_0.i1.i.i.i, ptr %_35.i.i, align 16, !noalias !76
  %_30.i.i.1 = add i64 %iter.sroa.0.06.i.i, 32
  %46 = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %iter.sroa.0.06.i.i
  %_35.i.i.1 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %_0.i3.i.i.1 = load <16 x i8>, ptr %_35.i.i.1, align 16, !noalias !76
  %_0.i.lobit.i.i.i.i.1 = ashr <16 x i8> %_0.i3.i.i.1, splat (i8 7)
  %47 = bitcast <16 x i8> %_0.i.lobit.i.i.i.i.1 to <2 x i64>
  %_0.i1.i.i.i.1 = or <2 x i64> %47, splat (i64 -9187201950435737472)
  store <2 x i64> %_0.i1.i.i.i.1, ptr %_35.i.i.1, align 16, !noalias !76
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1 = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %bb6.i.i.unr-lcssa, label %bb5.i.i18

bb15.i:                                           ; preds = %bb12.i19, %bb6.i.i
  %iter.sroa.0.027.i = phi i64 [ 0, %bb6.i.i ], [ %_64.i, %bb12.i19 ]
  %_64.i = add nuw i64 %iter.sroa.0.027.i, 1
  %_67.i = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %iter.sroa.0.027.i
  %_71.i = load i8, ptr %_67.i, align 1, !noalias !77, !noundef !18
  %_70.not.i = icmp eq i8 %_71.i, -128
  br i1 %_70.not.i, label %bb5.i21, label %bb12.i19

bb5.i21:                                          ; preds = %bb15.i
  %_73.neg.i = mul i64 %_64.i, -24
  %i_p.i = getelementptr inbounds i8, ptr %_53.i.pre.pre.i, i64 %_73.neg.i
  %_18.i.i = sub nsw i64 0, %iter.sroa.0.027.i
  %48 = getelementptr inbounds [24 x i8], ptr %_53.i.pre.pre.i, i64 %_18.i.i
  %49 = getelementptr inbounds i8, ptr %48, i64 -24
  %_11.i.i.1.i = getelementptr inbounds nuw i8, ptr %i_p.i, i64 8
  %_11.i.i.2.i = getelementptr inbounds nuw i8, ptr %i_p.i, i64 16
  br label %bb7.i

bb7.i:                                            ; preds = %bb3.i.i.preheader.i, %bb5.i21
; call <std::hash::random::RandomState as core::hash::BuildHasher>::hash_one::<&&str>
  %_0.i.i.i = tail call fastcc noundef i64 @_RINvYNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher8hash_oneRReECsiDVE7SL2icj_4main(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(16) %0, ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(24) %49), !noalias !78
  %probe_seq.sroa.0.011.i.i = and i64 %_0.i.i.i, %3
  %_1812.i.i = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %probe_seq.sroa.0.011.i.i
  %dst.sroa.0.0.copyload.i1013.i.i = load <16 x i8>, ptr %_1812.i.i, align 1, !noalias !84
  %50 = icmp slt <16 x i8> %dst.sroa.0.0.copyload.i1013.i.i, zeroinitializer
  %_5.i.i14.i.i = bitcast <16 x i1> %50 to i16
  %.not.i15.i.i = icmp eq i16 %_5.i.i14.i.i, 0
  br i1 %.not.i15.i.i, label %bb6.i21.i, label %bb5.i20.i, !prof !64

bb5.i20.i:                                        ; preds = %bb6.i21.i, %bb7.i
  %probe_seq.sroa.0.0.lcssa.i.i = phi i64 [ %probe_seq.sroa.0.011.i.i, %bb7.i ], [ %probe_seq.sroa.0.0.i.i, %bb6.i21.i ]
  %_5.i.i.lcssa.i.i = phi i16 [ %_5.i.i14.i.i, %bb7.i ], [ %_5.i.i.i.i, %bb6.i21.i ]
  %51 = tail call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %_5.i.i.lcssa.i.i, i1 true)
  %_17.i.i.i = zext nneg i16 %51 to i64
  %_8.i.i.i = add i64 %probe_seq.sroa.0.0.lcssa.i.i, %_17.i.i.i
  %_7.i.i.i = and i64 %_8.i.i.i, %3
  %_8.i4.i.i = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %_7.i.i.i
  %_12.i.i.i = load i8, ptr %_8.i4.i.i, align 1, !noalias !87, !noundef !18
  %b.i.i.i = icmp sgt i8 %_12.i.i.i, -1
  br i1 %b.i.i.i, label %bb2.i.i.i, label %bb8.i23, !prof !19

bb2.i.i.i:                                        ; preds = %bb5.i20.i
  %_0.i8.i.i.i = load <16 x i8>, ptr %_53.i.pre.pre.i, align 16, !noalias !87
  %52 = icmp slt <16 x i8> %_0.i8.i.i.i, zeroinitializer
  %_5.i.i5.i.i = bitcast <16 x i1> %52 to i16
  %.not.i6.i.i = icmp ne i16 %_5.i.i5.i.i, 0
  %53 = tail call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %_5.i.i5.i.i, i1 true)
  %_25.i.i.i = zext nneg i16 %53 to i64
  tail call void @llvm.assume(i1 %.not.i6.i.i), !noalias !16
  br label %bb8.i23

bb6.i21.i:                                        ; preds = %bb7.i, %bb6.i21.i
  %probe_seq.sroa.0.016.i.i = phi i64 [ %probe_seq.sroa.0.0.i.i, %bb6.i21.i ], [ %probe_seq.sroa.0.011.i.i, %bb7.i ]
  %54 = phi i64 [ %55, %bb6.i21.i ], [ 0, %bb7.i ]
  %55 = add i64 %54, 16
  %56 = add i64 %55, %probe_seq.sroa.0.016.i.i
  %probe_seq.sroa.0.0.i.i = and i64 %56, %3
  %_18.i22.i = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %probe_seq.sroa.0.0.i.i
  %dst.sroa.0.0.copyload.i10.i.i = load <16 x i8>, ptr %_18.i22.i, align 1, !noalias !84
  %57 = icmp slt <16 x i8> %dst.sroa.0.0.copyload.i10.i.i, zeroinitializer
  %_5.i.i.i.i = bitcast <16 x i1> %57 to i16
  %.not.i.i.i = icmp eq i16 %_5.i.i.i.i, 0
  br i1 %.not.i.i.i, label %bb6.i21.i, label %bb5.i20.i, !prof !68

bb8.i23:                                          ; preds = %bb2.i.i.i, %bb5.i20.i
  %index.sroa.0.0.i.i.i = phi i64 [ %_25.i.i.i, %bb2.i.i.i ], [ %_7.i.i.i, %bb5.i20.i ]
  %_84.i = sub i64 %iter.sroa.0.027.i, %probe_seq.sroa.0.011.i.i
  %_87.i = sub i64 %index.sroa.0.0.i.i.i, %probe_seq.sroa.0.011.i.i
  %_8319.i = xor i64 %_87.i, %_84.i
  %b.unshifted.i = and i64 %_8319.i, %3
  %b.i = icmp ult i64 %b.unshifted.i, 16
  br i1 %b.i, label %bb17.i, label %bb18.i, !prof !90

bb18.i:                                           ; preds = %bb8.i23
  %.neg.i = mul i64 %index.sroa.0.0.i.i.i, -24
  %58 = getelementptr i8, ptr %_53.i.pre.pre.i, i64 %.neg.i
  %new_i_p.i = getelementptr i8, ptr %58, i64 -24
  %_113.i = getelementptr inbounds nuw i8, ptr %_53.i.pre.pre.i, i64 %index.sroa.0.0.i.i.i
  %prev_ctrl.i = load i8, ptr %_113.i, align 1, !noalias !77, !noundef !18
  %_117.i = lshr i64 %_0.i.i.i, 57
  %_118.i = trunc nuw nsw i64 %_117.i to i8
  %_122.i = add i64 %index.sroa.0.0.i.i.i, -16
  %_121.i = and i64 %_122.i, %3
  store i8 %_118.i, ptr %_113.i, align 1, !noalias !77
  %59 = getelementptr i8, ptr %_53.i.pre.pre.i, i64 %_121.i
  %_129.i = getelementptr i8, ptr %59, i64 16
  store i8 %_118.i, ptr %_129.i, align 1, !noalias !77
  %_32.i24 = icmp eq i8 %prev_ctrl.i, -1
  br i1 %_32.i24, label %bb9.i25, label %bb3.i.i.preheader.i

bb3.i.i.preheader.i:                              ; preds = %bb18.i
  tail call void @llvm.experimental.noalias.scope.decl(metadata !91), !noalias !16
  tail call void @llvm.experimental.noalias.scope.decl(metadata !94), !noalias !16
  %_3.sroa.0.0.copyload.i.i.i.i = load i64, ptr %i_p.i, align 1, !alias.scope !91, !noalias !96
  %_4.sroa.0.0.copyload.i.i.i.i = load i64, ptr %new_i_p.i, align 1, !alias.scope !94, !noalias !97
  store i64 %_4.sroa.0.0.copyload.i.i.i.i, ptr %i_p.i, align 1, !alias.scope !91, !noalias !96
  store i64 %_3.sroa.0.0.copyload.i.i.i.i, ptr %new_i_p.i, align 1, !alias.scope !94, !noalias !97
  %_13.i.i.1.i = getelementptr i8, ptr %58, i64 -16
  tail call void @llvm.experimental.noalias.scope.decl(metadata !98), !noalias !16
  tail call void @llvm.experimental.noalias.scope.decl(metadata !100), !noalias !16
  %_3.sroa.0.0.copyload.i.i.i.1.i = load i64, ptr %_11.i.i.1.i, align 1, !alias.scope !98, !noalias !102
  %_4.sroa.0.0.copyload.i.i.i.1.i = load i64, ptr %_13.i.i.1.i, align 1, !alias.scope !100, !noalias !103
  store i64 %_4.sroa.0.0.copyload.i.i.i.1.i, ptr %_11.i.i.1.i, align 1, !alias.scope !98, !noalias !102
  store i64 %_3.sroa.0.0.copyload.i.i.i.1.i, ptr %_13.i.i.1.i, align 1, !alias.scope !100, !noalias !103
  %_13.i.i.2.i = getelementptr i8, ptr %58, i64 -8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !104), !noalias !16
  tail call void @llvm.experimental.noalias.scope.decl(metadata !106), !noalias !16
  %_3.sroa.0.0.copyload.i.i.i.2.i = load i64, ptr %_11.i.i.2.i, align 1, !alias.scope !104, !noalias !108
  %_4.sroa.0.0.copyload.i.i.i.2.i = load i64, ptr %_13.i.i.2.i, align 1, !alias.scope !106, !noalias !109
  store i64 %_4.sroa.0.0.copyload.i.i.i.2.i, ptr %_11.i.i.2.i, align 1, !alias.scope !104, !noalias !108
  store i64 %_3.sroa.0.0.copyload.i.i.i.2.i, ptr %_13.i.i.2.i, align 1, !alias.scope !106, !noalias !109
  br label %bb7.i

bb17.i:                                           ; preds = %bb8.i23
  %_91.i = lshr i64 %_0.i.i.i, 57
  %_92.i = trunc nuw nsw i64 %_91.i to i8
  %_96.i = add i64 %iter.sroa.0.027.i, -16
  %_95.i = and i64 %_96.i, %3
  store i8 %_92.i, ptr %_67.i, align 1, !noalias !77
  %60 = getelementptr i8, ptr %_53.i.pre.pre.i, i64 %_95.i
  %_103.i = getelementptr i8, ptr %60, i64 16
  store i8 %_92.i, ptr %_103.i, align 1, !noalias !77
  br label %bb12.i19

bb9.i25:                                          ; preds = %bb18.i
  %_135.i = add i64 %iter.sroa.0.027.i, -16
  %_134.i = and i64 %_135.i, %3
  store i8 -1, ptr %_67.i, align 1, !noalias !77
  %61 = getelementptr i8, ptr %_53.i.pre.pre.i, i64 %_134.i
  %_142.i = getelementptr i8, ptr %61, i64 16
  store i8 -1, ptr %_142.i, align 1, !noalias !77
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %new_i_p.i, ptr noundef nonnull align 1 dereferenceable(24) %i_p.i, i64 24, i1 false), !noalias !77
  br label %bb12.i19

bb12.i19:                                         ; preds = %bb9.i25, %bb17.i, %bb15.i
  %exitcond.not.i = icmp eq i64 %iter.sroa.0.027.i, %3
  br i1 %exitcond.not.i, label %_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_place.exit, label %bb15.i

_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_place.exit: ; preds = %bb12.i19, %bb2.i
  %62 = getelementptr inbounds nuw i8, ptr %self, i64 16
  %63 = sub i64 %full_capacity.sroa.0.0.i, %self1.i
  store i64 %63, ptr %62, align 8, !alias.scope !69, !noalias !16
  br label %_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit

_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main.exit: ; preds = %bb1.i1.i.i.i, %bb1.i.i.i, %bb4.i.i, %bb11.i.i, %bb8.i, %_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_place.exit
  %_0.sroa.0.0.i = phi i64 [ %_8.0.i, %bb8.i ], [ -1, %_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_place.exit ], [ %self3.i.i.sroa.7.033, %bb11.i.i ], [ -1, %bb4.i.i ], [ -1, %bb1.i.i.i ], [ -1, %bb1.i1.i.i.i ]
  ret i64 %_0.sroa.0.0.i
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden noundef i64 @_RINvNtCs6dJFaLZZr4u_3std2rt10lang_startuECsiDVE7SL2icj_4main(ptr noundef nonnull %main, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe) unnamed_addr #1 !guid !110 {
start:
  %_7 = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_7)
  store ptr %main, ptr %_7, align 8
; call std::rt::lang_start_internal
  %_0 = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.4, i64 noundef %argc, ptr noundef %argv, i8 noundef %sigpipe)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7)
  ret i64 %_0
}

; core::ptr::drop_glue::<std::collections::hash::map::HashMap<&str, u32>>
; Function Attrs: nounwind nonlazybind uwtable
define internal fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(48) %_1) unnamed_addr #2 !guid !111 {
start:
  tail call void @llvm.experimental.noalias.scope.decl(metadata !112)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !115)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !118)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !121)
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 8
  %_6.i.i.i.i = load i64, ptr %0, align 8, !alias.scope !124, !noundef !18
  %_4.i.i.i.i = icmp eq i64 %_6.i.i.i.i, 0
  br i1 %_4.i.i.i.i, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main.exit, label %bb1.i.i.i.i

bb1.i.i.i.i:                                      ; preds = %start
  %1 = mul i64 %_6.i.i.i.i, 24
  %_35.1.i.i.i.i.i = icmp slt i64 %_6.i.i.i.i, 768614336404564650
  tail call void @llvm.assume(i1 %_35.1.i.i.i.i.i)
  %2 = and i64 %1, -16
  %ctrl_offset.i.i.i.i.i = add i64 %2, 32
  %rhs5.i.i.i.i.i = add nsw i64 %_6.i.i.i.i, 17
  %_42.0.i.i.i.i.i = add i64 %rhs5.i.i.i.i.i, %ctrl_offset.i.i.i.i.i
  %_42.1.i.i.i.i.i = icmp uge i64 %_42.0.i.i.i.i.i, %ctrl_offset.i.i.i.i.i
  %_22.i.i.i.i.i = icmp ult i64 %_42.0.i.i.i.i.i, 9223372036854775793
  tail call void @llvm.assume(i1 %_42.1.i.i.i.i.i)
  tail call void @llvm.assume(i1 %_22.i.i.i.i.i)
  %3 = icmp eq i64 %_42.0.i.i.i.i.i, 0
  br i1 %3, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main.exit, label %bb1.i2.i.i.i.i

bb1.i2.i.i.i.i:                                   ; preds = %bb1.i.i.i.i
  %self1.i.i.i.i = load ptr, ptr %_1, align 8, !alias.scope !124, !nonnull !18, !noundef !18
  %_18.i.i.i.i = sub i64 -32, %2
  %ptr.i.i.i.i = getelementptr inbounds i8, ptr %self1.i.i.i.i, i64 %_18.i.i.i.i
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.i.i.i.i, i64 noundef %_42.0.i.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) 16) #18, !noalias !124
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main.exit

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main.exit: ; preds = %start, %bb1.i.i.i.i, %bb1.i2.i.i.i.i
  ret void
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiDVE7SL2icj_4main(ptr nofree noundef nonnull readonly captures(none) %f) unnamed_addr #3 !guid !125 {
start:
  tail call void %f(), !inline_history !126
  tail call void asm sideeffect "", "~{memory}"() #18, !srcloc !127
  ret void
}

; <std::hash::random::RandomState as core::hash::BuildHasher>::hash_one::<&&str>
; Function Attrs: nofree norecurse nosync nounwind nonlazybind memory(readwrite, target_mem: none) uwtable
define internal fastcc noundef i64 @_RINvYNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher8hash_oneRReECsiDVE7SL2icj_4main(ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(16) %self, ptr noalias nofree noundef nonnull readonly align 8 captures(none) dereferenceable(16) %0) unnamed_addr #4 personality ptr @rust_eh_personality !guid !128 {
start:
  %_8.i.i.i.i.i = alloca [1 x i8], align 1
  %hasher = alloca [72 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %hasher)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !129)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !132)
  %key0.i = load i64, ptr %self, align 8, !alias.scope !132, !noalias !129, !noundef !18
  %1 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %key1.i = load i64, ptr %1, align 8, !alias.scope !132, !noalias !129, !noundef !18
  %2 = xor i64 %key0.i, 8317987319222330741
  %3 = xor i64 %key1.i, 7237128888997146477
  %4 = xor i64 %key0.i, 7816392313619706465
  %5 = xor i64 %key1.i, 8387220255154660723
  store i64 %2, ptr %hasher, align 8, !alias.scope !129, !noalias !132
  %_2.sroa.4.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %hasher, i64 8
  store i64 %4, ptr %_2.sroa.4.0._0.sroa_idx.i, align 8, !alias.scope !129, !noalias !132
  %_2.sroa.5.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %hasher, i64 16
  store i64 %3, ptr %_2.sroa.5.0._0.sroa_idx.i, align 8, !alias.scope !129, !noalias !132
  %_2.sroa.6.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %hasher, i64 24
  store i64 %5, ptr %_2.sroa.6.0._0.sroa_idx.i, align 8, !alias.scope !129, !noalias !132
  %_2.sroa.7.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %hasher, i64 32
  store i64 %key0.i, ptr %_2.sroa.7.0._0.sroa_idx.i, align 8, !alias.scope !129, !noalias !132
  %_2.sroa.8.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %hasher, i64 40
  store i64 %key1.i, ptr %_2.sroa.8.0._0.sroa_idx.i, align 8, !alias.scope !129, !noalias !132
  %_2.sroa.9.0._0.sroa_idx.i = getelementptr inbounds nuw i8, ptr %hasher, i64 48
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %_2.sroa.9.0._0.sroa_idx.i, i8 0, i64 24, i1 false), !alias.scope !129, !noalias !132
  tail call void @llvm.experimental.noalias.scope.decl(metadata !134)
  %_4.0.i.i = load ptr, ptr %0, align 8, !alias.scope !134, !noalias !137, !nonnull !18, !noundef !18
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %_4.1.i.i = load i64, ptr %6, align 8, !alias.scope !134, !noalias !137, !noundef !18
; call <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write
  call fastcc void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher5writeCsiDVE7SL2icj_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(72) %hasher, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %_4.0.i.i, i64 noundef %_4.1.i.i), !noalias !142
  call void @llvm.lifetime.start.p0(ptr nonnull %_8.i.i.i.i.i), !noalias !143
  store i8 -1, ptr %_8.i.i.i.i.i, align 1, !noalias !143
; call <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write
  call fastcc void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher5writeCsiDVE7SL2icj_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(72) %hasher, ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %_8.i.i.i.i.i, i64 noundef 1), !noalias !153
  call void @llvm.lifetime.end.p0(ptr nonnull %_8.i.i.i.i.i), !noalias !143
  %state.sroa.0.0.copyload.i.i = load i64, ptr %hasher, align 8, !alias.scope !154
  %state.sroa.10.0.copyload.i.i = load i64, ptr %_2.sroa.4.0._0.sroa_idx.i, align 8, !alias.scope !154
  %state.sroa.17.0.copyload.i.i = load i64, ptr %_2.sroa.5.0._0.sroa_idx.i, align 8, !alias.scope !154
  %state.sroa.22.0.copyload.i.i = load i64, ptr %_2.sroa.6.0._0.sroa_idx.i, align 8, !alias.scope !154
  %_7.i.i = load i64, ptr %_2.sroa.9.0._0.sroa_idx.i, align 8, !alias.scope !154, !noundef !18
  %_5.i.i = shl i64 %_7.i.i, 56
  %7 = getelementptr inbounds nuw i8, ptr %hasher, i64 56
  %_8.i.i = load i64, ptr %7, align 8, !alias.scope !154, !noundef !18
  %b.i.i = or i64 %_5.i.i, %_8.i.i
  %8 = xor i64 %b.i.i, %state.sroa.22.0.copyload.i.i
  %_2.i.i.i = add i64 %state.sroa.17.0.copyload.i.i, %state.sroa.0.0.copyload.i.i
  %_5.i.i.i = add i64 %8, %state.sroa.10.0.copyload.i.i
  %_0.i.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %state.sroa.17.0.copyload.i.i, i64 %state.sroa.17.0.copyload.i.i, i64 13)
  %9 = xor i64 %_0.i.i.i.i, %_2.i.i.i
  %_0.i13.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %8, i64 %8, i64 16)
  %10 = xor i64 %_0.i13.i.i.i, %_5.i.i.i
  %_0.i14.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %_2.i.i.i, i64 %_2.i.i.i, i64 32)
  %_16.i.i.i = add i64 %_5.i.i.i, %9
  %_19.i.i.i = add i64 %10, %_0.i14.i.i.i
  %_0.i15.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %9, i64 %9, i64 17)
  %11 = xor i64 %_16.i.i.i, %_0.i15.i.i.i
  %_0.i16.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %10, i64 %10, i64 21)
  %12 = xor i64 %_0.i16.i.i.i, %_19.i.i.i
  %_0.i17.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %_16.i.i.i, i64 %_16.i.i.i, i64 32)
  %13 = xor i64 %_19.i.i.i, %b.i.i
  %14 = xor i64 %_0.i17.i.i.i, 255
  %_2.i3.i.i = add i64 %13, %11
  %_5.i6.i.i = add i64 %12, %14
  %_0.i.i7.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %11, i64 %11, i64 13)
  %15 = xor i64 %_2.i3.i.i, %_0.i.i7.i.i
  %_0.i41.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %12, i64 %12, i64 16)
  %16 = xor i64 %_0.i41.i.i.i, %_5.i6.i.i
  %_0.i42.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %_2.i3.i.i, i64 %_2.i3.i.i, i64 32)
  %_16.i8.i.i = add i64 %15, %_5.i6.i.i
  %_19.i9.i.i = add i64 %16, %_0.i42.i.i.i
  %_0.i43.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %15, i64 %15, i64 17)
  %17 = xor i64 %_16.i8.i.i, %_0.i43.i.i.i
  %_0.i44.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %16, i64 %16, i64 21)
  %18 = xor i64 %_0.i44.i.i.i, %_19.i9.i.i
  %_0.i45.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %_16.i8.i.i, i64 %_16.i8.i.i, i64 32)
  %_30.i.i.i = add i64 %17, %_19.i9.i.i
  %_33.i.i.i = add i64 %18, %_0.i45.i.i.i
  %_0.i46.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %17, i64 %17, i64 13)
  %19 = xor i64 %_0.i46.i.i.i, %_30.i.i.i
  %_0.i47.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %18, i64 %18, i64 16)
  %20 = xor i64 %_0.i47.i.i.i, %_33.i.i.i
  %_0.i48.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %_30.i.i.i, i64 %_30.i.i.i, i64 32)
  %_44.i.i.i = add i64 %19, %_33.i.i.i
  %_47.i.i.i = add i64 %20, %_0.i48.i.i.i
  %_0.i49.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %19, i64 %19, i64 17)
  %21 = xor i64 %_0.i49.i.i.i, %_44.i.i.i
  %_0.i50.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %20, i64 %20, i64 21)
  %22 = xor i64 %_0.i50.i.i.i, %_47.i.i.i
  %_0.i51.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %_44.i.i.i, i64 %_44.i.i.i, i64 32)
  %_58.i.i.i = add i64 %21, %_47.i.i.i
  %_61.i.i.i = add i64 %22, %_0.i51.i.i.i
  %_0.i52.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %21, i64 %21, i64 13)
  %23 = xor i64 %_0.i52.i.i.i, %_58.i.i.i
  %_0.i53.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %22, i64 %22, i64 16)
  %24 = xor i64 %_0.i53.i.i.i, %_61.i.i.i
  %_72.i.i.i = add i64 %23, %_61.i.i.i
  %_0.i55.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %23, i64 %23, i64 17)
  %_0.i56.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %24, i64 %24, i64 21)
  %_0.i57.i.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %_72.i.i.i, i64 %_72.i.i.i, i64 32)
  %25 = xor i64 %_0.i56.i.i.i, %_0.i55.i.i.i
  %26 = xor i64 %25, %_0.i57.i.i.i
  %_0.i.i = xor i64 %26, %_72.i.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %hasher)
  ret i64 %_0.i.i
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiDVE7SL2icj_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %_1) unnamed_addr #5 !guid !159 {
start:
  %_4 = load ptr, ptr %_1, align 8, !nonnull !18, !noundef !18
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiDVE7SL2icj_4main(ptr noundef nonnull %_4)
  ret i32 0
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal noundef i32 @_RNSNvYNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceuE9call_once6vtableCsiDVE7SL2icj_4main(ptr nofree noundef readonly captures(none) %_1) unnamed_addr #5 personality ptr @rust_eh_personality !guid !160 {
start:
  %0 = load ptr, ptr %_1, align 8, !nonnull !18, !noundef !18
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  tail call fastcc void @_RINvNtNtCs6dJFaLZZr4u_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECsiDVE7SL2icj_4main(ptr noundef nonnull readonly %0), !noalias !161
  ret i32 0
}

; main::main
; Function Attrs: cold nonlazybind uwtable
define hidden void @_RNvCsiDVE7SL2icj_4main4main() unnamed_addr #6 personality ptr @rust_eh_personality !guid !164 {
start:
  %k.i = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %m = alloca [48 x i8], align 8
  %b = alloca [4 x i8], align 4
  %a = alloca [4 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %a)
  store i32 3, ptr %a, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %a) #18, !srcloc !127
  call void @llvm.lifetime.start.p0(ptr nonnull %b)
  store i32 7, ptr %b, align 4
  call void asm sideeffect "", "r,~{memory}"(ptr nonnull %b) #18, !srcloc !127
  call void @llvm.lifetime.start.p0(ptr nonnull %m)
  %_3.i.i.i.i = call align 8 ptr @llvm.threadlocal.address.p0(ptr @_RNvNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBa_11RandomState3new4KEYS0s_023___RUST_STD_INTERNAL_VAL)
  %_12.i.i.i.i.i = getelementptr inbounds nuw i8, ptr %_3.i.i.i.i, i64 16
  %0 = load i8, ptr %_12.i.i.i.i.i, align 8, !range !165, !noalias !166, !noundef !18
  %_4.i.i.i.i.i = trunc nuw i8 %0 to i1
  br i1 %_4.i.i.i.i.i, label %start._RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsiDVE7SL2icj_4main.exit_crit_edge.i.i, label %_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main.exit.i.i, !prof !90

start._RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsiDVE7SL2icj_4main.exit_crit_edge.i.i: ; preds = %start
  %_9.i.pre.i.i = load i64, ptr %_3.i.i.i.i, align 8, !noalias !175
  %.phi.trans.insert.i.i = getelementptr inbounds nuw i8, ptr %_3.i.i.i.i, i64 8
  %_10.i.pre.i.i = load i64, ptr %.phi.trans.insert.i.i, align 8, !noalias !175
  br label %bb6.i.i.i

_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main.exit.i.i: ; preds = %start
; call std::sys::random::linux::hashmap_random_keys
  %1 = call { i64, i64 } @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys6random5linux19hashmap_random_keys(), !noalias !176
  %2 = extractvalue { i64, i64 } %1, 0
  %3 = extractvalue { i64, i64 } %1, 1
  %4 = getelementptr inbounds nuw i8, ptr %_3.i.i.i.i, i64 8
  store i64 %3, ptr %4, align 8, !noalias !176
  store i8 1, ptr %_12.i.i.i.i.i, align 8, !noalias !176
  br label %bb6.i.i.i

cleanup:                                          ; preds = %bb6.i.i.i, %bb9
  %5 = landingpad { ptr, i32 }
          cleanup
; call core::ptr::drop_glue::<std::collections::hash::map::HashMap<&str, u32>>
  call fastcc void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main(ptr noalias nofree noundef align 8 dereferenceable(48) %m) #19
  resume { ptr, i32 } %5

bb6.i.i.i:                                        ; preds = %_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main.exit.i.i, %start._RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsiDVE7SL2icj_4main.exit_crit_edge.i.i
  %_12.1.pre-phi = phi i64 [ %_10.i.pre.i.i, %start._RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsiDVE7SL2icj_4main.exit_crit_edge.i.i ], [ %3, %_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main.exit.i.i ]
  %_9.i.i.i = phi i64 [ %_9.i.pre.i.i, %start._RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsiDVE7SL2icj_4main.exit_crit_edge.i.i ], [ %2, %_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main.exit.i.i ]
  %_4.i.i.i = add i64 %_9.i.i.i, 1
  store i64 %_4.i.i.i, ptr %_3.i.i.i.i, align 8, !noalias !175
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %m, ptr noundef nonnull align 8 dereferenceable(32) @anon.3ef087a2e25e11c240944b168c06c4ee.0, i64 32, i1 false)
  %_13.sroa.4.0.m.sroa_idx = getelementptr inbounds nuw i8, ptr %m, i64 32
  store i64 %_9.i.i.i, ptr %_13.sroa.4.0.m.sroa_idx, align 8
  %_13.sroa.5.0.m.sroa_idx = getelementptr inbounds nuw i8, ptr %m, i64 40
  store i64 %_12.1.pre-phi, ptr %_13.sroa.5.0.m.sroa_idx, align 8
  %6 = load i32, ptr %a, align 4, !noundef !18
  %7 = load i32, ptr %b, align 4, !noundef !18
  %_5 = call noundef i32 @biggest(i32 noundef %6, i32 noundef %7)
  call void @llvm.experimental.noalias.scope.decl(metadata !179)
  call void @llvm.lifetime.start.p0(ptr nonnull %k.i)
  store ptr @alloc_50229b0cc34f32bc323706c1c8e47205, ptr %k.i, align 8, !noalias !179
  %8 = getelementptr inbounds nuw i8, ptr %k.i, i64 8
  store i64 6, ptr %8, align 8, !noalias !179
; call <std::hash::random::RandomState as core::hash::BuildHasher>::hash_one::<&&str>
  %hash.i = call fastcc noundef i64 @_RINvYNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher8hash_oneRReECsiDVE7SL2icj_4main(ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(16) %_13.sroa.4.0.m.sroa_idx, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(16) %k.i)
  call void @llvm.experimental.noalias.scope.decl(metadata !182)
  %9 = getelementptr inbounds nuw i8, ptr %m, i64 16
; invoke <hashbrown::raw::RawTable<(&str, u32)>>::reserve_rehash::<hashbrown::map::make_hasher<&str, u32, std::hash::random::RandomState>::{closure#0}>
  %10 = invoke fastcc i64 @_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE14reserve_rehashNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main(ptr noalias nofree noundef nonnull align 8 dereferenceable(48) %m, ptr noalias nofree noundef nonnull readonly align 8 captures(address, read_provenance) dereferenceable(16) %_13.sroa.4.0.m.sroa_idx)
          to label %_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main.exit.i.i unwind label %cleanup

_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main.exit.i.i: ; preds = %bb6.i.i.i
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %m, i64 8
  %_35.i.i.i.pre = load i64, ptr %.phi.trans.insert, align 8, !alias.scope !185, !noalias !188
  %_38.i.i.i.pre = load ptr, ptr %m, align 8, !alias.scope !185, !noalias !188
  call void @llvm.experimental.noalias.scope.decl(metadata !191)
  %_30.i.i.i = lshr i64 %hash.i, 57
  %tag_hash.i.i.i = trunc nuw nsw i64 %_30.i.i.i to i8
  %11 = getelementptr inbounds nuw i8, ptr %m, i64 8
  %12 = insertelement <16 x i8> poison, i8 %tag_hash.i.i.i, i64 0
  %_0.i.i.i.i.i = shufflevector <16 x i8> %12, <16 x i8> poison, <16 x i32> zeroinitializer
  br label %bb1.i.i.i

bb1.i.i.i:                                        ; preds = %bb9.i.i.i, %_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main.exit.i.i
  %hash.pn.i.i.i = phi i64 [ %hash.i, %_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main.exit.i.i ], [ %35, %bb9.i.i.i ]
  %insert_index.sroa.4.0.i.i.i = phi i64 [ undef, %_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main.exit.i.i ], [ %insert_index.sroa.4.133.i.i.i, %bb9.i.i.i ]
  %insert_index.sroa.0.0.i.i.i = phi i64 [ 0, %_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main.exit.i.i ], [ %insert_index.sroa.0.135.i.i.i, %bb9.i.i.i ]
  %13 = phi i64 [ 0, %_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE7reserveNCINvNtB8_3map11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main.exit.i.i ], [ %34, %bb9.i.i.i ]
  %probe_seq.sroa.0.0.i.i.i = and i64 %hash.pn.i.i.i, %_35.i.i.i.pre
  %_36.i.i.i = getelementptr inbounds nuw i8, ptr %_38.i.i.i.pre, i64 %probe_seq.sroa.0.0.i.i.i
  %dst.sroa.0.0.copyload.i40.i.i.i = load <16 x i8>, ptr %_36.i.i.i, align 1, !noalias !192
  %14 = icmp eq <16 x i8> %dst.sroa.0.0.copyload.i40.i.i.i, %_0.i.i.i.i.i
  %_5.i.i.i.i = bitcast <16 x i1> %14 to i16
  %.not42.i.i.i = icmp eq i16 %_5.i.i.i.i, 0
  br i1 %.not42.i.i.i, label %bb16.i.i.i, label %bb15.i.i.i

bb15.i.i.i:                                       ; preds = %bb1.i.i.i, %bb19.i.i.i
  %iter.sroa.0.043.i.i.i = phi i16 [ %_61.i.i.i, %bb19.i.i.i ], [ %_5.i.i.i.i, %bb1.i.i.i ]
  %15 = call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %iter.sroa.0.043.i.i.i, i1 true)
  %_52.i.i.i = zext nneg i16 %15 to i64
  %_14.i.i.i = add i64 %probe_seq.sroa.0.0.i.i.i, %_52.i.i.i
  %index6.i.i.i = and i64 %_14.i.i.i, %_35.i.i.i.pre
  %_18.i.i.i.i = sub nsw i64 0, %index6.i.i.i
  %16 = getelementptr inbounds [24 x i8], ptr %_38.i.i.i.pre, i64 %_18.i.i.i.i
  call void @llvm.experimental.noalias.scope.decl(metadata !193)
  call void @llvm.experimental.noalias.scope.decl(metadata !196)
  call void @llvm.experimental.noalias.scope.decl(metadata !199)
  %17 = getelementptr inbounds i8, ptr %16, i64 -16
  %_4.1.i.i.i.i.i.i.i = load i64, ptr %17, align 8, !alias.scope !202, !noalias !203, !noundef !18
  %_8.i.i.i.i.i.i.i.i = icmp eq i64 %_4.1.i.i.i.i.i.i.i, 6
  br i1 %_8.i.i.i.i.i.i.i.i, label %_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main.exit.i.i.i, label %bb19.i.i.i, !prof !209

_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main.exit.i.i.i: ; preds = %bb15.i.i.i
  %18 = getelementptr inbounds i8, ptr %16, i64 -24
  %_4.0.i.i.i.i.i.i.i = load ptr, ptr %18, align 8, !alias.scope !202, !noalias !203, !nonnull !18, !noundef !18
  %19 = load i32, ptr %_4.0.i.i.i.i.i.i.i, align 1
  %20 = xor i32 1970496882, %19
  %21 = getelementptr i8, ptr %_4.0.i.i.i.i.i.i.i, i64 4
  %22 = load i16, ptr %21, align 1
  %23 = zext i16 %22 to i32
  %24 = xor i32 29804, %23
  %25 = or i32 %20, %24
  %26 = icmp ne i32 %25, 0
  %27 = zext i1 %26 to i32
  %28 = icmp eq i32 %27, 0
  br i1 %28, label %bb9, label %bb19.i.i.i, !prof !210

bb16.i.i.i:                                       ; preds = %bb19.i.i.i, %bb1.i.i.i
  %_67.not.i.i.i = icmp eq i64 %insert_index.sroa.0.0.i.i.i, 1
  br i1 %_67.not.i.i.i, label %bb7.i.i.i, label %bb21.i.i.i, !prof !19

bb19.i.i.i:                                       ; preds = %_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main.exit.i.i.i, %bb15.i.i.i
  %29 = add i16 %iter.sroa.0.043.i.i.i, -1
  %_61.i.i.i = and i16 %29, %iter.sroa.0.043.i.i.i
  %.not.i.i.i = icmp eq i16 %_61.i.i.i, 0
  br i1 %.not.i.i.i, label %bb16.i.i.i, label %bb15.i.i.i

bb21.i.i.i:                                       ; preds = %bb16.i.i.i
  %30 = icmp slt <16 x i8> %dst.sroa.0.0.copyload.i40.i.i.i, zeroinitializer
  %_5.i.i.i.i.i = bitcast <16 x i1> %30 to i16
  %.not.i.i.i.i = icmp eq i16 %_5.i.i.i.i.i, 0
  br i1 %.not.i.i.i.i, label %bb9.i.i.i, label %bb6.thread37.i.i.i, !prof !19

bb6.thread37.i.i.i:                               ; preds = %bb21.i.i.i
  %31 = call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %_5.i.i.i.i.i, i1 true)
  %_17.i.i.i.i = zext nneg i16 %31 to i64
  %_8.i.i.i.i = add i64 %probe_seq.sroa.0.0.i.i.i, %_17.i.i.i.i
  %_7.i.i.i.i = and i64 %_8.i.i.i.i, %_35.i.i.i.pre
  br label %bb7.i.i.i

bb7.i.i.i:                                        ; preds = %bb6.thread37.i.i.i, %bb16.i.i.i
  %insert_index.sroa.4.134.i.i.i = phi i64 [ %_7.i.i.i.i, %bb6.thread37.i.i.i ], [ %insert_index.sroa.4.0.i.i.i, %bb16.i.i.i ]
  %32 = icmp eq <16 x i8> %dst.sroa.0.0.copyload.i40.i.i.i, splat (i8 -1)
  %_5.i25.i.i.i = bitcast <16 x i1> %32 to i16
  %33 = icmp eq i16 %_5.i25.i.i.i, 0
  br i1 %33, label %bb9.i.i.i, label %bb27.i.i.i, !prof !19

bb9.i.i.i:                                        ; preds = %bb7.i.i.i, %bb21.i.i.i
  %insert_index.sroa.0.135.i.i.i = phi i64 [ 1, %bb7.i.i.i ], [ 0, %bb21.i.i.i ]
  %insert_index.sroa.4.133.i.i.i = phi i64 [ %insert_index.sroa.4.134.i.i.i, %bb7.i.i.i ], [ undef, %bb21.i.i.i ]
  %34 = add i64 %13, 16
  %35 = add i64 %34, %probe_seq.sroa.0.0.i.i.i
  br label %bb1.i.i.i

bb27.i.i.i:                                       ; preds = %bb7.i.i.i
  %_8.i27.i.i.i = getelementptr inbounds nuw i8, ptr %_38.i.i.i.pre, i64 %insert_index.sroa.4.134.i.i.i
  %_12.i.i.i.i = load i8, ptr %_8.i27.i.i.i, align 1, !noalias !211, !noundef !18
  %b.i.i.i.i = icmp sgt i8 %_12.i.i.i.i, -1
  br i1 %b.i.i.i.i, label %bb2.i.i.i.i, label %bb3.i, !prof !19

bb2.i.i.i.i:                                      ; preds = %bb27.i.i.i
  %_0.i8.i.i.i.i = load <16 x i8>, ptr %_38.i.i.i.pre, align 16, !noalias !211
  %36 = icmp slt <16 x i8> %_0.i8.i.i.i.i, zeroinitializer
  %_5.i.i28.i.i.i = bitcast <16 x i1> %36 to i16
  %.not.i29.i.i.i = icmp ne i16 %_5.i.i28.i.i.i, 0
  %37 = call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %_5.i.i28.i.i.i, i1 true)
  %_25.i.i.i.i = zext nneg i16 %37 to i64
  call void @llvm.assume(i1 %.not.i29.i.i.i)
  %_9.i.phi.trans.insert.i = getelementptr inbounds nuw i8, ptr %_38.i.i.i.pre, i64 %_25.i.i.i.i
  %old_ctrl.i.pre.i = load i8, ptr %_9.i.phi.trans.insert.i, align 1, !noalias !214
  br label %bb3.i

bb3.i:                                            ; preds = %bb2.i.i.i.i, %bb27.i.i.i
  %old_ctrl.i.i = phi i8 [ %old_ctrl.i.pre.i, %bb2.i.i.i.i ], [ %_12.i.i.i.i, %bb27.i.i.i ]
  %_0.sroa.3.0.i.ph.i.i = phi i64 [ %_25.i.i.i.i, %bb2.i.i.i.i ], [ %insert_index.sroa.4.134.i.i.i, %bb27.i.i.i ]
  call void @llvm.experimental.noalias.scope.decl(metadata !218)
  %_9.i.i = getelementptr inbounds nuw i8, ptr %_38.i.i.i.pre, i64 %_0.sroa.3.0.i.ph.i.i
  %38 = and i8 %old_ctrl.i.i, 1
  %_12.i.i = zext nneg i8 %38 to i64
  %39 = load i64, ptr %9, align 8, !alias.scope !219, !noalias !220, !noundef !18
  %40 = sub i64 %39, %_12.i.i
  store i64 %40, ptr %9, align 8, !alias.scope !219, !noalias !220
  %_17.i.i = add i64 %_0.sroa.3.0.i.ph.i.i, -16
  %_16.i.i = and i64 %_17.i.i, %_35.i.i.i.pre
  store i8 %tag_hash.i.i.i, ptr %_9.i.i, align 1, !noalias !214
  %41 = getelementptr i8, ptr %_38.i.i.i.pre, i64 %_16.i.i
  %_24.i.i = getelementptr i8, ptr %41, i64 16
  store i8 %tag_hash.i.i.i, ptr %_24.i.i, align 1, !noalias !214
  %42 = getelementptr inbounds nuw i8, ptr %m, i64 24
  %43 = load i64, ptr %42, align 8, !alias.scope !219, !noalias !220, !noundef !18
  %44 = add i64 %43, 1
  store i64 %44, ptr %42, align 8, !alias.scope !219, !noalias !220
  %_37.i.i = sub nsw i64 0, %_0.sroa.3.0.i.ph.i.i
  %45 = getelementptr inbounds [24 x i8], ptr %_38.i.i.i.pre, i64 %_37.i.i
  %46 = getelementptr inbounds i8, ptr %45, i64 -24
  store ptr @alloc_50229b0cc34f32bc323706c1c8e47205, ptr %46, align 8, !noalias !219
  %value.sroa.4.0..sroa_idx.i = getelementptr inbounds i8, ptr %45, i64 -16
  store i64 6, ptr %value.sroa.4.0..sroa_idx.i, align 8, !noalias !219
  br label %bb9

bb9:                                              ; preds = %_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main.exit.i.i.i, %bb3.i
  %47 = phi i64 [ %_37.i.i, %bb3.i ], [ %_18.i.i.i.i, %_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main.exit.i.i.i ]
  %48 = getelementptr inbounds [24 x i8], ptr %_38.i.i.i.pre, i64 %47
  %49 = getelementptr inbounds i8, ptr %48, i64 -8
  store i32 %_5, ptr %49, align 8, !noalias !179
  call void @llvm.lifetime.end.p0(ptr nonnull %k.i)
  call void @llvm.lifetime.start.p0(ptr nonnull %args)
  store ptr %m, ptr %args, align 8
  %_10.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr @_RNvXs6_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_7HashMapRemENtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtCsiDVE7SL2icj_4main, ptr %_10.sroa.4.0..sroa_idx, align 8
; invoke std::io::stdio::_print
  invoke void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull @alloc_61247b90e1706a3f65e71312b599d3d1, ptr noundef nonnull %args)
          to label %bb2 unwind label %cleanup

bb2:                                              ; preds = %bb9
  call void @llvm.lifetime.end.p0(ptr nonnull %args)
  call void @llvm.experimental.noalias.scope.decl(metadata !221)
  call void @llvm.experimental.noalias.scope.decl(metadata !224)
  call void @llvm.experimental.noalias.scope.decl(metadata !227)
  call void @llvm.experimental.noalias.scope.decl(metadata !230)
  call void @llvm.experimental.noalias.scope.decl(metadata !233)
  %_6.i.i.i.i.i = load i64, ptr %11, align 8, !alias.scope !236, !noundef !18
  %_4.i.i.i.i.i1 = icmp eq i64 %_6.i.i.i.i.i, 0
  br i1 %_4.i.i.i.i.i1, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main.exit, label %bb1.i.i.i.i.i

bb1.i.i.i.i.i:                                    ; preds = %bb2
  %50 = mul i64 %_6.i.i.i.i.i, 24
  %_35.1.i.i.i.i.i.i = icmp slt i64 %_6.i.i.i.i.i, 768614336404564650
  call void @llvm.assume(i1 %_35.1.i.i.i.i.i.i)
  %51 = and i64 %50, -16
  %ctrl_offset.i.i.i.i.i.i = add i64 %51, 32
  %rhs5.i.i.i.i.i.i = add nsw i64 %_6.i.i.i.i.i, 17
  %_42.0.i.i.i.i.i.i = add i64 %rhs5.i.i.i.i.i.i, %ctrl_offset.i.i.i.i.i.i
  %_42.1.i.i.i.i.i.i = icmp uge i64 %_42.0.i.i.i.i.i.i, %ctrl_offset.i.i.i.i.i.i
  %_22.i.i.i.i.i.i = icmp ult i64 %_42.0.i.i.i.i.i.i, 9223372036854775793
  call void @llvm.assume(i1 %_42.1.i.i.i.i.i.i)
  call void @llvm.assume(i1 %_22.i.i.i.i.i.i)
  %52 = icmp eq i64 %_42.0.i.i.i.i.i.i, 0
  br i1 %52, label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main.exit, label %bb1.i2.i.i.i.i.i

bb1.i2.i.i.i.i.i:                                 ; preds = %bb1.i.i.i.i.i
  %self1.i.i.i.i.i = load ptr, ptr %m, align 8, !alias.scope !236, !nonnull !18, !noundef !18
  %_18.i.i.i.i.i = sub i64 -32, %51
  %ptr.i.i.i.i.i = getelementptr inbounds i8, ptr %self1.i.i.i.i.i, i64 %_18.i.i.i.i.i
; call __rustc::__rust_dealloc
  call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %ptr.i.i.i.i.i, i64 noundef %_42.0.i.i.i.i.i.i, i64 noundef range(i64 1, -9223372036854775807) 16) #18, !noalias !236
  br label %_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main.exit

_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main.exit: ; preds = %bb2, %bb1.i.i.i.i.i, %bb1.i2.i.i.i.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %m)
  call void @llvm.lifetime.end.p0(ptr nonnull %b)
  call void @llvm.lifetime.end.p0(ptr nonnull %a)
  ret void
}

; <&&str as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRReNtB6_5Debug3fmtCsiDVE7SL2icj_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #1 !guid !237 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !18, !align !238, !noundef !18
  tail call void @llvm.experimental.noalias.scope.decl(metadata !239)
  %_3.0.i = load ptr, ptr %_3, align 8, !alias.scope !239, !noalias !242, !nonnull !18, !noundef !18
  %0 = getelementptr inbounds nuw i8, ptr %_3, i64 8
  %_3.1.i = load i64, ptr %0, align 8, !alias.scope !239, !noalias !242, !noundef !18
; call <str as core::fmt::Debug>::fmt
  %_0.i = tail call noundef zeroext i1 @_RNvXsh_NtCsiNekjdl96nZ_4core3fmteNtB5_5Debug3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance) %_3.0.i, i64 noundef %_3.1.i, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f), !noalias !239
  ret i1 %_0.i
}

; <&u32 as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtRmNtB6_5Debug3fmtCsiDVE7SL2icj_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #1 !guid !244 {
start:
  %_3 = load ptr, ptr %self, align 8, !nonnull !18, !align !245, !noundef !18
  %0 = getelementptr inbounds nuw i8, ptr %f, i64 16
  %_6.i = load i32, ptr %0, align 8, !alias.scope !246, !noalias !249, !noundef !18
  %_5.i = and i32 %_6.i, 33554432
  %_3.not.i = icmp eq i32 %_5.i, 0
  br i1 %_3.not.i, label %bb2.i, label %bb1.i

bb2.i:                                            ; preds = %start
  %_7.i = and i32 %_6.i, 67108864
  %_4.not.i = icmp eq i32 %_7.i, 0
  br i1 %_4.not.i, label %bb4.i, label %bb3.i

bb1.i:                                            ; preds = %start
; call <u32 as core::fmt::LowerHex>::fmt
  %1 = tail call noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit

bb4.i:                                            ; preds = %bb2.i
; call <u32 as core::fmt::Display>::fmt
  %2 = tail call noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit

bb3.i:                                            ; preds = %bb2.i
; call <u32 as core::fmt::UpperHex>::fmt
  %3 = tail call noundef zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %_3, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  br label %_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit

_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt.exit: ; preds = %bb1.i, %bb4.i, %bb3.i
  %_0.sroa.0.0.in.i = phi i1 [ %1, %bb1.i ], [ %3, %bb3.i ], [ %2, %bb4.i ]
  ret i1 %_0.sroa.0.0.in.i
}

; <core::hash::sip::Hasher<core::hash::sip::Sip13Rounds> as core::hash::Hasher>::write
; Function Attrs: inlinehint nofree norecurse nosync nounwind nonlazybind memory(argmem: readwrite, inaccessiblemem: write) uwtable
define internal fastcc void @_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher5writeCsiDVE7SL2icj_4main(ptr noalias nofree noundef nonnull align 8 captures(none) dereferenceable(72) %self, ptr noalias nofree noundef nonnull readonly captures(none) %msg.0, i64 noundef range(i64 0, -9223372036854775808) %msg.1) unnamed_addr #7 personality ptr @rust_eh_personality !guid !251 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 48
  %1 = load i64, ptr %0, align 8, !noundef !18
  %2 = add i64 %1, %msg.1
  store i64 %2, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %self, i64 64
  %_5 = load i64, ptr %3, align 8, !noundef !18
  %4 = icmp eq i64 %_5, 0
  br i1 %4, label %bb7, label %bb1

bb1:                                              ; preds = %start
  %5 = sub i64 8, %_5
  %_9 = tail call i64 @llvm.umin.i64(i64 %msg.1, i64 %5)
  %_5.i = icmp samesign ugt i64 %_9, 3
  br i1 %_5.i, label %bb1.i, label %bb3.i

bb1.i:                                            ; preds = %bb1
  %data.sroa.0.0.copyload.i = load i32, ptr %msg.0, align 1, !alias.scope !252
  %6 = zext i32 %data.sroa.0.0.copyload.i to i64
  br label %bb3.i

bb3.i:                                            ; preds = %bb1.i, %bb1
  %i.sroa.0.0.i = phi i64 [ 4, %bb1.i ], [ 0, %bb1 ]
  %out.sroa.0.0.i = phi i64 [ %6, %bb1.i ], [ 0, %bb1 ]
  %_17.i = or disjoint i64 %i.sroa.0.0.i, 1
  %_16.i = icmp samesign ult i64 %_17.i, %_9
  br i1 %_16.i, label %bb4.i, label %bb6.i

bb4.i:                                            ; preds = %bb3.i
  %src4.i = getelementptr i8, ptr %msg.0, i64 %i.sroa.0.0.i
  %data2.sroa.0.0.copyload.i = load i16, ptr %src4.i, align 1, !alias.scope !252
  %_20.i = zext i16 %data2.sroa.0.0.copyload.i to i64
  %_29.i = shl nuw nsw i64 %i.sroa.0.0.i, 3
  %_19.i = shl nuw nsw i64 %_20.i, %_29.i
  %7 = or i64 %_19.i, %out.sroa.0.0.i
  %8 = or disjoint i64 %i.sroa.0.0.i, 2
  br label %bb6.i

bb6.i:                                            ; preds = %bb4.i, %bb3.i
  %i.sroa.0.1.i = phi i64 [ %8, %bb4.i ], [ %i.sroa.0.0.i, %bb3.i ]
  %out.sroa.0.1.i = phi i64 [ %7, %bb4.i ], [ %out.sroa.0.0.i, %bb3.i ]
  %_31.i = icmp samesign ult i64 %i.sroa.0.1.i, %_9
  br i1 %_31.i, label %bb7.i, label %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit

bb7.i:                                            ; preds = %bb6.i
  %_51.i = getelementptr inbounds nuw i8, ptr %msg.0, i64 %i.sroa.0.1.i
  %_35.i = load i8, ptr %_51.i, align 1, !alias.scope !252, !noundef !18
  %_34.i = zext i8 %_35.i to i64
  %_38.i = shl nuw nsw i64 %i.sroa.0.1.i, 3
  %_33.i = shl nuw nsw i64 %_34.i, %_38.i
  %9 = or i64 %_33.i, %out.sroa.0.1.i
  br label %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit

_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit: ; preds = %bb6.i, %bb7.i
  %out.sroa.0.2.i = phi i64 [ %9, %bb7.i ], [ %out.sroa.0.1.i, %bb6.i ]
  %_11 = shl i64 %_5, 3
  %10 = and i64 %_11, 56
  %_7 = shl i64 %out.sroa.0.2.i, %10
  %11 = getelementptr inbounds nuw i8, ptr %self, i64 56
  %12 = load i64, ptr %11, align 8, !noundef !18
  %13 = or i64 %12, %_7
  store i64 %13, ptr %11, align 8
  %_13 = icmp ult i64 %msg.1, %5
  br i1 %_13, label %bb3, label %bb4

bb7:                                              ; preds = %start, %bb4
  %needed.sroa.0.0 = phi i64 [ 0, %start ], [ %5, %bb4 ]
  %len = sub nsw i64 %msg.1, %needed.sroa.0.0
  %left = and i64 %len, 7
  %_24 = and i64 %len, -8
  %_2251 = icmp ult i64 %needed.sroa.0.0, %_24
  br i1 %_2251, label %bb9.lr.ph, label %bb11

bb9.lr.ph:                                        ; preds = %bb7
  %self.promoted = load i64, ptr %self, align 8
  %14 = getelementptr inbounds nuw i8, ptr %self, i64 24
  %15 = getelementptr inbounds nuw i8, ptr %self, i64 16
  %16 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %.promoted = load i64, ptr %14, align 8
  %.promoted54 = load i64, ptr %15, align 8, !alias.scope !255
  %.promoted56 = load i64, ptr %16, align 8, !alias.scope !255
  br label %bb9

bb4:                                              ; preds = %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit
  %17 = getelementptr inbounds nuw i8, ptr %self, i64 24
  %18 = load i64, ptr %17, align 8, !noundef !18
  %19 = xor i64 %18, %13
  %self.i = load i64, ptr %self, align 8, !alias.scope !258, !noundef !18
  %20 = getelementptr inbounds nuw i8, ptr %self, i64 16
  %rhs.i = load i64, ptr %20, align 8, !alias.scope !258, !noundef !18
  %_2.i = add i64 %rhs.i, %self.i
  %21 = getelementptr inbounds nuw i8, ptr %self, i64 8
  %self1.i = load i64, ptr %21, align 8, !alias.scope !258, !noundef !18
  %_5.i7 = add i64 %self1.i, %19
  %_0.i.i = tail call noundef i64 @llvm.fshl.i64(i64 %rhs.i, i64 %rhs.i, i64 13)
  %22 = xor i64 %_0.i.i, %_2.i
  %_0.i13.i = tail call noundef i64 @llvm.fshl.i64(i64 %19, i64 %19, i64 16)
  %23 = xor i64 %_5.i7, %_0.i13.i
  %_0.i14.i = tail call noundef i64 @llvm.fshl.i64(i64 %_2.i, i64 %_2.i, i64 32)
  %_16.i8 = add i64 %_5.i7, %22
  %_19.i9 = add i64 %23, %_0.i14.i
  %_0.i15.i = tail call noundef i64 @llvm.fshl.i64(i64 %22, i64 %22, i64 17)
  %24 = xor i64 %_16.i8, %_0.i15.i
  store i64 %24, ptr %20, align 8, !alias.scope !258
  %_0.i16.i = tail call noundef i64 @llvm.fshl.i64(i64 %23, i64 %23, i64 21)
  %25 = xor i64 %_0.i16.i, %_19.i9
  store i64 %25, ptr %17, align 8, !alias.scope !258
  %_0.i17.i = tail call noundef i64 @llvm.fshl.i64(i64 %_16.i8, i64 %_16.i8, i64 32)
  store i64 %_0.i17.i, ptr %21, align 8, !alias.scope !258
  %26 = xor i64 %_19.i9, %13
  store i64 %26, ptr %self, align 8
  br label %bb7

bb3:                                              ; preds = %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit
  %27 = add i64 %_5, %msg.1
  br label %bb13

bb8.bb11_crit_edge:                               ; preds = %bb9
  store i64 %40, ptr %14, align 8
  store i64 %39, ptr %15, align 8, !alias.scope !255
  store i64 %_0.i17.i49, ptr %16, align 8, !alias.scope !255
  store i64 %41, ptr %self, align 8
  br label %bb11

bb11:                                             ; preds = %bb8.bb11_crit_edge, %bb7
  %needed.sroa.0.1.lcssa = phi i64 [ %42, %bb8.bb11_crit_edge ], [ %needed.sroa.0.0, %bb7 ]
  %_5.i10 = icmp samesign ugt i64 %left, 3
  br i1 %_5.i10, label %bb1.i33, label %bb3.i11

bb1.i33:                                          ; preds = %bb11
  %src.i = getelementptr inbounds nuw i8, ptr %msg.0, i64 %needed.sroa.0.1.lcssa
  %data.sroa.0.0.copyload.i34 = load i32, ptr %src.i, align 1, !alias.scope !261
  %28 = zext i32 %data.sroa.0.0.copyload.i34 to i64
  br label %bb3.i11

bb3.i11:                                          ; preds = %bb1.i33, %bb11
  %i.sroa.0.0.i12 = phi i64 [ 4, %bb1.i33 ], [ 0, %bb11 ]
  %out.sroa.0.0.i13 = phi i64 [ %28, %bb1.i33 ], [ 0, %bb11 ]
  %_17.i14 = or disjoint i64 %i.sroa.0.0.i12, 1
  %_16.i15 = icmp samesign ult i64 %_17.i14, %left
  br i1 %_16.i15, label %bb4.i27, label %bb6.i16

bb4.i27:                                          ; preds = %bb3.i11
  %29 = getelementptr i8, ptr %msg.0, i64 %needed.sroa.0.1.lcssa
  %src4.i28 = getelementptr i8, ptr %29, i64 %i.sroa.0.0.i12
  %data2.sroa.0.0.copyload.i29 = load i16, ptr %src4.i28, align 1, !alias.scope !261
  %_20.i30 = zext i16 %data2.sroa.0.0.copyload.i29 to i64
  %_29.i31 = shl nuw nsw i64 %i.sroa.0.0.i12, 3
  %_19.i32 = shl nuw nsw i64 %_20.i30, %_29.i31
  %30 = or i64 %_19.i32, %out.sroa.0.0.i13
  %31 = or disjoint i64 %i.sroa.0.0.i12, 2
  br label %bb6.i16

bb6.i16:                                          ; preds = %bb4.i27, %bb3.i11
  %i.sroa.0.1.i17 = phi i64 [ %31, %bb4.i27 ], [ %i.sroa.0.0.i12, %bb3.i11 ]
  %out.sroa.0.1.i18 = phi i64 [ %30, %bb4.i27 ], [ %out.sroa.0.0.i13, %bb3.i11 ]
  %_31.i19 = icmp samesign ult i64 %i.sroa.0.1.i17, %left
  br i1 %_31.i19, label %bb7.i21, label %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit35

bb7.i21:                                          ; preds = %bb6.i16
  %index.i = add i64 %i.sroa.0.1.i17, %needed.sroa.0.1.lcssa
  %_54.i = icmp ult i64 %index.i, %msg.1
  tail call void @llvm.assume(i1 %_54.i)
  %_51.i22 = getelementptr inbounds nuw i8, ptr %msg.0, i64 %index.i
  %_35.i23 = load i8, ptr %_51.i22, align 1, !alias.scope !261, !noundef !18
  %_34.i24 = zext i8 %_35.i23 to i64
  %_38.i25 = shl nuw nsw i64 %i.sroa.0.1.i17, 3
  %_33.i26 = shl nuw nsw i64 %_34.i24, %_38.i25
  %32 = or i64 %_33.i26, %out.sroa.0.1.i18
  br label %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit35

_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit35: ; preds = %bb6.i16, %bb7.i21
  %out.sroa.0.2.i20 = phi i64 [ %32, %bb7.i21 ], [ %out.sroa.0.1.i18, %bb6.i16 ]
  %33 = getelementptr inbounds nuw i8, ptr %self, i64 56
  store i64 %out.sroa.0.2.i20, ptr %33, align 8
  br label %bb13

bb9:                                              ; preds = %bb9.lr.ph, %bb9
  %_0.i17.i4957 = phi i64 [ %.promoted56, %bb9.lr.ph ], [ %_0.i17.i49, %bb9 ]
  %34 = phi i64 [ %.promoted54, %bb9.lr.ph ], [ %39, %bb9 ]
  %35 = phi i64 [ %.promoted, %bb9.lr.ph ], [ %40, %bb9 ]
  %needed.sroa.0.153 = phi i64 [ %needed.sroa.0.0, %bb9.lr.ph ], [ %42, %bb9 ]
  %_19.i465052 = phi i64 [ %self.promoted, %bb9.lr.ph ], [ %41, %bb9 ]
  %src = getelementptr inbounds nuw i8, ptr %msg.0, i64 %needed.sroa.0.153
  %data.sroa.0.0.copyload = load i64, ptr %src, align 1
  %36 = xor i64 %35, %data.sroa.0.0.copyload
  %_2.i38 = add i64 %34, %_19.i465052
  %_5.i41 = add i64 %_0.i17.i4957, %36
  %_0.i.i42 = tail call noundef i64 @llvm.fshl.i64(i64 %34, i64 %34, i64 13)
  %37 = xor i64 %_0.i.i42, %_2.i38
  %_0.i13.i43 = tail call noundef i64 @llvm.fshl.i64(i64 %36, i64 %36, i64 16)
  %38 = xor i64 %_5.i41, %_0.i13.i43
  %_0.i14.i44 = tail call noundef i64 @llvm.fshl.i64(i64 %_2.i38, i64 %_2.i38, i64 32)
  %_16.i45 = add i64 %_5.i41, %37
  %_19.i46 = add i64 %38, %_0.i14.i44
  %_0.i15.i47 = tail call noundef i64 @llvm.fshl.i64(i64 %37, i64 %37, i64 17)
  %39 = xor i64 %_16.i45, %_0.i15.i47
  %_0.i16.i48 = tail call noundef i64 @llvm.fshl.i64(i64 %38, i64 %38, i64 21)
  %40 = xor i64 %_0.i16.i48, %_19.i46
  %_0.i17.i49 = tail call noundef i64 @llvm.fshl.i64(i64 %_16.i45, i64 %_16.i45, i64 32)
  %41 = xor i64 %_19.i46, %data.sroa.0.0.copyload
  %42 = add nuw i64 %needed.sroa.0.153, 8
  %_22 = icmp ult i64 %42, %_24
  br i1 %_22, label %bb9, label %bb8.bb11_crit_edge

bb13:                                             ; preds = %bb3, %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit35
  %storemerge = phi i64 [ %27, %bb3 ], [ %left, %_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le.exit35 ]
  store i64 %storemerge, ptr %3, align 8
  ret void
}

; <std::collections::hash::map::HashMap<&str, u32> as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
define internal noundef zeroext i1 @_RNvXs6_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_7HashMapRemENtNtCsiNekjdl96nZ_4core3fmt5Debug3fmtCsiDVE7SL2icj_4main(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(48) %self, ptr noalias nofree noundef align 8 dereferenceable(24) %f) unnamed_addr #1 personality ptr @rust_eh_personality !guid !264 {
start:
  %v.i = alloca [8 x i8], align 8
  %k.i = alloca [8 x i8], align 8
  %_5 = alloca [16 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %_5)
; call <core::fmt::Formatter>::debug_map
  call void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9debug_map(ptr noalias nofree noundef nonnull sret([16 x i8]) align 8 captures(address) dereferenceable(16) %_5, ptr noalias nofree noundef nonnull align 8 dereferenceable(24) %f)
  call void @llvm.experimental.noalias.scope.decl(metadata !265)
  %0 = getelementptr inbounds nuw i8, ptr %self, i64 24
  %_11.i = load i64, ptr %0, align 8, !alias.scope !265, !noalias !268, !noundef !18
  %1 = icmp eq i64 %_11.i, 0
  br i1 %1, label %_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsiDVE7SL2icj_4main.exit, label %bb6.i.i.i.preheader

bb6.i.i.i.preheader:                              ; preds = %start
  %_12.i = load ptr, ptr %self, align 8, !alias.scope !265, !noalias !268, !nonnull !18, !noundef !18
  %_0.i1.i.i = load <16 x i8>, ptr %_12.i, align 16, !noalias !270
  %2 = icmp sgt <16 x i8> %_0.i1.i.i, splat (i8 -1)
  %3 = bitcast <16 x i1> %2 to i16
  %next_ctrl.i.i = getelementptr inbounds nuw i8, ptr %_12.i, i64 16
  br label %bb6.i.i.i

bb6.i.i.i:                                        ; preds = %bb6.i.i.i.preheader, %bb5.i
  %iter.sroa.0.015.i = phi ptr [ %iter.sroa.0.1.i, %bb5.i ], [ %_12.i, %bb6.i.i.i.preheader ]
  %iter.sroa.6.014.i = phi ptr [ %iter.sroa.6.1.i, %bb5.i ], [ %next_ctrl.i.i, %bb6.i.i.i.preheader ]
  %iter.sroa.104.013.i = phi i64 [ %10, %bb5.i ], [ %_11.i, %bb6.i.i.i.preheader ]
  %iter.sroa.83.012.i = phi i16 [ %_34.i.i.i.i, %bb5.i ], [ %3, %bb6.i.i.i.preheader ]
  %.not13.i.i.i.i = icmp eq i16 %iter.sroa.83.012.i, 0
  br i1 %.not13.i.i.i.i, label %bb9.i.i.i.i, label %bb5.i

bb9.i.i.i.i:                                      ; preds = %bb6.i.i.i, %bb9.i.i.i.i
  %_1715.i.i.i.i = phi ptr [ %_17.i.i.i.i, %bb9.i.i.i.i ], [ %iter.sroa.6.014.i, %bb6.i.i.i ]
  %4 = phi ptr [ %6, %bb9.i.i.i.i ], [ %iter.sroa.0.015.i, %bb6.i.i.i ]
  %_0.i11.i.i.i.i = load <16 x i8>, ptr %_1715.i.i.i.i, align 16, !noalias !273
  %5 = icmp sgt <16 x i8> %_0.i11.i.i.i.i, splat (i8 -1)
  %6 = getelementptr inbounds i8, ptr %4, i64 -384
  %_17.i.i.i.i = getelementptr inbounds nuw i8, ptr %_1715.i.i.i.i, i64 16
  %self3.cast.i.i.i.i = bitcast <16 x i1> %5 to i16
  %.not.i.i.i.i = icmp eq i16 %self3.cast.i.i.i.i, 0
  br i1 %.not.i.i.i.i, label %bb9.i.i.i.i, label %bb5.i

bb5.i:                                            ; preds = %bb9.i.i.i.i, %bb6.i.i.i
  %iter.sroa.6.1.i = phi ptr [ %iter.sroa.6.014.i, %bb6.i.i.i ], [ %_17.i.i.i.i, %bb9.i.i.i.i ]
  %iter.sroa.0.1.i = phi ptr [ %iter.sroa.0.015.i, %bb6.i.i.i ], [ %6, %bb9.i.i.i.i ]
  %self3.lcssa.i.i.i.i = phi i16 [ %iter.sroa.83.012.i, %bb6.i.i.i ], [ %self3.cast.i.i.i.i, %bb9.i.i.i.i ]
  %7 = add i16 %self3.lcssa.i.i.i.i, -1
  %8 = call range(i16 0, 17) i16 @llvm.cttz.i16(i16 %self3.lcssa.i.i.i.i, i1 true)
  %_25.i.i.i.i = zext nneg i16 %8 to i64
  %_34.i.i.i.i = and i16 %7, %self3.lcssa.i.i.i.i
  %_48.i.i.i.i = sub nsw i64 0, %_25.i.i.i.i
  %9 = getelementptr inbounds [24 x i8], ptr %iter.sroa.0.1.i, i64 %_48.i.i.i.i
  %10 = add i64 %iter.sroa.104.013.i, -1
  %11 = getelementptr inbounds i8, ptr %9, i64 -24
  %_10.i.i.i = getelementptr inbounds i8, ptr %9, i64 -8
  call void @llvm.lifetime.start.p0(ptr nonnull %k.i), !noalias !282
  store ptr %11, ptr %k.i, align 8, !noalias !282, !captures !284
  call void @llvm.lifetime.start.p0(ptr nonnull %v.i), !noalias !282
  store ptr %_10.i.i.i, ptr %v.i, align 8, !noalias !282, !captures !284
; call <core::fmt::builders::DebugMap>::entry
  %_10.i = call noundef nonnull align 8 ptr @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap5entry(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5, ptr noundef nonnull %k.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.2, ptr noundef nonnull %v.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32) @vtable.3), !noalias !285
  call void @llvm.lifetime.end.p0(ptr nonnull %v.i), !noalias !282
  call void @llvm.lifetime.end.p0(ptr nonnull %k.i), !noalias !282
  %12 = icmp eq i64 %10, 0
  br i1 %12, label %_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsiDVE7SL2icj_4main.exit, label %bb6.i.i.i

_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsiDVE7SL2icj_4main.exit: ; preds = %bb5.i, %start
; call <core::fmt::builders::DebugMap>::finish
  %_0 = call noundef zeroext i1 @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap6finish(ptr noalias nofree noundef nonnull align 8 dereferenceable(16) %_5)
  call void @llvm.lifetime.end.p0(ptr nonnull %_5)
  ret i1 %_0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable
define dso_local noundef i32 @biggest(i32 noundef %a, i32 noundef %b) unnamed_addr #8 !guid !286 {
start:
  %_3 = tail call i32 @llvm.umax.i32(i32 %a, i32 %b)
  %_5 = add i32 %b, %a
  %_4 = shl i32 %_5, 1
  %_0 = add i32 %_4, %_3
  ret i32 %_0
}

; Function Attrs: nounwind nonlazybind uwtable
declare noundef range(i32 0, 10) i32 @rust_eh_personality(i32 noundef, i32 noundef, i64 noundef, ptr noundef, ptr noundef) unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

; <core::fmt::builders::DebugMap>::entry
; Function Attrs: nonlazybind uwtable
declare noundef nonnull align 8 ptr @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap5entry(ptr noalias nofree noundef align 8 dereferenceable(16), ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32), ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(32)) unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #11

; <hashbrown::raw::Fallibility>::alloc_err
; Function Attrs: nonlazybind uwtable
declare { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility9alloc_err(i1 noundef zeroext, i64 noundef range(i64 1, -9223372036854775807), i64 noundef) unnamed_addr #1

; <hashbrown::raw::Fallibility>::capacity_overflow
; Function Attrs: nonlazybind uwtable
declare { i64, i64 } @_RNvMNtCsgIrrxA641RM_9hashbrown3rawNtB2_11Fallibility17capacity_overflow(i1 noundef zeroext) unnamed_addr #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #13

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.cttz.i16(i16, i1 immarg) #11

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48), i64 noundef, ptr noundef, i8 noundef) unnamed_addr #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull) #11

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCs6dJFaLZZr4u_3std2io5stdio6__print(ptr noundef nonnull, ptr noundef nonnull) unnamed_addr #1

; __rustc::__rust_no_alloc_shim_is_unstable_v2
; Function Attrs: nounwind nonlazybind uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc35___rust_no_alloc_shim_is_unstable_v2() unnamed_addr #2

; __rustc::__rust_alloc
; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias noundef ptr @_RNvCs6dWlJzLIJ2Z_7___rustc12___rust_alloc(i64 noundef, i64 allocalign noundef range(i64 1, -9223372036854775807)) unnamed_addr #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #9

; std::sys::random::linux::hashmap_random_keys
; Function Attrs: nonlazybind uwtable
declare { i64, i64 } @_RNvNtNtNtCs6dJFaLZZr4u_3std3sys6random5linux19hashmap_random_keys() unnamed_addr #1

; <u32 as core::fmt::UpperHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsw_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8UpperHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #1

; __rustc::__rust_dealloc
; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr allocptr noundef nonnull captures(address), i64 noundef, i64 noundef range(i64 1, -9223372036854775807)) unnamed_addr #15

; <str as core::fmt::Debug>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsh_NtCsiNekjdl96nZ_4core3fmteNtB5_5Debug3fmt(ptr noalias nofree noundef nonnull readonly captures(address, read_provenance), i64 noundef, ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #12

; <core::fmt::Formatter>::debug_map
; Function Attrs: nonlazybind uwtable
declare void @_RNvMsa_NtCsiNekjdl96nZ_4core3fmtNtB5_9Formatter9debug_map(ptr dead_on_unwind noalias nofree noundef writable sret([16 x i8]) align 8 captures(address) dereferenceable(16), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #1

; <core::fmt::builders::DebugMap>::finish
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB5_8DebugMap6finish(ptr noalias nofree noundef align 8 dereferenceable(16)) unnamed_addr #1

; <u32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXs8_NtNtNtCsiNekjdl96nZ_4core3fmt3num3impmNtB9_7Display3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #1

; <u32 as core::fmt::LowerHex>::fmt
; Function Attrs: nonlazybind uwtable
declare noundef zeroext i1 @_RNvXsu_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_8LowerHex3fmt(ptr noalias nofree noundef readonly align 4 captures(address, read_provenance) dereferenceable(4), ptr noalias nofree noundef align 8 dereferenceable(24)) unnamed_addr #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #12

; Function Attrs: nonlazybind
define noundef i32 @main(i32 %0, ptr %1) unnamed_addr #16 !guid !287 {
top:
  %_7.i = alloca [8 x i8], align 8
  %2 = sext i32 %0 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %_7.i)
  store ptr @_RNvCsiDVE7SL2icj_4main4main, ptr %_7.i, align 8
; call std::rt::lang_start_internal
  %_0.i = call noundef i64 @_RNvNtCs6dJFaLZZr4u_3std2rt19lang_start_internal(ptr noundef nonnull %_7.i, ptr noalias nofree noundef readonly align 8 captures(address, read_provenance) dereferenceable(48) @vtable.4, i64 noundef %2, ptr noundef %1, i8 noundef 0)
  call void @llvm.lifetime.end.p0(ptr nonnull %_7.i)
  %3 = trunc i64 %_0.i to i32
  ret i32 %3
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #17

attributes #0 = { cold noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nofree norecurse nosync nounwind nonlazybind memory(readwrite, target_mem: none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { inlinehint nofree norecurse nosync nounwind nonlazybind memory(argmem: readwrite, inaccessiblemem: write) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { mustprogress nofree noinline norecurse nosync nounwind nonlazybind willreturn memory(none) uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #14 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "alloc-variant-zeroed"="_RNvCs6dWlJzLIJ2Z_7___rustc19___rust_alloc_zeroed" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #15 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #16 = { nonlazybind "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #17 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #18 = { nounwind }
attributes #19 = { cold }

!llvm.module.flags = !{!7, !8, !9, !10}
!llvm.ident = !{!11}

!0 = !{i64 5388607257358261462}
!1 = !{i64 -3813076573539248304}
!2 = !{i64 -7748603078504274931}
!3 = !{i64 -4861117955206871115}
!4 = !{i64 3725837966247138701}
!5 = !{i64 -7707686307346737835}
!6 = !{i64 7573863624815640559}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"PIE Level", i32 2}
!9 = !{i32 2, !"RtLibUseGOT", i32 1}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{!"rustc version 1.100.1 (20ddd0171 2026-11-25)"}
!12 = !{i64 -2552300290627501176}
!13 = !{!14}
!14 = distinct !{!14, !15, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %self"}
!15 = distinct !{!15, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main"}
!16 = !{!17}
!17 = distinct !{!17, !15, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner20reserve_rehash_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %alloc"}
!18 = !{}
!19 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!20 = !{!14, !17}
!21 = !{!22}
!22 = distinct !{!22, !23, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner12resize_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %self"}
!23 = distinct !{!23, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner12resize_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main"}
!24 = !{!"branch_weights", i32 2002, i32 2000}
!25 = !{!26, !28, !22, !14}
!26 = distinct !{!26, !27, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner17new_uninitializedNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %_0"}
!27 = distinct !{!27, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner17new_uninitializedNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main"}
!28 = distinct !{!28, !29, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %_0"}
!29 = distinct !{!29, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner22fallible_with_capacityNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main"}
!30 = !{!28, !22, !14}
!31 = !{!32}
!32 = distinct !{!32, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %x"}
!33 = distinct !{!33, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main"}
!34 = !{!35}
!35 = distinct !{!35, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %y"}
!36 = !{!22, !14}
!37 = !{!38, !17}
!38 = distinct !{!38, !23, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner12resize_innerNtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %alloc"}
!39 = !{!40}
!40 = distinct !{!40, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %x:It1"}
!41 = !{!42}
!42 = distinct !{!42, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %y:It1"}
!43 = !{!44}
!44 = distinct !{!44, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %x:It2"}
!45 = !{!46}
!46 = distinct !{!46, !33, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %y:It2"}
!47 = !{!48, !50, !51, !53}
!48 = distinct !{!48, !49, !"_RNCINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB8_13RawTableInner14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0CsiDVE7SL2icj_4main: %_1"}
!49 = distinct !{!49, !"_RNCINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB8_13RawTableInner14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0CsiDVE7SL2icj_4main"}
!50 = distinct !{!50, !49, !"_RNCINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB8_13RawTableInner14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0CsiDVE7SL2icj_4main: %self_"}
!51 = distinct !{!51, !52, !"_RNvXs1_NtCsgIrrxA641RM_9hashbrown10scopeguardINtB5_10ScopeGuardNtNtB7_3raw13RawTableInnerNCINvMsa_B11_BZ_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0ENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiDVE7SL2icj_4main: %self"}
!52 = distinct !{!52, !"_RNvXs1_NtCsgIrrxA641RM_9hashbrown10scopeguardINtB5_10ScopeGuardNtNtB7_3raw13RawTableInnerNCINvMsa_B11_BZ_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0ENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiDVE7SL2icj_4main"}
!53 = distinct !{!53, !54, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown10scopeguard10ScopeGuardNtNtBG_3raw13RawTableInnerNCINvMsa_B1u_B1s_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0EECsiDVE7SL2icj_4main: %_1"}
!54 = distinct !{!54, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown10scopeguard10ScopeGuardNtNtBG_3raw13RawTableInnerNCINvMsa_B1u_B1s_14prepare_resizeNtNtCs5SeityxpVkl_5alloc5alloc6GlobalE0EECsiDVE7SL2icj_4main"}
!55 = !{!56, !58, !60}
!56 = distinct !{!56, !57, !"_RNCINvNtCsgIrrxA641RM_9hashbrown3map11make_hasherRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0CsiDVE7SL2icj_4main: %_1"}
!57 = distinct !{!57, !"_RNCINvNtCsgIrrxA641RM_9hashbrown3map11make_hasherRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0CsiDVE7SL2icj_4main"}
!58 = distinct !{!58, !59, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main: %_1"}
!59 = distinct !{!59, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main"}
!60 = distinct !{!60, !59, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main: %table"}
!61 = !{!62}
!62 = distinct !{!62, !63, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner17find_insert_index: %self"}
!63 = distinct !{!63, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner17find_insert_index"}
!64 = !{!"branch_weights", i32 1, i32 1999}
!65 = !{!66, !62}
!66 = distinct !{!66, !67, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_index: %self"}
!67 = distinct !{!67, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_index"}
!68 = !{!"branch_weights", i32 0, i32 1}
!69 = !{!70}
!70 = distinct !{!70, !71, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_place: %self"}
!71 = distinct !{!71, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner15rehash_in_place"}
!72 = !{!73}
!73 = distinct !{!73, !74, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner23prepare_rehash_in_place: %self"}
!74 = distinct !{!74, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner23prepare_rehash_in_place"}
!75 = !{!73, !70}
!76 = !{!73, !70, !17}
!77 = !{!70, !17}
!78 = !{!79, !81, !83, !70, !17}
!79 = distinct !{!79, !80, !"_RNCINvNtCsgIrrxA641RM_9hashbrown3map11make_hasherRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0CsiDVE7SL2icj_4main: %_1"}
!80 = distinct !{!80, !"_RNCINvNtCsgIrrxA641RM_9hashbrown3map11make_hasherRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0CsiDVE7SL2icj_4main"}
!81 = distinct !{!81, !82, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main: %_1"}
!82 = distinct !{!82, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main"}
!83 = distinct !{!83, !82, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE14reserve_rehashNCINvNtBa_3map11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main: %table"}
!84 = !{!85, !70, !17}
!85 = distinct !{!85, !86, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner17find_insert_index: %self"}
!86 = distinct !{!86, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner17find_insert_index"}
!87 = !{!88, !85, !70, !17}
!88 = distinct !{!88, !89, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_index: %self"}
!89 = distinct !{!89, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_index"}
!90 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!91 = !{!92}
!92 = distinct !{!92, !93, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %x"}
!93 = distinct !{!93, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main"}
!94 = !{!95}
!95 = distinct !{!95, !93, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %y"}
!96 = !{!95, !70, !17}
!97 = !{!92, !70, !17}
!98 = !{!99}
!99 = distinct !{!99, !93, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %x:It1"}
!100 = !{!101}
!101 = distinct !{!101, !93, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %y:It1"}
!102 = !{!101, !70, !17}
!103 = !{!99, !70, !17}
!104 = !{!105}
!105 = distinct !{!105, !93, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %x:It2"}
!106 = !{!107}
!107 = distinct !{!107, !93, !"_RINvNtCsiNekjdl96nZ_4core3ptr10swap_chunkKj8_ECsiDVE7SL2icj_4main: %y:It2"}
!108 = !{!107, !70, !17}
!109 = !{!105, !70, !17}
!110 = !{i64 -1938288465138167011}
!111 = !{i64 4753158637385608364}
!112 = !{!113}
!113 = distinct !{!113, !114, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main: %_1"}
!114 = distinct !{!114, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main"}
!115 = !{!116}
!116 = distinct !{!116, !117, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3raw8RawTableTRemEEECsiDVE7SL2icj_4main: %_1"}
!117 = distinct !{!117, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3raw8RawTableTRemEEECsiDVE7SL2icj_4main"}
!118 = !{!119}
!119 = distinct !{!119, !120, !"_RNvXsg_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiDVE7SL2icj_4main: %self"}
!120 = distinct !{!120, !"_RNvXsg_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiDVE7SL2icj_4main"}
!121 = !{!122}
!122 = distinct !{!122, !123, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner16drop_inner_tableTRemENtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %self"}
!123 = distinct !{!123, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner16drop_inner_tableTRemENtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main"}
!124 = !{!122, !119, !116, !113}
!125 = !{i64 -8279502944696005845}
!126 = distinct !{null}
!127 = !{i64 2142089169574933}
!128 = !{i64 -4770957237187573900}
!129 = !{!130}
!130 = distinct !{!130, !131, !"_RNvXs_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB4_11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher12build_hasher: %_0"}
!131 = distinct !{!131, !"_RNvXs_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB4_11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher12build_hasher"}
!132 = !{!133}
!133 = distinct !{!133, !131, !"_RNvXs_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB4_11RandomStateNtNtCsiNekjdl96nZ_4core4hash11BuildHasher12build_hasher: %self"}
!134 = !{!135}
!135 = distinct !{!135, !136, !"_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main: %self"}
!136 = distinct !{!136, !"_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main"}
!137 = !{!138, !139, !141}
!138 = distinct !{!138, !136, !"_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main: %state"}
!139 = distinct !{!139, !140, !"_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsRReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main: %self"}
!140 = distinct !{!140, !"_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsRReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main"}
!141 = distinct !{!141, !140, !"_RINvXs3_NtNtCsiNekjdl96nZ_4core4hash5implsRReNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main: %state"}
!142 = !{!135, !139}
!143 = !{!144, !146, !147, !149, !150, !152, !135, !138, !139, !141}
!144 = distinct !{!144, !145, !"_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher9write_strCsiDVE7SL2icj_4main: %self"}
!145 = distinct !{!145, !"_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher9write_strCsiDVE7SL2icj_4main"}
!146 = distinct !{!146, !145, !"_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher9write_strCsiDVE7SL2icj_4main: %s.0"}
!147 = distinct !{!147, !148, !"_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher9write_str: %self"}
!148 = distinct !{!148, !"_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher9write_str"}
!149 = distinct !{!149, !148, !"_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher9write_str: %s.0"}
!150 = distinct !{!150, !151, !"_RINvXs0_NtNtCsiNekjdl96nZ_4core4hash5implseNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main: %self.0"}
!151 = distinct !{!151, !"_RINvXs0_NtNtCsiNekjdl96nZ_4core4hash5implseNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main"}
!152 = distinct !{!152, !151, !"_RINvXs0_NtNtCsiNekjdl96nZ_4core4hash5implseNtB8_4Hash4hashNtNtNtCs6dJFaLZZr4u_3std4hash6random13DefaultHasherECsiDVE7SL2icj_4main: %state"}
!153 = !{!146, !149, !150, !135, !139}
!154 = !{!155, !157}
!155 = distinct !{!155, !156, !"_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher6finishCsiDVE7SL2icj_4main: %self"}
!156 = distinct !{!156, !"_RNvXs3_NtNtCsiNekjdl96nZ_4core4hash3sipINtB5_6HasherNtB5_11Sip13RoundsENtB7_6Hasher6finishCsiDVE7SL2icj_4main"}
!157 = distinct !{!157, !158, !"_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher6finish: %self"}
!158 = distinct !{!158, !"_RNvXs2_NtNtCs6dJFaLZZr4u_3std4hash6randomNtB5_13DefaultHasherNtNtCsiNekjdl96nZ_4core4hash6Hasher6finish"}
!159 = !{i64 3120247087850855867}
!160 = !{i64 9110225716857113536}
!161 = !{!162}
!162 = distinct !{!162, !163, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiDVE7SL2icj_4main: %_1"}
!163 = distinct !{!163, !"_RNCINvNtCs6dJFaLZZr4u_3std2rt10lang_startuE0CsiDVE7SL2icj_4main"}
!164 = !{i64 2798940808662262899}
!165 = !{i8 0, i8 2}
!166 = !{!167, !169, !171, !173}
!167 = distinct !{!167, !168, !"_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE11get_or_initNvNvNvMNtNtBe_4hash6randomNtB2d_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main: %i"}
!168 = distinct !{!168, !"_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE11get_or_initNvNvNvMNtNtBe_4hash6randomNtB2d_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main"}
!169 = distinct !{!169, !170, !"_RNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB8_11RandomState3new4KEYS0s_0CsiDVE7SL2icj_4main: %__rust_std_internal_init"}
!170 = distinct !{!170, !"_RNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtB8_11RandomState3new4KEYS0s_0CsiDVE7SL2icj_4main"}
!171 = distinct !{!171, !172, !"_RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsiDVE7SL2icj_4main: argument 0"}
!172 = distinct !{!172, !"_RNvYNCNKNvNvMNtNtCs6dJFaLZZr4u_3std4hash6randomNtBb_11RandomState3new4KEYS0s_0INtNtNtCsiNekjdl96nZ_4core3ops8function6FnOnceTINtNtB1l_6option6OptionQIB20_INtNtB1l_4cell4CellTyyEEEEEE9call_onceCsiDVE7SL2icj_4main"}
!173 = distinct !{!173, !174, !"_RINvMs2_NtNtCs6dJFaLZZr4u_3std6thread5localINtB6_8LocalKeyINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEE8try_withNCNvMNtNtBa_4hash6randomNtB1M_11RandomState3new0B25_ECsiDVE7SL2icj_4main: %_0"}
!174 = distinct !{!174, !"_RINvMs2_NtNtCs6dJFaLZZr4u_3std6thread5localINtB6_8LocalKeyINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEE8try_withNCNvMNtNtBa_4hash6randomNtB1M_11RandomState3new0B25_ECsiDVE7SL2icj_4main"}
!175 = !{!173}
!176 = !{!177, !173}
!177 = distinct !{!177, !178, !"_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main: argument 0"}
!178 = distinct !{!178, !"_RINvMs0_NtNtNtNtCs6dJFaLZZr4u_3std3sys12thread_local6native4lazyINtB6_7StorageINtNtCsiNekjdl96nZ_4core4cell4CellTyyEEzE16get_or_init_slowNvNvNvMNtNtBe_4hash6randomNtB2i_11RandomState3new4KEYS27___rust_std_internal_init_fnECsiDVE7SL2icj_4main"}
!179 = !{!180}
!180 = distinct !{!180, !181, !"_RNvMs1_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE6insertCsiDVE7SL2icj_4main: %self"}
!181 = distinct !{!181, !"_RNvMs1_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE6insertCsiDVE7SL2icj_4main"}
!182 = !{!183}
!183 = distinct !{!183, !184, !"_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE25find_or_find_insert_indexNCINvNtB8_3map14equivalent_keyBQ_BQ_mE0NCINvB1r_11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main: %self"}
!184 = distinct !{!184, !"_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE25find_or_find_insert_indexNCINvNtB8_3map14equivalent_keyBQ_BQ_mE0NCINvB1r_11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main"}
!185 = !{!186, !183, !180}
!186 = distinct !{!186, !187, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner31find_or_find_insert_index_inner: %self"}
!187 = distinct !{!187, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner31find_or_find_insert_index_inner"}
!188 = !{!189, !190}
!189 = distinct !{!189, !184, !"_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE25find_or_find_insert_indexNCINvNtB8_3map14equivalent_keyBQ_BQ_mE0NCINvB1r_11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main: argument 1"}
!190 = distinct !{!190, !184, !"_RINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB6_8RawTableTRemEE25find_or_find_insert_indexNCINvNtB8_3map14equivalent_keyBQ_BQ_mE0NCINvB1r_11make_hasherBQ_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0ECsiDVE7SL2icj_4main: %hasher"}
!191 = !{!186}
!192 = !{!186, !183, !189, !190, !180}
!193 = !{!194}
!194 = distinct !{!194, !195, !"_RNCINvNtCsgIrrxA641RM_9hashbrown3map14equivalent_keyReBO_mE0CsiDVE7SL2icj_4main: %x"}
!195 = distinct !{!195, !"_RNCINvNtCsgIrrxA641RM_9hashbrown3map14equivalent_keyReBO_mE0CsiDVE7SL2icj_4main"}
!196 = !{!197}
!197 = distinct !{!197, !198, !"_RNvXCsgIrrxA641RM_9hashbrownReINtB2_10EquivalentBq_E10equivalentCsiDVE7SL2icj_4main: %key"}
!198 = distinct !{!198, !"_RNvXCsgIrrxA641RM_9hashbrownReINtB2_10EquivalentBq_E10equivalentCsiDVE7SL2icj_4main"}
!199 = !{!200}
!200 = distinct !{!200, !201, !"_RNvXs7_NtNtCsiNekjdl96nZ_4core3cmp5implsReNtB7_9PartialEq2eqCsiDVE7SL2icj_4main: %other"}
!201 = distinct !{!201, !"_RNvXs7_NtNtCsiNekjdl96nZ_4core3cmp5implsReNtB7_9PartialEq2eqCsiDVE7SL2icj_4main"}
!202 = !{!200, !197, !194}
!203 = !{!204, !205, !206, !207, !186, !183, !189, !190, !180}
!204 = distinct !{!204, !201, !"_RNvXs7_NtNtCsiNekjdl96nZ_4core3cmp5implsReNtB7_9PartialEq2eqCsiDVE7SL2icj_4main: %self"}
!205 = distinct !{!205, !198, !"_RNvXCsgIrrxA641RM_9hashbrownReINtB2_10EquivalentBq_E10equivalentCsiDVE7SL2icj_4main: %self"}
!206 = distinct !{!206, !195, !"_RNCINvNtCsgIrrxA641RM_9hashbrown3map14equivalent_keyReBO_mE0CsiDVE7SL2icj_4main: %_1"}
!207 = distinct !{!207, !208, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main: %_1"}
!208 = distinct !{!208, !"_RNCINvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB8_8RawTableTRemEE25find_or_find_insert_indexNCINvNtBa_3map14equivalent_keyBS_BS_mE0NCINvB1t_11make_hasherBS_mNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE0E0CsiDVE7SL2icj_4main"}
!209 = !{!"branch_weights", i32 2146410443, i32 1073205}
!210 = !{!"branch_weights", !"expected", i32 -2147483648, i32 0}
!211 = !{!212, !186, !183, !189, !190, !180}
!212 = distinct !{!212, !213, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_index: %self"}
!213 = distinct !{!213, !"_RNvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB5_13RawTableInner16fix_insert_index"}
!214 = !{!215, !217, !180}
!215 = distinct !{!215, !216, !"_RNvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEE22insert_tagged_at_indexCsiDVE7SL2icj_4main: %self"}
!216 = distinct !{!216, !"_RNvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEE22insert_tagged_at_indexCsiDVE7SL2icj_4main"}
!217 = distinct !{!217, !216, !"_RNvMs6_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEE22insert_tagged_at_indexCsiDVE7SL2icj_4main: %value"}
!218 = !{!215}
!219 = !{!215, !180}
!220 = !{!217}
!221 = !{!222}
!222 = distinct !{!222, !223, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main: %_1"}
!223 = distinct !{!223, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map7HashMapRemEECsiDVE7SL2icj_4main"}
!224 = !{!225}
!225 = distinct !{!225, !226, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main: %_1"}
!226 = distinct !{!226, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3map7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateEECsiDVE7SL2icj_4main"}
!227 = !{!228}
!228 = distinct !{!228, !229, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3raw8RawTableTRemEEECsiDVE7SL2icj_4main: %_1"}
!229 = distinct !{!229, !"_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueINtNtCsgIrrxA641RM_9hashbrown3raw8RawTableTRemEEECsiDVE7SL2icj_4main"}
!230 = !{!231}
!231 = distinct !{!231, !232, !"_RNvXsg_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiDVE7SL2icj_4main: %self"}
!232 = distinct !{!232, !"_RNvXsg_NtCsgIrrxA641RM_9hashbrown3rawINtB5_8RawTableTRemEENtNtNtCsiNekjdl96nZ_4core3ops4drop4Drop4dropCsiDVE7SL2icj_4main"}
!233 = !{!234}
!234 = distinct !{!234, !235, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner16drop_inner_tableTRemENtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main: %self"}
!235 = distinct !{!235, !"_RINvMsa_NtCsgIrrxA641RM_9hashbrown3rawNtB6_13RawTableInner16drop_inner_tableTRemENtNtCs5SeityxpVkl_5alloc5alloc6GlobalECsiDVE7SL2icj_4main"}
!236 = !{!234, !231, !228, !225, !222}
!237 = !{i64 -3460494523665845141}
!238 = !{i64 8}
!239 = !{!240}
!240 = distinct !{!240, !241, !"_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtReNtB6_5Debug3fmtCsiDVE7SL2icj_4main: %self"}
!241 = distinct !{!241, !"_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtReNtB6_5Debug3fmtCsiDVE7SL2icj_4main"}
!242 = !{!243}
!243 = distinct !{!243, !241, !"_RNvXs1g_NtCsiNekjdl96nZ_4core3fmtReNtB6_5Debug3fmtCsiDVE7SL2icj_4main: %f"}
!244 = !{i64 -5166911866962009400}
!245 = !{i64 4}
!246 = !{!247}
!247 = distinct !{!247, !248, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %f"}
!248 = distinct !{!248, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt"}
!249 = !{!250}
!250 = distinct !{!250, !248, !"_RNvXsW_NtNtCsiNekjdl96nZ_4core3fmt3nummNtB7_5Debug3fmt: %self"}
!251 = !{i64 7164733776259056270}
!252 = !{!253}
!253 = distinct !{!253, !254, !"_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le: %buf.0"}
!254 = distinct !{!254, !"_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le"}
!255 = !{!256}
!256 = distinct !{!256, !257, !"_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_rounds: %state"}
!257 = distinct !{!257, !"_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_rounds"}
!258 = !{!259}
!259 = distinct !{!259, !260, !"_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_rounds: %state"}
!260 = distinct !{!260, !"_RNvXs6_NtNtCsiNekjdl96nZ_4core4hash3sipNtB5_11Sip13RoundsNtB5_3Sip8c_rounds"}
!261 = !{!262}
!262 = distinct !{!262, !263, !"_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le: %buf.0"}
!263 = distinct !{!263, !"_RNvNtNtCsiNekjdl96nZ_4core4hash3sip9u8to64_le"}
!264 = !{i64 3932383458609876563}
!265 = !{!266}
!266 = distinct !{!266, !267, !"_RNvMs0_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE4iterCsiDVE7SL2icj_4main: %self"}
!267 = distinct !{!267, !"_RNvMs0_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE4iterCsiDVE7SL2icj_4main"}
!268 = !{!269}
!269 = distinct !{!269, !267, !"_RNvMs0_NtCsgIrrxA641RM_9hashbrown3mapINtB5_7HashMapRemNtNtNtCs6dJFaLZZr4u_3std4hash6random11RandomStateE4iterCsiDVE7SL2icj_4main: %_0"}
!270 = !{!271, !269, !266}
!271 = distinct !{!271, !272, !"_RNvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB5_12RawIterRangeTRemEE3newCsiDVE7SL2icj_4main: %_0"}
!272 = distinct !{!272, !"_RNvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB5_12RawIterRangeTRemEE3newCsiDVE7SL2icj_4main"}
!273 = !{!274, !276, !278, !280}
!274 = distinct !{!274, !275, !"_RINvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB6_12RawIterRangeTRemEE9next_implKb0_ECsiDVE7SL2icj_4main: %self"}
!275 = distinct !{!275, !"_RINvMsi_NtCsgIrrxA641RM_9hashbrown3rawINtB6_12RawIterRangeTRemEE9next_implKb0_ECsiDVE7SL2icj_4main"}
!276 = distinct !{!276, !277, !"_RNvXsG_NtCsgIrrxA641RM_9hashbrown3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsiDVE7SL2icj_4main: %self"}
!277 = distinct !{!277, !"_RNvXsG_NtCsgIrrxA641RM_9hashbrown3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsiDVE7SL2icj_4main"}
!278 = distinct !{!278, !279, !"_RNvXsy_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsiDVE7SL2icj_4main: %self"}
!279 = distinct !{!279, !"_RNvXsy_NtNtNtCs6dJFaLZZr4u_3std11collections4hash3mapINtB5_4IterRemENtNtNtNtCsiNekjdl96nZ_4core4iter6traits8iterator8Iterator4nextCsiDVE7SL2icj_4main"}
!280 = distinct !{!280, !281, !"_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsiDVE7SL2icj_4main: %entries"}
!281 = distinct !{!281, !"_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsiDVE7SL2icj_4main"}
!282 = !{!283, !280}
!283 = distinct !{!283, !281, !"_RINvMs7_NtNtCsiNekjdl96nZ_4core3fmt8buildersNtB6_8DebugMap7entriesRReRmINtNtNtNtCs6dJFaLZZr4u_3std11collections4hash3map4IterB13_mEECsiDVE7SL2icj_4main: %self"}
!284 = !{!"address", !"read_provenance"}
!285 = !{!280}
!286 = !{i64 2151580987132118383}
!287 = !{i64 -2624081020897602054}
