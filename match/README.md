# `match`

`match scrutinee { PAT => expr, ... }` tests the value against each arm's pattern from top to bottom and
evaluates the first arm that matches (optionally refined by an `if` guard). Patterns can be literals,
ranges (`a..=b`), alternatives (`A | B`), wildcards (`_`), bindings, and destructuring of
structs/enums/tuples/slices. A `match` is an expression - all arms have the same type - and it must be
*exhaustive*: the compiler rejects it unless every possible value is covered.

## Example

`http_class(code: u16)` maps `200`, `301 | 302`, `404`, `500..=599` and `_` to 1, 2, 3, 4, 0.
Output: `http_class(302, 503, 7) = (2, 4, 0)`.

## In LLVM IR

**O0**: the single-value and `|` arms compile to one LLVM `switch` (note `301` and `302` both target
`bb6` - an or-pattern is just two switch cases to the same block). The range arm can't be a `switch`
case, so the switch's default `bb2` tests `500 <= code` and `code <= 599`; failing that falls through to
the `_` arm `bb1`:

```llvm
  switch i16 %code, label %bb2 [
    i16 200, label %bb7
    i16 301, label %bb6
    i16 302, label %bb6
    i16 404, label %bb5
  ]
bb2:
  %_2 = icmp ule i16 500, %code
  br i1 %_2, label %bb4, label %bb1
...
bb1:                                    ; `_ => 0`
  store i32 0, ptr %_0, align 4
  br label %bb8
bb4:
  %_3 = icmp ule i16 %code, 599
  br i1 %_3, label %bb3, label %bb1
bb3:                                    ; `500..=599 => 4`
  store i32 4, ptr %_0, align 4
  br label %bb8
```

**O2**: the `switch` stays; the arm values flow into a `phi`. The range check is turned into the classic
single unsigned compare `(code - 500) < 100`, and choosing between the range arm and `_` becomes a
`select`. Because of exhaustiveness LLVM knows the result is in `range(i32 0, 5)`:

```llvm
define dso_local noundef range(i32 0, 5) i32 @http_class(i16 noundef %code) ... {
start:
  switch i16 %code, label %bb2 [
    i16 200, label %bb8
    i16 301, label %bb6
    i16 302, label %bb6
    i16 404, label %bb5
  ]
bb2:
  %0 = add i16 %code, -500
  %or.cond = icmp ult i16 %0, 100
  %. = select i1 %or.cond, i32 4, i32 0
  br label %bb8
...
bb8:
  %_0.sroa.0.0 = phi i32 [ 3, %bb5 ], [ 1, %start ], [ %., %bb2 ], [ 2, %bb6 ]
  ret i32 %_0.sroa.0.0
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
