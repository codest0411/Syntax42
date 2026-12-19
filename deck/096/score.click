// Click Modular Router configuration for Syntax42 packet pipeline
define($SCORE 42, $PORT 4242, $MAX_RATE 100);

FromDevice(eth0, PROMISC true)
  -> c :: Classifier(12/0800, 12/0806, -)
  -> Strip(14)
  -> CheckIPHeader(INTERFACES 10.0.0.1/24)
  -> ip_filter :: IPFilter(
       allow dst tcp port $PORT,
       allow icmp,
       drop all
     )
  -> parity :: IPClassifier(ip id % 2 == 0, -)
  -> even_cnt :: Counter
  -> Queue(64)
  -> TimedSource(INTERVAL 1s, DATA \<00 2a>)
  -> Print("Syntax42 packet score=42")
  -> Discard;

parity[1] -> odd_cnt :: Counter -> Discard;
c[1] -> ARPResponder(10.0.0.1 00:11:22:33:44:55) -> ToDevice(eth0);
c[2] -> Discard;

Script(
  TYPE ACTIVE,
  set total $(add 6 36),
  print "answer=$total even=$(even_cnt.count) odd=$(odd_cnt.count)",
  stop
);
