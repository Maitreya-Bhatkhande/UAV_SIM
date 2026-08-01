clear
clc

%% -----------------------------
% UDP Receivers
%% -----------------------------

uRanges = udpport("datagram","LocalPort",25000);
uAngles = udpport("datagram","LocalPort",25001);

disp("Waiting for LiDAR data..."); %[output:622695eb]

%% -----------------------------
% Create SLAM object
%% -----------------------------

slamObj = lidarSLAM(10,20,1000);
slamObj.ScanRegistrationMethod = "PhaseCorrelation";
slamObj.TranslationSearchRange = [1 1];
slamObj.RotationSearchRange = deg2rad(15);
slamObj.OptimizationInterval = 20;
slamObj.LoopClosureThreshold = 300;
slamObj.LoopClosureSearchRadius = 5;

slamObj.MovementThreshold = [0.10 deg2rad(1)];

acceptedScans = 0;
receivedScans = 0;

figure('Name','Ground Control Station'); %[output:2610251e]

ax = axes; %[output:2610251e]

grid on %[output:2610251e]
hold on %[output:2610251e]

while true %[output:group:5e08ce60]

    if uRanges.NumDatagramsAvailable > 0

        pkt = read(uRanges,1);

        bytes = uint8(pkt.Data);

        ranges = typecast(bytes,'single');

    end

    if uAngles.NumDatagramsAvailable > 0

        pkt = read(uAngles,1);

        bytes = uint8(pkt.Data);

        angles = typecast(bytes,'single');

    end

    if exist('ranges','var') && exist('angles','var')
        receivedScans = receivedScans + 1;

        if mod(receivedScans,5)~=0

            clear ranges angles;

            pause(0.001);

            continue;

        end

        % Create MATLAB lidarScan object
scan = lidarScan(double(ranges), double(angles));

% Feed it to SLAM
tic
[isAccepted, loopClosureInfo, optimInfo] = addScan(slamObj, scan);
t = toc;

fprintf("addScan : %.2f ms\n", t*1000); %[output:45da3e35] %[output:2381cf4f] %[output:17de5e9f] %[output:098b7334] %[output:6c8919c9] %[output:70edb3e8] %[output:2214d126] %[output:30bf0674] %[output:0181393f] %[output:92ce9598] %[output:0a430491] %[output:1e3dada8] %[output:52eed657] %[output:5c5390fe] %[output:3a64af13] %[output:866e434f] %[output:9fb8eee3] %[output:6f3e048e] %[output:9adc79d1] %[output:8ee59d99] %[output:56f34852] %[output:5ae0142a] %[output:6eb3da85] %[output:933e251b] %[output:7638d272] %[output:6c129340] %[output:057bd938] %[output:8f2210a7] %[output:2164791a] %[output:1e1432f6] %[output:71b653b7] %[output:0677dd35] %[output:0104bcde] %[output:9b96a9fc] %[output:1d4fb3a6] %[output:9ecd4e04] %[output:554c60ec] %[output:20388a57] %[output:1e43cd9b] %[output:8341b593] %[output:6b9757ee] %[output:2e6b017e] %[output:230e6403] %[output:51238b15] %[output:7a92739f] %[output:4d0b2866] %[output:499f4a49] %[output:2d4e697d] %[output:60c642d2] %[output:62ebc9cb] %[output:3d0f91fa] %[output:79a27005] %[output:645d364b] %[output:221e6789] %[output:066a8395] %[output:519722c1] %[output:97c8ea53] %[output:83af1650] %[output:3fae2519] %[output:2853e67a] %[output:94ed23f4] %[output:135756d5] %[output:158cbb16] %[output:22449343] %[output:3375c92f] %[output:77f7a178] %[output:29b78819] %[output:8cf4ecfd] %[output:62b63c1d] %[output:4ee065ff] %[output:2184aa7a] %[output:89e3723a] %[output:7f89d28b] %[output:28f6e47d] %[output:6cef5a1c] %[output:47aea8df] %[output:25ffd635] %[output:65fcff5f] %[output:8f3b118a] %[output:5bbba603] %[output:8e92ee86] %[output:764363b7] %[output:81c8ca44] %[output:5fcf6045] %[output:0e938d2f] %[output:7dd83040] %[output:19856a9b] %[output:1be21300] %[output:8339464f] %[output:52e4fa87] %[output:198cef11] %[output:9e02fc87] %[output:760ecf01] %[output:36ade338] %[output:26ba5cb9] %[output:797da41a] %[output:45d79678] %[output:6d6ea17a] %[output:82f7ba3e] %[output:1ef1ae21] %[output:7b5671bd] %[output:4ac99f0a] %[output:50e006e6] %[output:2412be23] %[output:5e8d9833] %[output:6892ea83] %[output:1791ef5a] %[output:87837d07] %[output:365e2f5f] %[output:665a3d0b] %[output:8db6342d] %[output:98b1955e] %[output:49cf3984] %[output:4b48eb1a] %[output:561af44e] %[output:109c66ad] %[output:4c602a6c] %[output:9095c7a7] %[output:5032e02a] %[output:6084a84a]

disp(loopClosureInfo) %[output:0021eac1] %[output:86a8029f] %[output:2541b092] %[output:46763e6b] %[output:81f700e7] %[output:0f3008b1] %[output:2b5340db] %[output:8b88bc93] %[output:99a5b85a] %[output:96611aed] %[output:182d5d72] %[output:0a8025ff] %[output:05c06ef4] %[output:2aea9163] %[output:67fbe1b9] %[output:07c6e1a8] %[output:001e84ad] %[output:634c97a3] %[output:7ebde9d5] %[output:9fe68d57] %[output:1e529250] %[output:2d16cd2e] %[output:51367e28] %[output:87e5ad8d] %[output:6928c332] %[output:2af294fd] %[output:2bec773b] %[output:927d8da9] %[output:2cd28761] %[output:9a501d5c] %[output:8f140337] %[output:3d6af23d] %[output:72a71c23] %[output:4a5e27aa] %[output:15b643c6] %[output:7f38abf5] %[output:199c5e27] %[output:0b4ae0c6] %[output:163b73f9] %[output:0fb6780d] %[output:2e9f2416] %[output:1004d91e] %[output:025ca53c] %[output:878ee7c1] %[output:7590b226] %[output:081f1232] %[output:0b1ce910] %[output:9dea033a] %[output:7411ed9f] %[output:96e9a5f1] %[output:9b6fa4ae] %[output:40b06f0f] %[output:2860a9eb] %[output:2629883e] %[output:7513c308] %[output:58c8e183] %[output:49030c86] %[output:1d46f01b] %[output:1f82b078] %[output:4d3f4cc1] %[output:330a25ec] %[output:6cd183b3] %[output:90ef2178] %[output:48b7b55e] %[output:65c91a8f] %[output:3b4658e2] %[output:5f389005] %[output:62301012] %[output:829ecf92] %[output:80d1ab21] %[output:272a8a89] %[output:2031d767] %[output:4bcbad1e] %[output:45415154] %[output:4b7695a5] %[output:69fa8173] %[output:6bf9fbf8] %[output:98d2317d] %[output:125bfe9e] %[output:36f8cab7] %[output:26ab8a3c] %[output:3d58722c] %[output:72fef5ad] %[output:08b14387] %[output:87a7d74d] %[output:9003f6fe] %[output:5552fcf1] %[output:5acee9b1] %[output:56671bc6] %[output:154b1aac] %[output:475ed784] %[output:45b71244] %[output:6666fd75] %[output:525d539a] %[output:7061ed1f] %[output:554fdad7] %[output:8a829d58] %[output:30533631] %[output:61737bb2] %[output:40a61fcd] %[output:68c8508d] %[output:0f9ba82f] %[output:9c09d3ae] %[output:5470fd38] %[output:9727e3e3] %[output:907af032] %[output:398dd2a9] %[output:71bb5168] %[output:4cc99ff0] %[output:38ba3ff3] %[output:49711bc8] %[output:282aeec7] %[output:8e615ab5] %[output:5d18434e] %[output:7a2b13ac] %[output:5633fe24] %[output:8eb0a5d2] %[output:95c2b4e1] %[output:29c3cc42] %[output:2d85db5e]
disp(optimInfo) %[output:7b30e1da] %[output:4e9a53c5] %[output:65faab7b] %[output:4520aaeb] %[output:4de363a4] %[output:2ceaf629] %[output:3f9e9b27] %[output:1c157935] %[output:72ad36c8] %[output:67989286] %[output:3f6c0112] %[output:55793171] %[output:430c2d4c] %[output:23d6d843] %[output:68bb5109] %[output:1784063f] %[output:5f673fb2] %[output:0aa182a4] %[output:209351d0] %[output:809ae930] %[output:5f71c7c4] %[output:16266037] %[output:13b84e6d] %[output:0efad98d] %[output:3cad5f2f] %[output:28f4ea00] %[output:5ef87a3d] %[output:7450b934] %[output:9213566d] %[output:8f5fdbfa] %[output:401312b5] %[output:8d89873c] %[output:3f9122e4] %[output:4f5be4e6] %[output:950a7c16] %[output:81d3014b] %[output:6ff3a471] %[output:0d2cd618] %[output:0a058c0b] %[output:5feed107] %[output:6d7fb066] %[output:9645a576] %[output:084f791d] %[output:5a8744d5] %[output:4ce6dfde] %[output:6a4036d5] %[output:4092c972] %[output:59f5a1f5] %[output:506adbb9] %[output:0bff5e62] %[output:5ec4bf31] %[output:4e347bb3] %[output:9f6f5100] %[output:3c74d6d2] %[output:2884a15a] %[output:26f801cd] %[output:804e35e4] %[output:3dca3cbe] %[output:2642071d] %[output:2e2dc3b5] %[output:8af68f66] %[output:9ce80c05] %[output:25152818] %[output:6af2a1b3] %[output:2af1b3c0] %[output:773b411f] %[output:8c575cb4] %[output:0cff50cd] %[output:691a7a23] %[output:7608dc13] %[output:2f0730b7] %[output:3a45fae9] %[output:6a03b343] %[output:29f9e303] %[output:400dc7ff] %[output:5d4e7afa] %[output:77ef32da] %[output:4d0e933e] %[output:9de43b35] %[output:22e1e86e] %[output:2efec95d] %[output:7ad58fc9] %[output:3c653b73] %[output:03cba89a] %[output:785ffa2f] %[output:5ad23b95] %[output:0fa8cec2] %[output:4e9872ab] %[output:0bb73f04] %[output:360866f0] %[output:1690905c] %[output:14697535] %[output:590265d8] %[output:77f38abf] %[output:679a1b10] %[output:06d99a00] %[output:45338930] %[output:763d60e9] %[output:747285b6] %[output:70a8e28f] %[output:2d48d942] %[output:735c4ccd] %[output:852f164a] %[output:91387714] %[output:71b43db1] %[output:7b5d65c0] %[output:8061d255] %[output:02c0fac4] %[output:67c0f3ff] %[output:79f0cb10] %[output:1d07a54f] %[output:174c681d] %[output:062231ba] %[output:574450e9] %[output:3d36a888] %[output:11429914] %[output:56712ee5] %[output:8fb346f5] %[output:85ff0376] %[output:937b14da]

if isAccepted

    acceptedScans = acceptedScans + 1;

    fprintf("Accepted Scan : %d\n",acceptedScans); %[output:3d971f2d] %[output:79e9fd37] %[output:2f202539] %[output:65a860fc] %[output:2eba617b] %[output:59143833] %[output:2d4d02aa] %[output:5f084ca0] %[output:894d6f86] %[output:3f790406] %[output:3f4f75bf] %[output:545475eb] %[output:6fc49c2d] %[output:7b288b8e] %[output:69d4b347] %[output:38384775] %[output:5eab111a] %[output:6fed0125] %[output:9f41dc95] %[output:301631ca] %[output:800593f9] %[output:131b904f] %[output:68152f45] %[output:13c6afc8] %[output:9d47072a] %[output:9fb1b5bd] %[output:63fc9860] %[output:65811587] %[output:567f4caf] %[output:7d425d99] %[output:2180d92c] %[output:01186ae7] %[output:94c4fa68] %[output:17721c4e] %[output:9fa09e96] %[output:91fb94b1] %[output:4f1c31e2] %[output:8d668ac3] %[output:76b20592] %[output:9db22485] %[output:8110eb97] %[output:615c06ac] %[output:51bc44f0] %[output:9675b2db] %[output:843345ea] %[output:7a61902c] %[output:92ceef24] %[output:0aa68ae4] %[output:7f08bdf9] %[output:5dc2b4fd] %[output:144c77cb] %[output:80b8cc61] %[output:50aee765] %[output:15f639e3] %[output:7e7015a6] %[output:93033929] %[output:3261a8f8] %[output:48925240] %[output:54490124] %[output:418fb38e] %[output:11970942] %[output:90607fc3] %[output:2d0d049a] %[output:25549f3b] %[output:43c67bf0] %[output:30d1542c] %[output:45b3d24f] %[output:8e2d7601] %[output:3822e7fc] %[output:0878ef26] %[output:19d00033] %[output:1c1e9e3a] %[output:3b07d4eb] %[output:800ce714] %[output:4b869b75] %[output:27e962ce] %[output:49002980] %[output:5ac8cd16] %[output:48ff036e] %[output:3b67031c] %[output:3b755135] %[output:4f22e0df] %[output:9cbc0d0c] %[output:71b086de] %[output:1359d914] %[output:14bc8e18] %[output:949299a2] %[output:036b3fb3] %[output:5c8f6143] %[output:43d75466] %[output:869f9966] %[output:4e56c214] %[output:9643f0cb] %[output:96e9d295] %[output:4cac58f3] %[output:425f388f] %[output:11f67706]

    if mod(acceptedScans,10)==0

        cla(ax); %[output:718c3d70]

        show(slamObj,'Parent',ax); %[output:2610251e]

        title(ax,sprintf("Accepted Scans : %d",acceptedScans));

        drawnow limitrate;

    end

end

clear ranges angles

    end

    pause(0.01);

