// Syntax42 Distributed Challenge Network in OMNeT++ NED
package syntax42;

channel ScoreLink extends ned.DatarateChannel
{
    datarate = 42Mbps;
    delay = 1ms;
    per = 0;
}

simple ChallengeNode
{
    parameters:
        int answer = default(6 * 7);
        int fibN = default(10);
        int secret = default(42);
        double tempCelsius = default(25.0);
        @display("i=block/process");
    gates:
        inout port[];
}

module ClusterRack
{
    parameters:
        int workers = default(3);
    gates:
        inout uplink;
    submodules:
        node[workers]: ChallengeNode;
    connections:
        node[0].port++ <--> ScoreLink <--> uplink;
        for i=0..workers-2 {
            node[i].port++ <--> ScoreLink <--> node[i+1].port++;
        }
}

network Syntax42Net
{
    parameters:
        int numNodes = default(5);
    submodules:
        coordinator: ChallengeNode;
        worker[numNodes]: ChallengeNode;
    connections:
        for i=0..numNodes-1 {
            coordinator.port++ <--> ScoreLink <--> worker[i].port++;
        }
}
