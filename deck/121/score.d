#!/usr/sbin/dtrace -s
#pragma D option quiet

BEGIN {
    score = 6 * 7;
    fact6 = 1 * 2 * 3 * 4 * 5 * 6;
    temp_c = 100;
    temp_f = temp_c * 9 / 5 + 32;
    target = 42;
    guess = 40;
    parity = (score % 2 == 0) ? "even" : "odd";
    verdict = (guess < target) ? "higher" : ((guess > target) ? "lower" : "correct");
    printf("Syntax42 score=%d fact6=%d tempF=%d parity=%s guess=%s\n",
           score, fact6, temp_f, parity, verdict);
    start_ts = timestamp;
}

syscall:::entry
/pid == $target || execname != ""/
{
    self->ts = timestamp;
    @calls[probefunc] = count();
}

syscall:::return
/self->ts/
{
    dt = timestamp - self->ts;
    @min_ns = min(dt);
    @max_ns = max(dt);
    @avg_ns = avg(dt);
    self->ts = 0;
}

tick-1s {
    exit(0);
}

END {
    printf("\nSyscall frequency (top 5):\n");
    trunc(@calls, 5);
    printa("  %-20s %@d\n", @calls);
    printa("Latency ns min=%@d max=%@d avg=%@d\n", @min_ns, @max_ns, @avg_ns);
}