end %[output:group:5e08ce60]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":41.1}
%---
%[output:622695eb]
%   data: {"dataType":"text","outputData":{"text":"Waiting for LiDAR data...\n","truncated":false}}
%---
%[output:45da3e35]
%   data: {"dataType":"text","outputData":{"text":"addScan : 4.77 ms\n","truncated":false}}
%---
%[output:0021eac1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:7b30e1da]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3d971f2d]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 1\n","truncated":false}}
%---
%[output:2381cf4f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 262.28 ms\n","truncated":false}}
%---
%[output:86a8029f]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4e9a53c5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:79e9fd37]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 2\n","truncated":false}}
%---
%[output:17de5e9f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 237.35 ms\n","truncated":false}}
%---
%[output:2541b092]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:65faab7b]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:2f202539]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 3\n","truncated":false}}
%---
%[output:098b7334]
%   data: {"dataType":"text","outputData":{"text":"addScan : 281.57 ms\n","truncated":false}}
%---
%[output:46763e6b]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4520aaeb]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:65a860fc]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 4\n","truncated":false}}
%---
%[output:6c8919c9]
%   data: {"dataType":"text","outputData":{"text":"addScan : 339.55 ms\n","truncated":false}}
%---
%[output:81f700e7]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4de363a4]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:2eba617b]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 5\n","truncated":false}}
%---
%[output:70edb3e8]
%   data: {"dataType":"text","outputData":{"text":"addScan : 427.32 ms\n","truncated":false}}
%---
%[output:0f3008b1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2ceaf629]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:59143833]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 6\n","truncated":false}}
%---
%[output:2214d126]
%   data: {"dataType":"text","outputData":{"text":"addScan : 439.33 ms\n","truncated":false}}
%---
%[output:2b5340db]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3f9e9b27]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:2d4d02aa]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 7\n","truncated":false}}
%---
%[output:30bf0674]
%   data: {"dataType":"text","outputData":{"text":"addScan : 365.87 ms\n","truncated":false}}
%---
%[output:8b88bc93]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:1c157935]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:5f084ca0]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 8\n","truncated":false}}
%---
%[output:0181393f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 339.05 ms\n","truncated":false}}
%---
%[output:99a5b85a]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:72ad36c8]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:894d6f86]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 9\n","truncated":false}}
%---
%[output:92ce9598]
%   data: {"dataType":"text","outputData":{"text":"addScan : 303.33 ms\n","truncated":false}}
%---
%[output:96611aed]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:67989286]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3f790406]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 10\n","truncated":false}}
%---
%[output:2610251e]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAaYAAAD+CAYAAABx26EtAAAQAElEQVR4AeydbWxc13nnn3VAUpFVNXZlWdQKoVgX1cZ1ki3FmLK3kYwGCrpVPywiQ0W1BfQhCFCI1SICAgQQ+qEf+EVFAAmrUiiQCoKArroQJGIhVEABIQvLHyrIkph1luqydEJSqSNTMTcmHdNJ6XW6\/B3pmZy5vDOcN5L33vkLeuac85yXe87vXp7\/nHPvzDzx9NNP\/6tMDHQN6BrQNaBrICvXwBOmfyIgAiIgAiKQIQISpgydDHWlSQKqLgIiUAgCEqZCnEYNQgREQASKQ0DCVJxzmemRHDp0yG7cuGE3b960kydPZq6vvb299rd\/+7dGPxvpHPWvXLli169ft4GBgYpN0L5zgAV1qFuxQk4yGDNjT46HseFjrNiFCxdyMqJ172Zbd0DC1Nanf+0Gv3v3buvs7AwH7Ovrqzp5h0Jr+MLk+a1vfcu2b9++qkdl8v7a175W4sDBOCbHpg+k82jHjh2z06dP26ZNm8q6z5gYG2P0jN\/8zd\/M5BsT75\/CbBCQMGXjPBS6F0zIiNEHH3xgDx48CBPYiy++uGzMrKR4V43dWFpdsbrwQkxy8Ttv4vg8n7LUoS5GW55HHN9f\/dVfhRUNccpShzZ88kQ4jx8\/Xpo4yacc5THa8TYJSePHqIevmjFmJu+JiQl76aWX7Otf\/7rBZMuWLfaFL3whVKU\/jI02MeL4QubSS3zMZL7npY1zqWr4j4hQzy3Zfij0+IXjkg8DWDx2lwUc8\/Dhw2Eci4uLZXmMibFxzilz6tQpo8xv\/MZvGG2XFVZCBCICEqYIRhGiWRyDT8hMUK+99lroYn9\/fwj9hQlu7969ngyrisHBwbC1xiTm4uEFeBeOjzwmTcoiLJ5PW0zCnib8\/Oc\/H0SROGVZvXzuc58jucxWapO2OYZXZBKmT55OCx8+fBgmZlYN1L9165bt37\/f9u3bZ5cuXQqTNWOK2yGOj3FSJz4mxyD\/T\/7kT4iWLDnOP\/zDPwxtM6ZXX321VI4I9f\/8z\/+caMP2+uuv25\/92Z+FscWNPPvss+E8fv\/737epqSm7ffu2zc7O2ubNm23r1q1xUcVFoIyAhKkMhxKrQcBF6M6dO\/bGG2+Ed9dMiKykOB4hKyreTfOumtUEkx3iwRbgH\/zBH4RtNoSNd94Ycd6NIwiUoezFixfLViKvvPJKmJA5BkYd6mLEWb18+tOftm984xthJefH\/+Y3v2nV2vyd3\/kdo23apJ\/0l35TH18l84mZfPrAqoX7Mowf30rjPHPmTBgfx8MYL\/W2bdtGUDLGRvvep6QQ+IqNNrAjR46U6sYRxOTgwYMl4YzzPA4rzNNxuGPHjjhZinOuenp6SmlFRCBJQMKUJKJ0Swkw6SJCbFkhSqwSRkdHw8qFlRQHY5JisuLdNJM3PiY7Jk1Cn+D8nXdywvSJmcmYyd7vdyQnZFZr1MWIcxxvm3hs1dp87rnnwrt+xjQyMhKq0W\/6HxIVXjguEz3C4EUQx7\/4i78IK0PvS6Vxeh1WPmyvMV73xaHXT\/bJ06zY4ISxUo3rZiuu3rQrAQlTu575NRo34sPkiyEYTIa+HeUrqdXqCmKH6Hn7PvF7upGQNp955plGqpbqsEJBdP0eE22yQisVqBBhKw9+Bw4cMLb\/fMVUofgytwujH5cCnAvuI7FVSLqV9vbbb6c2x8ry\/v37qXlyigAEJExQkK0KASY73\/JKO8DOnTvDSoFJismKlRXbWZT1SZjHi32CY7uPFRj5+JmkKTczM4PLmKiZ8N2YvLl3EzKXXvyme9wvb3spu+x\/tTaZyN9\/\/\/2w6vvKV74S6tFv+h8SFV5YndBnQor46pE45n2pNE4XcrZEKd+o0HJc7m2x4mLbz7dEabOV5vfUnDvbrhwLdj\/+8Y9beSi1VTACRRSmgp2i\/A7HJyK2vHiX7oJByHaWrxSYKNneY6RMlkzehIjVtWvX7O\/+7u\/CPaB41cV2FJMqeXfv3g033qlDXTfEizbdEA7ECyNOv9he9Hz6w9N11KvWJisP3wpkxcHxOLa3Uyn0Nr0O9YgzTvIYC2OqNE5vl2N5XffVEiLi1HNzDmxBss2XbAMBR4TZNmT7MJm\/Upo2aRvWHAu2MPatxpXqK799CUiY2vfcr\/rI2Z5iImKyRXziA\/q7fn83zb0kHiSIy1y+fDk8rYYQ+AMKno+ocG+GPFZFw8PDQZw8n2MmnzZ78803w4MXlEEMvv3tbxv9og0XGvKwldrkQYS4v9PT00E8qVvJ0tqkH\/SdPPpRbZxnz54t6\/9f\/\/Vfh2My8ftKstKx8dNnBIK4W8zRfa0K08bDGxLOdauOoXaKSSCTwsRWh7+rI+SdnuPnD5AnmfATkvY8hdkiwATE6oh7KsmeMUmSx8MATGDke3n8GGXwY5ShLH6MrShEhTyMiZ2tO\/IwylKHPLf5+fnweDb5lKWO53Es\/Jj3l3zK4cOSbcb9\/aM\/+iMjP9kvb9\/DZJu0j8\/z6TPtcDxs\/\/79QTzJZ7y0j596586dKzum94eQ8t4WdaiLLx4n7cR55Mfm9TlW3Me4jMdpn7boO\/XcTxwfx8KcrecrFIE0ApkTJkSIPXbf+uEdHp+98K2Eo0ePhneJXOS8KyadNjD5REAEREAE8kkgc8LEOzreefEODKTcA2C7gw\/rsTpi28K3gbj\/wM1U\/JSViYAIiIAIZJZAzR3LnDBV67k\/+svTPl6Oexjud59CEYgJsLXFCpsw9isuAiKQTQKZFyZ\/HJeVEwhZPfF4MXFC0sRlIiACIiACxSCQaWHifhOP0169erV0A7ge7N3d3ebW1dVlsnwy0HnTedM10LproJ45dL3KZlaYECU+r8HDD9x3ckDx1h1beKQ9Lw4RJL5Ykq+MwU6cOGF8QFHWXzOHl19+2X7\/93\/fCMWtdm5JVvATx8b5OU9xbA1D7skj9PF8mbV4JoUJUeJJPL6EMhaltK07tvLwJ8EiTDzdNzQ0ZHzz9Pnz521sbExWB4Mf\/OAHtrCwYPfu3RO3OrglrzNxbM3fXTE4toZF8hqrNQ3DjRs3JqfLzKUzJ0w8Fo4o+YcrY2I8qccnyfmuMPyEpPGTTjO+UQDjA5B8jkU2b\/UwQJjqKa+y6XzFMZ1LvdeLODbPkTfzaXNllnyZEyb\/tgC28fgQrRsfugUcn37nkXH8hKTxy0RABERABIpBIHPCxCO9PNqbNPwgZ3XE55zIJySNv+Cm4YmACIhA2xDInDC1DXkNVAREQAREIJWAhCkVi5wiIALNEPjULzYaltqGnCKwAoEnVshXtgiIgAg0ROAbc78ncWqInCpJmHQNiIAItIwAqyRs7okP7Vuf+nsjbFnjaqhtCORImNrmnGigIpArAggR5p32lZJEyYkorJeAhKleYiovAm1OABHCYgyIUe9HW4JLK6WAQS9NEJAwNQFPVUWgUQJ5r4cQuTixMkKM3vvEh4b\/qY836t5S3k\/wOvf\/iXU+vg4vAiKQMwIuRITedeJYLFAuXF5GoQjUSkDCVCsplRMBESgRQIRKiZQIArVSmZRqcuWSQOs7LWFqPVO1KAJtTYDtvLYGoME3TUDC1DRCNSAC7UWALTqMURPGxipJqyXIyJohIGFqhp7qNkNAdXNMgFURgsQQiPPAA6E\/med55MtEoF4CEqZ6iam8CLQ5gXhV5PGpjtnwgVp\/Mg+Rkji1+YXSxPAlTE3AU1URaFcCCJKP3eMenvuV14NIedrLFTrU4FpKQMLUUpxqTARE4Ks\/3SsIItAUgUwLE79me+3aNRsYGCgN8tixY8aPBLrduHHDKFcqoIgIiMCqEWB7DvMDEI8NPysmrZYgIWuUQGaFCbEZHBy0zs7OsrHt2LHDJiYmjB8KxPbt22eXLl0qK5OfhHoqAvkjkLx\/RNoffiBkxYRY5W9k6nFWCGRSmE6ePGnHjx+36enpZZy2bdtmMzMzy\/xyiIAIrD4BVkLx4+Ce5uEHVko8\/LD6vdARik4gk8LEiujw4cN2586dMv69vb22adOmMp8SIiACa0sAMYqP6GlEidUTAuW+uJziIlArgUwK07lz52xqamrZGLZu3WqbN2+2vXv3lu4zsbpaVjBydHd3G9bV1WWy+hh0dHSErdQNGzaIXRPXT1E5sl2H8XdFyJ8dooRA4Wu1FZVjqzlVaw+GnKesWyaFqRK0np6eMFFevHgx3GM6deqU7dmzx3ggolKd4eFhGxkZsRMnTlh\/f7+sDgZ9fX22a9cuIxS7xq8d+BWF4xefHzAsXA+7+8O3iYf04\/gLn\/3sL311XGuhvRXKF4ljLeNdjTIw5A1+pfkyK\/71F6Y6SPCQAw87nDlzJtQizX0oTmBwpLwMDQ0ZD1GcP3\/exsbGZHUwGB8ft8nJSbt375641cEteZ0VieNbb71lr3xni7395qTdnnzT\/vLZ10JI\/G+eecO+9\/Z4+Cuk3FgTzNLqFolj2vjWwgfDubm5cI6y\/JIrYaoEstrDEKOjo4YhYPPz8yarj8HCwoKYteC6KQrH+x+8Ez48S8jf0sxHPyldH8S\/9sOXjO08z6dMK60oHFvJpN62FhcXK02lmfHnSpjYsrt+\/Xrpc02kd+7caXfv3s0MUHWkrQm0xeD9wQbuK8WGH1HiHlNbgNAgV41AroSJLbyrV6\/a6dOnw8MPPLl3+fJlfY5p1S4PNSwC5QRciNzLU3h8domQL3BFlIhTzssoFIF6CWRamBCi\/fv3261bt0rjwscHa91IlzIVEQERWHUCLjyskPhME59hInRRuvKkdjBW\/SSsxQHW8RiZFqZ15KJDi4AIpBBwMSIkOxk+8i2EJ\/O0aoKGrBECEqZGqKmOCLQxAcQI0cHAQIgR5x4TX0lESDl8MhGol4CEqV5iKr8CAWUXlQDig\/n4fEuPNHHuNSFKbOWxrYdfJgKNEJAwNUJNdUSgTQkgQIgTqyHuKxFirJBclKY63tVWXpteH60atoSpVSTVjggUnAAC5GKEODFcQswfgHBRQqgoT5k8m\/q+PgQkTOvDXUcVgdwRQIDiTrN6YvuOkEfFyUOMECVt5UFD1igBCVOj5FRPBNqQACKEQCFArJ58pYQQkYdAeZxybYhIQ24BAQlTCyAua0IOESggARcjQhcdD\/GxUuI+E0NHtPARl4lAvQQkTPUSU3kRaFMCLkI+fFZI8VYeKyUEyfMVikCjBCRMjZJTPRFoDwJlo0SMEChWQ4hQcisPoaIC5djWIy4TgXoJSJjqJabyItCmBFyMGL6LEyFpzLfyECePx\/mUkYlALQQkTLVQUhkRaHMCCAyGOIGCFRFpjyNG3F\/yD9cSR5y8POVkIlArgVUTplo7oHIiIAL5IOBihNiwjUeIEWdLDyE6uLA7DIY495xCQi8iUCcBCVOdwFRcBNqRgAsQoa+UCDF4ECJECBJp4i5kpGUiUA+BTAvToUOH7Nq1a6UfBmRgAwMDxo8F3rx5M4Sk8ctEYPUIqGWEJ6aA6LB9F4fEKUNIHiKFkOGTfEYWVgAAEABJREFUiUA9BDIrTIjS4OCgdXZ2lo3n6NGj9uDBA+P3mAhJlxVQQgREYFUIIDgIFGLD9h2rIsTHQ+LcW4rvM1F+VTqjRgtNIJPCdPLkSTt+\/LhNT0+XwWd1tH37drtz507ws5rasmVL2YoqZOhFBESg5QQQHkQpFhuEiNURIQekDPeZ8BGnPH5ZdgjkoSeZFKaJiQk7fPhwSYAcZE9PT4g+fPgwhLywonI\/aZkIiMDqEEB8XJRYPXEUVk48+EDIyokyWjFBRtYMgUwK07lz52xqaip1XIuLi3b\/\/v2QR0g6JPQiAiKwagRY+SA+hByE1RAh5mJFHH9yxUQ+Rr5MBGohkElhqqXjtZbp7u42rKury2T1Mejo6Aj3+DZs2GBd4tfw9VMEji4s\/A3xt8fKiO06Vk5xiD9eMW3reJri4feZiFO\/USsCx0bH3qp6MAwnJOMvuROmeOuOLTzS1RgPDw\/byMiInThxwvr7+2V1MOjr67Ndu3YZodg1fu3AL\/ccd\/cHcfly78vWvxR\/7Uuz9tyLz9utl99bFrJi+uLzA4\/zPhPKPyq3FK\/j+ktec4Xg2MT4kzwaScNw69at1abMTOTlSpjStu7YysNfiebQ0JDxdN\/58+dtbGxMVgeD8fFxm5yctHv37olbHdyS11kROL711lv2N8+8Yd97e9xe+c4WI40N\/MNTNvtPPzJC\/P\/8wx+WyuF7+83JUNbjY9ng2LbXM9fi3NxcpekyM\/5cCdOtW7dsdnbWDhw4EAASksYfHCkvo6OjhvGE3\/z8vMnqY7CwsCBmLbhucs\/x\/Xn743dftCfe+8i4jzS\/lMaIT3\/wTvB5PC53fynPy4V4kyxzz7HJ8bdi\/uLNfMpUmSlXroQJcmfPnjUeGecDtoSk8ctEQARWh4DfX+LhB3\/yzu8rcUTuM3FvCcOPQHk5r0uex6kjE4FqBDItTGfOnLH9+\/dbvCIijo8P2BKSrjbAVuapLRFoVwKIj4\/dhScOiWMuSC5QXgdR8yf63KdQBCoRyLQwVeq0\/CIgAmtLANFxYWH1g\/DEIXEMP2VjgXJRY8WErW3PdbQ8EpAw5fGsqc8i0DSB+hpAdFxUXHjikNbix8RjgSLPDZHydtynUASSBCRMSSJKi4AILCOACFVbMSFKPCaOIHllxIx0XDeOezmFIpAkIGFKElFaBERgGQFExlc6iAtbdXGhuScWSslkPnX9Z9aJezulCoqIQIJAvcKUqK6kCIhAuxBg9cNYERfiLkDJ0PN54AEB83y28Yj7you2ZCKQRkDClEZFPhEQgTICCAoi4+JC3AUoDslnWw+fN0DchYwvfHW\/QhGoREDCVImM\/MUnoBHWTCAWF0SJii5WxN0QpamOdz1ZFtKGtvHKkChRgYCEqQIYuUVABH5JwEUIcWH1w8qIXELECLGijD8AQdy37IiTT3mZCNRCQMJUCyWVEYE2J+CClCYyLkaUcUzEfXVEHDGjrouVl1PYMgKFakjCVKjTqcGIwOoSiEWGVRBiEx\/RV0+xz+PUdbFyn0IRSCMgYUqjIp8IiEAg4ELiT9gF59ILIsMqiHApGf4jUr56Cg69iECDBCRMDYIrSjWNQwRWIsB9pGplfJWUFCnftkOwWF1Va0N5IhATkDDFNBQXARGoSiBNZFglIV4IlFdGpHy1RZzVFXVdrLycQhFIIyBhSqMinwiIQBkBhAVHLDLJVVD87Q+UTRp1XaySea1Jq5WiEJAwFeVMahwisMoEWBWx6kGQEBnEinR8WNLk4yOfUCYC9RLInTAdO3bM+JFAtxs3btihQ4fqHbfKi4AI1EggFptkFQQquYUXC1IsZsm6SotAJQK5E6YdO3bYxMSE8UOB2L59++zSpUuVxleLv1Bl2CrBGBQhRhwjjhHHiGPEMeIYcdnqEYBxbKt3pNa0jPgkxQYxws8R2MKrJl6+gqJsUczPX1HGk7Vx5E6Ytm3bZjMzM1njmKn+8C6VPxw65fE4zTc915L+5IefMOypXzxplHej3ThOuprFZT3eqrDacbOcx3lxi89Hlvsc9w0xIo1AITyIVCxeLlSElCuicf7yeO7ycC5yJUy9vb22adOmPHBdtz7y1FNyMvAJgz8kn0iIY6SZVIhjcfpPH75ir3xnixGSRzuEiAoDJO5\/mPgqWVzW495WrSHHSpbFxzFpM0\/GOeJzQRjnyvk7y6bG0uLK3lfEJ61pnsjjvCTzGBN+DzlXjJX2kmXznmZstVyHlMHyPt616H+uhGnr1q22efNm27t3b+k+08mTJ9eCU66OwSTCHwudZvLzNKLDROJ5TBT+hZvEKfvdrvtGiH370zfttS\/N2l8++1rw8c3Q+JlcMOLeNpMQ7WJpcY7tZYkzYXFMb3OlkGMly+CjH4yTP3iMeB6MfmM+JsbifLI2DvoJU84XfSRer1GXsXo9xujmvmohZVm9exnSmKfXO+Sapz9Ytb7w90EZt2pl2zkvV8LU09NjnZ2ddvHixXCP6dSpU7Znzx7jgYhKJ7G7u9uwrq4uaxf72Sc\/DmJC6Ia4\/OPmmeAnjj3Y9FMjP453LXHChy1s+Mg+\/tQn7GcbPzbSXY\/zCDF8Se5\/88wb5pOXCxBl2PrhjxIf4kg5ju\/trBRyrGQZ9+HnGLS\/rePpzJ3njo6OcN1u2LAhtW+Mw41zQZwxZcngy5sJJmDi9Rp143NDfc4X5ivFauOlPCv3X\/1\/GwyOpCvV9Unf20um3d9MyDlCbLnWCRkfbOhTPM74GF6HvmOUrWXscRvNxrkWOXbW7bEwZb2bj\/rHQw487HDmzJngID09PW39\/f0hnfYyPDxsIyMjduLEiVCOsu1gz734mbLxeprQzTmQ9ngc9vX12a5du4ww9sfx3\/ribxurqu2v7Arhr+3pMfdt\/N0dwRfnu49ycTvNxv2YlcbSbPvN1IffShy9\/Sz2n779ku\/z4c\/shc9+NoS8eJzJ+Xv\/\/n0jxJ8Mv\/Dc5+2Lzw8E69\/db7defi8Y5b4x93v25d6XQ56XIeTYIVwq\/919H1jvr\/+6\/Yd\/129e\/7kXn7e4LuXJc18yHdpami\/wE8eIN2J+bMbPWEgz7hdeeKH0t0f7mLdPGfqGz+t42st4SBnM060IuRbZeaKfWbZcCVMlkNUehhgaGrLBwUE7f\/68jY2NyepgMD4+bpOTk3bv3r2q3G5PvhnyPYSzxwmxpI90q82P0+p2m22vVo7NHme168MXY1X3+jujpdX3994eD3+a135tzD73vzaHOC+kCd0G\/uGpcM+S+5bYP\/\/wh4bPyxHHP\/tPPyqVW\/jujL311lsh\/faPfmTdw\/\/XHvzv6ZCmPGVZfROnrpfnmPjiNMfzMm+\/OVlqlzKkYxtb+jvxNPE0g4Ufm2N5X\/B7ee87x8BHHvy+t8QsrkO5saVjxoaP\/tKP2B\/HycNiX7U41+Lc3Bx4Mm25Eia27K5fv24DAwMBKumdO3fa3bt3QzrtZXR01DBWVvPz8yarj8HCwkLumGXxHBeJ48xHPwnXBCF2\/4N3wj3Im\/86EULul2HJNL7Yppfq8Tc7s\/gTgmBs9b769udDnC0yynzthy+FNOeVCD5vh\/gfv\/sibkuWT6YpSz1C2sTiMqSfeO8jI3x6tsPm358P8X+z5OPYhBhxt\/GP3w7HpQP46Euo+3iugQ3HYEzUxX7+Lz+32P8vP\/95OA71yHfzMvSDtt1PHCNNnvc3pB8fl\/xKtri4SHczbbkSJrbwrl69aqdPnzY+YHv48GG7fPmyPseU6UtMnWsHAv6ABKEb4\/Z4pRCh4KEIQix++AY\/9fBj7yzdE2VbmHs1+N3Iw5Llk2kvT0h5LFmGNH7uHbHFhqhQnrFg+LhnRdzN6xBSnq3JuIz7vby3wTHcFx\/T71XRBmUoz70oysZxT3NML0ed2CiTR8uVMAEYceKDtW6k8ctEQATyR8AnfUKMERBixDHiGHEexCGMjTzMfcSxSmn85GPEMeJYHEcsEBV8GPn4CEnH5j7Kp5Vx4aCO51MHUUHI8LtR9pdlPgwrMi\/j5REf6lOOYxInz9tAwDDKuS9PYe6EKU9w1VcREIH8EmCyT\/Y+zVdLGeohIoSY10FUYn8cTysTlyc\/bgtBQ4zw0w4W5+PPi0mY8nKm1E8REIFcE6gkErE\/jseDjf1xPFnGxYgyWJyfp7iEKU9nq\/a+qqQIiEAbEsizGMWnS8IU08hAnD1hLANdURdEQAREYF0ISJjWBXv1g7JPLHGqzki5bURAQ207AhKmjJ1yluK+T0zXECiMOEYcIy4TAREQgSISkDBl8KwiTnG3kiuoZDouq7gIiIAI5J1AgYUp76fmUf8RqXgFlUw\/KqVXERABESgOAQlTDs4lYhR3M5mO8xQXAREQgbwTkDDl\/Qyq\/21BQIMUgXYiIGHK4dnm4Qcsh11Xl0VABERgRQISphURZbMAD0DwxY4SqGyeH\/VKBESgEoGV\/RKmlRllrgT3mHggwr8bS+KUuVOkDomACDRBQMLUBLz1rIo4YQgUYdwXhAqLfYqLgAiIQF4ISJjycqYq9DMpSl6Mrb6CiZMPTaEIiEDBCeROmAYGBuz69evhhwIJSRf8HNU9PMSKlRQVY3Eijrnf46RlIiACIpAVArkTpqNHj9qDBw+MHwokJJ0VmFnqB+JEf5IrpzhNnAcoKCcTgWYI8CYHa6aNtqqrwVYlkCthYnW0fft2u3PnThjUtWvXbMuWLYY\/OPRSRgBxYuVESAahp4nzi5f8MqYmFOjImiXgb3R0PTVLUvVzJUw9PT3hjD18+DCEvHR2dpr7ScvKCSBAsSdOJ38NMy6nuAg0SiBNoBArrNE2Va+9CORKmDg1i4uLdv\/+faIhJB0SbfHS+kHGQtX61tUik\/Gn\/u1\/tF\/t\/S\/2md7\/XFggXEesxvkIgw8yKVBxOnD5xUYvqlAEygjkTpjKel9Doru727Curi6T1cego6PDWJFu2LBB7Bq8frhEv\/zMYfvklt+1Lzz7n2xbx9OFZfmzT35smG8RX3nyrrFV\/NTHGw1RggVp4u6rh4eux\/r+frtSrlkYch6ybrkTJibKnsdbeoSkq0EeHh62kZERO3HihPX398vqYNDX12e7du0yQrFr8NrZ3V92eb7wwguFvwa3v7LLXvvSrG383R0h9DQ+N3zEn3vxMzXz4DrU9djgdfj47x6GW7duLbsms5jIlTCxhZfcuiONvxLcoaEhGxwctPPnz9vY2JisDgbj4+M2OTlp9+7dE7c6uMXX2e3JN+3W4jX72ez\/tNsP\/4eRjvOLGvdxxiFxN8ZNnLBW0\/XY\/PwFw7m5uUrTZWb8uRKmW7du2ezsrB04cCAAJCSNPzhSXkZHRw2bnp62+fl5WZ0MFhYWxKxOZsnr7P4\/\/nebn\/qv9n+m\/ptYNslS12Pzcxhv5lOmyky5ciVMkDt79qzxyPjNmzdDeHYpjV8mAiIgAiJQDAK5EyZWR\/v37w8fsCUkXYxToVGIgAiIgAhAIJ1RYNIAABAASURBVHfCRKdlIlAQAhqGCIhACgEJUwoUuURABERABNaPgIRp\/djryCIgAiJQHAItHImEqYUw1ZQIiIAIiEDzBCRMzTNUCyIgAiIgAi0kIGFqIUw11QgB1REBERCBcgISpnIeSomACIiACKwzAQnTOp8AHV4ERKA4BDSS1hCQMLWGo1oRAREQARFoEQEJU4tAqhkREAEREIHWEJAwtYZjc62otgiIgAiIQImAhKmEQhEREAEREIEsEJAwZeEsqA8iUBwCGokINE1AwtQ0QjUgAiIgAiLQSgISplbSVFsiIAIiIAJNE8iMMNU6kmPHjhk\/Euh248YNO3ToUK3VVU4EREAERCDjBHInTDt27LCJiYnwQ4EvvfSS7du3zy5dupRxzOqeCIiACIhArQRyJ0zbtm2zmZmZWsenciKwDgR0SBEQgWYI5EqYent7bdOmTc2MV3VFQAREQAQyTiBXwrR161bbvHmz7d27t3Sf6eTJk1URd3d3G9bV1WWy+hh0dHRYZ2enbdiwQeyauH7Esb7rrtLfqTg2zxGGVSfMlMz1cD2xHgdt9Jg9PT1horx48WK4x3Tq1Cnbs2eP8UBEpTaHh4dtZGTETpw4Yf39\/bI6GPT19dmuXbuMUOwav3bgJ46N8\/NrTxxbw5A3+JXmy6z4My1MFy5cKK2Mrly5Yrdv3zYedjhz5kzgx0MP09PTQWyCI+VlaGjIBgcH7fz58zY2Niarg8H4+LhNTk7avXv3xK0ObsnrTBxb83cnjs1zhOHc3FzKTJktV6aF6ciRI2FlxNN3Bw8etKmpqVR61R6GGB0dNQwBm5+fN1l9DBYWFhpjJtZl3MSxvuuu0t+pODbPcXFxMXUezZIz08KUBMWW3fXr121gYCBkkd65c6fdvXs3pPUiAiJQLAKf+sVGc\/vkh58w7KlfPFnyeV4yhIL74rj7kiFlsKTf03FeI\/FkHdKyygSeqJyVvRy28K5evWqnT58OW3yHDx+2y5cv63NM2TtV6pEINETAhcBDGvnG3O\/ZUx9vtD99+Iq98p0tISTtfkI39\/d+tIWqhj+Oe34ypAzHpBJ1EvlGvufVG6ddLK5P2g2\/x9PCZH4yTR18bqQxT+cxzJUwARhxYmvPjTR+mQiIQDEIIAxuCERyVFeevGtf\/ene4H7vEx\/atz7193buV14PaV6Ik08bpOO4lyf0PEKM8hhx8r0dPx55+MgjXoufttySdUhjLiLEMcZM6JbMj4UxLkM5jOPh9zjpvFnuhClvgNVfERCB2gnMPfFhmcggAggPIa3cevk9+8fNM0GM8FMem+qYDT7KIUQICPlJo6wbeZSjXeqRdqOMt\/ndrvuhbfLwkUe9gwu7Q19j\/6P4uzRZyqM8Rh5tUZcChPjIw4jjo\/+IHnF85GHE8ZGPeBHHh5FPmwgSYewjnTeTMK3iGVPTIiAC9RNg8mdixZhw3b796Zv2k19bDA26LyQev7iPerTh6Th8XDQE+ClHeeKxhQJLL\/iWAiPEiGNejzD2E8doMy1vpbrUeVT33dKqkDoY7Xo+QopAud9D6lIOw5dXkzDl9cyp3yJQYAJMrFg8xLmlbbs4XSmerFepnPvrLV9LvZXarJZPHuYi48fzkDwsLR+\/l8tzKGHK89lT30VgzQjoQGtNYCWRWSl\/rfvbyuNJmFpJU22JgAiIgAg0TUDC1DRCNSACIiACItBKAqstTK3sq9oSAREQARFoAwISpjY4yRqiCIiACOSJgIQpT2dLfV1fAjq6CIjAmhCQMK0JZh1EBERABESgVgISplpJqZwIiIAIFIdApkciYcr06VHnREAERKD9CEiY2u+ca8QiIAIikGkCEqZMn57sdU49EgEREIHVJpBpYTp06JBdu3at9MOAwOBHAvmxwJs3bxohafwyERABERCBYhDIrDAhSoODg9bZ2VlG+ujRo\/bgwQPj95gISZcVKHCC31fBCjxEDU0E1pCADpVVApkUppMnT9rx48dtenq6jBuro+3bt9udO3eCn9XUli1bylZUIaPAL\/zeCj8UJoEq8EnW0ESgzQlkUpgmJibs8OHDJQHyc9TT0xOiDx8+DCEvrKjcT7rIxrcJ81X3\/BYLAiVxKvLZ1thEoH0JZFKYzp07Z1NTU6lnZXFx0e7fvx\/yCEmHxNq9rOuRECcMgSKkMwgURlwmAiIgAnknkElhaiXU7u5uw7q6uqxI9rNPflwaD7xYQW3reNoQKCw5VnxY0l8t3dHREe7xbdiwoXSsauWVl36NiWM6l3qvF3FsniMMmS+ybusuTBcuXDCesMOuXLlivb29VZnFW3ds4ZGuVmF4eNhGRkbsxIkT1t\/fX0j7rS\/+tr32pVl77sXPWP\/ufkOkvvj8QPlYK\/mrMOnr67Ndu3YZYVHZrcW44JdZjlXO\/1qwqecY4tj8\/AXDrVu3VpsyM5G37sJ05MiR8IQdT9kdPHiw4hYetNK27tjKw09+mg0NDRlP950\/f97GxsYKa7cn3wxjI\/zLZ18zwni8pNP8cZlkfHx83CYnJ+3evXuh7WS+0rVdT+JYG6eVridxbJ4jDOfm5tKmykz51l2Y6qFx69Ytm52dtQMHDoRqhKTxB0fKy+joqGE84Tc\/P2\/tYDMf\/SR1nJX81ZgsLCyktlWtjvKWX2fiuJxJI9eJODbPkTfzKVNlplwNCtP6jeHs2bPGI+Ns\/RGSXr\/e6MgiIAIiIAKtJpBpYTpz5ozt37\/f4hURcXxs\/RGSbjUUtScCIiACIrB+BDItTOuHRUduJwIaqwiIQLYISJiydT7UGxEQARFoewISpra\/BARABESgOASKMRIJ0zqfRz70iq1zN3R4ERABEcgMAQnTOp4KFyQ+EEvcbR27pEOLgAiIwLoTkDCt8ylAlK48ebfUC9IIVMmxNhEdRQREQAQyQ0DCtI6ngi9h5ctYpzreDV8jRFdI4yeOQGHEZSIgAiLQLgQkTOt8phEhzAWJeNwlX0EhUFicp7gIiEAKAblyT0DClJFTmBQkuoXPBYs0IsWPBBJ3Q6wwTysUAREQgbwTkDBl\/AwiTnSR8NyvvG5f\/ene8NMW+FyQECyP45eJgAiIQJ4JSJhKZy\/7kamOWYtXUPQYUUKwEC7SMhEQARHIOwEJU87OYCxAxBEqBCtnw1B3RUAERKAiAQlTRTT5yECc8tFT9XItCehYIpBnAhKmPJ899V0EREAECkhAwlTAk6ohiYAIiECeCZQLU8ZGcujQIbt27ZoNDAyUenbs2DHjRwLdbty4YZQrFVBEBERABEQg1wQyK0yIzeDgoHV2dpYB3rFjh01MTBg\/FIjt27fPLl26VFZGCREQAREQgfwSyKQwnTx50o4fP27T09PLyG7bts1mZmaW+eUQgQQBJUVABHJKIJPCxIro8OHDdufOnTKsvb29tmnTpjKfEiIgAiIgAsUikElhOnfunE1NTS0jvXXrVtu8ebPt3bu3dJ+J1dWygnKIgAiIQJEItNlYMilMlc5BT09PuOd08eLFcI\/p1KlTtmfPHuOBiEp1uru7Devq6jJZfQw6OjoC7w0bNohdE9ePONZ33VX6OxXH5jnCsNJcmSX\/ugvThQsXSqufK1euGNt1lQDxkAMPO5w5cyYUIc19qP7+\/pBOexkeHraRkRE7ceKEUU7WXzOHvr4+27VrlxGKW+3ckqzgJ46N83Oe4tgahuw8pc2VWfKtuzAdOXIkrH54wu7gwYOpW3grAav2MMTQ0JDxdN\/58+dtbGyszay58Y6Pj9vk5KTdu3dP3Jq4dsSxuevQ\/27FsXmOMJybm1tpSl33\/HUXpnoIsGV3\/fr10ueaSO\/cudPu3r1bsZnR0VHDWFnNz8+brD4GCwsLYtaC60Yc67vuKv2dimPzHBcXFyvOl1nJyJUwsYV39epVO336dNj+48m9y5cv63NMa3w18RMb1WyNu6PDtQkBDbN9CGRamBCi\/fv3261bt0pnBB\/bfm6kS5mKrBkBfm7jqY83GiEWx\/kxQ4SLzhBWsnry08rik4mACBSPQKaFqXi4izEivtGcn9t47xMfhgHxe1DJOGKFQFGAeCxcHl8pH0Hz+mll8VEmzaiX9Nfq83qVyuOXiYAIrB6B4gvT6rFr65YRJwyB4vegknEXK0TpypN3zYUrjgOQfEK3OB8Bcz8hZeN89+GnbBwiLp7veWk+xC1ZbqXy3g4hRn2ZCIhA6whImFrHsi1bQpB84HEcIUIoEKipjnfDll8cR2C++tO9oarH43zi3gb5xCk898RCqS33ke9tUaZe8356e3F9xuTiS0gZyrsgxfG4nuIiIAKNE5AwNc5ONasQiCf0tPh3u+6Hn4lnsvd42sqL\/HJhmw314rJe\/1HZR\/kcE1vJRzteJq08Q8TvIXHKE2IeJ38NTIcQgbYgIGFqi9O8PoNk4vYjp8XxYZTxMC1OHgKAiKTlu49yHifEavF5mUrl8ceWVj7OV1wERKA5AhKm5vip9hoRiMVgjQ6pw4iACKwmgSptS5iqwFGWCIiACIjA2hOQMK09cx1RBERABESgCgEJUxU4ysoiAfVJBESg6AQkTEU\/wxqfCIiACOSMgIQpZydM3RUBESgOAY0knYCEKZ2LvCIgAiIgAutEQMK0TuB1WBEQAREQgXQCEqZ0Ltn2qnciIAIiUGACEqYCn1wNTQREQATySCCTwnTy5MnwQ4A3b94MIb9U63AHBgaMX7Elj5C05ykUARHIHQF1WASWEcicMCFCfX199vWvf934McCLFy\/aq6++aocOHQqdP3r0qD148CDkEZIOGXoRAREQAREoBIHMCRO\/SBv\/au0bb7xhi4uL9uyzzxqro+3bt9udO3cC\/GvXrtmWLVuCPzj00lICTz31lH35y1+2p59+uqXttltj4tiaMy6OzXPMC8PMCVM19D09PSH74cOHFiJLL52dneb+paT+t5AAgoQwtbDJtmxKHFtz2sWxeY55YZh5YfrKV74SzgYrJyKsnu7fv0\/UCEmHRIWX7u5ukzXGwJGKX2P8nJs4NsdPHFvDD45+LWY9zLQwcb9p7969dvXqVbt161ZdLN955x0bHR214eFhGxkZkTXAAHZAJxTDxq8h+FXn2Hjb7XRexLH56wSGzIvMj1yTWbV1F6YLFy6EJ+94yu7KlSvW29sbWCFKhw8fNh5+4L5TcC69xFt3bOGRXnIv+w\/4oaEhGxwclImBrgFdA7oGHl8DzIvLJsyMOdZdmI4cORKesOMJvIMHD9rU1JQhSjyJd+rUKYtFKW3rjq08\/GlcESfeHchGw+pRHMRB14CuAebFtPmyVb5WtLPuwpQcBI+FI0qXL1+2S5culWWznTc7O2sHDhwIfkLS+INDLyIgAiIgArknkDlh2r17t7E9xzYe23tufOgW2mfPnjUeGcdPSBq\/TAREQAREoBgEMidM3\/zmN0tbe2zvueEHOasjPueEn5A0flnOCaj7IiACIvCYQOaE6XG\/FIiACIiACLQpgULOF6d7AAADT0lEQVQJE9t9bPG58RCFn1e+NYLv1iOPkLTnKUwnwP0+vl0jZkUcfuKYzizNG1+XxNPKyJdOIKfXYPpg1sHL9cbfqlte5sTCCBPA9R17rbvymRB41J77fXGrfDch31HIVioh6Thf8XICcOS65AlTjDi+8lJKpRGAk67BNDK1+fI8JxZGmHisPL7nxDdF8Ci5vmOvtos4LsW7rOPHj9v09HTsDt9JyAMn+q7CMixVEzzM8\/7779vt27fDU6aIOb6qlZRpugabvwjyPCcWRpiqnUY+iEt+1r9jjz5mwSYmJoynIl2AvE\/i6CRqD7dt22YffPBB+Hye18LncYXpBHQNpnNplTfrf8uFFaZmv2OvVRdAHts5d+5c2UQaj4FVqH+gmZB0nK\/4cgIzMzMlZxwvORVZRkDX4DIkTTvyNCcWUpjYW230O\/aaPvtqQAREwMwEIUsE8jYn5laYVus79rJ0Ma1FXypxrHRsHobwbQBC0pXKyv+IQLx1F8cf5eq1XgJcc1x71CMkTVyWTgBRYmu+0e8dTW91db25FabV\/I691UWerdbTOFbqYdrWHVt5+CvVaXd\/2tZdmq\/dOdU6fq41rrm4PGn8sU\/xRwQQJb7ijSdCeRjikddSfzIoSxyzJkzOre6QR0s5AfqOvbrR1VyBb9nguwn5jkIqEZLGT1q2nMDdu3fDV2hxfWI81YhveUl5aiHAtcY1x7VHeULS+EnLfkmA6y2vc2JhhIlHcFnSs2T1D5MR8tgpp4rv1GNSwEdIGr+sPgJwg5841saNLyLmG715\/B4jjq+22iqVRkDXYBqV5b48z4mFESa+S48PfSYNP6eMd1R8zol8QtL4ZZUJsPRPsoIbPnGszK2U8zjCNQgvjPhjt4IaCOgarAFShSJca1xzScNPlSz\/LRdGmAAtEwEREAERyD8BCVP+z6FGIAIiIAKrTWBN25cwrSluHUwEREAERGAlAhKmlQgpXwREQAREYE0JSJjWFHf7HUwjFgEREIF6CUiY6iWm8iIgAiIgAqtKQMK0qnjVuAiIQHEIaCRrRUDCtFakdRwREAEREIGaCEiYasKkQiIgAiIgAmtFQMK0+qR1BBEQAREQgToISJjqgKWiIiACIiACq0\/g\/wMAAP\/\/Qgxg4AAAAAZJREFUAwADk4Ww1hcdqwAAAABJRU5ErkJggg==","height":254,"width":422}}
%---
%[output:0a430491]
%   data: {"dataType":"text","outputData":{"text":"addScan : 267.95 ms\n","truncated":false}}
%---
%[output:182d5d72]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3f6c0112]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3f4f75bf]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 11\n","truncated":false}}
%---
%[output:1e3dada8]
%   data: {"dataType":"text","outputData":{"text":"addScan : 267.17 ms\n","truncated":false}}
%---
%[output:0a8025ff]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:55793171]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:545475eb]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 12\n","truncated":false}}
%---
%[output:52eed657]
%   data: {"dataType":"text","outputData":{"text":"addScan : 256.09 ms\n","truncated":false}}
%---
%[output:05c06ef4]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:430c2d4c]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:5c5390fe]
%   data: {"dataType":"text","outputData":{"text":"addScan : 240.93 ms\n","truncated":false}}
%---
%[output:2aea9163]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:23d6d843]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:6fc49c2d]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 13\n","truncated":false}}
%---
%[output:3a64af13]
%   data: {"dataType":"text","outputData":{"text":"addScan : 234.18 ms\n","truncated":false}}
%---
%[output:67fbe1b9]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:68bb5109]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:866e434f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 243.72 ms\n","truncated":false}}
%---
%[output:07c6e1a8]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:1784063f]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9fb8eee3]
%   data: {"dataType":"text","outputData":{"text":"addScan : 354.66 ms\n","truncated":false}}
%---
%[output:001e84ad]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5f673fb2]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:7b288b8e]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 14\n","truncated":false}}
%---
%[output:6f3e048e]
%   data: {"dataType":"text","outputData":{"text":"addScan : 280.31 ms\n","truncated":false}}
%---
%[output:634c97a3]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0aa182a4]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9adc79d1]
%   data: {"dataType":"text","outputData":{"text":"addScan : 450.14 ms\n","truncated":false}}
%---
%[output:7ebde9d5]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:209351d0]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:69d4b347]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 15\n","truncated":false}}
%---
%[output:8ee59d99]
%   data: {"dataType":"text","outputData":{"text":"addScan : 376.60 ms\n","truncated":false}}
%---
%[output:9fe68d57]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:809ae930]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:38384775]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 16\n","truncated":false}}
%---
%[output:56f34852]
%   data: {"dataType":"text","outputData":{"text":"addScan : 394.07 ms\n","truncated":false}}
%---
%[output:1e529250]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5f71c7c4]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:5eab111a]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 17\n","truncated":false}}
%---
%[output:5ae0142a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 275.53 ms\n","truncated":false}}
%---
%[output:2d16cd2e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:16266037]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:6eb3da85]
%   data: {"dataType":"text","outputData":{"text":"addScan : 563.19 ms\n","truncated":false}}
%---
%[output:51367e28]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:13b84e6d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:6fed0125]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 18\n","truncated":false}}
%---
%[output:933e251b]
%   data: {"dataType":"text","outputData":{"text":"addScan : 456.66 ms\n","truncated":false}}
%---
%[output:87e5ad8d]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0efad98d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9f41dc95]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 19\n","truncated":false}}
%---
%[output:7638d272]
%   data: {"dataType":"text","outputData":{"text":"addScan : 480.04 ms\n","truncated":false}}
%---
%[output:6928c332]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3cad5f2f]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:301631ca]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 20\n","truncated":false}}
%---
%[output:6c129340]
%   data: {"dataType":"text","outputData":{"text":"addScan : 702.34 ms\n","truncated":false}}
%---
%[output:2af294fd]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:28f4ea00]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:800593f9]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 21\n","truncated":false}}
%---
%[output:057bd938]
%   data: {"dataType":"text","outputData":{"text":"addScan : 470.25 ms\n","truncated":false}}
%---
%[output:2bec773b]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5ef87a3d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:131b904f]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 22\n","truncated":false}}
%---
%[output:8f2210a7]
%   data: {"dataType":"text","outputData":{"text":"addScan : 502.08 ms\n","truncated":false}}
%---
%[output:927d8da9]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:7450b934]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:68152f45]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 23\n","truncated":false}}
%---
%[output:2164791a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 414.60 ms\n","truncated":false}}
%---
%[output:2cd28761]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:9213566d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:13c6afc8]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 24\n","truncated":false}}
%---
%[output:1e1432f6]
%   data: {"dataType":"text","outputData":{"text":"addScan : 381.06 ms\n","truncated":false}}
%---
%[output:9a501d5c]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:8f5fdbfa]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9d47072a]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 25\n","truncated":false}}
%---
%[output:71b653b7]
%   data: {"dataType":"text","outputData":{"text":"addScan : 374.00 ms\n","truncated":false}}
%---
%[output:8f140337]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:401312b5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9fb1b5bd]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 26\n","truncated":false}}
%---
%[output:0677dd35]
%   data: {"dataType":"text","outputData":{"text":"addScan : 390.94 ms\n","truncated":false}}
%---
%[output:3d6af23d]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:8d89873c]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:63fc9860]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 27\n","truncated":false}}
%---
%[output:0104bcde]
%   data: {"dataType":"text","outputData":{"text":"addScan : 431.27 ms\n","truncated":false}}
%---
%[output:72a71c23]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3f9122e4]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:65811587]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 28\n","truncated":false}}
%---
%[output:9b96a9fc]
%   data: {"dataType":"text","outputData":{"text":"addScan : 387.15 ms\n","truncated":false}}
%---
%[output:4a5e27aa]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4f5be4e6]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:567f4caf]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 29\n","truncated":false}}
%---
%[output:1d4fb3a6]
%   data: {"dataType":"text","outputData":{"text":"addScan : 433.27 ms\n","truncated":false}}
%---
%[output:15b643c6]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:950a7c16]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:7d425d99]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 30\n","truncated":false}}
%---
%[output:9ecd4e04]
%   data: {"dataType":"text","outputData":{"text":"addScan : 374.66 ms\n","truncated":false}}
%---
%[output:7f38abf5]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:81d3014b]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:2180d92c]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 31\n","truncated":false}}
%---
%[output:554c60ec]
%   data: {"dataType":"text","outputData":{"text":"addScan : 415.98 ms\n","truncated":false}}
%---
%[output:199c5e27]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:6ff3a471]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:01186ae7]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 32\n","truncated":false}}
%---
%[output:20388a57]
%   data: {"dataType":"text","outputData":{"text":"addScan : 398.34 ms\n","truncated":false}}
%---
%[output:0b4ae0c6]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0d2cd618]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:94c4fa68]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 33\n","truncated":false}}
%---
%[output:1e43cd9b]
%   data: {"dataType":"text","outputData":{"text":"addScan : 376.54 ms\n","truncated":false}}
%---
%[output:163b73f9]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0a058c0b]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:17721c4e]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 34\n","truncated":false}}
%---
%[output:8341b593]
%   data: {"dataType":"text","outputData":{"text":"addScan : 497.81 ms\n","truncated":false}}
%---
%[output:0fb6780d]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5feed107]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9fa09e96]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 35\n","truncated":false}}
%---
%[output:6b9757ee]
%   data: {"dataType":"text","outputData":{"text":"addScan : 325.21 ms\n","truncated":false}}
%---
%[output:2e9f2416]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:6d7fb066]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:91fb94b1]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 36\n","truncated":false}}
%---
%[output:2e6b017e]
%   data: {"dataType":"text","outputData":{"text":"addScan : 345.54 ms\n","truncated":false}}
%---
%[output:1004d91e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:9645a576]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:4f1c31e2]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 37\n","truncated":false}}
%---
%[output:230e6403]
%   data: {"dataType":"text","outputData":{"text":"addScan : 348.80 ms\n","truncated":false}}
%---
%[output:025ca53c]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:084f791d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:8d668ac3]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 38\n","truncated":false}}
%---
%[output:51238b15]
%   data: {"dataType":"text","outputData":{"text":"addScan : 371.65 ms\n","truncated":false}}
%---
%[output:878ee7c1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5a8744d5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:76b20592]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 39\n","truncated":false}}
%---
%[output:7a92739f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 403.02 ms\n","truncated":false}}
%---
%[output:7590b226]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4ce6dfde]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9db22485]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 40\n","truncated":false}}
%---
%[output:4d0b2866]
%   data: {"dataType":"text","outputData":{"text":"addScan : 554.49 ms\n","truncated":false}}
%---
%[output:081f1232]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:6a4036d5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:8110eb97]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 41\n","truncated":false}}
%---
%[output:499f4a49]
%   data: {"dataType":"text","outputData":{"text":"addScan : 478.18 ms\n","truncated":false}}
%---
%[output:0b1ce910]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4092c972]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:615c06ac]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 42\n","truncated":false}}
%---
%[output:2d4e697d]
%   data: {"dataType":"text","outputData":{"text":"addScan : 369.13 ms\n","truncated":false}}
%---
%[output:9dea033a]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:59f5a1f5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:51bc44f0]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 43\n","truncated":false}}
%---
%[output:60c642d2]
%   data: {"dataType":"text","outputData":{"text":"addScan : 371.61 ms\n","truncated":false}}
%---
%[output:7411ed9f]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:506adbb9]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9675b2db]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 44\n","truncated":false}}
%---
%[output:62ebc9cb]
%   data: {"dataType":"text","outputData":{"text":"addScan : 398.51 ms\n","truncated":false}}
%---
%[output:96e9a5f1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0bff5e62]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:843345ea]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 45\n","truncated":false}}
%---
%[output:3d0f91fa]
%   data: {"dataType":"text","outputData":{"text":"addScan : 420.99 ms\n","truncated":false}}
%---
%[output:9b6fa4ae]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5ec4bf31]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:7a61902c]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 46\n","truncated":false}}
%---
%[output:79a27005]
%   data: {"dataType":"text","outputData":{"text":"addScan : 429.11 ms\n","truncated":false}}
%---
%[output:40b06f0f]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4e347bb3]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:92ceef24]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 47\n","truncated":false}}
%---
%[output:645d364b]
%   data: {"dataType":"text","outputData":{"text":"addScan : 390.11 ms\n","truncated":false}}
%---
%[output:2860a9eb]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:9f6f5100]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:0aa68ae4]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 48\n","truncated":false}}
%---
%[output:221e6789]
%   data: {"dataType":"text","outputData":{"text":"addScan : 446.85 ms\n","truncated":false}}
%---
%[output:2629883e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3c74d6d2]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:7f08bdf9]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 49\n","truncated":false}}
%---
%[output:066a8395]
%   data: {"dataType":"text","outputData":{"text":"addScan : 424.51 ms\n","truncated":false}}
%---
%[output:7513c308]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2884a15a]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:5dc2b4fd]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 50\n","truncated":false}}
%---
%[output:519722c1]
%   data: {"dataType":"text","outputData":{"text":"addScan : 208.90 ms\n","truncated":false}}
%---
%[output:58c8e183]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:26f801cd]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:97c8ea53]
%   data: {"dataType":"text","outputData":{"text":"addScan : 198.51 ms\n","truncated":false}}
%---
%[output:49030c86]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:804e35e4]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:83af1650]
%   data: {"dataType":"text","outputData":{"text":"addScan : 191.22 ms\n","truncated":false}}
%---
%[output:1d46f01b]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3dca3cbe]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3fae2519]
%   data: {"dataType":"text","outputData":{"text":"addScan : 227.82 ms\n","truncated":false}}
%---
%[output:1f82b078]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2642071d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:2853e67a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 222.45 ms\n","truncated":false}}
%---
%[output:4d3f4cc1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2e2dc3b5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:94ed23f4]
%   data: {"dataType":"text","outputData":{"text":"addScan : 234.95 ms\n","truncated":false}}
%---
%[output:330a25ec]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:8af68f66]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:135756d5]
%   data: {"dataType":"text","outputData":{"text":"addScan : 400.18 ms\n","truncated":false}}
%---
%[output:6cd183b3]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:9ce80c05]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:144c77cb]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 51\n","truncated":false}}
%---
%[output:158cbb16]
%   data: {"dataType":"text","outputData":{"text":"addScan : 394.76 ms\n","truncated":false}}
%---
%[output:90ef2178]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:25152818]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:80b8cc61]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 52\n","truncated":false}}
%---
%[output:22449343]
%   data: {"dataType":"text","outputData":{"text":"addScan : 406.09 ms\n","truncated":false}}
%---
%[output:48b7b55e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:6af2a1b3]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:50aee765]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 53\n","truncated":false}}
%---
%[output:3375c92f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 351.47 ms\n","truncated":false}}
%---
%[output:65c91a8f]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2af1b3c0]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:15f639e3]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 54\n","truncated":false}}
%---
%[output:77f7a178]
%   data: {"dataType":"text","outputData":{"text":"addScan : 369.59 ms\n","truncated":false}}
%---
%[output:3b4658e2]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:773b411f]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:7e7015a6]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 55\n","truncated":false}}
%---
%[output:29b78819]
%   data: {"dataType":"text","outputData":{"text":"addScan : 394.56 ms\n","truncated":false}}
%---
%[output:5f389005]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:8c575cb4]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:93033929]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 56\n","truncated":false}}
%---
%[output:8cf4ecfd]
%   data: {"dataType":"text","outputData":{"text":"addScan : 263.07 ms\n","truncated":false}}
%---
%[output:62301012]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0cff50cd]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3261a8f8]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 57\n","truncated":false}}
%---
%[output:62b63c1d]
%   data: {"dataType":"text","outputData":{"text":"addScan : 259.22 ms\n","truncated":false}}
%---
%[output:829ecf92]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:691a7a23]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:48925240]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 58\n","truncated":false}}
%---
%[output:4ee065ff]
%   data: {"dataType":"text","outputData":{"text":"addScan : 268.14 ms\n","truncated":false}}
%---
%[output:80d1ab21]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:7608dc13]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:54490124]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 59\n","truncated":false}}
%---
%[output:2184aa7a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 236.35 ms\n","truncated":false}}
%---
%[output:272a8a89]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2f0730b7]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:418fb38e]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 60\n","truncated":false}}
%---
%[output:89e3723a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 235.88 ms\n","truncated":false}}
%---
%[output:2031d767]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3a45fae9]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:11970942]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 61\n","truncated":false}}
%---
%[output:7f89d28b]
%   data: {"dataType":"text","outputData":{"text":"addScan : 246.09 ms\n","truncated":false}}
%---
%[output:4bcbad1e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:6a03b343]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:90607fc3]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 62\n","truncated":false}}
%---
%[output:28f6e47d]
%   data: {"dataType":"text","outputData":{"text":"addScan : 295.97 ms\n","truncated":false}}
%---
%[output:45415154]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:29f9e303]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:2d0d049a]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 63\n","truncated":false}}
%---
%[output:6cef5a1c]
%   data: {"dataType":"text","outputData":{"text":"addScan : 257.74 ms\n","truncated":false}}
%---
%[output:4b7695a5]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:400dc7ff]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:25549f3b]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 64\n","truncated":false}}
%---
%[output:47aea8df]
%   data: {"dataType":"text","outputData":{"text":"addScan : 232.17 ms\n","truncated":false}}
%---
%[output:69fa8173]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5d4e7afa]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:43c67bf0]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 65\n","truncated":false}}
%---
%[output:25ffd635]
%   data: {"dataType":"text","outputData":{"text":"addScan : 254.93 ms\n","truncated":false}}
%---
%[output:6bf9fbf8]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:77ef32da]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:30d1542c]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 66\n","truncated":false}}
%---
%[output:65fcff5f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 263.19 ms\n","truncated":false}}
%---
%[output:98d2317d]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4d0e933e]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:45b3d24f]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 67\n","truncated":false}}
%---
%[output:8f3b118a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 259.61 ms\n","truncated":false}}
%---
%[output:125bfe9e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:9de43b35]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:8e2d7601]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 68\n","truncated":false}}
%---
%[output:5bbba603]
%   data: {"dataType":"text","outputData":{"text":"addScan : 228.61 ms\n","truncated":false}}
%---
%[output:36f8cab7]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:22e1e86e]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3822e7fc]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 69\n","truncated":false}}
%---
%[output:8e92ee86]
%   data: {"dataType":"text","outputData":{"text":"addScan : 253.44 ms\n","truncated":false}}
%---
%[output:26ab8a3c]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2efec95d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:0878ef26]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 70\n","truncated":false}}
%---
%[output:764363b7]
%   data: {"dataType":"text","outputData":{"text":"addScan : 206.71 ms\n","truncated":false}}
%---
%[output:3d58722c]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:7ad58fc9]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:19d00033]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 71\n","truncated":false}}
%---
%[output:81c8ca44]
%   data: {"dataType":"text","outputData":{"text":"addScan : 219.45 ms\n","truncated":false}}
%---
%[output:72fef5ad]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3c653b73]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:1c1e9e3a]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 72\n","truncated":false}}
%---
%[output:5fcf6045]
%   data: {"dataType":"text","outputData":{"text":"addScan : 221.57 ms\n","truncated":false}}
%---
%[output:08b14387]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:03cba89a]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3b07d4eb]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 73\n","truncated":false}}
%---
%[output:0e938d2f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 234.48 ms\n","truncated":false}}
%---
%[output:87a7d74d]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:785ffa2f]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:800ce714]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 74\n","truncated":false}}
%---
%[output:7dd83040]
%   data: {"dataType":"text","outputData":{"text":"addScan : 234.46 ms\n","truncated":false}}
%---
%[output:9003f6fe]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:5ad23b95]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:4b869b75]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 75\n","truncated":false}}
%---
%[output:19856a9b]
%   data: {"dataType":"text","outputData":{"text":"addScan : 250.52 ms\n","truncated":false}}
%---
%[output:5552fcf1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0fa8cec2]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:27e962ce]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 76\n","truncated":false}}
%---
%[output:1be21300]
%   data: {"dataType":"text","outputData":{"text":"addScan : 281.35 ms\n","truncated":false}}
%---
%[output:5acee9b1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:4e9872ab]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:49002980]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 77\n","truncated":false}}
%---
%[output:8339464f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 258.10 ms\n","truncated":false}}
%---
%[output:56671bc6]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:0bb73f04]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:5ac8cd16]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 78\n","truncated":false}}
%---
%[output:52e4fa87]
%   data: {"dataType":"text","outputData":{"text":"addScan : 161.98 ms\n","truncated":false}}
%---
%[output:154b1aac]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:360866f0]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:198cef11]
%   data: {"dataType":"text","outputData":{"text":"addScan : 149.97 ms\n","truncated":false}}
%---
%[output:475ed784]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:1690905c]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9e02fc87]
%   data: {"dataType":"text","outputData":{"text":"addScan : 146.67 ms\n","truncated":false}}
%---
%[output:45b71244]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:14697535]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:760ecf01]
%   data: {"dataType":"text","outputData":{"text":"addScan : 142.23 ms\n","truncated":false}}
%---
%[output:6666fd75]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:590265d8]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:36ade338]
%   data: {"dataType":"text","outputData":{"text":"addScan : 150.42 ms\n","truncated":false}}
%---
%[output:525d539a]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:77f38abf]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:26ba5cb9]
%   data: {"dataType":"text","outputData":{"text":"addScan : 150.78 ms\n","truncated":false}}
%---
%[output:7061ed1f]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:679a1b10]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:797da41a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 246.77 ms\n","truncated":false}}
%---
%[output:554fdad7]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:06d99a00]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:48ff036e]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 79\n","truncated":false}}
%---
%[output:45d79678]
%   data: {"dataType":"text","outputData":{"text":"addScan : 162.01 ms\n","truncated":false}}
%---
%[output:8a829d58]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:45338930]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:6d6ea17a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 135.25 ms\n","truncated":false}}
%---
%[output:30533631]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:763d60e9]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:82f7ba3e]
%   data: {"dataType":"text","outputData":{"text":"addScan : 154.66 ms\n","truncated":false}}
%---
%[output:61737bb2]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:747285b6]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:1ef1ae21]
%   data: {"dataType":"text","outputData":{"text":"addScan : 329.96 ms\n","truncated":false}}
%---
%[output:40a61fcd]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:70a8e28f]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3b67031c]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 80\n","truncated":false}}
%---
%[output:7b5671bd]
%   data: {"dataType":"text","outputData":{"text":"addScan : 137.13 ms\n","truncated":false}}
%---
%[output:68c8508d]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:2d48d942]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:4ac99f0a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 156.10 ms\n","truncated":false}}
%---
%[output:0f9ba82f]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:735c4ccd]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:50e006e6]
%   data: {"dataType":"text","outputData":{"text":"addScan : 267.92 ms\n","truncated":false}}
%---
%[output:9c09d3ae]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:852f164a]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:3b755135]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 81\n","truncated":false}}
%---
%[output:2412be23]
%   data: {"dataType":"text","outputData":{"text":"addScan : 161.46 ms\n","truncated":false}}
%---
%[output:5470fd38]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:91387714]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:5e8d9833]
%   data: {"dataType":"text","outputData":{"text":"addScan : 244.38 ms\n","truncated":false}}
%---
%[output:9727e3e3]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:71b43db1]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:4f22e0df]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 82\n","truncated":false}}
%---
%[output:6892ea83]
%   data: {"dataType":"text","outputData":{"text":"addScan : 244.05 ms\n","truncated":false}}
%---
%[output:907af032]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:7b5d65c0]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9cbc0d0c]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 83\n","truncated":false}}
%---
%[output:1791ef5a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 274.14 ms\n","truncated":false}}
%---
%[output:398dd2a9]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:8061d255]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:71b086de]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 84\n","truncated":false}}
%---
%[output:87837d07]
%   data: {"dataType":"text","outputData":{"text":"addScan : 216.12 ms\n","truncated":false}}
%---
%[output:71bb5168]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:02c0fac4]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:1359d914]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 85\n","truncated":false}}
%---
%[output:365e2f5f]
%   data: {"dataType":"text","outputData":{"text":"addScan : 229.10 ms\n","truncated":false}}
%---
%[output:4cc99ff0]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:67c0f3ff]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:14bc8e18]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 86\n","truncated":false}}
%---
%[output:665a3d0b]
%   data: {"dataType":"text","outputData":{"text":"addScan : 242.03 ms\n","truncated":false}}
%---
%[output:38ba3ff3]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:79f0cb10]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:949299a2]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 87\n","truncated":false}}
%---
%[output:8db6342d]
%   data: {"dataType":"text","outputData":{"text":"addScan : 230.81 ms\n","truncated":false}}
%---
%[output:49711bc8]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:1d07a54f]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:036b3fb3]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 88\n","truncated":false}}
%---
%[output:98b1955e]
%   data: {"dataType":"text","outputData":{"text":"addScan : 243.06 ms\n","truncated":false}}
%---
%[output:282aeec7]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:174c681d]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:5c8f6143]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 89\n","truncated":false}}
%---
%[output:49cf3984]
%   data: {"dataType":"text","outputData":{"text":"addScan : 235.28 ms\n","truncated":false}}
%---
%[output:8e615ab5]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:062231ba]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:43d75466]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 90\n","truncated":false}}
%---
%[output:718c3d70]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAaYAAAD+CAYAAABx26EtAAAQAElEQVR4Aezdf6xdVXYn+B1o20A5TpmiADNMGYckHiiqSBkXxiT8mI4oZYZMNBNKtJqkxR8tWqgIUqBrlBFEmoy61CNaJWAwhtaUaRopgRECd4TCpKdR9UDNTGgXYBe0nXJM8A\/igF24AFOYn6Iy73PMerV9fO979953733n3LcR37fWXnvttdda+9y13jn3vusTTj311L8vKDko10C5Bso1UK6BplwDJ6TyX8lAyUDJQMlAyUCDMlAaU4MOo7gyxwyU5SUDJQMTkYHSmCbiGEsQJQMlAyUDk5OB0pgm5ywbHcm1116bnnnmmfTss8+mO+64o3G+rlq1Kj3yyCOJn4M4Z\/3jjz+ennrqqbRu3bquJtiPPMiFNdZ2XdDwCb6LQSyAJwu38WTm4KGHHoqpQmfOwIKeLY1pQR\/\/+IK\/6KKL0uLFi6sN16xZM2PxrpTG+EPx\/Pa3v53OOuuske6qYd1www3TebCZPe3NB+O24Y\/\/+I+PyVsej5jERhZx\/cqv\/EojfzEJ\/wptRgZKY2rGOUy0FwqyZvTuu++m1157LS1dujRdfPHFx8XsTspv1fDM1N2Vu4tQUuTy37zxZDFP1xprga2Yw5P963\/9r6s7Gjxda9iI4qlx3nLLLdOF0zw9+sBO2ESNycE6spkgZrHv2rUrrV+\/Pv3BH\/xBkpPTTjstffWrX62W8kdsbAKerJqc+pHvWZ+PuU5xTi2t\/r\/55puru1ZroW6\/Uvr0h33Ny4FcfCqeJs5V0xGDWMQktohHTHhnft1116W77rorffTRR+mXfumXEtvThgpTMlDLQGlMtYS0fdhE\/6MgK1BPP\/105eLatWsrGj8U1csvvzyG1V3FTTfdVD1aU8SieYSCgkhmTtGkq7HEPFuKcIzRCy+8sGqKeLruXr785S8bHofZbLJtj1ioCPMpxp3owYMHq8LsrsH6LVu2pKuuuipdccUV6dFHH62KtZhyO3gycVqT72kP8zfeeCN2GvU4\/9E\/+keVbTF9\/etfn9bDWP\/HU3c9+GFBbs8444wE+L\/5m79Je\/bsSc8991w6dOhQWrZsWTr99NOHtV2xM4EZKI1pAg+1aSFFE3r++efT97\/\/\/eouQUH0GzdfUXdUfpv2W7XfvL\/3ve9VzckjwN\/6rd+qHhdpbH7zBrzfxjUEOgrgww8\/fMydyJVXXlkVZHuANdYC3t3LF77whfTNb36zupOL\/f\/wD\/8wzWTz13\/91xPbbPKTv\/y2nqwbojCb54M7lvw9qdni3LBhQxWf\/UC8bJ155pnINMTGfvhUbwTuaqwPXH\/99dNrc0Yzueaaa6YbZz6H\/9GPfpTeeeedqtnffffd1Z2Ypmvu7LPPToCvw1mtXLmyLi7jkoHpDJTGNJ2KwowiA5qOJuRxj6bkLmHr1q1VMXMnZU9FSrHy27TiTaY5KJxoFLj4zbteMKMwK8aKvSKp6dQLsrs1awFvn7CNzzGTzXPPPbf6rV9Mmzdvrpbxm\/\/VoMsP+yr0GkOo8PNf\/at\/Vd0Zhi\/d4ow17nw8XhNvyHIa6+s+xVjzkCdwp5qv7YcXTzT1WJfHFrLBaVm5UDNQGtNCPfkxxa35KL6gYSiG8Tgq7qRG5Ypmp+mF\/Sj8MR6Esvn5z39+kKXTa9yhaLrel9Hc2HSHNq3QhfEoT\/6uvvrq5PFf3DF1UT9OrJFojLEvBWfhfSSPCo37RdgUDxw4cKAysX\/\/\/gTVoPbDneW+fftq0jIsGfhZBkpj+lkuCjfkDCh28cirk+lzzjmnulNQpBQrd1YeZ9GNIuzjxVHgPO5zB2aeXJGmF8VQoVYcA4q3927oQ7zpnvsVts3nmMmmQh6PsH7nd36nWsZv\/leDLj\/cnfAZpRJ3j3gIX7rFGY3cI1H6gzZa+3pvyx2Xx37xSJTNfiCPcuHuzV2csRw7S++nAZ7MnMeu9pI7jwH72avoLqwMTGJjWlgn2OBooxC5K\/BbejQM1COfuFNQKD3eE4piqXijitqTTz6Z\/vzP\/7x6Dyi\/6\/I4SlE198ILL1QfKrDG2oDmxWZA49C8AM8vjxdjnj8+XWfdTDbdJcSjQHcc9rN32OlGw2assQ4vTnNiEVO3OMOuvWJtyHqhmrh1gciDR5Ae89VtaCZ546nPy4PHhpG3sLd3797qwxxssi3X5uSWrjXW1u2VcclAZKA0pshEoUPPgMdTCpFiq\/nkG8Rv\/fHbtPeSfJAg13nssceqAqeI1d\/L0FS8N2POXdHGjRur5hTr7Vn\/tNmLL75YffCCjmbwne98J\/GLjWg05mA2mz6IkPurGNvT2m7oZJMffDfHj5nivO+++47xf9OmTVXDVvjjTrLb3uR81iDwgTyPIeuH+mh6HrdfODyqZKNTPOadtfmCkoFuGSiNqVtminzOGVCA3B1FocoNKpLmvOehgJkLfXKgQw506JKDR1GaijlQ2D26Mwd0rTEXOHz4cPXxbPN0rYk5e5FD+GueHhnUbeb+\/uN\/\/I+T+bpfYT9o3Sb7ZDHPZ3bsB1dddVXVPM2Ll31y6x544IFj9gx\/UPphyxpryfI42cnnzOeI9fbKfeykwxZE7kInbJiD+nzoFVoykGegNKY8G4UvGSgZKBkoGZj3DJTGNO9HUBwoGSgZKBlYEBnoOcjSmHpOVVFsawY82vIYCW1rDMXvkoGFlIHSmBbSaZdYSwZKBkoGWpCBiW5MK1asSAXtz8Goz\/CzPz0lDYq5+hb7ztVOWV+u816vgRb0pXRCG5wcxEeH9Ed\/9EfJV8YUbC552Nw5Bw9veDD9u6m5b779m+nhDf82daJkgbrOA\/\/T\/za17sFp9Hut\/WzvB8sZTZ1Dv\/kr+p2v65ny4s8T1MdB6uq41kx0Y\/IX9P5AUzK\/9a1vJd9APQnw9yslppt6Os\/bb\/wfE3Q793\/xL76V\/r9\/+L+nv\/yl19LWf\/J\/VPTb\/+Ye6U0PbNpUUXMVM\/UjZOj\/+SsvJ7rW3\/u\/3FnZ+fY\/+58rv3o9o3\/+L29Lf3reiwnt5mNT5L3G1BR\/e\/Fj\/DH1dt324ns3nZliMqcuTl3Kjf5\/YhtTZH3btm0V65sFJgUlpq2pl7Pc\/fzOtHXb1vQP\/+\/TEz7H9PqpeRfIDw\/+TXrg57+X\/vLQS5U+\/rsv\/r+mkjlMLrP+v931y2nP1B7mjM1\/5Zml6a0tr6a\/\/POniRP5bPjhwVd60pvNzqjny3XX23U36nOYzf5M5xRz1cXZ4B8T35jefPPN9B\/+w39IaIPPoS\/XxFJiOj5l8X5NPuMRXH1Mturj06r3lcx9+7P\/Pr114nvpn\/7k6L8HpcEY53O5DB+6dAJkj3\/mhcrW7\/7wwvT\/\/Nl35\/2665ST8LdfWq67fjM2P\/qTcE4T35jeeuutqjHNzyUytF2PMVRi+lk66oW33nQ0EY3n7RPem16keWgiyz85pXpPCTUZepoSOxBzuT5ddoGuceCaIxdV7He+8Gx13S3\/6Weqcd3PSjimH+Kwf76dMeSy2fhy3c2WoWbMT8I5TXxjasalUrwYdgYUVWA3Cq\/mo1loImSaCp4OmNd89ix6w\/AYhD6boZfb0szyJsQu2IMhc\/TB+MMPP0TS7x+8Mrk7M\/jm279Z8fYwnm\/wpym+zHcuyv7NykBpTM06j+JNDxmIYqqwQjQD8j2LDiXNBzSLMGcONB2oz7NBn73QY4scNDNzeHrsalaaE16DIjfGa0gnv39i+pPPf796RGgtfTp4e1g3akSs9ok9g8qBeXNjRdmsZGCWDJTGNEuCynRzMqCgAo8Ud4Veo9BAQhZ3Jwou5MXXGvNsmAPzmkU0FPbYooPGHJ6uvWLdtiX7jmmC7NOzxqO890\/+JP3eGxcnfpJ7zEcnxrGHuVGCv+zbO\/bEkxkDvqBkoCkZKI2pKSdR\/DguAwom5BNRUI82iTequ5HQ0VQ0BTpkEGsVZ2vyeXPkaCAaVNgwbx0KbELwsQ61P+DjUd69Zzyd3G2RRUN6+4Qj1Xtb9tAozY0KfIWw724OHzHh+UEnQFZQMjCfGWhRY5rPNJW9x50BRdKeimYUb80gCioeYkw3mormYI4s1rNHBvkaOiFzN2QuqLlYFzwaNoNX7MnsHzLrrvzuaenk9372EtOQ+BZ6dPHio288CvCNXbFFYzaGiB01pjtKX+xRUDIwWwZ+9qqZTbPMlwyMOQOKpLuMvHhHAQ1XYoxG4aWvuOYytsisI0dzkMV8UPOxLmTGfIoCHzzdHB7hvfSr71R3dNaY4xeqOQHeenI6GhTZqCBGiL1jHzI8KoeoeIG8oGRg3BkojWncGS\/7zZqBKIiKZLyPE43AXKBuSEEF68zRMwYylBzMAT6HBhF3QGhexM1pJN4rMmcdnhxfx\/unfFIXVY1KI4oJd1HBk2tOnfwKnUGoGPLY81zW7eV64hq2L\/X9yrhkoFMGSmPqlJUiG0sGFD2IzU5+78QUf\/ejKCr+5hVLyJuL+W5FnC6bdKzHh8wYyMznNugo4gq3edAs+EHXWCNCgS6fUGNNiz7q03jr\/nI58TEwRxB6qDGYs7e9wkcUzA8Ke9Rt8Fm8YdN8DnNiQ0On0JKBcWWgNKZxZbrs0zEDirDmoClR8DFrjUDhzIu0omkeFEtFsz7fSYeuNTnsWd+DD9aHzWgSsY4\/eHIUFHx24j2p+JBDNK8tl75FbfpTeQYxV+eN3T3xLd+DnIxv+H4h\/vA9t8H3GAe1j3hQMmv73a\/oL8QMDD\/m0piGn9NisccMKHzRYDQky3yKTXNQOI2jqOIVzGgg1oL1aMwrqHgIORmEzJrYQyG2h\/3YNzavyRhrEqFLj5ydgHV8MrYfHTy4Y7I+X2Nsrg5ytsg1L3vzmU3+oOb6BRv8Zw\/C17pNc3ygK4ZB9+vXv6JfMtApA6UxdcpKkY0lA4pmvpE\/SDVWFKNwKpSKpoahYMZYgbWebn2NcR1sxJqYY08zYNN+MbYXHWNNwhjvzsh+dK2hEwj75ObpmcvXG7srQuugV5fZlyxs4QcB3zQdMfDPOGyzx745PpDLidyaKygZmI8MlMY0H1kve\/oC1SoLiiQm\/iDVnVMURVTRVOgVVAWTriJqbC0dMqBrDMYB8rBhjeKLsqdghx6buR55jOlGY2MP+EEnB7vs++DD079xaPqbH6y3lz1y\/U48PXJrYs96TOZnQ6wRg7s29vjGbzzbYUPTDTkqvpgrtGRg3BkojWncGS\/7TWdAEY8i+PaJ7yXF3KO8KIrmo3iSKbCo4m4u1k4b\/JQxpyjn+HSq+qYGRZgtULDpK9hB6bKteJMb0419w6ewQ04nYN1nPzmlimfPP3ij2pM9dyR08Gg0IHyO0CNji19gXzGR9wrr6MpbxMCmvdHcZsSDWlNQMjBfGSiNab4yv8D3jUJZL4JvnXCkykzMK\/qKaxRkNOZiLRlUC6d+ROGfYqe\/YUGDYQfNdXNbUbjpWZuPrSNjOy\/o1kPomsf75of4QId14iAPnp4GpEGQBcV3g335ppl00+kmRNBCrQAAEABJREFUz2PmR\/1j+GzSEUs3G0U+QwbK1FAz0PjGdO2116Ynn3wyrVu3bjrwm2++OT377LPTeOaZZxK9aYXCtCIDsxVB86CQooJSmPMCig+54oqPAh7NRNGPxoCyYQ61JmyjoGmwQYc9+8c6NB\/H\/tbRzdf55oez3v154qpBhj37VsKpH\/GeU96kpsTT\/\/PdAOUX3h78xs8EPsUaevYFfvDbPHnAHHmMCy0ZmK8MNLoxaTb++eDFixcfk5+zzz477dq1K61fv77CFVdckR599NFjdMpgcjIQBRTVFNA8OgVV4dY0gleQjdH8cZ11ZDEXRV5BBvPuxOxDhz0ye1oXvDEd41hHRodNMh8Xx2sEIc\/58JkNiCaFN4dGw0KNA+xqTvaBkNdpHgN\/IWTW8TlkfDSu2yjjkoFxZ6CxjemOO+5It9xyS9q7d+9xOTnzzDPTgQMHjpO3TzBZHit0MMqo6oXTWGGN5mNvBV7h1gSCkoNGQ4YaWxuFmkyxJ2cXzKNkoUdHnCHP19GhCz4ujoI9gwbPT2vJ68gbEV6jinWha2w98CnkQfmIjxjCXzKQn9AxZi8fkxWUDMxHBhrbmNwRXXfdden5558\/Ji+rVq1KS5cuPUZWBs3JgCI56uLGPkTUCi4owBB3PN2oOwNrFWI01pKT1W0bA132NR9xRjOIdfmYTfrAJhrQZIK3Fk\/GLj5AFrzmFHyd0rOH\/cPP0OFnvQGR2dd+ePMoWe532Ci0ZGDcGWhsY3rggQfSnj17jsvH6aefnpYtW5Yuv\/zy6feY3F0dp\/ipYPny5QlWrFiRlixZMhFYtGhR8njzpJNOalQ875\/8SfKpOrTfXPcSk6ILjlYhPXPRqcfEb1+w90z0taU\/qfzMfaUfcvbtww4Y2w8UcWNFXDMgMw4Yk1tPpmnQtRdK5k4JpYeCxmMtHqxzF4gHYzRHyKzFR6PRoMLv0Geb3JgfdPE53j\/lp8fkk40cs51RrtsWfiHEpPYF8vNuMt\/YxtQtaStXrqyK8sMPP1y9v3TXXXelSy65JPlARKc1d955Z7r99tvTI488km677ba0du3a1mPNmjVp9erVCW1aPOdefN5A+RXLrDFdtLb6EMHaKepvhAbdS86sBXyOSjZlXyH\/2qpL02Xnr0tfvOwryX5w7sXnVz5oKr493DWHRy\/40peQCl88\/\/z0xu9+Nmka5r967oXJWu87oZXS1A9ryKbYxF7w1tk7H9PJQcfYOjyfje1nrTxZH\/vZi455lA598qN6M59dT2fUstfXQojpxhtvTJs3b66wceNGR954tK4x+ZCDDzts2LChSq6x96EUl0pQ+3HPPfek+++\/P916663pwQcfTNu3b289du7cmXbv3p127NjR+ljiPHqJ6bndL1Z3OijE2mFTtu894+n00v6dySfrjmw7kMgCvqDVZbblzR3VH9Din\/zc9uQ9JXPWbn99V\/r8n76dyI3D1t+++mplk9w6a8jwX\/7BsoRnwxhvHl9HrCe3Ds3x8ssvJ7Ae5cP3Xt96jL98shcd2P\/i7hmvp17OaHvLXl8LISZ1z4fIYNOmTfll0lh+\/hvTkFLT7cMQ27ZtS6+88kraunVr9UGKw4cPp0nAkSNHJiKO\/Cx6ienAx2+OJW777Hv39eSx19f3X5h+7q2Pp\/fd+cn+6o9mzQf\/7N\/vqmTG1h74+K3kLuTqH19Q\/WOBh985PG3LJX\/gozerMZ59FPAffvBBNbd3an8yj+lyimc35MZ1nMDfqT3J7X3g07yhZPa\/4dX1yfjbn\/33le\/iyc+jE9\/LGXVa12TZpMfkF3f1D9RD5990tK4xeWT31FNPTf9dk\/E555yTXnjhhabnuvjXQwb8sxfx\/kwP6iNXiQ9Q1D8UkI+DDxpOvfm5j6o7FI\/OvDeFanQagfd4jDUXY\/JYh5pDyT2mw6P08VAfk+XwuM7Y3nIKxmzaH2+O32BcUDLQhAy0rjF5hPfEE0+ku+++O\/kjW5\/ce+yxx8rfMTXhapqDD74lAZhQUKOIGs836kWbb9DBr+NE8ZVE0eBQ9kCD0FwsIjfGQ\/DkGheQ+UAEPuAbHMityRGNLWRyqgmhZKgmR6\/XWKwrKBkYRwYa35g0oquuuipt2bJlOh9k8ce1qPH0ZGFamwHv53zw4QfVYyWFu8mBKOy9FvSIJWjE5a4lbyqakLFmQcce8Uk6Y\/pkGowx8IHcOiCrI+yh0YzoxKcD8QUlA03KQOMbU5OSVXwZXQZ8gatPvfnYdr2Aj27XwSzzzx0LOpiFn63SLDSbaECajFnyaCLmNSM05mJMBiFHA9bX+bhDC\/mw4gh7hU5QBuYxlNKY5jH5ZetjM6A5HStp7mjQpuQOB0TGhsbgTkcj0pzIjI\/OH0EqmMfkzcY4YL4+lzchfH3emlhfaMlAkzJQGlOTTqP4siAy4A4nb075IzzyfCwh0VA0LO8xkXVqKpqPuW7oNO\/Oy57d1hR5ycB8ZKA0pvnI+kTvuTCCU8yh32jdEblLQq0PeIQXcjY1J2PwAQeUzDoNik4gGpdxN74+ZwwanEbpbs24oGSgCRkojakJp1B8aGUGFHSNpV\/nNZdYw4a7FjRkQemBcVC8BqVRBeIuylz+gYb6HVJ9TD+gQZXmFNkodL4zUBrTfJ9A2b+VGdAoNAZUc4J+A7GWjWg0xr3aoJuDHXdSGkx+18RefUzWCdaW5nRsZspofjJQGtP85L3sOgEZ0BgiDHc8vRR1DSxgbdgISjYIrI8GF4\/+NCq26ndKMzUqzYl\/1hWUDMxXBkpjmq\/Ml30nJgOagibQa1HXxGAUDYAvkVjvW\/ErxtGQZmtUHi2Owrfwo9CSgdkyUBrTbBkaZL6sWXAZiLuVvDHMlARNolfdmezMNKf5mY\/mpCHZlwyCJzcOaLDW9nIHGGsKLRkYZgZKYxpmNout6Qz4jRumBQuA6bXRaBSawTjyo8lA3oSC90EJvoDjCTkerNOc+AlkBSUD48hAaUzjyPIC3cNv3aWgHX\/4Cn40gVHlR5OMD0RoPPHJPftqiuEVX\/B0yM0bB\/7pTy5PHu05yxXv\/nyICy0ZGGkGSmMaaXoXnnGFFqIwogsvCzNHHE0gCr58zbyiv1n2wCrvM2k+9jJ2l4QCeVC8pqQ5kYExag79vTcuTqf+eDG2oGRgpBkojWmk6V2Yxv12rTCWptT5\/KPQaxruakaRJ2cA0ZDspSHaW8PBg\/0DcVdFDp2alH9Q8Kxy59T5YIt0aBkYWWMamofFUKsyoMgqdGirHB+xsxo12EZ+QI6AbJhgU2MJm8FHc4qGo0nRoR\/glw9yQKw7qnOk+rel8NbFe0\/GBSUDw85AaUzDzmixlxS5kobjM+AOBsyMMkcaYDQhVCOxL+DdMQWt+5GPNSeNSoOi75vffQP8n3z++8mYPQ1KPAUlA8PMQOMb07XXXpuefPLJ6X+xVvDr1q1L\/hVb\/1AgakxeUDIwmgzMzapGwYIiD3nxJx8FNI1oHhpR7IF3xxQ0fIv5OuVrNKi3T3wv+Qb4+McPo2FpTrPZqdst45KBmTLQ6MakKd10001p8eJj33D9xje+kV577bXkHwlEjWcKssyNNgOKEox2l3Zb1yhEoNCj44DGAd47QiF4zcm4V3\/qesYaFhvRADWoccRV9pj8DDS2Md1xxx3plltuSXv37j3mFNwdnXXWWen555+v5O6mTjvttGPuqKqJ8mOsGVB4S3PqnHJFfFx3SnUPPMpzNpoHBO+OyVxdv9+x5iS2aFDlGug3g+PXb8OOjW1Mu3btStddd910A4pkrly5smIPHjxYUT\/cUYXcuGC8GZjPwjveSAffTY4GXz3YymhEVmtEmkfAHZMmNYxGIjZNjm28\/QpKBuaSgcY2pgceeCDt2bOnY2wfffRR2rdvXzWHGleDDj+WL1+eYMWKFWnJkiUTgUWLFlWPN0866aTGxPP+yZ\/MyZcmxjSX62U+4+nwMkgaEblmhWoigNeceol1ppjYYfvMRafO6TroxY9h6swU0zD3GaetekxqX8A5tQGNbUzDSt6dd96Zbr\/99vTII4+k2267La1du7b1WLNmTVq9enVCxxbPiPMmlkmKab7iuez8dWntRWunXz4v\/eo7FY+ee\/H5aculb1WfqLvgS1+qKH13Tuhs19JMMX3xsq8kn9g79+LzWvX6mimm2fLR1Pl6TDfeeGPavHlzhY0bN1bXQ9N\/tLIx5Y\/uPMIz7pboe+65J91\/\/\/3p1ltvTQ8++GDavn1767Fz5860e\/futGPHjtbHEucxzpj2v7g7Qew9CjrOeHL\/X3755XTld09LT35ue\/V3R1ve3FG9NL78g2WV3B\/Imgv60v6dld5zu1+c9VqaLaZebGxv2Otvtpia5m8v\/tRjUvd8iAw2bdpUXQ9N\/9G6xtTp0Z1HeeSdkr1t27b0yiuvpK1bt1YfpDh8+HCaBBw5cmQi4sjPYtQx\/dxbHyc4\/M7hdMOr69OphxYdHY\/omhh1PHnuxAVi84ju6h9fkHyFkDi9LvL3mMwZoydM5YRetbaHPIwzpjy+IfPHvHYmPSYfIFP\/QD10PTQdJzTdwbp\/W7ZsSYcOHUpXX311NYUak1eC8qNkYIYMeGwFVLwngvcxZ++zkLUZYvEVROLSeMQS1HtM5EAWHxv3oQWfqisfWpCtgqZkoHWNSeLuu+++5CPj\/sAWNSYvKBmYKQOKryLsjiL0FGnFWlHXoELeNio2cYmF7xpRUDGag5BFAxM3WUHJQJMy0PjGtGHDhnTVVVel\/I4IT+YPbFHjcSS17NH+DCjg8bc3mtS2JftSFGxFvc3NSVwRS35SvlFcbBBNyp1SrlP4koEmZaDxjalJySq+TE4GNCgQUV7QFW\/NyaM9MN8mdGo4YtKQxOFOytidElk0sjbGKp6CycxAaUyTea4lqj4zoDm5g1Koo3Ar3sMq2OxAn271pZ7b13TyxRpSPn78My9Uf9skVo\/1xKoh5zqFLxmYrwyUxjRfmS\/7DpwBBRjCAD4QskGoO6i8QQ1io9MavpEr\/sEbjwL2YLfeiMhydJrXpDSn8BEN5GtHyef75fwo9yy2m5eB0piadybFox4yoADnRdQYFLMels+okjco\/IzKPU7yzd3YMOyJETptbY9cXr9zMleXaUjkgOer3Brjwfjk904kGjrEEmA89st588YFCyMD\/TamhZGVEmWjM6C4K8BRRDnrMRyYMx4G2FIQoV97ijgs\/+lnEjv87fT+T792Qz8v3iFD5QQFDajTnVEnGf0c7NiDDb4b\/\/7BK9OpP16cxDRITnL7dd5egZgztr+84Ye9Z+xTaPMyUBpT886keNRDBuKRWzQjxR96WNq3iqLojqGXwkgHbOIbGBRza4dZXMUZzYJte3VCLw1I4be2TsmADU0JHxBTnpOIN+b7pRGPmALyxY797RX+zXUvNguan4HSmJp\/RsXDLhlQ0KDL9OziHjTYVywVZwVypkYQ5ugp3r6f7k8+\/5inCvgAABAASURBVP3qO+nIYn4YNAo3v3rxqdueCr+5OiWLZoAP+CojvDl7iwvm4oNmIx72Aj6QIe9gP\/6R2Ys+WcHkZqA0psk92xLZkDIQd2eKpMI5U2HUyNzFaUi+n87X\/YQb1puP8VwoO\/Zhk08zNQZNZJC9NAPrOq33t1HmwDwf5KUO871Aw2GHLhqNyliMQCZmsZMXTG4GSmOa3LMtkQ0xA4phNCh8J9NRlM3lOgqtgmq9uWHBHmwq2hqD4p7btq9xNBh8r4i1aKz35a++nZwN+6Hg643Ehwd+xN2Nhhl5Qc3XIQ4x2Cf2s55MM7IXsFtfW8bTGZgopjSmiTrOEsyoM6CIzrSH4gke5Sni7pwU3JnWzHUumlPdzmz7agL1NcbksTYouS99jUd5xqB55DkRu\/UaSVAyjQbt1pw0IPbcibFpzIZ1xoF8L\/oFk5mB0pgm81xLVPOQAUXTnYMiqiH5xxNDhs7VJUU9ULelkNu3Lp9prAl0ms+bUaf5bjKNRzOK9agxff7JzWx50Izohy1jIEPFjy+Y7AyUxjTZ5ztrdEVh+BlQhL23FJ\/KG+YOCjZ4RFa3q3CHLBpCjFGyevOKsTk6\/cKefNFwNJ747kF2Y4yah9y+JgO5jB\/yR6ZxsgNkYcdcwWRnoDSmyT7fEt08ZEDjsK1Hefee8XT1d0zGc4XCrkizEw0hL+wxZ97dCpqDzLqQ4cHYHKoxoIEYBw15TtnQnMj4o4mQGQO\/0U6QK2tijh8e38WYHaAXskInPwOlMU3+GZcIx5gBRdhv9vEoz9Z54TWeC7yfxL4mFAU77BvXbc\/UUHJd9tiNO56Y0yjwQfF1m8b21lA0ECCTC\/qzwbpuOvwKzG6vm5Uib1sGSmNq24k11F\/FERrq3ljdUkAhHuUp1MPMDdvuShRszcQYjOuB5o\/DYk7TwAfFs8cGPm9+xqHnU3nG0aRCbozXnMwDWdxFGc8GOWJDDLkdfIC9YeZxNp\/K\/PxloJWN6eabb07+kcDAM888k6699tr5y2LZucqA4lIKR5WK9P4pnySP8tw5KbZHpYP\/lFfILSjY+d2GhhJ7KfKhSw9irGngNS20EzSpsBf6PpVHl237kOPJwlaMyeypmeDrqMcS9qxhw1izjHVk5lxjbNbXh16hk5GBVjams88+O+3atSv5hwLhiiuuSI8++uigJ1LWDZABhSGHQha\/vedyPPNojlyGHyVi31Hu0cm2T+X5EEQUVH500utVFkU59BVvtvNCXW8m5kMfVeDRXpE3h\/yOiV22ojnl49w2efhXj188dOkAe2Ji0zjmycno4mMu7JIXTFYGWtmYzjzzzHTgwIHJOokWRqNw+I0dVXQ0pwiDLOYUEPJuMvO+8BTiC0LZA+vqIO8H1tvbGvx8QT74AP36ILeKtqIsX9bjOxXqaCbm6OXICzw9Ns2Hb\/hOYMsdk69ZMm\/MVicaNukBP9l3BuE7eV2PPXK\/4OTwB7zk+V7G7IZNOQXygvZnoHWNadWqVWnp0qXtz3zLI1AoFQ+\/oaPGERJe0VH4QqaAKCyKCRlKFryikr8nkxcyczmssTZ08LPB3taxg44DHuf5VJ78yEfEzNe8QPfqi1yHHbFbp5iLbVr+ySmJfTJzdPA5xZujxydj1JhfchQwxzZ9vK9ZQo3ZjaYRY5Qtc\/QAHzLUHuR41Lw98GRicw3lkMN8L7qBWJP7H3OFtjMDrWtMp59+elq2bFm6\/PLLp99nuuOOO9qZ\/ZZ7rXAIISg+oCkpFIqOwoEqWubxqGKk4MDrS3+Snv6NQykKeb0Is6VgBbU+7OLDZtDcNt7e1oLCqPBaN2q8dcKR6uPi4hEn8Ifvg\/jATqyPWMUmDvKYDxl5vP8TlAxifc7zS44Cck5G1\/tluS579MjAnvT4EXwuDxl77JoDcjK89XhnZBzIrzE6IQ\/eGjzKJ+vlF0K30PZkoHWNaeXKlWnx4sXp4Ycfrt5juuuuu9Ill1ySfCCiU9qXL1+eYMWKFWnJkiUTgUWLFlU5OOmkkxobz\/snf1I1mfgtV+PRdOCvlh2o5l6bakb0QEyffPbE6kMDxs5Kc8vPVNExRhUhvKKmYIbNoLltvH0D7CpeZy46dWT5E4\/rND8jcUH4gxdnv+B\/xI7KhZyAgsy+5mAuh3m6IdNYgnc+sSbXsYaOPHu\/LHjUXOgGpRdyfC7Hh4wOGznMu174Yb5+PnTNhY2cN0eOsmO95uec5USD6pTnTufUSa9NsnpMal9AftqATxtTG1w96qMPOfiww4YNGyqB8d69e9PatWurcf3HnXfemW6\/\/fb0yCOPpNtuu63So9tmrFmzJq1evTqhTY7j3IvPS1+87CvJnRA+wGc8GhBLPaZYe9aVqysb7ARO+YdnT8s+d8nK6lzDZtCwjZIFwq6xuVGgUzz5PnPZm\/8+8RfXehRkYwX5a6suTXIWOmTmoK5LBl8998J07sXnV58kDB3vJ7ERoFdH6AaNeWPrg5KffeEvIomsYmo\/yDUS\/lp7wQUXpMvOXzeNtRetrf4JEXPOnB7fXAsoc+bYwZs3RtmVl7AXZzHbOYVem2g9phtvvDFt3ry5wsaNG6Wm8WhdY+qW0W4fhrjnnnvS\/fffn2699db04IMPpu3bt7ceO3fuTLt37047duxoRSzP7X5xVj+7xRRr0ZdffjkFnCMZ4PvFoOt63adbPL2un03ve69vTe4U668Hn5zzRatHth1IL+3f2VGnvsbYGu\/xoWyQffkHy9LfvvpqIkPJIObxM8F6ukHZMe60pi635tBf\/13iEwRPL+bELw\/7X9w9HeuWN3dMxxy6qD3tH3as2T5VC0Z9TvYYN+oxqXs33XRTgk2bNklF49G6xuSR3VNPPZXWrVtXJdf4nHPOSS+88EI1rv\/Ytm1beuWVV9LWrVuTO6vDhw+nScCRI0cmIo78LGaN6Z3D6YZX11c49dCirvHnNueTnzWeOV6LBz5+85jL3SMsn5xDv77\/wipPH37wQfLIKxTNeZ8rUJ8zZiP02cHLI+oOJObZIgta541Dt07NBayPeXzI7ckf4Ie50DP2aLG6Dj69LoxdH\/JiDd18DbvWoYen1rAPoz4ne4wbeUzqnvoH6qH4m47WNSaP8J544ol09913J39ge91116XHHnus\/B1T06+0IfjnDXAFVdHxeMb7BkMw22oTchEBxCMsVEEmlyfAk5nz3ouxfMaHJYzNoXJcB73vfOHZ9Hf\/5fvV+4PmfX1RTvnChn3YqVMyCDkerEHJgzfmN+DDNp4eCuY9psOHXHzeh7PGe1bmIObxdNCCZmagdY1JGjUnf1gbMCYvGDwDijwMbmE8KxVTRcduiksbfObrqKAw5wU39vHBBoUZyOgo+qg1innkTtPRYOiaoy\/POSrZie8hKT5paEAnKDtsxD51Ss\/+ITcGMjSXhwzlE9Ax1mzsYxwgtz7G4rPGNRKxWRfz5iL+kDWTLkyvWtmYFuZRjT5qL+Y2vFgVQ8VGg2qLz6M8vbwgxz4Kb4AsGpW7nHpRPzr\/XpJP\/FygOTmb2Idv0TSC2j\/m7RU65HgyTSQfWxtjZ85XY8j18RByOdCc6FvHjvmCZmegNKZmn0\/xrksGNKcuUwtGLAdRgHsJWpH20WlFmr6CjdbRTV7X6zbml7nYJ5oNyl\/NK+aN8eb4lzeOWE+Wz8ca89bkYzwZmzk0JWMNGi1odgZKY2r2+QzqXd\/rFBO\/6aJ9L57nBXMtpPPs\/py2V+QVY0YUcLQTolijkS98pztkcg2sk51+ZK4l1xSEj5pJbsNexnynF3dK1gKZuyuUDQ2KvkYjDrKwSWYuZKh1eY5iHrUeLWheBkpjat6ZjNUjhQlsqhCg3UAPus2PW85fxUdxG0YhHbf\/w9pP4VWAFXD5mM2ufIWO4hxnKp\/ssEEn5KE7CGUTwkc8O2HbXsbRcPD2zs+TrnVhA7VOQ6IrBk1JcwuZccxZTx62yYP\/7CenYAsaloHSmBp2IPPhjhexF28ve\/ej24u9uepEkVJseo1hrns2cb3Cza8owPheIG9xppE\/OdWgwmYvdnrRYc8eQN++9tdQ7EcGmg55NKdvvv2byRowD+K0ni4e1dw0KfNsokAPQhbUmrc\/\/UAHvYLmZKA0puacxbx4olgoCuhsDtChSy+KBApk8wWFab72buq+UXx79S8KugLuPJ11r2v71bNH7Gdt3lDMOU9NAzXGhz\/G4R85HTY0MjEHZdM45umQoeV9JlloNkpjavb5jMw7L26wQbzo8bMhdKNA0M954\/mAIhW+zcf+TdlTDvzy0OtjPX4r4Aq6c8SzQT4qOKu8YcTY\/rGn+RjjyfklNtSYPHTY8P6UedS8RqQBmjMOiFWcaHmUF1lpFp3gxtSsRDfRGy\/qaE79+KcwKAAoBN+PjWHrKjLx6GfYtttmz5nw2SO5elEmr0MBDxl+VHmMa81ZufY0B9eOBhP75\/7izUc8dOp8zLPBpkZEz1qwF4SMPrk47V8e5clM81AaU\/POZOQeRYHwIs1f6P1snK\/L+X5sDFNXsVGAIrZh2m6LLbFD7q+CLTe5bDZ+lHnUPGJ\/zSEaCTk\/NVPzxvzAz4S49lDXs3hjrfWaT6w3R88e9rJ\/uWOK7DSLlsbUrPMYmzdevGPbbAwbRRFSeMaw3di36HVD51q\/45Eb6\/Mi3YkPGTrsPEbD1BD4AnjNgs\/GEHp48736EevoW2c9aD7iweewL71yx5RnpTl8aUzNOYuxeeLF67dLdGybjmEjRSgK1Bi2a+wWGlHkwRkrwJyVHxTqvOIdMrTe3KwZFOGLBsQ3e\/FJcwibZMZ0yFyf7mzwvcJafrOTr\/FhB\/vJRS7nS7ljyjPSHL40puacxVg9qb9I57K5whOYi525ru1UfOZqs43r63lQ4BV6cvGg+VhT0IzM4dGqaP907n\/j47pgT9NAQaNg32M8cv74wELwrk2g2yvos8MuO9ZFLHjy8MWYvhyUOybZGDdm3680ptlzVDR6yIBiAPmLv4dlQ1NRlBTgoRlssaH6HYNQFGL5UYzRfOwTfOSQ83SsnStcF2xEo9Ak8Ch5wP58i3E\/1HUnbtdBQLPFh7yTvZPfO7GTuMjmOQOlMc3zAYxzey9eqO9JBnV5r2MFTFEBfK\/rhqmnyM0lhmH6Mp+2FOKZ9q+fT4xRsBYF\/FwQ58En0CjY05TcIZEZQzQvfL+IfdhwHQSO7nOoMkdm3qO+0Dfx+wevTKU5yUSzUBpTs85j5N54ceYvzNiwmzzmZ6MKGYSePSDGQ6AdTcQe89kUOzo2T8K8AM+TC9W2cS6uKwJ+aRSakaYUcmNzaH79WNMPwp49rEM1Qn6w6\/qwh73ohty\/MfX+KZ9YUtCgDJTG1KDDGLUr8QJF872MvXDRXD5XXgHwG+pc7cy23j6z6Sy0eQVY8Z3PuJ2LBsEXfmgUaC43p2HM5REemwHvX7mWNT92XdORB3uYI6dPXt5jkonmoZWNad26dempp54\/cGR9AAAQAElEQVSq\/gVb1Lh5qW2OR16AwCMvVDRADnV5zA9K2VMAFB72O2FQ27GOzeALTUnO88LrwwVyFBhXjuwXe0UzMo4mhZK7PvirYZgfFNHorHe9oYCPX4zo4OXIe07GMG+fyuNgQdcMtLIxfeMb30ivvfZaWr9+fUWNu0ZYJqoMVC\/CLp+ymmmuWjzgDwVH4VEMmLAPKJhoXsDMDwJ2FLjYYxAbk7RGHiLvUYAj3wrzMHI+U77CvnPJ9TSjuIuJpsRP\/uZ6\/fLWu8bYttY+KJBHDsg1Kv7FGvPljkmmmofWNSZ3R2eddVZ6\/vnnq2w++eST6bTTTkvklaD8OCYDXogE1YvwhPewxyBepOgxE0MahF2UD6AgoWTD2EbxGYadSbIhtyDPkR+FWcPQoEYRa1xr9mBfM0DBI7aQ88k1QD4o7AXWixP8gqLp2Qc0ZPPkGpd9ja2jD8YFzctA6xrTypUrqywePHiwon4sXrw4hdx4cjFYZF6kM60c1wvUPsCXoPhBoLgMsm4ca\/jmk14wjv1m2kOeQVFWoOlqUJoTP3OYmytcaxqSvTSJ4O2JR+eyR\/jLhr2M8aAB2xeMgU5Og8\/XkRU0KwOta0zS99FHH6V9+\/ZhK2pcDTr8WL58eYIVK1akJUuWTAQWLVqUNOOTTjppxnjixXfvGU+n90\/+ZEbdJfOcm15jCj8dtaLzJ5\/\/fmpabL9wwW+n\/+7Sf5tWLftmOm\/V7zYi73L02tKfpHrRlsNANKslXa6F2c7ImbDv7kQD0og0J3LAD3permVgJ\/zNbcWcfd8\/5adVnHg+RMOyFrweUGtmi6lbLposr8ek9gXE3Qa0sjH1k9g777wz3X777emRRx5Jt912W1q7dm3rsWbNmrR69eqEzhjPRWuTF\/EFF1zQ+JjF0lNMU+d32fnr0tqp2J7+jUPpc5esbFxsX1zzP6Q3v7K+wlfP+O9T5e+U3zOe1Zjmz7pydZI3dMulbx3zUlLIXS\/d\/J3pjKo1U2cSNhjWiF761XcSmb3sm59XX\/mYss23OHf2zv7yL\/7s7D+dJz\/34vNSxMcH6\/jAR\/xXz72wun7wv3beV3t7LY3pfPrKSRef6ud04403ps2bN1fYuHGjo2k8WtmY3C3EozvUuFum77nnnnT\/\/fenW2+9NT344INp+\/btrcfOnTvT7t27044dO2aM5eWXX67Sgtbj3v\/i7gR1+XyNe42Jz+K58runJXS+\/J1p3x\/\/52fS4rd\/XOXej6b5+dzuF6vr5nuvb033nvH0cYj5eozdzig\/E\/EGnvzc9vTlHyxL7mzs1c1ufZ\/6OOzzlQ14af\/O5Bo4su1AdR3LsXn7bP\/0NY63N3\/48tLUGjqotea27dvR02tp+6c220Dr56Tu3XTTTQk2bdokHY1H6xqTR3j1R3fG5J2yvW3btvTKK6+krVu3pr1796bDhw9PBI4cOTJrHPvefT15bwHN4\/65tz5Oh985nG54dX2q+IbkpJeYwm+PjOpx5THOJ7\/lxfvSCy\/+r+n9Q\/8xPXfwz1JT\/ZSjAx+\/meog74aOZ\/TpteT159EZCgc+erO6\/nZ+sn\/Ga9U1CJ32rOSf2v\/gww+m7cipa2Dv1DXuOoZ8PmzZm97VP76gut5Pfu+E6tr3ujBHr2NMDXlN8G8Q5DGpe+ofqIfOpuloXWPasmVLOnToULr66qur3KLGW6bklaD8qDLg+Tl447sS1H54jFETtWIoHkVlrp\/qGnWwB3f\/WTq85570wz1\/Ouqt5tW+ayx3wKMzYw3K4zP8TIj1rsfg6\/rmNBdnn8957yjmzJvrZMO1EvN0rEELmpuB1jUmqbzvvvuSj4w\/++yzFTUmLzg2A16AnV6oXuCKO+CPXTX\/Iz5DN0+a6HM3XxeC3HUmTs0oaDQo49lgvcZRP9f8GtCEwg450HcNazzm2QFzoRuUDl16ZD5K3knPXMH8Z6CVjcnd0VVXXVX9gS1qPP+pbJYH8aJFO3lGDp3mmiDrVmCa4NsQfWi9KdeQgq+xRDPyN0sCi0aF74RoDNZrHLlOzLkOusnp2N88yg4\/jM2hOegAPQ2K7c9+Mvd\/2iPfo\/DDyUArG9NwQp98K16EbYyS34oH2kb\/F5rPzkljiaYQ8WtQVfH\/6SlJo4CYC958yILmc2zWrwVryO0ba1DjaDh04uPv5nLQy8eFb14GTmieS8WjkoGj3\/tW8tCuDGhOmgiqccR7TB6biUSziKYTY7QT6LLBlkZiHeBjj07rYp5ONKlODSr0ylcSdcrigLIhLiuNaYjJbIspL3Boi7\/Fz\/ZkQMHnrYaiOWguGlQ0JzS\/9szHGnIwtpYNY2BTs8KbN+4G8wH27W+tBpWvoZOPC9+cDJTG1JyzGJonXrwwk0Ev1Nl0Zlo\/rDk+wLDsFTvNyYDC766l7pFrj0zzMe\/8gcwc3lpjIANNJpebmw2am3X0NCjNiX3jguZmoDSm5p7NnDzzQp7vF6D9YeZAUvXtFOVN6Nmy1M55jSQaUB6BO6cYu1aN0Wgi9euGXJOJNf1Q6\/gAGqF96vb7sVd0R5+B0phGn+Ox7xDFAB375rUNZysCfFQwyrP+WuImaOiMwTlrDBGaawOv6bibwce8OXc3sU5zMT8o2IFYrxGW5hTZaB4tjal5ZzIUj\/IXYd2gOUUCrc8Nc8x+L\/vQG+a+47KlsHXDye+dOC43WrNP\/Zw1JLJoRjEWEF6z0pyMRwHNb9h36qPwcyHaLI1pAk89iuVMoSkIM80Pa25c+wzL337tKG6d8PsHr0ya0\/Kffmb6o9LOpV\/7k6bvevDLimbUqfFEjsz5OyhUfkM+13zE\/u7A+FHu1Oea0dGsL41pNHmdN6vxAh7mi3nYwfARhm133PaiyClwdXznC8+m90\/5pHLJWQQmIe4qqDn8kDeIuyKP1cKcPBmbiz\/YxdOXOwjdQSlb1gbFFzQrA6UxNeE8huyDF3e8mIdsuqs5BQO6KtQm+NiPfm15Y4aKW0ec+F7l41snHKn+bSCDcZ+JPZuMuGtB5cZdFOouid94FOJamZTrRkwF3TNQGlP33LR6xou8WwBe5NBtflB5r0VDIXeHgQ66V5vWKbziRdvk92y+uoZgNr2Z5uMacL26fkI3mpMx3l2Uec3KGvuC+YLJy0BpTJN3pj1F5EU+zBe2YqH4or040KteL7baoDNJ8cb7ZvLe4Toi7hvy4\/rRvDUf0KwY8l5T8EHJh7U3WwXNykBpTM06jzl7Ey9wtJsxc4oA2k1nEHk3exogsIkCvuBoBuQDjo6a\/dMHOnioKQB+WIjrR\/Nxl8SuBuW9JndMxlDPlTGYK5iMDJTGNBnnWEXhxQnxAq+EXX70otNl6XFie0I+YRwgV8SM67xxwdE\/Mh7lR6OHmWOfOMztaRpxtrl8UN61Gb84aVJhR5MK3vVkTJfMeJg+sFkwfxloTGOavxRM1s7z9QLN940CQQYyHIVGIQmevODoF9Yqsu4S2tCc\/uTz358+Nn5rHs45zn16co4Me64Xe8gNaIL2IvPYL7YwphvjQtudgVY2pptvvjn5RwIDzzzzTLr22mvbfRJD8n4+XqAKQr3ZRPEIOZ0IMedDttCpIuvsFN+mN6ffe+PijselaWgmndBxwSxC1xBbcuM6Ak1QnlBzwIy8BY8CeUE7M9DKxnT22WenXbt2Vf9Q4Pr169MVV1yRHn300XaewJC99gLtpbB54cJct2cD8maDV0QUFPxc92jf+sE8li9FN85QXuuWyKAun48xXzUIDST2x+fQrIx7uSbZEBvgXUNx\/aBALj9hN6gPSJgL2DPshKzQ9mSglY3pzDPPTAcOHGhPlsfoqWLhhdvLi3JYL95OdqKIjDH0idgqb07yqqA7y4AgO8ljHqUzamgEfHXOGggYu\/7sbR7VuMh6uSbDd\/GB9XXEfrEX+0f3fqP6MmD5soaMLr6gfRloXWNatWpVWrp0afsyPSaPFQCFYLYXpflhvHiHZWcU6VHogG0U8E1HFF1+Ok9FOkc3eeiMKs74RJ79fVIu9nENALlGgZqvN6fQMd8NYnD9znRthh170XfXxJ41ITPOwVfIZYXvLQPzodW6xnT66aenZcuWpcsvv3z6faY77rhjPnLXuD29YL04FbZenKPfi143HS90mKudbvaHIVe44rfonB+G7VHaUGAVaHso8M41kMvNjxNXfve0xB8+1M\/dtcAXc+jbJxyp7mI0Dg3WOdAB84AHPHtidP3iyWYCHfpy5Wzphgw1ZhvwdII3LmhuBlrXmFauXJkWL16cHn744eo9prvuuitdcsklyQciOqV5+fLlCVasWJGWLFkyEVi0aFGVg5NOOum4eN4\/+ZPjZKOKW7692POCM+heM8U0qE25UCQVRX4qqHj+Dmqz13VziSeKJ1\/l2N3HSUtOSuKB15b+JN17xtPpr5YdqCgexEqf7pIRXOtsg4bDtzMXnXrMtWZOnt8\/5aeVXxoGGfDNGk2KTqw1l4\/F14\/v9IF9tuTOmA08Gfvg04QxZx7mck7WNxH1mNS+gHy0AY1vTA899ND0ndHjjz+ennvuueTDDhs2bKjy60MPe\/fuTWvXrq3G9R933nlnuv3229MjjzySbrvttkqPbpuxZs2atHr16oTONY7Lzl+XIOzgIcZBySAfr73oaM4VHHNe\/GilM3Ue\/VCxDCumfN9zLz5\/+pJQ4A34+7VVlx4Td75mGPyc4pnKq1zyFV761XfSuRefd8y1G2M0cNaVq9PTv3HoON1hxMPGl\/\/rtemN3\/1sOu\/XL+y4zxcv+8q0nE9xfVzwpS8lORcLPvcxX2OPgOsIYjwbdc5yBtPrPs2j\/G259K30uUtWHpNDNud0Tn1e4\/YbB+ox3XjjjWnz5s0VNm7c6Bgaj8Y3puuvv766M\/Lpu2uuuSbt2bOnY1K7fRjinnvuSffff3+69dZb04MPPpi2b9\/eeuzcuTPt3r077dixY86xvPzyy8njmf0v7q5sxfjItgMpZHIWcjKI8ZOf216dx9+++mr1W\/Jzu1+s7FjTD4YZU74vf\/ymXDmZ\/Vj3l8uruMWZ6+PFB\/hBMZd4+Hzv1B0R8P3LP1h2zFnM5JO1M80PMicXsG\/rrrT33dfTpX\/xC+nQX\/9dR59cF3Ttg5dyuRYH4MnpBDr5TCe\/LtmbCWzc+2nO8HRRe255c0eyr\/3Ic8zlnHI7TeLrMal7N910U4JNmzY5ksaj8Y2pnkGP7J566qm0bt26asr4nHPOSS+88EI1rv\/Ytm1beuWVV9LWrVuTO6vDhw+nScCRI0c6xvFzb32coNcY9737evKcHrUGNVaAbnh1fTr10KKj9t45\/DO9Kd7c4595If3wk\/3Vt2d\/ff+F6eT3TjiqO2COu8XEr7ngwMdv1i+L6TG\/xRj2q9x9Gl\/FDxgLe3OJh8+wcyq\/zsO5sDkv+DQf\/2TXmnTk3SPVLyD160Ou4PCnusFLtMds4hAPng64hiDPf8Qn3n7jZh\/sHTC2h33ZZX44jgAAEABJREFUDPs57eGcOr7WchtN4\/OY1D31D9RDZ9J0nNB0B+v+eYT3xBNPpLvvvjv5A9vrrrsuPfbYY+XvmLJEeZwRz9czcVc23igOBWPwYvYIJt4XMB92FY09i45+RJfc2HsK9vYeDj0wN9+IWLr5IcbwmY4YxG6d8XxjPv2IM5QPdx+dciFfkF8neLrWuS7CjlyHrjkgi\/zTC1gf\/Ew018ODPYAf9vCBirBhvqDZGWhdY5JOzcmjvYAxecFwM+DF7EWtcKBRIOMFbzdy8wqA+bxB0YuCQ3c+EbF08yFi4DMdxRRdyFDIxS8n8oP3eM135ZG5Yw65uTpPhwwN0It15oAMDR3U9TQTzedcY2yQBW9sH+fIdsjpRFx0CpqZgVY2pmam8niv5kMSzQEdxv4KumaDsseusRe8FzkZ5C9+Yw0r12tCMeAz37pBDOYUNHHimwC5g\/nwJc5YTuKriOJsty3ZVz3Gzf2iF2N6EOOg7rRzeb6GjnGcBUo3zs44dHJZ+GkOz4YPu+DJAM9Wk86WXwXHZ6A0puNz0nrJsF943expPBqWF3skzYvfb7sKCEpuvpsN8+MCH\/gy234KWvyGPZvuqOejIclr8MPck01gEwU85PnSTOJRnoZgjo7zdx0E8mZFrz5Pz1ryOAsfPw8ezW3Ygx1rzBlH04nry9gc22HXGYbcGtcjHfPGBc3OQGlMzT6fxnkXhUuhVBiMFQ5FAQ2HFQHFgA7alEKf+xi+dqLhs\/g6zY9TJtfyqTiPYl\/243xy3l4KubN9+4T30utLf1J9HNzfApkL8CtAlq8xjrmgZOAsxCXXePtYaw41BuucQ+hoXOSho2myYR3U5fYIffMFzc9AaUzNP6PGeah4+W1UocCDBsRRRSAvErlM8VNggHw+oMgpUvycbX9xiI3fs+mOel6uR7GHfMiFWOMM8XFGOT35vRP7ciFfGzwDeMDbCwW+oHWErrOIudBFwZmi+bwxuUaFj7lCm5+B0piaf0YDeejFDAMtnmGRF\/jRF\/vRT+RpUAqbwhmFI8ZoFB586NCbS7EXV2AGV7tOiYEvXRVqE2KYi781c30P5Y7PfS\/scYHCffRMD02\/ZxRNignnBXLuww8nv99bg4o1YcN6PJhD7QsRHx0wB\/QCrjWyToj1neZye53mi6x5GRh1Y2pexAvIIy\/oYb8ow55CoGB6li+l9lI4FPEYo4qOJkAeOtYZhy16vSLWsAWDNozwv9d9+TvoXr3u0U3P3hF3N525yMM26qzYsmc9Xh9+8C0KvvKILr1ukF9nj9Z1yGIOD7lOfq70wDXjWjNn70C+rhsfa7rNF3nzMlAaU\/POZCgeebF7QaNDMZgZ8UJXtBQxBQO1l2f9oUauuMVv3sahQ07PXD8FxhqwPxqNkA3jfhF3CnzrZS2\/xT3ofr3sMV86cgrOJPeBLMa+5cO3UMTHxWfLQ1x7qLNHw1bOhwwldx6uqdibzNi8OWO8+U4+kAGdgnZmoDSmdp5bz14P8wUathQZhUJh4AiqoCkYCocCTh4wT0aHjA6EzPyKd38+9fMehqbkN2iUzUHBZw2KP7PamFLgM381qKnhSP\/P883PUWwWe7AtB84VD3gyPLx1wntI9bjPNRA+sQHVZJcfoZtPWwO5DG9fOXa2sQ61p7OiE2PUuA7r2TZvHVrXKePmZqA0puaezVA8ixfoUIxNGWEvbzCKiOKlYCvWMVZAQq7ATC2t\/reeroH50PeYqNf3L6yLpoSyqQixOSjC317Xi0G8veoPqie2QdfOti5yZg9n5CyskV\/Ah8y8M\/JlqL7dvF7o2Qh71nWCecjnYh05mGPb\/s42ZOQw25iO9XkzMiYvaE8GSmNqz1n17akXZP4C7deAIgCd1iko5EHto4gZR9E2JvfxXoWGXIGzDozp4\/2NjKJX\/yiyuUD4Yh2ZwoUOC\/yt28r9rc\/xYxzNqb7vMMfyL0a59AuHsbgAD+Y9pnVGM51PL36xF+dYvz7zOb8ouHbo5HZzHXJjZ8BmgLy+jqzgmAw0elAaU6OPZ+7OzfUF6oXvBd\/Nk2g4ihodY1DkrSW33lihqTcpuoqgtb4B+qypR3r0jXOEjE2F0lxO5xone2zwBx9QsIPvRPmuMHaam4ss4pUzfs3FVre17LLvTFBnRDfPq7EcyLs7pvpdbT9+xn4ouxA8ygeUHHI+xnTw9jVvzG\/+udZQc3QK2puB0pjae3Yj9zxe+GhspnArBDFWmINXFPBkikTokgOZomG9guK3cLrWKHo+8WVMV7GnG6BDrmgqlEHJjenj5wq+8bsfO3y2P1\/7WTebrnhn05nrfJwtCnEuciCvKBlqr053tf34aQ92OmGmudAPHXvKtzHwsdtdVqwttD0ZKI2pPWc1L5560ecbK8IajEKF1yDy+Zw3H7r0FX0FBcjpkisq3\/nCs+nNz31ENA16AUK6iqU9UbKAvRSqGM+FstXvemv4qkH1u7ZJ+nHe4uGXMyNT9DudkTnnh9IfF1wL+Z7BBx2XH2Wf0WSgNKbR5HXirEbRV4QUqyhc8T1nZBG0omFeA0HJUc3IHNBXyEP+4YcfUkvexzBPTsCGMV5xxOdNyby5oPi5QGETo32gX1v81pz6+YRhpz3CD7TT\/Chl9pQDwMdeb5949FN5MXZNQK4Tc\/1SdqDbOnMQ8\/Kcj0Ne6GRkoDSmyTjHsUShkWguNlO0QINRJMgVcrx50LTQQMyhoR9rFBnvX3ikR58cognZW8G3n33N0TOvKaF02CGfCxRa+\/CT7X5tWedvfU798eJ+lx6jz49jBGMc2Btm23JYObdP3ZazBHMQ8\/xyDaDkQA\/wvaNoNjUDpTE19WRG4JcXLgxiWhFQDBRsBUJjYYdck1CMjQNkdI3N1Qs8Wcyh4P0Ld0z5nHXssEcee5NZY15TwkP4hZ8LxCVe74MNaic+zDHo+qavixyhc\/WVDflGc1vO2zVLns8b53r40MUXtDsDjW9M1157bXryySfTunXrpjONf+qpp6p\/wRY1np4szIwZGPTFqziEYU1CY2Ar7mLIPGpTPMxFE9E4js69US0nJzPIeXdKCjlqng3rNB370DcG62JsHm8Nai73lWxQ5MUv7Pdriz9y1O+6tujnOZqrz3Vbxq4nlO2g+DrM5br1+TJuVwYa3Zg0pZtuuiktXnzsI5FvfOMb6bXXXkv+BVvUeIxpb+1Wc33xahCg2KKKdfBoXoA1EIXCHYe5uJOxhiySmD\/u86k8cs2GvnX02cKDeTCvednDvDXkYA4dBiJnPlJtn7DJr+Bno\/zOczObfpn\/WQbk\/2ejmbl+dGe2VGbnOwONbUx33HFHuuWWW9LevXuPyZG7o7POOis9\/\/zzldzd1GmnnXbMHVU1UX50zMCgL17rojBHUY5mEGMbalgag2KMklnnbgq1JuTWaS504P1TPkEqWG+ePp7QmD47ZLFXyELH3DAbgdjZjhjszy+yXhE+Deturtd9J0lP7mCSYiqxdM5AYxvTrl270nXXXTfdgML9lStXVuzBgwcr6oc7qpAbF4wmAwqzO5T63UMUacU3bx4ahuZBrlEYK+ooD60zb433ljzKw5uD\/G6KnL6mxp4xW3g2UDI6qPEoihjf2bYHHyHnjXPkc9bxVS5ynUF58fWCGe13mMxtdpieFxGfbBz5izFZweRloLGN6YEHHkh79uzpmPGPPvoo7du3r5pDjatBhx\/Lly9PsGLFirRkyZKJwKJFi6rHmyeddNLY43n\/5E+qPX1f2r1nPF19oae0K8AahcageEQRDrmCHnLNhW6s82jPe0vGmlHMsWE9ObtoyIzxZHSs+atlByp\/zJHbZ9hnLn5xx172if34YZwj5nIZvzUnxbUf\/+jnYFNOZ8OZi06tzqzXvXK7+dr5uu7EHD75BSaupUFyWM\/BfMVU92OY43pMal9AHtuAxjamYSXvzjvvTLfffnt65JFH0m233ZbWrl3beqxZsyatXr06ofMZzwUXXJDOvfj89PRvHEqfu2RlUnDjfaI4P4X5gi99KSme5nzyzhq6dMxfdv66tO2Kd9Mbv\/vZdN6vX1jZMQdnX\/iLyRo8sGEvPBizwd7XVl1a+UMfQjbsHJ178XnVNXTWlaur2O3FF36gfELryOV8++bbv5n43LN\/F62t8ihf1q6dGsfe9gr7OTXvnKzphE57f\/Gyr1RxOdeIlZ7rbZzXXfgrTvGK8Zd\/+ZdT+Oc6IqfHv0Ew7pgG8bHfNfWYbrzxxrR58+YKGzdulMbGY8DGNNy4HnrooeoTds8++2x6\/PHH06pVq2bcIH905xGecbcF99xzT7r\/\/vvTrbfemh588MG0ffv21mPnzp1p9+7daceOHWOPZf+Lu1Pg5ZdfTv726NBf\/116bveL6d4znk7\/1+Hnqj+SdR7+\/R7UIzp016E9CW+NOb\/9AtlXnlmaDv7oR+nSv\/iFFHPWmPvbV1\/FVnL\/HlC+3rianPpBz5w1L+3fWfmB5+\/2EZ27uF\/6dK8pF6r\/c58qwac\/yMX26bAi\/Duy7UBP52gvObafxfL\/vde3Vnknj9zHPij7zkdecoQszw0etk\/lyl6AD4zzuuOH+MJn8YJ4zPENxI2Gj\/3SccbUr2+D6tdjUvd8iAw2bdokjY1HIxrT9ddfX33Czqfsrrnmmq6P8GSz06M7j\/LIzdexbdu29Morr6StW7dWH6Q4fPhwmgQcOXJkaHH83FsfJ+gpL+8cTje8uj6dMLUG9fjq6\/svTKceWpQ++PCDys6Bj99M3ot69u93VY\/WnEnoBX\/1jy9IHt+BOXIxaVQxR+4RHft4cnr4H36yv1pvDGT08NYcnvKTH\/h9774+tFx1zNHUXuKwF\/ChE\/iYxxA6\/Ja\/jrZr16uYxCO\/qDVkgN85lRc+2Aelt3cq\/tgrqD35w4azBzlzpjP54ozsM3JM5ZQv4S9fxQJ8jv0j7hgPQscWU+0sB\/G11zV5TD5Apv6Behg5bTI9ocnOdfJty5Yt6dChQ+nqq6+uplFj8kpQfgyUAY9E4ll+rwYUPu8PofHc3\/s6bKHskSsmPjCB0o1HXopNPvbb8IcffFA1M3K2PfLijzW5Pvvkucz46LpD2Oqxl\/XxXkQl7PBjriKf2hObD4eIt26Pj2QRQ5037tdPe1rXCfwIf+iBvIQuHvjjjMjjzMj5EnJz44R9ob4nX8nEghZMdgZa15gcx3333Zd8ZNyjP9SYvGCwDHixK2TobBboKF4KsAKmQQSNtTGv2AGdKDbWmafrgw7W4uMRl3HAWkU99BUnc\/SBPJfRVZTNBcisYSt8iLlhUnlhD+UXHuzPR5QcTw54cjyEnxqp8VzAj3y9vDhjcAbAn9DB2x\/4VF8feqOkcT7OyjUzyr2K7WZnoPGNacOGDemqq65K+R0RnsyjP9S42Wluvnf9FCJFTfFQwPCKGhpFT3GLwhI69MlQ2bCGnnm8R0\/xpr15MKd404sxXTwZ0CEDulHc6IQMD\/bP5\/N0blgAABAASURBVMlGAU3AN3H74AGf+Ijai08ohBwNOV5cw2hO9sjhjIHMOdhHToIntz9f7T+OXNkzB1+M+YYCn+QnfCcr6JaByZA3vjFNRponKwoFQhPyqC0KCarIiVQR0ahQRS7kMZcXnfyuyR\/Yeo+JHlirKOHB2NqQoWTmyFF7RUENGT2+GPNT0aU7Svgm7jc\/91H1AQw+8sH+9uQLGnLUmBwfuvyMWMwPC3F+9uMTCuw7D5RcrkaxP\/u9QB74JSf8kY9e1hWd9megNKb2n+HQI1CMYCbDihtoUJpQ6Cpm+KAKi\/nQU2DMgzljBci4\/h4TmaKEhg4asqDm2QL28r3J6JHTsx6vyM0WI\/25Qo7Ch9ibTTKUbyHnF17DN2csFr4aDxP8cmfnXFBnxCd78gFvzp7jyJN9ArG\/PPCHnAw\/bl\/sXTD+DJTGNP6cN3HH43xSEGcrAvm8QhbFTaFT1IwVE7bcydiEHpADWfyW7lEeWUAxMg+ho5Ab53Ohj8acwhv7h8y+sZ6MX4p+Hgf5sMEv\/tobNQZ8+JTzciV\/5vhCd1R+ypM9wD784CeeH+SRp7n+G1NsyTXgc+QyZx37Rw7Icv3CT3YGSmOa7PMdKDrFSmG0WMHIQZZD0VLAopCgimjoKCxsaRJ0zZsjRxVCMh9+8Hc3xiH3GzMe6JizDhRPY3N1mOOzOOgCGRt0reMPORm\/6JsbNt464Uj1KUP72zeovcVn\/5AHj8pp+MgnslH6KVfOyacn+RZ78iP4+Demlv\/0M0QDQxyuETkPMEYuFxG3mIE\/IeMn3YLJzkBpTJN9vgNHFwVAsQAFClVIwigdxSy\/Q4o5utYoLCi5AkNfkSFXhKJQx4cf4qt+yGMdPevJrAMyhZ1Nc0CGBvgae4WMDjv8y2V4+uiwIT\/8tK\/9+S0G8eXynDcfPsoZmOcbPwE\/TDhP9vhrP5A\/++J9oMNXMmlQGgvdfpD7HPGJMSA3ciQv5sM2H\/BkuQ2yjijC1megNKbWH+HoAlCoFCSFSVFAyRQHsLNxUDx9hYSuAodaG8UGpU8ev50rRnHHdNa7P59ivXVRrFDrAG8NW3TIwOMedvEBRS\/4WGeMtxZlix4ouBEbvWEhcmEvfvPT\/uzjySNuPL\/I6dCXW\/N8NEZH4Sd\/wH6ADx8+\/PBDwwpkkat+\/OB3ZaDDD3ETs43KASpevri2ULKCyc5AaUyTfb5zjk4hUFQVBTQMKjB5QcJDzCsuCpc1sRaN4hrzxgrwXy07WH0nHjnbKFuKlQLlLsN6uiGjY46MrjGQGQdiHOvIg0eNgZ719s9jMTcMyAVf7cFezouNTD7w4qUXPvHHWRydO1R9s4axNaOEPezJL3dK9rr3jKNf3ss\/TUO+nLW5mcCWmOmg7KKdQEcOzNkn4icvmPwMlMY0fcaFmSkDikrM4xWMGAdVoKJQRUGNgqWwhJ6CBIqdNQrPiqk7JY+JfFycbaCDah702LYmZPYwZz2efZSMPtCNOzPz5uiQ48k6jcn5DPhhoVtzEps9+IyPHPORf+b4Qo4Pih817AUe5cVecQ4omTPgH34mhH7oGFsLZEGdvT3NkxcsrAyUxrSwznto0SoYiqjGoyApIoo9uaKiGaDG9BRbFPDhiDX0rPeFnb6SSHECetbTgZChinUUbXP2Q8nCNh3rjYOS0Qkb5mKMj3l78xXEaG5YyJtT+ME\/e9mfzJ5k9vSI0hyQyzf5uOFvs+zpzkl++ImSAZ5vAbIc5DGOtWISs7OLeGOOvusiro9YW+jkZ6A0psk\/45FEGAVDMVFcFMzgY0M6oLAoxiiEnkIWRcga35Tw\/ik\/rT7FluvRMR\/FC9VMFDTUfOxvzlrwKIhvUeDM0beOvZw3JrcGzyZKhmfDeFiQD\/6wxw+5MMbbM3IUPL3gxSTemXyiPwr4I2iP8vgvx\/zkd\/B8EwvKx\/AhfCUXR8itlXM5to7cvDFd61xD5AULJwOlMS2csx56pAoG5EVJoSHLN4sxGrBGcaOvCClA\/sD25PdOqP49pihS5kEBpKdYoYqXgmYOyKwJGvvbx57GbKBR\/K3Dk7GHZz\/G+Tzb5INCfJCvFz\/\/7MNvwIuLH+GTvcnDP3K6dBR\/dnPke4yC9xF4diOvfOEjmXgiz+T8Igf+8l0cxkAn1hqDeXpsxR7kBQsnA6UxLZyzHlmkigcoJIqtjRSkHGQ56BvTt+71pT9J\/mE6\/zKuIhwFCwXFizwQxdscOwHzZIogWMcP8\/a0Fx3Fj54CaM44eGOPz8zjAa8J4HvFye+dmPzNT+zPHzZizA6f5IBPoKiT4fmEktmff8bk1hqTs5sj9rAP0B0V+CqnfORDfZ88\/+E7v3M9MZChdCBizPUKv3AycGxjWjhxl0hHkAFFKjerUClMaL1Y5gUz1nlMZL1CrdgFxSt8ChfQYVMxU8TMoeaAnA5qjq79yYCMPrvx3hR5FEPr2CHDo0DGTu47+Uzwfoz9gS028Ozk6\/iUzxnzD6XHX82YjjGEv\/gcdOwRue\/H39xOr7zzA\/6i1vHXmP\/hC7\/kQBx0zNHDk+HJ4tzDlvmChZWB0pgW1nmPLVpFRWGKIqPgKFAQBVNxVjTB3QW4w+Ck9UHxwB6wqYhFYWYzih55FDnz5hRD8\/Zjk8yYH\/bmm3Vso9ZZQzfnja2zni1rgbwTNFqfMoy53BY7bMRcxGd\/c\/bgn3l8TvGzgf\/s0GOHn2A8KoghbNvbvjFGxSYHuVzuzZHhxcrP3Jb5goWVgdKYFtZ5jzXaKC4oKPygsaBRiBQldxYnv39iQhVsxakONkAQYSMoexqSgqi4\/dOfXJ4UZ8WQHI05PMTY\/niUT+asYROvmNoz7OHBPsBf407Y8w\/eqP7miB3zYQtvT2vFaSy22N\/YPJ+sJSfjQ1ByPIQcD7EPOTv8BPuZHyXEIXd8tic\/8fywL0qGBzwZ3jrr8QULNwONb0zXXnttevLJJ9O6deumT+nmm29O\/pHAwDPPPJPoTSsUppEZUHCAcygoRJqLv5GJfyZCkVKQFbWgeEVVEQ+wg2cnwF5Ac2HLWrqgUCuSYByI4hi6qL3p1e1Zwy5bsY5v5J3ANzGyQz\/XYcde1ovFHFlum4wOquGYQ+mRxTj4nHqvLB9bk+9lbhQQM4hZ7MHX4xcXn8jpwCj8KTbblYFGNybN5qabbkqLFy8+Jqtnn3122rVrV\/IPBcIVV1yRHn300WN0yqAdGYhCFH8jE3cYilkUNRQ0CYUMNA0UotBGYRc5u2AdsKf4KejWWE8voDgGj9Ilq+uSswfR+OjT5Qe+G\/gTftR1rOeT\/TSasI03Rx+PiiF41Jgc8Hz03hkf5SzkKLBnH\/7mOTM3bIjZHsB2xM8H8ZLxlxxf0CUDC0zc2MZ0xx13pFtuuSXt3bv3uCM588wz04EDB46TF0HzM6BA5ejksWJGnlM8KLagkKGg+Cq0oNih9aJrT3r0IV+PVxztGVA4cz7skuNjji2w3px9Yq4btV+s6aTjLkcMnZoO\/VxOlyzAD\/aN5QsFa3KK56996rkyN2zYB+zlHNhH5SH8JSsoGZCBxjYmd0TXXXddev755\/k5jVWrVqWlS5dOjwvTvgwoUIo7qlAp5j74AD78YNwtKsUWzKMBBQ4UOcVZ0Y097BM8am19D+usj7VRyOni2cMDnp2wS6bIWssf49lAL9+TPrtB7emuybgOd0VkdGKNsf3ZxAfsI66wFWtjHmVDLHEW9dzQmQvCB37Ik734Sg5zsV3WTmYGGtuYHnjggbRnz57jsn766aenZcuWpcsvv3z6fSZ3V8cpFkFKqXlJUIgUKAUUjUKlGPpKopPfOyEpXHmRNJejU1TsgrmwHdQ+eMVQEY6mYh+IvazlDz2F3Dq8Yq4JmAc8O3iUDTbxuS3zs4HPfIu9Qt+dELsxrlM+8Iscbz07xnXYA8QCMW8dHiXnvz2h3zjYmQn2D8zk60w2ytzCyUBjG1O3I1i5cmX1ntPDDz9cvcd01113pUsuuST5QESnNcuXL0+wYsWKtGTJkonAokWLqhycdNJJrYzn\/ZM\/qfxGwVfcHFr+QfrL\/+ZwevO0j6uvJFIkFXtFsk6jaObNqs6z67xRwPvjXXsFxYNmZB+wl73xJy05afqf4NCoFG\/QEBTz\/Hqzxhi11pfSnvzeianXM+Jj+GUPdtjLke+pcZkj4w9fxdgN8iNOdq2x1rqg5Hhzsb848lwP67oTazc\/xy0fVkzj9num\/eoxqX0BZ9wGNKIxPfTQQ9N3P48\/\/njyuK5b8nzIwYcdNmzYUKkYex9q7dq11bj+484770y33357euSRR9Jtt92W6LUda9asSatXr05o22Ph\/wUXXJAuPvfCtOoXfzH92n+1Np178fnVP4Fx1pWrk2+DyKnv01NELzt\/XXVnFVQRzfmvrbo0GddhL7JzLz5vap+j+OJlX6n2yffC01l70drqK5LYv+BLX6p419jZF\/5i5SN\/AuTgn4j\/vTcuTu4AL1+xZtoPsc4Ge0a8fAD22bVnjOXAPpqLeeu62RavOMQQa1Dr2A2QsSdOMmP7WG\/tr5331Xm97rrFNxe519AkvZbkoh7TjTfemDZv3lxh48aNjrbxaERjuv7666u7H5+wu+aaazo+wpstk90+DHHPPfek+++\/P916663pwQcfTNu3b289du7cmXbv3p127NjR+licx8svv5wu\/YtfSD\/e9XpFD\/313yXfm3dk24Fkbv+Lu6fpS\/t3Jn+0+r3Xt6Z7z3g6Ba3z9DQGtlDIebbZDdgHjFHAP7f7xWqf3L79+fe3r75a+Rm8a9Q\/eLjlzR3psbNfNKzmY197bu\/x+ntuat+AGGNPfr00lQPGt0ztE35tn8GuNeLn25d\/sCyh1vIbzxZqDk+OGpPHeM\/uPen1HfvSa\/95z0Rcd3I2aa+lTjGpez7dDJs2bXK0jUcjGlM\/WfLI7qmnnpr+uybjc845J73wwgsdzWzbti298soraevWrdUn\/A4fPpwmAUeOHJmIOJzFvndfT\/6O6W9PeqtqOnunxh4nfX3\/hemEtz5ON7y6\/hjqbuTUQ4vSBx9+kH5uah6FnD\/8zuHqkSBb3tOAH7z3SvXHrnhydiH2qPPGsU9u\/8DHb1Z2cnt4Pl\/94wsqX\/keF6QYzZGxx08g7xU7P9lf7SlXIAaUL91s2APo2f+HUzaCis1jO\/6i5sJflAw98NGbSPXHyj\/60Y\/SkXePpH+ya02Vd\/uyD\/i2YpJeS3EGeUx79+6t6p8aqB5WB9rwH61rTB7hPfHEE+nuu+9O\/sDWJ\/cee+yx7n\/H1PADKO4dzUD8HZM3yD028ghJcQzq\/RFFNSi594Po1mnI6ARvF++zoAH2IGzWecXfHBsQ++DDBn\/xbNMNG+5wPCpDyflCD6wHa4x7RexFP3g2gCxHyOzjfSI+4OkE9b6ZGFEy+TYPHumh4bexb+Xw7RxiMpfvETx5QcnAXDPQ+MakEV111VVpy5Yt07GSeewXMJ6XC5nQAAAKM0lEQVSeLEyrM+CfVFDcBRFv8KMKJxmqWCqinSidfM4YrMsbC956mIm3lj+guKNArhgDnn0I3l0dHmXfGmBDM4BoLvTmAvtqPuFLUHK5sGfw4iXrtL8884OfgKeLBjzWExN74kJDx74QuoWWDAyagcY3pkEDK+vamwEfe1Y4FVRRKKY5xUcRDeo3enIIWVDrFc+gdHrlFV661tR54yjO5vM9PJr06TN3F9YDHWvQAZuSpceAncgV2xoUBTx\/5IWPGo07I5SMTjSR0OWjefmP3Icu\/QC79OigdOzBDoTd0C+0ZKDfDJTG1G\/Giv5YMqDggqIbUAQhd0AxjbGCGXydRpNSREMvZHRzng5Z6OHzfep86FmHR60Bdxd8FoOCj4rL3LDAHtiHb5pD+IGSgeaBksXedPHi5xsfj47fq97TYtM4h\/jYCXt0rENzvcKXDAyagdKYBs1cWTeWDCi4Ab+hK4gKa1BOGKMKJj7mgprLoQjn4zrPBlnYw4dM8VXA0ZDTMyaP76jznpl\/9uLeM55OirYY6AfFDxv24QNf+MRnd0n2wUc+yDQkjSWfw+fga9hk192febZQ9tBA6FoXskJLBrpmYIaJ0phmSE6ZalYGFDwFMop\/nXaaU4RFoamZhyigQXMZPuzmfMis4QeazxuT2yso3ntm6Lhgb77wTewakL2jGaNkmovGoolFbNbSrYM8YE7TQ9lA2YnHd\/TICkoG5pKB0pjmkr2yduwZiMLXiXaTKdLmApzGB+2FD100kK8LWVMo30DsEM1Kg86bETmf6aKgyUCddwcYnzQ0Fw2KvXy9uYKSgblkoDSmuWSvrJ2HDPS\/5UIummIHWQsadzgxNleHu6poTjnvAx35+2bR9Orry7hkYC4ZKI1pLtkra0sGWpYBzUgzQTu5Hs0odOgFT99dU\/6+mXnygpKBYWagNKZhZrPYKhloQQa6NZNoSu6Q4oMRwqnrj\/t9Mz5MKkpcnTNQGlPnvBRpycDEZ0AjyiFgTcmHGuJxH1lBycC4M1Aa07gzXvYrGWhQBjQid0coaEo+1FA+0NCgQ1qArpTG1MZDLz6XDPSZgbgzimXGeA0oPqln7CPm3lOKT+uRFZQMjDsDpTGNO+Nlv5KBecqAOyJfWRRNyZgrqEd3mpT3k4C8oGRgvjJQGtN8Zb7sWzIwhgxoQqDZuBNyd6QRgcd20ZDMzdNd0hiyULZoWwZKY2rbiRV\/SwZ6yIBmBFQ1IXdK+GhQGlF844OGRG6+oGSgCRmY+Ma0fPny9LWvfS2deuqpTcj3UHwoMQ0ljSM1Ml9npBmB4DQk1CO6uFMypwmBuaD42TBfMc3m11zmS0xzyd7o1ra2MfWaEg1JY+pVvw16Jabmn9J8nlE0JHdFGk80JQ3KeNDszWdMg\/o827oS02wZmp\/5iW9MkdYVK1akSUGJqflnOc4zchcEru9835P\/i1+ornn0T897MX3whUXVmN4gyG0Psr6JaxZaTBFv0+nENqbXX389bd26Nf3RH\/1RdQYbN25MmzdvngiIRVBoiamZZ+psej+jucXw76aua3dJD294MP3Flu+mX\/uP\/yz9mz\/7k2Ou9fp4kOtmnDEN4t8gaxZaTOJVF9VH12dTMdGN6Vvf+la66aabCkoOJvoa+Of\/8rbkjgh1vQfFF5TXf\/0aUBeb2pDCr4ltTAL0W4HfDgq2VnePJQ+Tm4cfHnylnPHUE5Jyjc9+jauL6uOoMAy7E92YhpGgYqNkoGSgZKBkYLwZKI1pvPkuu5UMlAyUDJQMzJKB0phmSVCZHlMGyjYlAyUDJQOfZqA0pk8TUUjJQMlAyUDJQDMyMJGN6eabb07PPvtshWeeeSZde+2109let25deuqpp6o51Hh6ssHMHXfcUfkccYkx3BWDWMyhxjHXBup8nnzyyZT7jRdLW2PKzwvfhnPo5uMknY+zcE0FRvQ66pbKocv5H7FMSq2TpIlrTF5Ev\/3bv53uuuuutH79+vSf\/tN\/SjfccMN00fvGN76RXnvttWoONZaIJsPFt2bNmvQHf\/AHld8PP\/xw+vrXvz7dcMUgFvGixk2OJ\/fNefk46+LFi3NxEoNY2hqT83INAl6cxwTYkgG\/J+V8Ju115GwmrdbFy2LiGtOjjz6arrrqqoQK8oUXXkDSypUrq+Z01llnpeeff76S+S39tNNOq+SVoKE\/NmzYUMW0ZcuWysPvf\/\/76aOPPkpnnHFG5XsbYxKI315vueWWtHfvXsNpuFtqa0yCuOiii9I777yTnnvuueo61GDJzLUJk3Y+k\/Y6UuMmrdbF62PiGlMEFlRBiCKhOZEfPHgQqeA39ZBXgnn8McjW4XsbY9q1a1e67rrrpn9RiPjbHJMYzjzzzPTuu++mPXv2GFYgq5gW\/ZjU8+l0BG2\/5sQ0SbVuYhuT21zPXC+\/\/PL09NNPTxcJdxr79u1zjgk1rgYt+vE7v\/M7lbfunDBiEAseNcY3HQ888MD0udR9FYNYyFFjfFtw4MCBaVdzflrYAmaSz0f6J+V1NIm1bmIbk9vcK664onqvyfsxni+7GNsOcWi2TzzxRIpHe22Pqfg\/iRlodkyT9DqaxFrX+sb00EMPTX9a7fHHH0+rVq065hXh0LyHsXbt2kqeP7pz+25cTTToR7eYvJg8+vLhB8\/Lw2UxiMUYNcY3Cd1i6uajGMRiHjXGtwX5o7ucb4v\/s\/npPJwLPdQY3wa0+XU0U37bWOu6xdP6xnT99ddXn1Tz6a1rrrnmuEdDGtXSpUuTxymdHgl5RETeLUHzIe8UkxeTOz+f8sqbEt\/FkPtpTJ7L5pvvFFM3n\/guhnzemDyXNZV3rdV96ySr67Rl7BycR+6vMXkuayLf9tfRTDltY63rFk\/TGlM3P3uWe97q719Qi37rt34r+eSdT+d59HXo0KF09dVXm6qoMXklaOgPsWhKjz32WPUpr9xNvouhbTHlMdT5tsfkWvOpQucGeLJ6nG0dt\/V8nMUkvY7EM2m1Ll4TE9eY3M56\/8XHkP3hmUdfeUG\/7777kkJhDjWOZDSV+rSNRyVi4XfAx3n5LAaxkKPG5G2GGMTSxphcg77l2jUIeLI2n0fd9zaez6S9jlxTk1br4jqbuMYkMI+6PNoLGJOD3\/Z89t8cakzeZPzhH\/7h9ONKfgfI+S0GsZCjxuRtgfOp+y0GsrbG5GzWr19fnRu+LWfRyc9JOR\/n4Hqqg1zcbbzmnE0ej7FYoI3x8BsmsjEJrKBkoGSgZKBkoJ0ZKI2pnedWvC4ZKBkoGRhnBsa6V2lMY0132axkoGSgZKBkYLYMlMY0W4bKfMlAyUDJQMnAWDNQGtNY073wNisRlwyUDJQM9JuB0pj6zVjRLxkoGSgZKBkYaQZKYxppeovxkoGSgcnJQIlkXBkojWlcmS77lAyUDJQMlAz0lIHSmHpKU1EqGSgZKBkoGRhXBkpjGn2myw4lAyUDJQMlA31koDSmPpJVVEsGSgZKBkoGRp+B\/x8AAP\/\/YkJCcQAAAAZJREFUAwBiAbK9Raw92gAAAABJRU5ErkJggg==","height":254,"width":422}}
%---
%[output:4b48eb1a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 297.54 ms\n","truncated":false}}
%---
%[output:5d18434e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:574450e9]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:869f9966]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 91\n","truncated":false}}
%---
%[output:561af44e]
%   data: {"dataType":"text","outputData":{"text":"addScan : 244.84 ms\n","truncated":false}}
%---
%[output:7a2b13ac]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:3d36a888]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:4e56c214]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 92\n","truncated":false}}
%---
%[output:109c66ad]
%   data: {"dataType":"text","outputData":{"text":"addScan : 240.93 ms\n","truncated":false}}
%---
%[output:5633fe24]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:11429914]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:9643f0cb]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 93\n","truncated":false}}
%---
%[output:4c602a6c]
%   data: {"dataType":"text","outputData":{"text":"addScan : 251.07 ms\n","truncated":false}}
%---
%[output:8eb0a5d2]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:56712ee5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:96e9d295]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 94\n","truncated":false}}
%---
%[output:9095c7a7]
%   data: {"dataType":"text","outputData":{"text":"addScan : 229.70 ms\n","truncated":false}}
%---
%[output:95c2b4e1]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:8fb346f5]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:4cac58f3]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 95\n","truncated":false}}
%---
%[output:5032e02a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 244.01 ms\n","truncated":false}}
%---
%[output:29c3cc42]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:85ff0376]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:425f388f]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 96\n","truncated":false}}
%---
%[output:6084a84a]
%   data: {"dataType":"text","outputData":{"text":"addScan : 267.15 ms\n","truncated":false}}
%---
%[output:2d85db5e]
%   data: {"dataType":"text","outputData":{"text":"          EdgeIDs: []\n    EdgeNodePairs: []\n           Scores: []\n\n","truncated":false}}
%---
%[output:937b14da]
%   data: {"dataType":"text","outputData":{"text":"            IsPerformed: 0\n             IsAccepted: 0\n          ResidualError: []\n    LoopClosuresRemoved: []\n\n","truncated":false}}
%---
%[output:11f67706]
%   data: {"dataType":"text","outputData":{"text":"Accepted Scan : 97\n","truncated":false}}
%---
