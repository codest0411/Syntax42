#include <core.p4>
#include <v1model.p4>

const bit<16> TARGET_SCORE = 6 * 7;

header syntax42_t {
    bit<8>  op;
    bit<16> a;
    bit<16> b;
    bit<16> result;
    bit<8>  flags;
}

struct metadata_t {
    bit<16> min_val;
    bit<16> max_val;
    bit<8>  guess_hint;
    bit<1>  is_even;
}

struct headers_t { syntax42_t s42; }

parser MyParser(packet_in pkt, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t sm) {
    state start {
        pkt.extract(hdr.s42);
        transition accept;
    }
}

control MyIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t sm) {
    action eval_calc() {
        if (hdr.s42.op == 1) { hdr.s42.result = hdr.s42.a + hdr.s42.b; }
        else if (hdr.s42.op == 2) { hdr.s42.result = hdr.s42.a - hdr.s42.b; }
        else if (hdr.s42.op == 3) { hdr.s42.result = hdr.s42.a * hdr.s42.b; }
        else { hdr.s42.result = TARGET_SCORE; }
    }

    action check_guess_and_parity() {
        meta.is_even = (bit<1>)(hdr.s42.a & 1 == 0 ? 1 : 0);
        if (hdr.s42.a < TARGET_SCORE) { meta.guess_hint = 1; }
        else if (hdr.s42.a > TARGET_SCORE) { meta.guess_hint = 2; }
        else { meta.guess_hint = 0; }
    }

    action update_minmax() {
        meta.min_val = hdr.s42.a < hdr.s42.b ? hdr.s42.a : hdr.s42.b;
        meta.max_val = hdr.s42.a > hdr.s42.b ? hdr.s42.a : hdr.s42.b;
    }

    table challenge_dispatch {
        key = { hdr.s42.op : exact; }
        actions = { eval_calc; NoAction; }
        default_action = eval_calc();
    }

    apply {
        if (hdr.s42.isValid()) {
            challenge_dispatch.apply();
            check_guess_and_parity();
            update_minmax();
            hdr.s42.flags = (bit<8>)meta.guess_hint | ((bit<8>)meta.is_even << 4);
        }
    }
}

control MyEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t sm) { apply {} }
control MyVerify(inout headers_t hdr, inout metadata_t meta) { apply {} }
control MyCompute(inout headers_t hdr, inout metadata_t meta) { apply {} }
control MyDeparser(packet_out pkt, in headers_t hdr) { apply { pkt.emit(hdr.s42); } }

V1Switch(MyParser(), MyVerify(), MyIngress(), MyEgress(), MyCompute(), MyDeparser()) main;
