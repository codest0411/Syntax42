program syntax42.aleo;

record ScoreTicket:
    owner as address.private;
    points as u32.private;

struct Bounds:
    min_val as u32;
    max_val as u32;

function answer42:
    mul 6u32 7u32 into r0;
    output r0 as u32.public;

closure fibonacci8:
    input r0 as u32;
    add 0u32 1u32 into r1;
    add 1u32 1u32 into r2;
    add r1 r2 into r3;
    add r2 r3 into r4;
    add r3 r4 into r5;
    add r4 r5 into r6;
    add r5 r6 into r7;
    output r7 as u32;

closure factorial6:
    mul 1u32 2u32 into r0;
    mul r0 3u32 into r1;
    mul r1 4u32 into r2;
    mul r2 5u32 into r3;
    mul r3 6u32 into r4;
    output r4 as u32;

closure is_even:
    input r0 as u32;
    rem r0 2u32 into r1;
    is.eq r1 0u32 into r2;
    output r2 as boolean;

closure guess_check:
    input r0 as u32;
    input r1 as u32;
    lt r0 r1 into r2;
    gt r0 r1 into r3;
    ternary r3 2u8 0u8 into r4;
    ternary r2 1u8 r4 into r5;
    output r5 as u8;

closure c_to_f:
    input r0 as u32;
    mul r0 9u32 into r1;
    div r1 5u32 into r2;
    add r2 32u32 into r3;
    output r3 as u32;

closure calc:
    input r0 as u32;
    input r1 as u32;
    input r2 as u8;
    add r0 r1 into r3;
    sub r0 r1 into r4;
    mul r0 r1 into r5;
    is.eq r2 0u8 into r6;
    is.eq r2 1u8 into r7;
    ternary r7 r4 r5 into r8;
    ternary r6 r3 r8 into r9;
    output r9 as u32;

function mint_score:
    input r0 as address.private;
    input r1 as u32.public;
    call fibonacci8 r1 into r2;
    call factorial6 into r3;
    call c_to_f 25u32 into r4;
    cast r0 r1 into r5 as ScoreTicket.record;
    output r5 as ScoreTicket.record;
    output r4 as u32.public;
