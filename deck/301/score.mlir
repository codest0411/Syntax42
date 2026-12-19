module @syntax42 {
  func.func @answer() -> i32 {
    %a = arith.constant 6 : i32
    %b = arith.constant 7 : i32
    %res = arith.muli %a, %b : i32
    return %res : i32
  }

  func.func @fibonacci(%n: index) -> i32 {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %z = arith.constant 0 : i32
    %o = arith.constant 1 : i32
    %a, %b = scf.for %i = %c0 to %n step %c1 iter_args(%cur = %z, %nxt = %o) -> (i32, i32) {
      %sum = arith.addi %cur, %nxt : i32
      scf.yield %nxt, %sum : i32, i32
    }
    return %a : i32
  }

  func.func @factorial(%n: index) -> i32 {
    %c1 = arith.constant 1 : index
    %limit = arith.addi %n, %c1 : index
    %one = arith.constant 1 : i32
    %res = scf.for %i = %c1 to %limit step %c1 iter_args(%acc = %one) -> (i32) {
      %iv = arith.index_cast %i : index to i32
      %next = arith.muli %acc, %iv : i32
      scf.yield %next : i32
    }
    return %res : i32
  }

  func.func @gcd(%a0: i32, %b0: i32) -> i32 {
    %c0 = arith.constant 0 : i32
    %res:2 = scf.while (%a = %a0, %b = %b0) : (i32, i32) -> (i32, i32) {
      %cond = arith.cmpi ne, %b, %c0 : i32
      scf.condition(%cond) %a, %b : i32, i32
    } do {
    ^bb0(%x: i32, %y: i32):
      %rem = arith.remsi %x, %y : i32
      scf.yield %y, %rem : i32, i32
    }
    return %res#0 : i32
  }

  func.func @guess_check(%secret: i32, %guess: i32) -> i32 {
    %lt = arith.cmpi slt, %guess, %secret : i32
    %r = scf.if %lt -> (i32) {
      %higher = arith.constant 1 : i32
      scf.yield %higher : i32
    } else {
      %gt = arith.cmpi sgt, %guess, %secret : i32
      %r2 = scf.if %gt -> (i32) {
        %lower = arith.constant -1 : i32
        scf.yield %lower : i32
      } else {
        %exact = arith.constant 0 : i32
        scf.yield %exact : i32
      }
      scf.yield %r2 : i32
    }
    return %r : i32
  }

  func.func @array_minmax(%buf: memref<5xi32>) -> (i32, i32) {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c5 = arith.constant 5 : index
    %first = memref.load %buf[%c0] : memref<5xi32>
    %mn, %mx = scf.for %i = %c1 to %c5 step %c1 iter_args(%cur_mn = %first, %cur_mx = %first) -> (i32, i32) {
      %v = memref.load %buf[%i] : memref<5xi32>
      %nmn = arith.minsi %cur_mn, %v : i32
      %nmx = arith.maxsi %cur_mx, %v : i32
      scf.yield %nmn, %nmx : i32, i32
    }
    return %mn, %mx : i32, i32
  }

  func.func @c_to_f(%c: f64) -> f64 {
    %k = arith.constant 1.8 : f64
    %off = arith.constant 32.0 : f64
    %scaled = arith.mulf %c, %k : f64
    %f = arith.addf %scaled, %off : f64
    return %f : f64
  }

  func.func @is_even(%n: i32) -> i1 {
    %c2 = arith.constant 2 : i32
    %c0 = arith.constant 0 : i32
    %rem = arith.remsi %n, %c2 : i32
    %ok = arith.cmpi eq, %rem, %c0 : i32
    return %ok : i1
  }
}
