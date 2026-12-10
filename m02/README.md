# M02 — Combinational Logic

Each code block below is a separate HDLBits submission. Do not paste all five modules into one HDLBits editor.

## Progress

- [x] AND gate using `assign`
- [x] 2-to-1 mux using `assign`
- [x] Half adder using `assign`
- [ x] AND gate using `always @(*)`
- [ x] 2-to-1 mux using `always @(*)`

## 1. AND gate — assign

The output is 1 only when both inputs are 1.

```verilog
module top_module (
    input a,
    input b,
    output out
);
    assign out = a & b;
endmodule
```

## 2. 2-to-1 mux — assign

When `sel=0`, choose `a`. When `sel=1`, choose `b`.

```verilog
module top_module (
    input a,
    input b,
    input sel,
    output out
);
    assign out = sel ? b : a;
endmodule
```

## 3. Half adder — assign

`sum` is the low bit of `a+b`; `cout` is the carry bit.

```verilog
module top_module (
    input a,
    input b,
    output cout,
    output sum
);
    assign sum  = a ^ b;
    assign cout = a & b;
endmodule
```

## 4. AND gate — always @(*)

This describes the same circuit as the first AND gate.

```verilog
module top_module (
    input a,
    input b,
    output reg out
);
    always @(*) begin
        out = a & b;
    end
endmodule
```

## 5. 2-to-1 mux — always @(*)

Both branches assign `out`, so the circuit does not need to remember an old value.

```verilog
module top_module (
    input a,
    input b,
    input sel,
    output reg out
);
    always @(*) begin
        if (sel)
            out = b;
        else
            out = a;
    end
endmodule
```

## What I learned

- `assign` and `always @(*)` can both describe combinational logic.
- `@(*)` reevaluates the block when an input used in it changes.
- An output must be assigned on every path through a combinational block.
- If I remove the mux's `else`, `out` may need to retain its previous value, which can infer a latch.
- `reg` in these `always @(*)` examples does not mean a clocked flip-flop.
