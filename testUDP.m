clear
clc

uRanges = udpport("datagram","LocalPort",25000);
uAngles = udpport("datagram","LocalPort",25001);

disp("Waiting for UDP packets..."); %[output:5a2c4bd2]

while true %[output:group:8bbb7e75]

    % ---------- Receive Ranges ----------
    if uRanges.NumDatagramsAvailable > 0

        pkt = read(uRanges,1);

        bytes = uint8(pkt.Data);

        ranges = typecast(bytes,'single');

    end

    % ---------- Receive Angles ----------
    if uAngles.NumDatagramsAvailable > 0

        pkt = read(uAngles,1);

        bytes = uint8(pkt.Data);

        angles = typecast(bytes,'single');

    end

    % ---------- When both are available ----------
    if exist('ranges','var') && exist('angles','var')

        fprintf("-------------------------------------\n"); %[output:2f0813f8] %[output:8425aefd] %[output:3bca6fe1] %[output:2e955245] %[output:8fa64737] %[output:8cf22756] %[output:8c89b74d] %[output:73398821] %[output:79b113f8] %[output:2b16abcb] %[output:5f1b6cd5] %[output:0ea4266d] %[output:604598eb] %[output:5111ff31] %[output:95d7b01b] %[output:5e40bdac] %[output:166f6bba] %[output:76a90d56] %[output:886f01fe] %[output:15f3ff49] %[output:8ab4e0e2] %[output:1a876d3c] %[output:376b14c2] %[output:4afbdd1a] %[output:494f6aab] %[output:94ca91ca] %[output:74583cdf] %[output:483ee187] %[output:055d5ed7] %[output:9f85390b] %[output:8af71b4c] %[output:389b2940] %[output:199f29fe] %[output:014a53fd] %[output:3e4be14a] %[output:6ebaf06f] %[output:20f21bc8] %[output:81184648] %[output:6b80f568] %[output:75c0219d] %[output:824e7766] %[output:04c069b7] %[output:683363da] %[output:74c82064] %[output:58af72ea] %[output:8754c7ba] %[output:1a73ce44] %[output:891c91e9] %[output:1b8043ef] %[output:8837b99a] %[output:188500cd] %[output:637f22f2] %[output:203e4134] %[output:80e57713] %[output:72d6c85a] %[output:30cc944d] %[output:72210a60] %[output:5d1de617] %[output:9c260e15] %[output:420b662e] %[output:369b7e96] %[output:5679193a] %[output:66c8547b] %[output:4991c259] %[output:57b74f2c] %[output:5d67a737] %[output:04ccfb91] %[output:550da0b4] %[output:75d477fb] %[output:929a8551] %[output:36c1aa92] %[output:2047b87a] %[output:57458fca] %[output:87e038f9] %[output:91d2e918] %[output:9fe05418] %[output:49f74ee5] %[output:851eb032] %[output:5ed87a10] %[output:31260569] %[output:33edc224] %[output:5f2305af] %[output:808db7f0] %[output:88091d44] %[output:2dd186af] %[output:849cf89e] %[output:34fce0b5] %[output:0e523c1b] %[output:94964e5a] %[output:3d4879e5] %[output:6bc4aef8] %[output:1fa9e058] %[output:611c2ec6] %[output:367b7c45] %[output:609944b2] %[output:29e161d5] %[output:1b295bd9] %[output:397448c9] %[output:3f43fd0d] %[output:3b641f65] %[output:9403998c] %[output:60962c65] %[output:2e50ee9c] %[output:7548abd4] %[output:2e615b75] %[output:0dc6f37f] %[output:5431bec1] %[output:71c03355] %[output:032dd458] %[output:857b285c] %[output:1d9d2da5] %[output:60e66395] %[output:2dbc00e0] %[output:433864fc] %[output:3ad0f22c] %[output:0178d0f4] %[output:27321071] %[output:1864fc89] %[output:890d3b32] %[output:505af395] %[output:3efdcdba] %[output:05614cc5] %[output:26766734] %[output:59a3e90f] %[output:9113488f] %[output:94460d48] %[output:7fac48a8] %[output:2ddd70f3] %[output:52a4a3d0] %[output:98231528] %[output:6a8acae0] %[output:5e46cdba] %[output:0b025f3f] %[output:2f554c25] %[output:1a6471b4] %[output:7615bc79] %[output:7e317c6f] %[output:9521ff5d] %[output:11131ba0] %[output:9e128cc4] %[output:2fa10b90] %[output:0331d0d8] %[output:9451e4a9] %[output:0048a9cc] %[output:77a2f1e1] %[output:77166778] %[output:93888c3f] %[output:834342cc] %[output:32bc8f6f] %[output:82382a22] %[output:3b231a10] %[output:04acf47e] %[output:0b3d04c8] %[output:00b73bd2] %[output:9b5d0eca] %[output:0be79da6] %[output:7074fee7] %[output:3ba3bc58] %[output:3f6c8976] %[output:66d7e69b] %[output:81df5a75] %[output:18752ff4] %[output:9d497a6b] %[output:6be77f7e] %[output:04b08521] %[output:811fdadd] %[output:8a10722e] %[output:523bf066] %[output:27a95522] %[output:5ccdc698] %[output:852da4b3] %[output:7fdd3aeb] %[output:015979a4] %[output:8d75906f] %[output:3150307d] %[output:95977b98] %[output:821e4064] %[output:15b79c93] %[output:3ff19042] %[output:146eedc6] %[output:8019897b] %[output:2b45bce6] %[output:791b778a] %[output:9dde7134] %[output:9f43a3fc] %[output:02341df0] %[output:476057ba] %[output:70b40860] %[output:2fe974aa] %[output:15690805] %[output:82d35a5a] %[output:40b02ee7] %[output:1c7d4834] %[output:81b210a6] %[output:10acca0c] %[output:7c358740] %[output:07abd4f7] %[output:64044fa7] %[output:4010316a] %[output:93763599] %[output:06c87075] %[output:95ef8b21] %[output:6d0ccf2b] %[output:12293fa4] %[output:46808cf6] %[output:174dc065] %[output:1d59e431] %[output:32708d34] %[output:80e43a90] %[output:7b4bb67f] %[output:7a468635] %[output:505fbec2] %[output:6d35cb87] %[output:77de9184] %[output:2f770fcf] %[output:70e84742] %[output:673dc6fa] %[output:23f74d64] %[output:522fb1ab] %[output:1a242f83] %[output:2cd780ec] %[output:27d6fbf5] %[output:33835d92] %[output:40e60344] %[output:577196bf] %[output:51c0358b] %[output:0fc55320] %[output:6e8aec58] %[output:5c338307] %[output:6cc7ef2e] %[output:9d63464a] %[output:02e86c2d] %[output:51da57b1] %[output:15177cea] %[output:1bc41c4f] %[output:0107e664] %[output:4cc48fb8] %[output:62298ffb] %[output:497b51d6] %[output:37525b52] %[output:2efc865b] %[output:0dc19581] %[output:75e4dc31] %[output:706d58fd] %[output:654ac61e] %[output:9655a66e] %[output:202441e5] %[output:01ad002c] %[output:4c55ad26] %[output:7e27eec1] %[output:02f3020b] %[output:38b71646] %[output:2eba0693] %[output:6ef85526] %[output:8e77db1d] %[output:4ca63e7e] %[output:34c9ebb9] %[output:4e2efd5a] %[output:02ed779a] %[output:02840ec2] %[output:4791c48b] %[output:988d4fa4]

        fprintf("Ranges : %d\n",length(ranges)); %[output:11b5b477] %[output:06767a9f] %[output:75a600c2] %[output:1b4ceb9f] %[output:98c62e18] %[output:3c4d3ac3] %[output:1b8bc724] %[output:660f80b2] %[output:4a451d11] %[output:05d9dc94] %[output:2193077a] %[output:789edf49] %[output:4be4c948] %[output:8b71e34b] %[output:07a28905] %[output:37049288] %[output:77269139] %[output:98fa015a] %[output:83098f03] %[output:4dd29adf] %[output:5f01beef] %[output:71e041de] %[output:16f14c17] %[output:5954e7f3] %[output:0c606560] %[output:0d3c67a4] %[output:262e5a6d] %[output:1b23f20d] %[output:8873480b] %[output:606abf96] %[output:898b1f76] %[output:3a58a665] %[output:3960962b] %[output:4256b647] %[output:502a3859] %[output:36358d92] %[output:4c3f73f1] %[output:271b6ae9] %[output:6023f8ad] %[output:0777e9d0] %[output:14f4ea48] %[output:3c881f33] %[output:0102865b] %[output:1d48a617] %[output:09778079] %[output:895855bf] %[output:68f06881] %[output:2b8784dc] %[output:9a5a23b4] %[output:935e4ee8] %[output:80630ecd] %[output:6e5c57f8] %[output:19e1d35c] %[output:9c13e882] %[output:6e32667e] %[output:367aa443] %[output:946fe2e9] %[output:40f73f3d] %[output:59e254fd] %[output:8c4507b4] %[output:76f87f65] %[output:7a924fd9] %[output:8338bf9b] %[output:217e5174] %[output:5dea0084] %[output:1fbc62c7] %[output:3e350398] %[output:5a322e1d] %[output:6fa63be8] %[output:877a0401] %[output:64aeb339] %[output:151a674a] %[output:5a93e79c] %[output:576fc301] %[output:73ba5145] %[output:95da4760] %[output:064570ac] %[output:3af169dd] %[output:504910da] %[output:480c2660] %[output:3d097d1f] %[output:5bccb203] %[output:89e4a744] %[output:706df5c0] %[output:06d733b1] %[output:5c4091f5] %[output:8a2f3e13] %[output:8e95e541] %[output:54d6132c] %[output:54e97375] %[output:5880fe59] %[output:4d5dca23] %[output:0874f965] %[output:01c79fdb] %[output:9aa89fe4] %[output:68c3353a] %[output:10e4c323] %[output:88df7d0f] %[output:0276095a] %[output:242c6991] %[output:0d0c7e61] %[output:6b1d7227] %[output:420af427] %[output:14142efd] %[output:0b850a24] %[output:09d3b153] %[output:67c46b00] %[output:0a6cb454] %[output:315a4fd8] %[output:49a80053] %[output:0ef4db62] %[output:4e4a7c17] %[output:107160be] %[output:100581d9] %[output:8ee63884] %[output:1651959a] %[output:54f1e187] %[output:3e4058b9] %[output:3fdb3ee5] %[output:2a319cc4] %[output:32edfe61] %[output:7e16c5de] %[output:35cb3642] %[output:28603248] %[output:87d9e56d] %[output:1ae2ea01] %[output:537d60fb] %[output:96948ab5] %[output:28e274fc] %[output:406857eb] %[output:2f817e23] %[output:9ac4b04f] %[output:927702e3] %[output:188fa3c3] %[output:43cb210c] %[output:7b4fef87] %[output:9e040b54] %[output:36d3d35a] %[output:857958dd] %[output:5f56d3d6] %[output:489cc8a8] %[output:83843f74] %[output:6fb46aca] %[output:86713f47] %[output:0b7181ac] %[output:32ecb0d3] %[output:5ceed15a] %[output:2909bed6] %[output:7b362af6] %[output:29f28fb3] %[output:2049e271] %[output:82267c6c] %[output:3f847851] %[output:86d711db] %[output:5409443e] %[output:98395a8c] %[output:92ba7b50] %[output:7d3f6d1a] %[output:38b95c12] %[output:98824ae9] %[output:9362dafb] %[output:3ea769e6] %[output:53b1f32a] %[output:87df0a54] %[output:5d9caadd] %[output:3f5274c4] %[output:0f3b29c4] %[output:81b7fab8] %[output:5d90d76a] %[output:25713899] %[output:8263caf3] %[output:24b88075] %[output:90bea2f4] %[output:44a94922] %[output:4148aa68] %[output:746df115] %[output:7fb961d3] %[output:00f6b3d6] %[output:713fa2cb] %[output:54569bb7] %[output:70787602] %[output:3e148921] %[output:2aca61ce] %[output:779cf1eb] %[output:97c6848a] %[output:1ff47830] %[output:21cda773] %[output:99939045] %[output:593dbff4] %[output:8d49f7ca] %[output:14565488] %[output:3215e174] %[output:85860df2] %[output:5400463a] %[output:95564a02] %[output:3bf0adde] %[output:0b9d49e9] %[output:01a7caab] %[output:914237c7] %[output:399a7d9e] %[output:2f97297e] %[output:9e004a68] %[output:5a6acd24] %[output:531c724b] %[output:3243b8a4] %[output:1ca9107c] %[output:4f0e78d4] %[output:4a1aa841] %[output:216f02bc] %[output:80c73b9e] %[output:02652289] %[output:27ca4def] %[output:36ccb277] %[output:042bf99f] %[output:87cbab9c] %[output:59e246a8] %[output:23121464] %[output:561674f7] %[output:8f253998] %[output:3baa0407] %[output:5762e44e] %[output:7ba8c8d9] %[output:09441198] %[output:6c37a8f4] %[output:59914613] %[output:64ff5453] %[output:4cef6447] %[output:80ce859e] %[output:5e200dbc] %[output:499fd6bd] %[output:18267fac] %[output:18440104] %[output:2b21008d] %[output:572e0965] %[output:898de76e] %[output:5387c80c] %[output:03cd7acc] %[output:7565acac] %[output:548dcad4] %[output:9e2ca741] %[output:8d95a5cd] %[output:437179f2] %[output:167dd0e0] %[output:6af54e61] %[output:93f4b3d1] %[output:6be9be67] %[output:8c8fe766] %[output:110447db] %[output:39ca297a] %[output:5ba8e2fe] %[output:7f914b95] %[output:18649891] %[output:0db71eb9] %[output:1e38ad31] %[output:29fbd89b] %[output:42d50188] %[output:3ecd4020] %[output:8d8abb1c] %[output:846fa80a] %[output:8e43d84a] %[output:4f5c41d6] %[output:3e265b61]
        fprintf("Angles : %d\n",length(angles)); %[output:180e3381] %[output:8c3d2059] %[output:9badce66] %[output:95c35c2f] %[output:3e7b512b] %[output:3df2ac35] %[output:95545693] %[output:01b9c2c2] %[output:0193afea] %[output:00c64abf] %[output:3821ef52] %[output:0c57137f] %[output:973367c8] %[output:6cfc4fc8] %[output:99fca8b0] %[output:933ffbce] %[output:2e23e668] %[output:53307af1] %[output:6171d663] %[output:331f477b] %[output:8614395d] %[output:3065de87] %[output:250360c4] %[output:5d9b4f81] %[output:876d3da0] %[output:0c16317c] %[output:0bc3641a] %[output:787f4c7e] %[output:13fd1074] %[output:0302d2c8] %[output:1cf79673] %[output:9265d218] %[output:665fba88] %[output:1f5a3a8e] %[output:39c13e97] %[output:8ed40398] %[output:72c2b063] %[output:686146bf] %[output:39628453] %[output:7cd485df] %[output:63ed8fa0] %[output:899ae8ae] %[output:964e676c] %[output:99b44485] %[output:4b2fd379] %[output:662de90c] %[output:7ead062e] %[output:097d2752] %[output:73b14e84] %[output:348547f5] %[output:1bee5d5c] %[output:631f95e6] %[output:0a085ea5] %[output:8e746ff0] %[output:4317da3d] %[output:5d84e00d] %[output:2deb71bc] %[output:3dfa67d2] %[output:20bafd27] %[output:7d9b2792] %[output:00eec7c1] %[output:9fd76830] %[output:1c08d605] %[output:2f2cdae4] %[output:5422fca7] %[output:9c4dcbe6] %[output:8d90f286] %[output:0de3f4ac] %[output:2aa3fcce] %[output:372b8b04] %[output:624aada9] %[output:45ff83b9] %[output:06714896] %[output:0578ba78] %[output:20b4291a] %[output:3c171f68] %[output:9a52fb56] %[output:0d92a701] %[output:331676b9] %[output:8a2db00e] %[output:44723700] %[output:8f1efd53] %[output:79c645e3] %[output:740d553e] %[output:1f3b0058] %[output:94c5ad18] %[output:3509192c] %[output:5819ce1b] %[output:22f7a3de] %[output:91f38574] %[output:8011df0d] %[output:5efd252f] %[output:9f4e126c] %[output:4c3d89e8] %[output:6955b20c] %[output:5fee3435] %[output:42552952] %[output:6e80dfb2] %[output:00eb804c] %[output:2537b84f] %[output:11d84739] %[output:40ad3c43] %[output:921b4e92] %[output:6f5147be] %[output:55f70620] %[output:6c1beea6] %[output:3c9f8ea5] %[output:55a3d9a4] %[output:6e30a8b3] %[output:734ddcad] %[output:8aa8d47d] %[output:014d0551] %[output:158e73c4] %[output:13c56000] %[output:0a0e4cbb] %[output:8a8bb4ce] %[output:6af7f750] %[output:42f7b85b] %[output:9129c669] %[output:1fbc1022] %[output:39011c9a] %[output:4da76f7f] %[output:7a4ad0c6] %[output:3cd19543] %[output:3a59aa27] %[output:7417cc28] %[output:54cd28a9] %[output:48ace36b] %[output:23bd982f] %[output:7eb1fe3a] %[output:0095d1a6] %[output:75b409a1] %[output:7f5a2a8b] %[output:2aebb245] %[output:831de765] %[output:52a7943b] %[output:5b0dee82] %[output:23842865] %[output:0bd9ec50] %[output:421f1a87] %[output:6943488d] %[output:090152fc] %[output:035a53fe] %[output:7d165792] %[output:23687350] %[output:9d6384f9] %[output:7474da4f] %[output:6d36ce91] %[output:21674874] %[output:469018ec] %[output:5e503d0e] %[output:46d9d860] %[output:23091562] %[output:6e9d994e] %[output:5117b974] %[output:9e1ec645] %[output:4e6982d3] %[output:4bcc8cfc] %[output:4d4417b3] %[output:02bb3fdc] %[output:8de61cdc] %[output:5aa708ba] %[output:4a22ef8a] %[output:6c5611c3] %[output:7d7aa906] %[output:11299735] %[output:85c50b9c] %[output:6d463e0c] %[output:120e54ed] %[output:6805c3e5] %[output:557a7229] %[output:206f9eb4] %[output:7b4acc87] %[output:2bdc17c4] %[output:6f599c51] %[output:7235bc0a] %[output:49482083] %[output:3552755f] %[output:3fb9d102] %[output:9144fa19] %[output:03d5a0d6] %[output:442bf277] %[output:73d6a3fe] %[output:8aff345c] %[output:1df3ec0b] %[output:05f28aeb] %[output:12c03cdf] %[output:899bab49] %[output:12523e52] %[output:6031e2c2] %[output:64be4a40] %[output:0e5d011b] %[output:63496cf1] %[output:42f2abf7] %[output:463ea156] %[output:60b117a9] %[output:1a237bf1] %[output:2f92cc7e] %[output:2d07c3dc] %[output:44bf7e42] %[output:5a45b619] %[output:80ffee21] %[output:80e80792] %[output:8a1e571b] %[output:6710560d] %[output:4d3a99b9] %[output:4f8f472c] %[output:5a6c3bdb] %[output:6c432011] %[output:029d0d96] %[output:56d10017] %[output:153bcd50] %[output:7ae4b433] %[output:88d9e55e] %[output:03b798be] %[output:377fd409] %[output:484698ec] %[output:7223a94f] %[output:3508040e] %[output:8a2e7077] %[output:84322796] %[output:02af50dc] %[output:85ee2854] %[output:144812b9] %[output:96a9f4e9] %[output:813dc39d] %[output:4da01e73] %[output:89b08758] %[output:8dcb8006] %[output:007d8c01] %[output:68e4b577] %[output:54b82cfa] %[output:6d316157] %[output:7ce67319] %[output:1be3d820] %[output:7b694b61] %[output:1d0e7671] %[output:7cef5668] %[output:9dcdc609] %[output:125b9e74] %[output:34d84f90] %[output:4de8208a] %[output:69236fda] %[output:1198dafc] %[output:11b0179a] %[output:35127c07] %[output:6cc2bf30] %[output:88ef61bb] %[output:1fa911a3] %[output:3bde15cb] %[output:4bfc59fe] %[output:35e1abbe] %[output:19fdab84] %[output:8e3febe9] %[output:60a0b138] %[output:15d2b9d8] %[output:02679f9b] %[output:888ec3cc] %[output:6e19c625] %[output:3720f53f] %[output:6e3d3cae] %[output:886c230e]

        fprintf("Range Min : %.2f\n",min(ranges(isfinite(ranges)))); %[output:1fa27820] %[output:00c74ef0] %[output:2eacfd50] %[output:434c6370] %[output:7715957f] %[output:491987a8] %[output:086aa1c1] %[output:7f4d8207] %[output:7c787861] %[output:74c18fea] %[output:104be87d] %[output:6eac9249] %[output:52f288aa] %[output:71cd38f9] %[output:03d970c5] %[output:198df0e2] %[output:0cb13715] %[output:564b84e9] %[output:0b8ef7e7] %[output:41a4b47e] %[output:2389b808] %[output:38cedcc7] %[output:5822e6f2] %[output:642b1994] %[output:2ac92a38] %[output:9b3356ca] %[output:7c201a85] %[output:24433e15] %[output:5f85d1e0] %[output:99fc6265] %[output:07b367a3] %[output:42d42122] %[output:2cd9c335] %[output:13804ff4] %[output:66faa8c7] %[output:16405613] %[output:08118cfb] %[output:9c3956bb] %[output:408adf68] %[output:5b9a81b1] %[output:61653648] %[output:8b793a40] %[output:5260261e] %[output:65956cb9] %[output:9657c3a4] %[output:9bffa5a5] %[output:8a722913] %[output:5fcdb69d] %[output:0e3591de] %[output:929008cf] %[output:53390e3d] %[output:0927f5a3] %[output:949f21cf] %[output:09a2a6cc] %[output:588bbcb2] %[output:6c5d5df0] %[output:8018f488] %[output:008429b0] %[output:9509c8ca] %[output:03b6c834] %[output:0ef1e9c9] %[output:7c77cbb6] %[output:77fb151d] %[output:43def4fd] %[output:363f4513] %[output:335b6d20] %[output:1ecb9545] %[output:8fe51110] %[output:1a5535c1] %[output:6855a5e0] %[output:63bda29d] %[output:6da3a215] %[output:52da9fda] %[output:9128b971] %[output:3cd7f613] %[output:24a91f38] %[output:30e1cd88] %[output:270fa184] %[output:73162685] %[output:1fe6c79c] %[output:03bc299b] %[output:1787b22d] %[output:76c582a7] %[output:1d264c76] %[output:23910184] %[output:62b27d28] %[output:3fe788c5] %[output:4b27271d] %[output:518ad632] %[output:638a9475] %[output:1cc42da7] %[output:2b00471c] %[output:283cc8f1] %[output:6200a856] %[output:1bdc2a8e] %[output:6cfb9728] %[output:2338203e] %[output:4a0ab8b7] %[output:234cb573] %[output:2d01e05b] %[output:26f9654f] %[output:775bed2b] %[output:20d64426] %[output:095f5f56] %[output:39d7b2dc] %[output:0c86eeb9] %[output:1857c2b8] %[output:3829fee5] %[output:803b00d3] %[output:9519a068] %[output:1eb42d63] %[output:78cc7031] %[output:1b8d197a] %[output:82fe149c] %[output:0c405801] %[output:385f12da] %[output:22fbbf59] %[output:62323f94] %[output:18a6f2bb] %[output:917cd566] %[output:6223a6cf] %[output:10cfb4ed] %[output:992ab007] %[output:89d9cfc8] %[output:02c4a35b] %[output:341a3332] %[output:2fd6a133] %[output:61f42051] %[output:85c872c2] %[output:3000f1ae] %[output:883041a6] %[output:3a9d06ad] %[output:7e0eb3e8] %[output:9db98e80] %[output:8ebcb586] %[output:184d2a7d] %[output:53ec3a0b] %[output:7c6a4cad] %[output:74dd91e1] %[output:62d5e960] %[output:2becdc47] %[output:46ebaf93] %[output:2781b6c7] %[output:27c5bede] %[output:1ede7856] %[output:107ddf49] %[output:37c15557] %[output:1d4c4a44] %[output:116be46e] %[output:7c51e3eb] %[output:79976b05] %[output:8c8df547] %[output:7947750c] %[output:356f634f] %[output:480af2b2] %[output:6903d342] %[output:8e44dc12] %[output:3c19bfb4] %[output:8b062a5a] %[output:70a6e43b] %[output:34e2c424] %[output:2c811f0e] %[output:0da0836f] %[output:1068b98b] %[output:3b42fbd8] %[output:8fd280fc] %[output:6a05adfc] %[output:22c2ed2e] %[output:78cf1fe7] %[output:366b906d] %[output:00a2ce8d] %[output:0d579455] %[output:16c5e5e3] %[output:4e328a71] %[output:1228decc] %[output:396b6b73] %[output:18e68f03] %[output:492ef454] %[output:7acf3a87] %[output:04096220] %[output:7481b876] %[output:57601473] %[output:0ce44469] %[output:6aac2d4e] %[output:488985a4] %[output:29e610b9] %[output:7d250259] %[output:2a2cbfc9] %[output:3e411d1d] %[output:6c3e41e9] %[output:52a5b54d] %[output:48f7dad0] %[output:64e86ae3] %[output:88d36996] %[output:8912b353] %[output:8fbb5d45] %[output:7e154126] %[output:465158a1] %[output:80599e5c] %[output:09d0cc8e] %[output:4b51e103] %[output:7c982d9b] %[output:57dbd6d1] %[output:8b4e9613] %[output:328b58bb] %[output:69c0005c] %[output:6bb70854] %[output:295594de] %[output:086a4371] %[output:6982c3b2] %[output:9a2d5ba7] %[output:29aca974] %[output:08261cf1] %[output:986826b3] %[output:72146561] %[output:3f7ba4a3] %[output:1f7ee33c] %[output:1a967321] %[output:47ae464f] %[output:5ef5797f] %[output:5fe7226f] %[output:8a13f66e] %[output:7b5f3fab] %[output:5ee13a63] %[output:14616f44] %[output:6f087442] %[output:6e251882] %[output:6c08c4dd] %[output:6c4e372c] %[output:3dea87d7] %[output:4d39e8ac] %[output:538e59f4] %[output:5bac1727] %[output:77232912] %[output:122f7ce2] %[output:236b9128] %[output:2e7b40f3] %[output:21426690] %[output:0e2692e6] %[output:5870ec8d] %[output:6eb6c145] %[output:4346ef67] %[output:5ea6d092] %[output:541bb44e] %[output:060be829] %[output:1bd8c54b] %[output:00a1cbcf] %[output:00df6829] %[output:365f2326] %[output:251e0de8] %[output:03aa666c] %[output:5598a1ff] %[output:9b1f7f0e] %[output:83dc7ad1] %[output:218cc602] %[output:4c5763ce] %[output:314b4b74] %[output:04f5ac00] %[output:879fb561] %[output:095db246] %[output:7159e085] %[output:06ff1fda]
        fprintf("Range Max : %.2f\n",max(ranges(isfinite(ranges)))); %[output:42bde298] %[output:7017b6c6] %[output:39a6d15d] %[output:98a3c0d3] %[output:7a6fb9a6] %[output:2d0c7d51] %[output:9f8f8fb1] %[output:1f32679e] %[output:2c2ecaa9] %[output:7d5cadb0] %[output:8e2aefd6] %[output:96236109] %[output:4a7469eb] %[output:9b574435] %[output:000c0ed1] %[output:6d166fa6] %[output:402319df] %[output:39bc53c6] %[output:13446917] %[output:47a958f8] %[output:4bec5e25] %[output:21a0b1b6] %[output:6ae3ce38] %[output:12b03597] %[output:85635616] %[output:2c215485] %[output:4fbacec3] %[output:1b932dee] %[output:075ef77c] %[output:4d72373d] %[output:38c8f59b] %[output:13472209] %[output:897007ee] %[output:3771b370] %[output:627f7dca] %[output:3dc0d237] %[output:4ef2bf1c] %[output:5147c3ac] %[output:317cae76] %[output:544ed996] %[output:201f23d8] %[output:3c5d45a9] %[output:1944bbb7] %[output:5322ecd5] %[output:31c66719] %[output:826e26a9] %[output:7c8bc769] %[output:48cfe949] %[output:164f3f94] %[output:9c5438a9] %[output:59454366] %[output:2ba4058b] %[output:9753bf71] %[output:23cd4b91] %[output:8fd26359] %[output:57dfce7d] %[output:526b8487] %[output:3aa6ad1e] %[output:504d15b4] %[output:279dec9e] %[output:08ddabdd] %[output:9a5a93d0] %[output:599bb1a8] %[output:28f40d96] %[output:1d74a7fc] %[output:35350c35] %[output:35a050e4] %[output:97d5d4c2] %[output:437f8b3a] %[output:5a9c33f3] %[output:2b1aff89] %[output:20e024df] %[output:270fc96e] %[output:783b80b2] %[output:61f4e848] %[output:6c74c26a] %[output:19338257] %[output:2be6c9f9] %[output:8d0229d3] %[output:975cd374] %[output:2ab0e4ab] %[output:45dd954d] %[output:45aa378e] %[output:63fdbf3c] %[output:06dde4c4] %[output:7756e2fb] %[output:18071b9e] %[output:1b423989] %[output:28cefeae] %[output:4dccf82c] %[output:54c0d78a] %[output:0d058730] %[output:1e9f3bce] %[output:14f6a982] %[output:821e395b] %[output:3b83c2ff] %[output:139bf817] %[output:236e2104] %[output:543e10c3] %[output:8a978f6c] %[output:5862257e] %[output:24491cf8] %[output:76fd4d74] %[output:284e890c] %[output:3ff64499] %[output:90a1934b] %[output:17c58277] %[output:2d01d59a] %[output:2a686b72] %[output:0976d8db] %[output:4cb4b89a] %[output:7ecf8b63] %[output:761a5485] %[output:4012f65e] %[output:98730d8a] %[output:7c2f660d] %[output:35631efc] %[output:57f8e6b5] %[output:67ec2d8d] %[output:1edf21bb] %[output:21dac98a] %[output:19ab53b7] %[output:4788216b] %[output:740dbe74] %[output:22132784] %[output:871dc9e7] %[output:3bc09209] %[output:20fd5a06] %[output:7ba4af8b] %[output:7ba3d5d4] %[output:5d23f602] %[output:4ece4afe] %[output:9a2c0dd2] %[output:8ed59b02] %[output:6a21a056] %[output:9140883d] %[output:25f3876d] %[output:51dadde5] %[output:235a5ccb] %[output:61bbcc3e] %[output:9a15ccbe] %[output:005f66cd] %[output:2367bb06] %[output:6a8e7b39] %[output:78bdf4a1] %[output:802742fa] %[output:0422d223] %[output:432f70be] %[output:1d8a1c15] %[output:150e132f] %[output:9c777e5b] %[output:241c0e0f] %[output:9d7d5507] %[output:8d2fb373] %[output:9794903f] %[output:6c9208ca] %[output:69980617] %[output:9affc22c] %[output:7f150453] %[output:3f918328] %[output:677cbda6] %[output:4511b96e] %[output:8a2106c1] %[output:1486aeaf] %[output:23340866] %[output:7e98be19] %[output:65c31336] %[output:30036810] %[output:531b9a75] %[output:7daf3b01] %[output:066566f4] %[output:299b093b] %[output:226a4931] %[output:74b47f27] %[output:6620faa8] %[output:69a77629] %[output:55ed77ae] %[output:8887d11b] %[output:02f7b01b] %[output:16048653] %[output:4392922a] %[output:411c7eaf] %[output:9ec81bdb] %[output:4e87cb67] %[output:87385dd4] %[output:81dfc0b9] %[output:96f59208] %[output:05386b45] %[output:4bb5ddb8] %[output:1d0fad58] %[output:7a1bf863] %[output:931b05a1] %[output:72bd98e0] %[output:82e218fe] %[output:6680cedf] %[output:8f9815de] %[output:65731a98] %[output:7cfd0a9e] %[output:59dca126] %[output:0bd29a68] %[output:6350b762] %[output:69e84c23] %[output:4440937b] %[output:660d68aa] %[output:0cdccfb8] %[output:3427c012] %[output:81e12ece] %[output:5cca73ea] %[output:3b007f40] %[output:716ca14e] %[output:42bba3f2] %[output:09423e41] %[output:7600bc37] %[output:3a3ea017] %[output:0c12c2c5] %[output:2588ae4e] %[output:14a29749] %[output:6e006513] %[output:2e627912] %[output:3895e7a7] %[output:1780e7be] %[output:66f5a78a] %[output:294fe150] %[output:381967bc] %[output:0ad60be8] %[output:687fa00a] %[output:4463d948] %[output:556fb011] %[output:47e49fc2] %[output:035e4b41] %[output:15d899f2] %[output:262a1340] %[output:38cb7053] %[output:41e7cb79] %[output:180c60b5] %[output:6fefd01b] %[output:331869c5] %[output:08d575aa] %[output:3489938d] %[output:314bc609] %[output:624d29df] %[output:9f6032e6] %[output:467df586] %[output:5732c1f3] %[output:550d03a6] %[output:1c8f2e3c] %[output:772d017b] %[output:78171101] %[output:8c1b0b5c] %[output:39c19b37] %[output:37780d54] %[output:2237cffe] %[output:705444c6] %[output:68a303ee] %[output:12ac9409] %[output:934af6b1] %[output:478b7388] %[output:21fc1bc6] %[output:55d8dc95] %[output:42648737] %[output:52fb4e86] %[output:7c03b868]

        fprintf("Angle Min : %.3f rad\n",min(angles)); %[output:23adea25] %[output:01e46d16] %[output:68f9b1fc] %[output:42580414] %[output:0a037dc0] %[output:6ca1c166] %[output:16159db7] %[output:6e388885] %[output:5fd14a44] %[output:11c0d9b6] %[output:2e00c091] %[output:40fce48d] %[output:9af8b3b2] %[output:43a8d176] %[output:86a60ce5] %[output:7a90a133] %[output:8c98f77f] %[output:31e57a26] %[output:8be9927d] %[output:785e6556] %[output:352c35c6] %[output:085f42ad] %[output:3a163004] %[output:0749fc44] %[output:9a0098a9] %[output:5067b022] %[output:5686d32b] %[output:053ec527] %[output:2ed658c0] %[output:5a43e085] %[output:821bfb32] %[output:6ba1e23b] %[output:9acf94a0] %[output:0b9d99fb] %[output:67a9efc5] %[output:06c7cc05] %[output:42f9a364] %[output:0c1b407c] %[output:53461fab] %[output:31d76efd] %[output:00e76ca4] %[output:32986955] %[output:386484b5] %[output:9bed84fc] %[output:36f6394e] %[output:936c4894] %[output:3347a58a] %[output:49a2208a] %[output:69258caf] %[output:1e8f8ac1] %[output:9cfd0ca8] %[output:58f4d223] %[output:4bfe6cc4] %[output:0b4cd5ac] %[output:778104a1] %[output:4dd85530] %[output:04addede] %[output:9dc9aba0] %[output:50ce4f9a] %[output:2512b408] %[output:303397c2] %[output:5bd4e1f2] %[output:583b4b1f] %[output:8ed2a192] %[output:9b0bb5cd] %[output:40bb4c15] %[output:29230704] %[output:87f09ca6] %[output:2d4c4d62] %[output:55c1c1aa] %[output:755e8e2d] %[output:2bfe7a10] %[output:067e0c6e] %[output:69845b0e] %[output:3a8ce851] %[output:25b28b18] %[output:28caac87] %[output:83baa6bb] %[output:24bf011d] %[output:48de3416] %[output:3440c81e] %[output:1ea203fb] %[output:9e42dcf3] %[output:5324104a] %[output:09a7f38f] %[output:64e923c1] %[output:95eb6a9f] %[output:684506d9] %[output:6a2fd2ae] %[output:1468f181] %[output:5a7ad2db] %[output:72670751] %[output:72428994] %[output:31856030] %[output:316bdd20] %[output:6ea9695c] %[output:6eafa2d1] %[output:0b7d9015] %[output:35c29c64] %[output:6e8e9543] %[output:11f700b6] %[output:846a1b7e] %[output:4fa17ba4] %[output:00d56f57] %[output:8203222f] %[output:6bc350ca] %[output:00f34276] %[output:12c4beb1] %[output:933fb6c0] %[output:5cadb430] %[output:347d6a92] %[output:8718e2b2] %[output:0a865532] %[output:38d7e000] %[output:7dd09b32] %[output:98b93cd0] %[output:65bbe69b] %[output:3cbc402a] %[output:8f06485f] %[output:8e9884a8] %[output:2a88ce2b] %[output:0ccc157d] %[output:246dedaa] %[output:5046a704] %[output:62208e42] %[output:9d416cfe] %[output:9d1a1075] %[output:07ab7083] %[output:0431a52a] %[output:7b8d01d0] %[output:27ec1209] %[output:0b5998f4] %[output:7b306934] %[output:0800efd5] %[output:7d29f8f6] %[output:4905becc] %[output:8f68b08f] %[output:0786d292] %[output:53b5fc74] %[output:1ba9da8b] %[output:03fe3321] %[output:9dbc5152] %[output:1eb28e12] %[output:4378fef5] %[output:03d6eccf] %[output:570f033a] %[output:512c78e0] %[output:84779b53] %[output:0396b767] %[output:8a612799] %[output:9a741a50] %[output:04062137] %[output:2b348ca0] %[output:48063d78] %[output:46aa7c6f] %[output:400acb21] %[output:781595a8] %[output:2564c48d] %[output:101bdcbb] %[output:18287661] %[output:87d80fee] %[output:3e26e7a2] %[output:50d24ab3] %[output:12d9ff62] %[output:3ef73c25] %[output:3316d128] %[output:83b8304c] %[output:52c7a38f] %[output:34e6e80b] %[output:6b5e136a] %[output:1f4b0d19] %[output:0e209d69] %[output:22123257] %[output:72fc0f42] %[output:80dcc673] %[output:61fcde45] %[output:433ea860] %[output:99c27671] %[output:55217ea8] %[output:9d360c35] %[output:812149b8] %[output:0eb95a58] %[output:2e37957b] %[output:796a2f6b] %[output:91849dec] %[output:89f16b23] %[output:492b686a] %[output:2f8848cc] %[output:0aff71ea] %[output:64b6fb37] %[output:953364bf] %[output:6523e908] %[output:241b09e6] %[output:0aec94b0] %[output:3962764c] %[output:379bda62] %[output:4c0b376c] %[output:10c72f07] %[output:8f734557] %[output:9d3f6bcc] %[output:2c0fd687] %[output:07c4fee2] %[output:52a0392b] %[output:3f8bda74] %[output:25406640] %[output:5384b4db] %[output:83d31b03] %[output:20ed903e] %[output:800a584b] %[output:7c15b31d] %[output:740b4f3b] %[output:634f22c0] %[output:5503786b] %[output:3b60ad12] %[output:12505f8b] %[output:1b442a11] %[output:661b7fef] %[output:825abcf1] %[output:541bc168] %[output:085f68c9] %[output:794e707d] %[output:221d2c8b] %[output:11d85603] %[output:1a0da5af] %[output:58ce7335] %[output:9f571685] %[output:9cca89a6] %[output:052891cd] %[output:848fe1f2] %[output:6eb7c626] %[output:2a137213] %[output:097914f4] %[output:979bfd12] %[output:56829293] %[output:8e631d20] %[output:847a30c8] %[output:781e58ce] %[output:33f5b5ec] %[output:89acbaec] %[output:656a77e3] %[output:33f93f48] %[output:91d896cc] %[output:704feb0d] %[output:4e7b8c93] %[output:91da510b] %[output:89b0ae6f] %[output:9049296c] %[output:0e649b16] %[output:50f79251] %[output:40c3c99e] %[output:260de38d] %[output:5fd9364c] %[output:2757df76] %[output:9de4ce98] %[output:12dc6a23] %[output:4cf1f9c7] %[output:5203319a] %[output:6aa4ed06] %[output:1da1cfa2] %[output:19b92fba] %[output:7f33d9de] %[output:03a6c8ab]
        fprintf("Angle Max : %.3f rad\n",max(angles)); %[output:92957239] %[output:57dc4175] %[output:0638f65a] %[output:427dfd4d] %[output:272cea0d] %[output:9cf9e63f] %[output:9cf44d9b] %[output:94682ff0] %[output:8f6985c7] %[output:4c49d145] %[output:70c5109e] %[output:14978930] %[output:4d50a1bb] %[output:2e64862b] %[output:77ff3ac2] %[output:9b3c549c] %[output:950df489] %[output:31c6635e] %[output:95ab8632] %[output:9da58c8c] %[output:47a6f852] %[output:9893a93a] %[output:73fdb969] %[output:30ce87bc] %[output:3c6e1346] %[output:31b37e0e] %[output:69b78956] %[output:895d6842] %[output:4ce70b7f] %[output:1e09f88b] %[output:92902d95] %[output:2bdea029] %[output:8ac1076b] %[output:6fa3bb36] %[output:342c9a2f] %[output:813c6757] %[output:6492feaf] %[output:27f4367c] %[output:00ba0968] %[output:5bb25299] %[output:0ed7a0f5] %[output:0902da92] %[output:8d7dd269] %[output:140f7e3b] %[output:003ad00c] %[output:05809a90] %[output:1df7aa78] %[output:006dc2b3] %[output:6826c9af] %[output:415359ad] %[output:6340609c] %[output:7d1d71d0] %[output:35ef07e6] %[output:7ef4b4ed] %[output:1c8712ed] %[output:3aed6bb3] %[output:39774aaa] %[output:55360771] %[output:6b3481fd] %[output:2afe8fb9] %[output:61b586ca] %[output:3d5e79da] %[output:2db1baf5] %[output:63263ea3] %[output:277bc906] %[output:6e27a3b5] %[output:3d87170e] %[output:248902ce] %[output:73df1167] %[output:3e721f0e] %[output:6ce7c212] %[output:998d75c4] %[output:025396f1] %[output:32663fba] %[output:51cc2b3c] %[output:5dc53d34] %[output:9668600b] %[output:2869efe2] %[output:09febc12] %[output:6640e8bc] %[output:363c5fab] %[output:496981ee] %[output:00831041] %[output:2a6e092e] %[output:2d82730e] %[output:7d6092e8] %[output:34ee7b61] %[output:8cb054b1] %[output:9d991ed9] %[output:7d4a7efc] %[output:320f57da] %[output:3998aedc] %[output:41f594ba] %[output:1d57b64e] %[output:6f264e16] %[output:460c657e] %[output:5800b635] %[output:5b3dd47c] %[output:964d6459] %[output:4d16da95] %[output:9616d396] %[output:07b4bac3] %[output:1ab1de82] %[output:1091849b] %[output:2639b12a] %[output:8ba9b75a] %[output:3b789abf] %[output:0e3ee90b] %[output:069b955c] %[output:60aec2e7] %[output:9664f7dc] %[output:786368d2] %[output:30f77ab8] %[output:74ed4580] %[output:676091bb] %[output:64286a82] %[output:2da55acd] %[output:8142f937] %[output:1c65906e] %[output:11dc3eb6] %[output:8dc657be] %[output:8e32cb34] %[output:2ee88184] %[output:622dd969] %[output:2aafa736] %[output:1c2a1240] %[output:6a9273a6] %[output:8980cf6c] %[output:3d9a876f] %[output:462a6ac8] %[output:1bec6b0a] %[output:8ffa1f31] %[output:2820564c] %[output:22407885] %[output:5a82a31b] %[output:6bfa9892] %[output:7111aa2a] %[output:958fff2b] %[output:4fc44ab0] %[output:478b293d] %[output:1fc834db] %[output:60dfbb20] %[output:0ac91061] %[output:0de132f3] %[output:1d1df852] %[output:850cb960] %[output:553343b9] %[output:79b4a653] %[output:23084348] %[output:5ab4e4c6] %[output:2b93ce27] %[output:29f1a827] %[output:0bfd6dd5] %[output:181978a3] %[output:4e308a11] %[output:3ed5c6d0] %[output:3a98e57e] %[output:72cd38f4] %[output:93b93526] %[output:55a63b2a] %[output:25fe99e8] %[output:62c900db] %[output:125d53b2] %[output:8943ad0c] %[output:524c2b8d] %[output:2cb2f5c3] %[output:622e706e] %[output:33b304b3] %[output:6c7737ea] %[output:3377072e] %[output:25fd5137] %[output:21f87677] %[output:9249d93b] %[output:4cc372b0] %[output:7b26bd66] %[output:6699932e] %[output:390ccae1] %[output:3e29285b] %[output:712c98b2] %[output:3d0765b1] %[output:38573040] %[output:57d9e05e] %[output:67e8086d] %[output:9977395b] %[output:9c60764b] %[output:6eff1684] %[output:9b471ac3] %[output:76fe0ff7] %[output:0b734784] %[output:30b0da0b] %[output:2b5a3313] %[output:89ee78e2] %[output:6dd249dc] %[output:6e29cae4] %[output:45e0dbba] %[output:59bed430] %[output:61f93a2c] %[output:8650f7a3] %[output:290488fb] %[output:7c0c04ba] %[output:870249c1] %[output:9710f6e8] %[output:23e5ede6] %[output:5eb42e0e] %[output:78fa70e6] %[output:84c16b35] %[output:348bbfa6] %[output:86ae7ef7] %[output:89c1ad41] %[output:225c2bed] %[output:821ddb0e] %[output:0232931f] %[output:0cb7aca1] %[output:3782c939] %[output:519f7f42] %[output:0331850d] %[output:6a2a63f0] %[output:43e1724f] %[output:1963399b] %[output:3be496c3] %[output:9edb4a4e] %[output:5ae156ea] %[output:99b1c401] %[output:00315f03] %[output:97a5b9bb] %[output:42048a9f] %[output:1774323c] %[output:9991a67a] %[output:0ec0d711] %[output:3c4d32ca] %[output:5829cf15] %[output:29b4aa3e] %[output:830c5004] %[output:004cfbbc] %[output:55a272f0] %[output:796acaee] %[output:8fbce562] %[output:29058b17] %[output:197016a6] %[output:8bacf1e0] %[output:07862706] %[output:68fc9fee] %[output:196e85ba] %[output:05be7b2a] %[output:5ec3a44a] %[output:2a908f1c] %[output:52055c16] %[output:23f8fbdb] %[output:8422e754] %[output:747eedfe] %[output:53d79914] %[output:59515ede] %[output:60269051] %[output:3adeb785] %[output:3f829f6c] %[output:510b44f2] %[output:20f922d9] %[output:6bb1c631] %[output:9cbd0a47] %[output:2421b3eb] %[output:7568a05b] %[output:78eca3a5]

        clear ranges angles

    end

    pause(0.01); %[output:80ed2195] %[output:35285eb6] %[output:8a91ea4d] %[output:91316f6c] %[output:912731dd]

end %[output:group:8bbb7e75]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":58.2}
%---
%[output:5a2c4bd2]
%   data: {"dataType":"text","outputData":{"text":"Waiting for UDP packets...\n","truncated":false}}
%---
%[output:80ed2195]
%   data: {"dataType":"warning","outputData":{"text":"Warning: Unable to determine the default toolchain. \nDefault toolchain (short name:Microsoft Visual C++ 2026 (C)) is not listed in the Toolchain registry."}}
%---
%[output:35285eb6]
%   data: {"dataType":"warning","outputData":{"text":"Warning: Unable to determine the default toolchain. \nDefault toolchain (short name:Microsoft Visual C++ 2026 (C)) is not listed in the Toolchain registry."}}
%---
%[output:8a91ea4d]
%   data: {"dataType":"warning","outputData":{"text":"Warning: Unable to determine the default toolchain. \nDefault toolchain (short name:Microsoft Visual C++ 2026 (C)) is not listed in the Toolchain registry."}}
%---
%[output:91316f6c]
%   data: {"dataType":"warning","outputData":{"text":"Warning: Unable to determine the default toolchain. \nDefault toolchain (short name:Microsoft Visual C++ 2026 (C)) is not listed in the Toolchain registry."}}
%---
%[output:2f0813f8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:11b5b477]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:180e3381]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1fa27820]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:42bde298]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.55\n","truncated":false}}
%---
%[output:23adea25]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.302 rad\n","truncated":false}}
%---
%[output:92957239]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:8425aefd]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:06767a9f]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8c3d2059]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:00c74ef0]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7017b6c6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.55\n","truncated":false}}
%---
%[output:01e46d16]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.302 rad\n","truncated":false}}
%---
%[output:57dc4175]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:3bca6fe1]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:75a600c2]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9badce66]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2eacfd50]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:39a6d15d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.55\n","truncated":false}}
%---
%[output:68f9b1fc]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.302 rad\n","truncated":false}}
%---
%[output:0638f65a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:2e955245]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1b4ceb9f]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:95c35c2f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:434c6370]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:98a3c0d3]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.51\n","truncated":false}}
%---
%[output:42580414]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.319 rad\n","truncated":false}}
%---
%[output:427dfd4d]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:8fa64737]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:98c62e18]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3e7b512b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7715957f]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7a6fb9a6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.51\n","truncated":false}}
%---
%[output:0a037dc0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.284 rad\n","truncated":false}}
%---
%[output:272cea0d]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:8cf22756]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3c4d3ac3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3df2ac35]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:491987a8]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2d0c7d51]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.77\n","truncated":false}}
%---
%[output:6ca1c166]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.372 rad\n","truncated":false}}
%---
%[output:9cf9e63f]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.054 rad\n","truncated":false}}
%---
%[output:8c89b74d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1b8bc724]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:95545693]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:086aa1c1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9f8f8fb1]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.85\n","truncated":false}}
%---
%[output:16159db7]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.389 rad\n","truncated":false}}
%---
%[output:9cf44d9b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.037 rad\n","truncated":false}}
%---
%[output:73398821]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:660f80b2]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:01b9c2c2]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7f4d8207]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1f32679e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:6e388885]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.407 rad\n","truncated":false}}
%---
%[output:94682ff0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:79b113f8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4a451d11]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0193afea]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7c787861]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2c2ecaa9]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:5fd14a44]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.494 rad\n","truncated":false}}
%---
%[output:8f6985c7]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.002 rad\n","truncated":false}}
%---
%[output:2b16abcb]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:05d9dc94]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:00c64abf]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:74c18fea]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7d5cadb0]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:11c0d9b6]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.512 rad\n","truncated":false}}
%---
%[output:4c49d145]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.984 rad\n","truncated":false}}
%---
%[output:5f1b6cd5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2193077a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3821ef52]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:104be87d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8e2aefd6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.73\n","truncated":false}}
%---
%[output:2e00c091]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.529 rad\n","truncated":false}}
%---
%[output:70c5109e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.967 rad\n","truncated":false}}
%---
%[output:0ea4266d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:789edf49]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0c57137f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6eac9249]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:96236109]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.65\n","truncated":false}}
%---
%[output:40fce48d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.547 rad\n","truncated":false}}
%---
%[output:14978930]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.949 rad\n","truncated":false}}
%---
%[output:604598eb]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4be4c948]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:973367c8]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:52f288aa]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4a7469eb]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.57\n","truncated":false}}
%---
%[output:9af8b3b2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.564 rad\n","truncated":false}}
%---
%[output:4d50a1bb]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.932 rad\n","truncated":false}}
%---
%[output:5111ff31]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8b71e34b]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6cfc4fc8]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:71cd38f9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9b574435]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.49\n","truncated":false}}
%---
%[output:43a8d176]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.582 rad\n","truncated":false}}
%---
%[output:2e64862b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.914 rad\n","truncated":false}}
%---
%[output:95d7b01b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:07a28905]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:99fca8b0]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:03d970c5]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:000c0ed1]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.41\n","truncated":false}}
%---
%[output:86a60ce5]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.529 rad\n","truncated":false}}
%---
%[output:77ff3ac2]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.897 rad\n","truncated":false}}
%---
%[output:5e40bdac]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:37049288]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:933ffbce]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:198df0e2]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6d166fa6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.35\n","truncated":false}}
%---
%[output:7a90a133]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.547 rad\n","truncated":false}}
%---
%[output:9b3c549c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.879 rad\n","truncated":false}}
%---
%[output:166f6bba]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:77269139]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2e23e668]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0cb13715]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:402319df]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.25\n","truncated":false}}
%---
%[output:8c98f77f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.564 rad\n","truncated":false}}
%---
%[output:950df489]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.862 rad\n","truncated":false}}
%---
%[output:76a90d56]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:98fa015a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:53307af1]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:564b84e9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:39bc53c6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.13\n","truncated":false}}
%---
%[output:31e57a26]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.284 rad\n","truncated":false}}
%---
%[output:31c6635e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.844 rad\n","truncated":false}}
%---
%[output:886f01fe]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:83098f03]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6171d663]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0b8ef7e7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:13446917]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.97\n","truncated":false}}
%---
%[output:8be9927d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.599 rad\n","truncated":false}}
%---
%[output:95ab8632]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.827 rad\n","truncated":false}}
%---
%[output:15f3ff49]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4dd29adf]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:331f477b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:41a4b47e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:47a958f8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:785e6556]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.634 rad\n","truncated":false}}
%---
%[output:9da58c8c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.687 rad\n","truncated":false}}
%---
%[output:8ab4e0e2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5f01beef]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8614395d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2389b808]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4bec5e25]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:352c35c6]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.284 rad\n","truncated":false}}
%---
%[output:47a6f852]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.669 rad\n","truncated":false}}
%---
%[output:1a876d3c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:71e041de]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3065de87]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:38cedcc7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:21a0b1b6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.67\n","truncated":false}}
%---
%[output:085f42ad]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.739 rad\n","truncated":false}}
%---
%[output:9893a93a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.652 rad\n","truncated":false}}
%---
%[output:376b14c2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:16f14c17]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:250360c4]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5822e6f2]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6ae3ce38]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.53\n","truncated":false}}
%---
%[output:3a163004]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.757 rad\n","truncated":false}}
%---
%[output:73fdb969]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.634 rad\n","truncated":false}}
%---
%[output:4afbdd1a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5954e7f3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5d9b4f81]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:642b1994]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:12b03597]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.37\n","truncated":false}}
%---
%[output:0749fc44]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.774 rad\n","truncated":false}}
%---
%[output:30ce87bc]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.757 rad\n","truncated":false}}
%---
%[output:494f6aab]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0c606560]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:876d3da0]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2ac92a38]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:85635616]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.21\n","truncated":false}}
%---
%[output:9a0098a9]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.792 rad\n","truncated":false}}
%---
%[output:3c6e1346]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.739 rad\n","truncated":false}}
%---
%[output:94ca91ca]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0d3c67a4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0c16317c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9b3356ca]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2c215485]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.03\n","truncated":false}}
%---
%[output:5067b022]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.809 rad\n","truncated":false}}
%---
%[output:31b37e0e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:74583cdf]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:262e5a6d]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0bc3641a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7c201a85]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4fbacec3]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.39\n","truncated":false}}
%---
%[output:5686d32b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.827 rad\n","truncated":false}}
%---
%[output:69b78956]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.704 rad\n","truncated":false}}
%---
%[output:483ee187]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1b23f20d]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:787f4c7e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:24433e15]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1b932dee]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:053ec527]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.844 rad\n","truncated":false}}
%---
%[output:895d6842]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.687 rad\n","truncated":false}}
%---
%[output:055d5ed7]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8873480b]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:13fd1074]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5f85d1e0]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:075ef77c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:2ed658c0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.862 rad\n","truncated":false}}
%---
%[output:4ce70b7f]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.669 rad\n","truncated":false}}
%---
%[output:9f85390b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:606abf96]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0302d2c8]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:99fc6265]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4d72373d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.53\n","truncated":false}}
%---
%[output:5a43e085]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.879 rad\n","truncated":false}}
%---
%[output:1e09f88b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.652 rad\n","truncated":false}}
%---
%[output:8af71b4c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:898b1f76]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1cf79673]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:07b367a3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:38c8f59b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.51\n","truncated":false}}
%---
%[output:821bfb32]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.897 rad\n","truncated":false}}
%---
%[output:92902d95]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.634 rad\n","truncated":false}}
%---
%[output:389b2940]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3a58a665]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9265d218]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:42d42122]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:13472209]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.94\n","truncated":false}}
%---
%[output:6ba1e23b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.914 rad\n","truncated":false}}
%---
%[output:2bdea029]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.617 rad\n","truncated":false}}
%---
%[output:199f29fe]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3960962b]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:665fba88]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2cd9c335]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:897007ee]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:9acf94a0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.932 rad\n","truncated":false}}
%---
%[output:8ac1076b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:014a53fd]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4256b647]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1f5a3a8e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:13804ff4]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3771b370]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.61\n","truncated":false}}
%---
%[output:0b9d99fb]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.949 rad\n","truncated":false}}
%---
%[output:6fa3bb36]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:3e4be14a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:502a3859]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:39c13e97]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:66faa8c7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:627f7dca]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:67a9efc5]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.967 rad\n","truncated":false}}
%---
%[output:342c9a2f]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:6ebaf06f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:36358d92]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8ed40398]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:16405613]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3dc0d237]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.62\n","truncated":false}}
%---
%[output:06c7cc05]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.984 rad\n","truncated":false}}
%---
%[output:813c6757]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.564 rad\n","truncated":false}}
%---
%[output:20f21bc8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4c3f73f1]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:72c2b063]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:08118cfb]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4ef2bf1c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:42f9a364]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.002 rad\n","truncated":false}}
%---
%[output:6492feaf]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.547 rad\n","truncated":false}}
%---
%[output:81184648]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:271b6ae9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:686146bf]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9c3956bb]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:5147c3ac]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:0c1b407c]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:27f4367c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.529 rad\n","truncated":false}}
%---
%[output:6b80f568]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6023f8ad]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:39628453]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:408adf68]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:317cae76]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.56\n","truncated":false}}
%---
%[output:53461fab]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:00ba0968]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.512 rad\n","truncated":false}}
%---
%[output:75c0219d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0777e9d0]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7cd485df]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5b9a81b1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:544ed996]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.67\n","truncated":false}}
%---
%[output:31d76efd]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:5bb25299]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:824e7766]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:14f4ea48]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:63ed8fa0]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:61653648]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:201f23d8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.86\n","truncated":false}}
%---
%[output:00e76ca4]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:0ed7a0f5]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:04c069b7]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3c881f33]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:899ae8ae]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8b793a40]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3c5d45a9]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.43\n","truncated":false}}
%---
%[output:32986955]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.002 rad\n","truncated":false}}
%---
%[output:0902da92]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.354 rad\n","truncated":false}}
%---
%[output:683363da]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0102865b]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:964e676c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5260261e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1944bbb7]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.55\n","truncated":false}}
%---
%[output:386484b5]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:8d7dd269]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.459 rad\n","truncated":false}}
%---
%[output:74c82064]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1d48a617]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:99b44485]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:65956cb9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:5322ecd5]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.66\n","truncated":false}}
%---
%[output:9bed84fc]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:140f7e3b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.442 rad\n","truncated":false}}
%---
%[output:58af72ea]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:09778079]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4b2fd379]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9657c3a4]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:31c66719]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.19\n","truncated":false}}
%---
%[output:36f6394e]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:003ad00c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.424 rad\n","truncated":false}}
%---
%[output:8754c7ba]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:895855bf]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:662de90c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9bffa5a5]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:826e26a9]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.84\n","truncated":false}}
%---
%[output:936c4894]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:05809a90]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:1a73ce44]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:68f06881]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7ead062e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8a722913]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7c8bc769]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:3347a58a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:1df7aa78]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:891c91e9]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2b8784dc]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:097d2752]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5fcdb69d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:48cfe949]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.25\n","truncated":false}}
%---
%[output:49a2208a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.722 rad\n","truncated":false}}
%---
%[output:006dc2b3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:1b8043ef]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9a5a23b4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:73b14e84]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0e3591de]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:164f3f94]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.67\n","truncated":false}}
%---
%[output:69258caf]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:6826c9af]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:8837b99a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:935e4ee8]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:348547f5]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:929008cf]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9c5438a9]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.05\n","truncated":false}}
%---
%[output:1e8f8ac1]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:415359ad]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.354 rad\n","truncated":false}}
%---
%[output:188500cd]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:80630ecd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1bee5d5c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:53390e3d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:59454366]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.56\n","truncated":false}}
%---
%[output:9cfd0ca8]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.774 rad\n","truncated":false}}
%---
%[output:6340609c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:637f22f2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6e5c57f8]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:631f95e6]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0927f5a3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2ba4058b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.93\n","truncated":false}}
%---
%[output:58f4d223]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:7d1d71d0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:203e4134]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:19e1d35c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0a085ea5]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:949f21cf]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9753bf71]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.61\n","truncated":false}}
%---
%[output:4bfe6cc4]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.792 rad\n","truncated":false}}
%---
%[output:35ef07e6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:80e57713]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9c13e882]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8e746ff0]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:09a2a6cc]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:23cd4b91]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.79\n","truncated":false}}
%---
%[output:0b4cd5ac]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.809 rad\n","truncated":false}}
%---
%[output:7ef4b4ed]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:72d6c85a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6e32667e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4317da3d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:588bbcb2]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8fd26359]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.58\n","truncated":false}}
%---
%[output:778104a1]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.827 rad\n","truncated":false}}
%---
%[output:1c8712ed]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:30cc944d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:367aa443]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5d84e00d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6c5d5df0]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:57dfce7d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.71\n","truncated":false}}
%---
%[output:4dd85530]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.844 rad\n","truncated":false}}
%---
%[output:3aed6bb3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.089 rad\n","truncated":false}}
%---
%[output:72210a60]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:946fe2e9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2deb71bc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8018f488]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:526b8487]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.50\n","truncated":false}}
%---
%[output:04addede]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.862 rad\n","truncated":false}}
%---
%[output:39774aaa]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:5d1de617]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:40f73f3d]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3dfa67d2]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:008429b0]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3aa6ad1e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.69\n","truncated":false}}
%---
%[output:9dc9aba0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.862 rad\n","truncated":false}}
%---
%[output:55360771]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:9c260e15]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:59e254fd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:20bafd27]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9509c8ca]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:504d15b4]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.36\n","truncated":false}}
%---
%[output:50ce4f9a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.879 rad\n","truncated":false}}
%---
%[output:6b3481fd]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.054 rad\n","truncated":false}}
%---
%[output:420b662e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8c4507b4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7d9b2792]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:03b6c834]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:279dec9e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.92\n","truncated":false}}
%---
%[output:2512b408]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.897 rad\n","truncated":false}}
%---
%[output:2afe8fb9]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.037 rad\n","truncated":false}}
%---
%[output:369b7e96]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:76f87f65]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:00eec7c1]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0ef1e9c9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:08ddabdd]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.25\n","truncated":false}}
%---
%[output:303397c2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.897 rad\n","truncated":false}}
%---
%[output:61b586ca]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:5679193a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7a924fd9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9fd76830]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7c77cbb6]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9a5a93d0]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.69\n","truncated":false}}
%---
%[output:5bd4e1f2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.914 rad\n","truncated":false}}
%---
%[output:3d5e79da]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:66c8547b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8338bf9b]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1c08d605]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:77fb151d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:599bb1a8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.39\n","truncated":false}}
%---
%[output:583b4b1f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.932 rad\n","truncated":false}}
%---
%[output:2db1baf5]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.002 rad\n","truncated":false}}
%---
%[output:4991c259]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:217e5174]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2f2cdae4]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:43def4fd]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:28f40d96]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.39\n","truncated":false}}
%---
%[output:8ed2a192]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.932 rad\n","truncated":false}}
%---
%[output:63263ea3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:57b74f2c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5dea0084]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5422fca7]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:363f4513]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1d74a7fc]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:9b0bb5cd]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.949 rad\n","truncated":false}}
%---
%[output:277bc906]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.984 rad\n","truncated":false}}
%---
%[output:5d67a737]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1fbc62c7]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9c4dcbe6]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:335b6d20]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:35350c35]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.44\n","truncated":false}}
%---
%[output:40bb4c15]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.967 rad\n","truncated":false}}
%---
%[output:6e27a3b5]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.967 rad\n","truncated":false}}
%---
%[output:04ccfb91]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3e350398]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8d90f286]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1ecb9545]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:35a050e4]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.86\n","truncated":false}}
%---
%[output:29230704]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.967 rad\n","truncated":false}}
%---
%[output:3d87170e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.967 rad\n","truncated":false}}
%---
%[output:550da0b4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5a322e1d]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0de3f4ac]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8fe51110]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:97d5d4c2]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.94\n","truncated":false}}
%---
%[output:87f09ca6]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.984 rad\n","truncated":false}}
%---
%[output:248902ce]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.949 rad\n","truncated":false}}
%---
%[output:75d477fb]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6fa63be8]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2aa3fcce]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1a5535c1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:437f8b3a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.53\n","truncated":false}}
%---
%[output:2d4c4d62]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.002 rad\n","truncated":false}}
%---
%[output:73df1167]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.932 rad\n","truncated":false}}
%---
%[output:929a8551]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:877a0401]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:372b8b04]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6855a5e0]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:5a9c33f3]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.83\n","truncated":false}}
%---
%[output:55c1c1aa]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.002 rad\n","truncated":false}}
%---
%[output:3e721f0e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.932 rad\n","truncated":false}}
%---
%[output:36c1aa92]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:64aeb339]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:624aada9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:63bda29d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2b1aff89]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.83\n","truncated":false}}
%---
%[output:755e8e2d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:6ce7c212]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.914 rad\n","truncated":false}}
%---
%[output:2047b87a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:151a674a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:45ff83b9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6da3a215]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:20e024df]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.64\n","truncated":false}}
%---
%[output:2bfe7a10]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:998d75c4]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.914 rad\n","truncated":false}}
%---
%[output:57458fca]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5a93e79c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:06714896]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:52da9fda]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:270fc96e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:067e0c6e]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:025396f1]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.897 rad\n","truncated":false}}
%---
%[output:87e038f9]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:576fc301]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0578ba78]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9128b971]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:783b80b2]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.71\n","truncated":false}}
%---
%[output:69845b0e]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:32663fba]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.897 rad\n","truncated":false}}
%---
%[output:91d2e918]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:73ba5145]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:20b4291a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3cd7f613]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:61f4e848]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.88\n","truncated":false}}
%---
%[output:3a8ce851]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:51cc2b3c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.879 rad\n","truncated":false}}
%---
%[output:9fe05418]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:95da4760]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3c171f68]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:24a91f38]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6c74c26a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.80\n","truncated":false}}
%---
%[output:25b28b18]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:5dc53d34]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.879 rad\n","truncated":false}}
%---
%[output:49f74ee5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:064570ac]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9a52fb56]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:30e1cd88]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:19338257]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.83\n","truncated":false}}
%---
%[output:28caac87]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:9668600b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.862 rad\n","truncated":false}}
%---
%[output:851eb032]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3af169dd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0d92a701]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:270fa184]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2be6c9f9]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.88\n","truncated":false}}
%---
%[output:83baa6bb]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:2869efe2]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.862 rad\n","truncated":false}}
%---
%[output:5ed87a10]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:504910da]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:331676b9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:73162685]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8d0229d3]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:24bf011d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:09febc12]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.844 rad\n","truncated":false}}
%---
%[output:31260569]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:480c2660]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8a2db00e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1fe6c79c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:975cd374]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.95\n","truncated":false}}
%---
%[output:48de3416]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:6640e8bc]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.844 rad\n","truncated":false}}
%---
%[output:33edc224]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3d097d1f]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:44723700]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:03bc299b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2ab0e4ab]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:3440c81e]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:363c5fab]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:5f2305af]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5bccb203]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8f1efd53]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1787b22d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:45dd954d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.41\n","truncated":false}}
%---
%[output:1ea203fb]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:496981ee]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.827 rad\n","truncated":false}}
%---
%[output:808db7f0]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:89e4a744]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:79c645e3]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:76c582a7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:45aa378e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.47\n","truncated":false}}
%---
%[output:9e42dcf3]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:00831041]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.827 rad\n","truncated":false}}
%---
%[output:88091d44]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:706df5c0]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:740d553e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1d264c76]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:63fdbf3c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.47\n","truncated":false}}
%---
%[output:5324104a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:2a6e092e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.809 rad\n","truncated":false}}
%---
%[output:2dd186af]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:06d733b1]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1f3b0058]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:23910184]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:06dde4c4]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.43\n","truncated":false}}
%---
%[output:09a7f38f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:2d82730e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.809 rad\n","truncated":false}}
%---
%[output:849cf89e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5c4091f5]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:94c5ad18]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:62b27d28]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7756e2fb]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.51\n","truncated":false}}
%---
%[output:64e923c1]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:7d6092e8]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:34fce0b5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8a2f3e13]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3509192c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3fe788c5]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:18071b9e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.53\n","truncated":false}}
%---
%[output:95eb6a9f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:34ee7b61]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:0e523c1b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8e95e541]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5819ce1b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:4b27271d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1b423989]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.62\n","truncated":false}}
%---
%[output:684506d9]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:8cb054b1]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:94964e5a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:54d6132c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:22f7a3de]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:518ad632]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:28cefeae]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.76\n","truncated":false}}
%---
%[output:6a2fd2ae]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:9d991ed9]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:3d4879e5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:54e97375]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:91f38574]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:638a9475]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4dccf82c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.76\n","truncated":false}}
%---
%[output:1468f181]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:7d4a7efc]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:6bc4aef8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5880fe59]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8011df0d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1cc42da7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:54c0d78a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.78\n","truncated":false}}
%---
%[output:5a7ad2db]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:320f57da]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:1fa9e058]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4d5dca23]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5efd252f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2b00471c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:0d058730]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:72670751]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:3998aedc]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:611c2ec6]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0874f965]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9f4e126c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:283cc8f1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1e9f3bce]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.88\n","truncated":false}}
%---
%[output:72428994]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:41f594ba]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:367b7c45]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:01c79fdb]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4c3d89e8]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6200a856]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:14f6a982]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.92\n","truncated":false}}
%---
%[output:31856030]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:1d57b64e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:609944b2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9aa89fe4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6955b20c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1bdc2a8e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:821e395b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:316bdd20]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:6f264e16]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:29e161d5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:68c3353a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5fee3435]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6cfb9728]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3b83c2ff]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.48\n","truncated":false}}
%---
%[output:6ea9695c]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:460c657e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:1b295bd9]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:10e4c323]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:42552952]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2338203e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:139bf817]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.45\n","truncated":false}}
%---
%[output:6eafa2d1]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:5800b635]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:397448c9]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:88df7d0f]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6e80dfb2]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:4a0ab8b7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:236e2104]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.47\n","truncated":false}}
%---
%[output:0b7d9015]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:5b3dd47c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:3f43fd0d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0276095a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:00eb804c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:234cb573]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:543e10c3]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.60\n","truncated":false}}
%---
%[output:35c29c64]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:964d6459]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:3b641f65]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:242c6991]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2537b84f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2d01e05b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8a978f6c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.75\n","truncated":false}}
%---
%[output:6e8e9543]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:4d16da95]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:9403998c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0d0c7e61]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:11d84739]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:26f9654f]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:5862257e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.84\n","truncated":false}}
%---
%[output:11f700b6]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:9616d396]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:60962c65]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6b1d7227]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:40ad3c43]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:775bed2b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:24491cf8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.61\n","truncated":false}}
%---
%[output:846a1b7e]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:07b4bac3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:2e50ee9c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:420af427]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:921b4e92]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:20d64426]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:76fd4d74]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:4fa17ba4]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:1ab1de82]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:7548abd4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:14142efd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6f5147be]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:095f5f56]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:284e890c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.63\n","truncated":false}}
%---
%[output:00d56f57]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:1091849b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:2e615b75]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0b850a24]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:55f70620]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:39d7b2dc]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3ff64499]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.73\n","truncated":false}}
%---
%[output:8203222f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:2639b12a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:0dc6f37f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:09d3b153]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6c1beea6]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0c86eeb9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:90a1934b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.45\n","truncated":false}}
%---
%[output:6bc350ca]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:8ba9b75a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:5431bec1]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:67c46b00]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3c9f8ea5]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1857c2b8]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:17c58277]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.49\n","truncated":false}}
%---
%[output:00f34276]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:3b789abf]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:71c03355]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0a6cb454]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:55a3d9a4]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3829fee5]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2d01d59a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.77\n","truncated":false}}
%---
%[output:12c4beb1]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:0e3ee90b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:032dd458]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:315a4fd8]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6e30a8b3]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:803b00d3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2a686b72]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.43\n","truncated":false}}
%---
%[output:933fb6c0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:069b955c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:857b285c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:49a80053]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:734ddcad]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9519a068]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:0976d8db]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.47\n","truncated":false}}
%---
%[output:5cadb430]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:60aec2e7]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:1d9d2da5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0ef4db62]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8aa8d47d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1eb42d63]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4cb4b89a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.76\n","truncated":false}}
%---
%[output:347d6a92]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:9664f7dc]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:60e66395]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4e4a7c17]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:014d0551]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:78cc7031]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7ecf8b63]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.63\n","truncated":false}}
%---
%[output:8718e2b2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:786368d2]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:2dbc00e0]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:107160be]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:158e73c4]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1b8d197a]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:761a5485]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.58\n","truncated":false}}
%---
%[output:0a865532]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:30f77ab8]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:433864fc]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:100581d9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:13c56000]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:82fe149c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4012f65e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.47\n","truncated":false}}
%---
%[output:38d7e000]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:74ed4580]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:3ad0f22c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8ee63884]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0a0e4cbb]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0c405801]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:98730d8a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.74\n","truncated":false}}
%---
%[output:7dd09b32]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:676091bb]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:0178d0f4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1651959a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8a8bb4ce]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:385f12da]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7c2f660d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.78\n","truncated":false}}
%---
%[output:98b93cd0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:64286a82]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:27321071]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:54f1e187]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6af7f750]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:22fbbf59]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:35631efc]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.38\n","truncated":false}}
%---
%[output:65bbe69b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:2da55acd]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:1864fc89]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3e4058b9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:42f7b85b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:62323f94]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:57f8e6b5]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.72\n","truncated":false}}
%---
%[output:3cbc402a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:8142f937]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:890d3b32]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3fdb3ee5]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9129c669]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:18a6f2bb]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:67ec2d8d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.39\n","truncated":false}}
%---
%[output:8f06485f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:1c65906e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:505af395]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2a319cc4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1fbc1022]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:917cd566]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1edf21bb]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.72\n","truncated":false}}
%---
%[output:8e9884a8]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:11dc3eb6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:3efdcdba]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:32edfe61]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:39011c9a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6223a6cf]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:21dac98a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.37\n","truncated":false}}
%---
%[output:2a88ce2b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:8dc657be]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:05614cc5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7e16c5de]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4da76f7f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:10cfb4ed]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:19ab53b7]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.75\n","truncated":false}}
%---
%[output:0ccc157d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:8e32cb34]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:26766734]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:35cb3642]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7a4ad0c6]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:992ab007]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4788216b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.46\n","truncated":false}}
%---
%[output:246dedaa]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:2ee88184]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:59a3e90f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:28603248]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3cd19543]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:89d9cfc8]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:740dbe74]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.63\n","truncated":false}}
%---
%[output:5046a704]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:622dd969]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:9113488f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:87d9e56d]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3a59aa27]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:02c4a35b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:22132784]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.64\n","truncated":false}}
%---
%[output:62208e42]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:2aafa736]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:94460d48]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1ae2ea01]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7417cc28]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:341a3332]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:871dc9e7]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.25\n","truncated":false}}
%---
%[output:9d416cfe]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:1c2a1240]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:7fac48a8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:537d60fb]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:54cd28a9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2fd6a133]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3bc09209]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.73\n","truncated":false}}
%---
%[output:9d1a1075]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:6a9273a6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:2ddd70f3]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:96948ab5]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:48ace36b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:61f42051]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:20fd5a06]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.42\n","truncated":false}}
%---
%[output:07ab7083]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:8980cf6c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:52a4a3d0]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:28e274fc]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:23bd982f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:85c872c2]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7ba4af8b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.75\n","truncated":false}}
%---
%[output:0431a52a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:3d9a876f]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.809 rad\n","truncated":false}}
%---
%[output:98231528]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:406857eb]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7eb1fe3a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3000f1ae]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7ba3d5d4]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.61\n","truncated":false}}
%---
%[output:7b8d01d0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:462a6ac8]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.809 rad\n","truncated":false}}
%---
%[output:6a8acae0]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2f817e23]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0095d1a6]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:883041a6]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:5d23f602]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.56\n","truncated":false}}
%---
%[output:27ec1209]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:1bec6b0a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.827 rad\n","truncated":false}}
%---
%[output:5e46cdba]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9ac4b04f]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:75b409a1]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3a9d06ad]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4ece4afe]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.86\n","truncated":false}}
%---
%[output:0b5998f4]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:8ffa1f31]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.827 rad\n","truncated":false}}
%---
%[output:0b025f3f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:927702e3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7f5a2a8b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7e0eb3e8]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9a2c0dd2]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.64\n","truncated":false}}
%---
%[output:7b306934]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:2820564c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.827 rad\n","truncated":false}}
%---
%[output:912731dd]
%   data: {"dataType":"warning","outputData":{"text":"Warning: The block nidar_uav_sim\/Simulation 3D Camera\/Simulation 3D Camera returned no data (error code: -1). Ensure the block sample time is greater than the Simulation 3D Scene Configuration block sample time."}}
%---
%[output:2f554c25]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:188fa3c3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2aebb245]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9db98e80]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8ed59b02]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.47\n","truncated":false}}
%---
%[output:0800efd5]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:22407885]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.844 rad\n","truncated":false}}
%---
%[output:1a6471b4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:43cb210c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:831de765]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8ebcb586]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6a21a056]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.31\n","truncated":false}}
%---
%[output:7d29f8f6]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:5a82a31b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.844 rad\n","truncated":false}}
%---
%[output:7615bc79]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7b4fef87]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:52a7943b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:184d2a7d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9140883d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:4905becc]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:6bfa9892]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.862 rad\n","truncated":false}}
%---
%[output:7e317c6f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9e040b54]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5b0dee82]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:53ec3a0b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:25f3876d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.59\n","truncated":false}}
%---
%[output:8f68b08f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:7111aa2a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.862 rad\n","truncated":false}}
%---
%[output:9521ff5d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:36d3d35a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:23842865]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7c6a4cad]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:51dadde5]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.44\n","truncated":false}}
%---
%[output:0786d292]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:958fff2b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.757 rad\n","truncated":false}}
%---
%[output:11131ba0]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:857958dd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0bd9ec50]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:74dd91e1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:235a5ccb]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.61\n","truncated":false}}
%---
%[output:53b5fc74]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:4fc44ab0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.879 rad\n","truncated":false}}
%---
%[output:9e128cc4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5f56d3d6]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:421f1a87]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:62d5e960]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:61bbcc3e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.80\n","truncated":false}}
%---
%[output:1ba9da8b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:478b293d]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.879 rad\n","truncated":false}}
%---
%[output:2fa10b90]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:489cc8a8]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6943488d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2becdc47]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9a15ccbe]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.67\n","truncated":false}}
%---
%[output:03fe3321]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:1fc834db]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.897 rad\n","truncated":false}}
%---
%[output:0331d0d8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:83843f74]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:090152fc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:46ebaf93]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:005f66cd]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.55\n","truncated":false}}
%---
%[output:9dbc5152]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:60dfbb20]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.897 rad\n","truncated":false}}
%---
%[output:9451e4a9]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6fb46aca]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:035a53fe]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2781b6c7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2367bb06]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.46\n","truncated":false}}
%---
%[output:1eb28e12]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:0ac91061]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.914 rad\n","truncated":false}}
%---
%[output:0048a9cc]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:86713f47]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7d165792]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:27c5bede]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6a8e7b39]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:4378fef5]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:0de132f3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.914 rad\n","truncated":false}}
%---
%[output:77a2f1e1]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0b7181ac]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:23687350]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1ede7856]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:78bdf4a1]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.87\n","truncated":false}}
%---
%[output:03d6eccf]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.002 rad\n","truncated":false}}
%---
%[output:1d1df852]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.932 rad\n","truncated":false}}
%---
%[output:77166778]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:32ecb0d3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9d6384f9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:107ddf49]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:802742fa]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.78\n","truncated":false}}
%---
%[output:570f033a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.984 rad\n","truncated":false}}
%---
%[output:850cb960]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.932 rad\n","truncated":false}}
%---
%[output:93888c3f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5ceed15a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7474da4f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:37c15557]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:0422d223]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.31\n","truncated":false}}
%---
%[output:512c78e0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.984 rad\n","truncated":false}}
%---
%[output:553343b9]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.949 rad\n","truncated":false}}
%---
%[output:834342cc]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2909bed6]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6d36ce91]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1d4c4a44]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:432f70be]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.97\n","truncated":false}}
%---
%[output:84779b53]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.967 rad\n","truncated":false}}
%---
%[output:79b4a653]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.967 rad\n","truncated":false}}
%---
%[output:32bc8f6f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7b362af6]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:21674874]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:116be46e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1d8a1c15]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.87\n","truncated":false}}
%---
%[output:0396b767]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.967 rad\n","truncated":false}}
%---
%[output:23084348]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.967 rad\n","truncated":false}}
%---
%[output:82382a22]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:29f28fb3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:469018ec]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7c51e3eb]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:150e132f]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.92\n","truncated":false}}
%---
%[output:8a612799]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.949 rad\n","truncated":false}}
%---
%[output:5ab4e4c6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.984 rad\n","truncated":false}}
%---
%[output:3b231a10]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2049e271]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5e503d0e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:79976b05]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9c777e5b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.52\n","truncated":false}}
%---
%[output:9a741a50]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.949 rad\n","truncated":false}}
%---
%[output:2b93ce27]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.984 rad\n","truncated":false}}
%---
%[output:04acf47e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:82267c6c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:46d9d860]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8c8df547]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:241c0e0f]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.93\n","truncated":false}}
%---
%[output:04062137]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.932 rad\n","truncated":false}}
%---
%[output:29f1a827]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.002 rad\n","truncated":false}}
%---
%[output:0b3d04c8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3f847851]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:23091562]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7947750c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9d7d5507]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.71\n","truncated":false}}
%---
%[output:2b348ca0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.914 rad\n","truncated":false}}
%---
%[output:0bfd6dd5]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:00b73bd2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:86d711db]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6e9d994e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:356f634f]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8d2fb373]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.89\n","truncated":false}}
%---
%[output:48063d78]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.914 rad\n","truncated":false}}
%---
%[output:181978a3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:9b5d0eca]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5409443e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5117b974]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:480af2b2]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9794903f]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.80\n","truncated":false}}
%---
%[output:46aa7c6f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.897 rad\n","truncated":false}}
%---
%[output:4e308a11]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.037 rad\n","truncated":false}}
%---
%[output:0be79da6]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:98395a8c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9e1ec645]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6903d342]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6c9208ca]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.86\n","truncated":false}}
%---
%[output:400acb21]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.879 rad\n","truncated":false}}
%---
%[output:3ed5c6d0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:7074fee7]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:92ba7b50]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4e6982d3]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8e44dc12]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:69980617]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.70\n","truncated":false}}
%---
%[output:781595a8]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.879 rad\n","truncated":false}}
%---
%[output:3a98e57e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.054 rad\n","truncated":false}}
%---
%[output:3ba3bc58]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7d3f6d1a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4bcc8cfc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3c19bfb4]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9affc22c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.84\n","truncated":false}}
%---
%[output:2564c48d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.862 rad\n","truncated":false}}
%---
%[output:72cd38f4]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:3f6c8976]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:38b95c12]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4d4417b3]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8b062a5a]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7f150453]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 18.76\n","truncated":false}}
%---
%[output:101bdcbb]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.844 rad\n","truncated":false}}
%---
%[output:93b93526]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:66d7e69b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:98824ae9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:02bb3fdc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:70a6e43b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3f918328]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.19\n","truncated":false}}
%---
%[output:18287661]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.844 rad\n","truncated":false}}
%---
%[output:55a63b2a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.089 rad\n","truncated":false}}
%---
%[output:81df5a75]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9362dafb]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8de61cdc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:34e2c424]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:677cbda6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.17\n","truncated":false}}
%---
%[output:87d80fee]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.827 rad\n","truncated":false}}
%---
%[output:25fe99e8]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:18752ff4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3ea769e6]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5aa708ba]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2c811f0e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4511b96e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.17\n","truncated":false}}
%---
%[output:3e26e7a2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.809 rad\n","truncated":false}}
%---
%[output:62c900db]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.319 rad\n","truncated":false}}
%---
%[output:9d497a6b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:53b1f32a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4a22ef8a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0da0836f]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8a2106c1]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.17\n","truncated":false}}
%---
%[output:50d24ab3]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.792 rad\n","truncated":false}}
%---
%[output:125d53b2]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:6be77f7e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:87df0a54]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6c5611c3]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1068b98b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1486aeaf]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.35\n","truncated":false}}
%---
%[output:12d9ff62]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:8943ad0c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:04b08521]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5d9caadd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7d7aa906]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3b42fbd8]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:23340866]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:3ef73c25]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.774 rad\n","truncated":false}}
%---
%[output:524c2b8d]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:811fdadd]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3f5274c4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:11299735]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8fd280fc]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7e98be19]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.83\n","truncated":false}}
%---
%[output:3316d128]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.757 rad\n","truncated":false}}
%---
%[output:2cb2f5c3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:8a10722e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0f3b29c4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:85c50b9c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6a05adfc]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:65c31336]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.86\n","truncated":false}}
%---
%[output:83b8304c]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:622e706e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.054 rad\n","truncated":false}}
%---
%[output:523bf066]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:81b7fab8]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6d463e0c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:22c2ed2e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:30036810]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:52c7a38f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:33b304b3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.389 rad\n","truncated":false}}
%---
%[output:27a95522]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5d90d76a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:120e54ed]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:78cf1fe7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:531b9a75]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.92\n","truncated":false}}
%---
%[output:34e6e80b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:6c7737ea]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.354 rad\n","truncated":false}}
%---
%[output:5ccdc698]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:25713899]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6805c3e5]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:366b906d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7daf3b01]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.95\n","truncated":false}}
%---
%[output:6b5e136a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.704 rad\n","truncated":false}}
%---
%[output:3377072e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.089 rad\n","truncated":false}}
%---
%[output:852da4b3]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8263caf3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:557a7229]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:00a2ce8d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:066566f4]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:1f4b0d19]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:25fd5137]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:7fdd3aeb]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:24b88075]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:206f9eb4]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0d579455]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:299b093b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.83\n","truncated":false}}
%---
%[output:0e209d69]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:21f87677]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.442 rad\n","truncated":false}}
%---
%[output:015979a4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:90bea2f4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7b4acc87]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:16c5e5e3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:226a4931]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:22123257]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:9249d93b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.407 rad\n","truncated":false}}
%---
%[output:8d75906f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:44a94922]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2bdc17c4]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:4e328a71]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:74b47f27]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.69\n","truncated":false}}
%---
%[output:72fc0f42]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:4cc372b0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.302 rad\n","truncated":false}}
%---
%[output:3150307d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4148aa68]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6f599c51]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1228decc]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6620faa8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.75\n","truncated":false}}
%---
%[output:80dcc673]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:7b26bd66]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:95977b98]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:746df115]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7235bc0a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:396b6b73]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:69a77629]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.85\n","truncated":false}}
%---
%[output:61fcde45]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.002 rad\n","truncated":false}}
%---
%[output:6699932e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.494 rad\n","truncated":false}}
%---
%[output:821e4064]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7fb961d3]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:49482083]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:18e68f03]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:55ed77ae]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.85\n","truncated":false}}
%---
%[output:433ea860]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.984 rad\n","truncated":false}}
%---
%[output:390ccae1]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.459 rad\n","truncated":false}}
%---
%[output:15b79c93]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:00f6b3d6]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3552755f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:492ef454]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8887d11b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.94\n","truncated":false}}
%---
%[output:99c27671]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:3e29285b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.477 rad\n","truncated":false}}
%---
%[output:3ff19042]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:713fa2cb]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3fb9d102]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7acf3a87]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:02f7b01b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.95\n","truncated":false}}
%---
%[output:55217ea8]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:712c98b2]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.529 rad\n","truncated":false}}
%---
%[output:146eedc6]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:54569bb7]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9144fa19]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:04096220]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:16048653]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.83\n","truncated":false}}
%---
%[output:9d360c35]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.949 rad\n","truncated":false}}
%---
%[output:3d0765b1]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.547 rad\n","truncated":false}}
%---
%[output:8019897b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:70787602]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:03d5a0d6]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7481b876]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4392922a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:812149b8]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.932 rad\n","truncated":false}}
%---
%[output:38573040]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.512 rad\n","truncated":false}}
%---
%[output:2b45bce6]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3e148921]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:442bf277]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:57601473]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:411c7eaf]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:0eb95a58]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.914 rad\n","truncated":false}}
%---
%[output:57d9e05e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.529 rad\n","truncated":false}}
%---
%[output:791b778a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2aca61ce]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:73d6a3fe]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0ce44469]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9ec81bdb]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:2e37957b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:67e8086d]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.582 rad\n","truncated":false}}
%---
%[output:9dde7134]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:779cf1eb]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8aff345c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6aac2d4e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4e87cb67]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:796a2f6b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:9977395b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.599 rad\n","truncated":false}}
%---
%[output:9f43a3fc]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:97c6848a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1df3ec0b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:488985a4]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:87385dd4]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.79\n","truncated":false}}
%---
%[output:91849dec]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.879 rad\n","truncated":false}}
%---
%[output:9c60764b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.407 rad\n","truncated":false}}
%---
%[output:02341df0]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1ff47830]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:05f28aeb]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:29e610b9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:81dfc0b9]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.93\n","truncated":false}}
%---
%[output:89f16b23]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.862 rad\n","truncated":false}}
%---
%[output:6eff1684]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.582 rad\n","truncated":false}}
%---
%[output:476057ba]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:21cda773]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:12c03cdf]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7d250259]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:96f59208]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.95\n","truncated":false}}
%---
%[output:492b686a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.844 rad\n","truncated":false}}
%---
%[output:9b471ac3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.634 rad\n","truncated":false}}
%---
%[output:70b40860]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:99939045]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:899bab49]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2a2cbfc9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:05386b45]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.95\n","truncated":false}}
%---
%[output:2f8848cc]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.967 rad\n","truncated":false}}
%---
%[output:76fe0ff7]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.652 rad\n","truncated":false}}
%---
%[output:2fe974aa]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:593dbff4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:12523e52]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3e411d1d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4bb5ddb8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:0aff71ea]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.949 rad\n","truncated":false}}
%---
%[output:0b734784]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.669 rad\n","truncated":false}}
%---
%[output:15690805]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8d49f7ca]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6031e2c2]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6c3e41e9]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1d0fad58]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:64b6fb37]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.792 rad\n","truncated":false}}
%---
%[output:30b0da0b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.634 rad\n","truncated":false}}
%---
%[output:82d35a5a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:14565488]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:64be4a40]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:52a5b54d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7a1bf863]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.95\n","truncated":false}}
%---
%[output:953364bf]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.792 rad\n","truncated":false}}
%---
%[output:2b5a3313]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.652 rad\n","truncated":false}}
%---
%[output:40b02ee7]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3215e174]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:0e5d011b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:48f7dad0]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:931b05a1]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.01\n","truncated":false}}
%---
%[output:6523e908]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.914 rad\n","truncated":false}}
%---
%[output:89ee78e2]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.704 rad\n","truncated":false}}
%---
%[output:1c7d4834]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:85860df2]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:63496cf1]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:64e86ae3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:72bd98e0]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:241b09e6]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.897 rad\n","truncated":false}}
%---
%[output:6dd249dc]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:81b210a6]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5400463a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:42f2abf7]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:88d36996]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:82e218fe]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.85\n","truncated":false}}
%---
%[output:0aec94b0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.879 rad\n","truncated":false}}
%---
%[output:6e29cae4]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.529 rad\n","truncated":false}}
%---
%[output:10acca0c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:95564a02]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:463ea156]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8912b353]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6680cedf]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:3962764c]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.722 rad\n","truncated":false}}
%---
%[output:45e0dbba]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.547 rad\n","truncated":false}}
%---
%[output:7c358740]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3bf0adde]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:60b117a9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8fbb5d45]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8f9815de]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:379bda62]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.704 rad\n","truncated":false}}
%---
%[output:59bed430]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:07abd4f7]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0b9d49e9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1a237bf1]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7e154126]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:65731a98]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.94\n","truncated":false}}
%---
%[output:4c0b376c]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.704 rad\n","truncated":false}}
%---
%[output:61f93a2c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.774 rad\n","truncated":false}}
%---
%[output:64044fa7]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:01a7caab]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2f92cc7e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:465158a1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7cfd0a9e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:10c72f07]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.827 rad\n","truncated":false}}
%---
%[output:8650f7a3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.792 rad\n","truncated":false}}
%---
%[output:4010316a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:914237c7]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:2d07c3dc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:80599e5c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:59dca126]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.77\n","truncated":false}}
%---
%[output:8f734557]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.809 rad\n","truncated":false}}
%---
%[output:290488fb]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.599 rad\n","truncated":false}}
%---
%[output:93763599]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:399a7d9e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:44bf7e42]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:09d0cc8e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:0bd29a68]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:9d3f6bcc]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.652 rad\n","truncated":false}}
%---
%[output:7c0c04ba]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.617 rad\n","truncated":false}}
%---
%[output:06c87075]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2f97297e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5a45b619]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:4b51e103]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6350b762]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:2c0fd687]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.634 rad\n","truncated":false}}
%---
%[output:870249c1]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.827 rad\n","truncated":false}}
%---
%[output:95ef8b21]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9e004a68]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:80ffee21]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7c982d9b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:69e84c23]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:07c4fee2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.774 rad\n","truncated":false}}
%---
%[output:9710f6e8]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.844 rad\n","truncated":false}}
%---
%[output:6d0ccf2b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5a6acd24]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:80e80792]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:57dbd6d1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4440937b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.86\n","truncated":false}}
%---
%[output:52a0392b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.757 rad\n","truncated":false}}
%---
%[output:23e5ede6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.652 rad\n","truncated":false}}
%---
%[output:12293fa4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:531c724b]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8a1e571b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8b4e9613]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:660d68aa]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.80\n","truncated":false}}
%---
%[output:3f8bda74]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.739 rad\n","truncated":false}}
%---
%[output:5eb42e0e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.669 rad\n","truncated":false}}
%---
%[output:46808cf6]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3243b8a4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6710560d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:328b58bb]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:0cdccfb8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.88\n","truncated":false}}
%---
%[output:25406640]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.582 rad\n","truncated":false}}
%---
%[output:78fa70e6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.879 rad\n","truncated":false}}
%---
%[output:174dc065]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1ca9107c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4d3a99b9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:69c0005c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3427c012]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:5384b4db]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.564 rad\n","truncated":false}}
%---
%[output:84c16b35]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.897 rad\n","truncated":false}}
%---
%[output:1d59e431]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4f0e78d4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4f8f472c]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6bb70854]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:81e12ece]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.99\n","truncated":false}}
%---
%[output:83d31b03]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.704 rad\n","truncated":false}}
%---
%[output:348bbfa6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.704 rad\n","truncated":false}}
%---
%[output:32708d34]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4a1aa841]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:5a6c3bdb]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:295594de]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:5cca73ea]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.94\n","truncated":false}}
%---
%[output:20ed903e]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.687 rad\n","truncated":false}}
%---
%[output:86ae7ef7]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.722 rad\n","truncated":false}}
%---
%[output:80e43a90]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:216f02bc]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6c432011]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:086a4371]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3b007f40]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:800a584b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.529 rad\n","truncated":false}}
%---
%[output:89c1ad41]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.932 rad\n","truncated":false}}
%---
%[output:7b4bb67f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:80c73b9e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:029d0d96]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6982c3b2]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:716ca14e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:7c15b31d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.512 rad\n","truncated":false}}
%---
%[output:225c2bed]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.949 rad\n","truncated":false}}
%---
%[output:7a468635]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:02652289]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:56d10017]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9a2d5ba7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:42bba3f2]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:740b4f3b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.494 rad\n","truncated":false}}
%---
%[output:821ddb0e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.757 rad\n","truncated":false}}
%---
%[output:505fbec2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:27ca4def]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:153bcd50]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:29aca974]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:09423e41]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:634f22c0]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.634 rad\n","truncated":false}}
%---
%[output:0232931f]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.774 rad\n","truncated":false}}
%---
%[output:6d35cb87]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:36ccb277]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7ae4b433]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:08261cf1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7600bc37]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.99\n","truncated":false}}
%---
%[output:5503786b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.617 rad\n","truncated":false}}
%---
%[output:0cb7aca1]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.984 rad\n","truncated":false}}
%---
%[output:77de9184]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:042bf99f]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:88d9e55e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:986826b3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3a3ea017]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:3b60ad12]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.459 rad\n","truncated":false}}
%---
%[output:3782c939]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.002 rad\n","truncated":false}}
%---
%[output:2f770fcf]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:87cbab9c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:03b798be]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:72146561]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:0c12c2c5]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:12505f8b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.442 rad\n","truncated":false}}
%---
%[output:519f7f42]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.809 rad\n","truncated":false}}
%---
%[output:70e84742]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:59e246a8]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:377fd409]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3f7ba4a3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2588ae4e]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:1b442a11]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.582 rad\n","truncated":false}}
%---
%[output:0331850d]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:673dc6fa]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:23121464]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:484698ec]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1f7ee33c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:14a29749]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:661b7fef]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.407 rad\n","truncated":false}}
%---
%[output:6a2a63f0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.037 rad\n","truncated":false}}
%---
%[output:23f74d64]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:561674f7]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7223a94f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1a967321]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6e006513]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:825abcf1]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.407 rad\n","truncated":false}}
%---
%[output:43e1724f]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:522fb1ab]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8f253998]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3508040e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:47ae464f]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2e627912]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.96\n","truncated":false}}
%---
%[output:541bc168]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.547 rad\n","truncated":false}}
%---
%[output:1963399b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.862 rad\n","truncated":false}}
%---
%[output:1a242f83]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3baa0407]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8a2e7077]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5ef5797f]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3895e7a7]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:085f68c9]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.529 rad\n","truncated":false}}
%---
%[output:3be496c3]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:2cd780ec]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5762e44e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:84322796]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5fe7226f]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1780e7be]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:794e707d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.372 rad\n","truncated":false}}
%---
%[output:9edb4a4e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.054 rad\n","truncated":false}}
%---
%[output:27d6fbf5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7ba8c8d9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:02af50dc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:8a13f66e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:66f5a78a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:221d2c8b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.354 rad\n","truncated":false}}
%---
%[output:5ae156ea]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:33835d92]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:09441198]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:85ee2854]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7b5f3fab]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:294fe150]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.97\n","truncated":false}}
%---
%[output:11d85603]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.494 rad\n","truncated":false}}
%---
%[output:99b1c401]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:40e60344]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6c37a8f4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:144812b9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5ee13a63]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:381967bc]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:1a0da5af]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.477 rad\n","truncated":false}}
%---
%[output:00315f03]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.089 rad\n","truncated":false}}
%---
%[output:577196bf]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:59914613]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:96a9f4e9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:14616f44]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:0ad60be8]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:58ce7335]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.319 rad\n","truncated":false}}
%---
%[output:97a5b9bb]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:51c0358b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:64ff5453]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:813dc39d]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6f087442]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:687fa00a]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.93\n","truncated":false}}
%---
%[output:9f571685]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:42048a9f]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:0fc55320]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4cef6447]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4da01e73]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6e251882]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:4463d948]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.87\n","truncated":false}}
%---
%[output:9cca89a6]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.442 rad\n","truncated":false}}
%---
%[output:1774323c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:6e8aec58]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:80ce859e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:89b08758]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6c08c4dd]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:556fb011]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:052891cd]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:9991a67a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:5c338307]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5e200dbc]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8dcb8006]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6c4e372c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:47e49fc2]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.92\n","truncated":false}}
%---
%[output:848fe1f2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:0ec0d711]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 2.984 rad\n","truncated":false}}
%---
%[output:6cc7ef2e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:499fd6bd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:007d8c01]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:3dea87d7]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:035e4b41]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:6eb7c626]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.407 rad\n","truncated":false}}
%---
%[output:3c4d32ca]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:9d63464a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:18267fac]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:68e4b577]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:4d39e8ac]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:15d899f2]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.91\n","truncated":false}}
%---
%[output:2a137213]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:5829cf15]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.002 rad\n","truncated":false}}
%---
%[output:02e86c2d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:18440104]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:54b82cfa]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:538e59f4]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:262a1340]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:097914f4]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.124 rad\n","truncated":false}}
%---
%[output:29b4aa3e]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:51da57b1]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:2b21008d]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6d316157]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5bac1727]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:38cb7053]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:979bfd12]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:830c5004]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:15177cea]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:572e0965]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7ce67319]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:77232912]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:41e7cb79]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:56829293]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.107 rad\n","truncated":false}}
%---
%[output:004cfbbc]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.037 rad\n","truncated":false}}
%---
%[output:1bc41c4f]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:898de76e]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1be3d820]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:122f7ce2]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:180c60b5]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.84\n","truncated":false}}
%---
%[output:8e631d20]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:55a272f0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.019 rad\n","truncated":false}}
%---
%[output:0107e664]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5387c80c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7b694b61]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:236b9128]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:6fefd01b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.95\n","truncated":false}}
%---
%[output:847a30c8]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.089 rad\n","truncated":false}}
%---
%[output:796acaee]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.054 rad\n","truncated":false}}
%---
%[output:4cc48fb8]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:03cd7acc]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1d0e7671]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:2e7b40f3]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:331869c5]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:781e58ce]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.072 rad\n","truncated":false}}
%---
%[output:8fbce562]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:62298ffb]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7565acac]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:7cef5668]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:21426690]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:08d575aa]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.86\n","truncated":false}}
%---
%[output:33f5b5ec]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.284 rad\n","truncated":false}}
%---
%[output:29058b17]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.072 rad\n","truncated":false}}
%---
%[output:497b51d6]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:548dcad4]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:9dcdc609]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:0e2692e6]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:3489938d]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 20.00\n","truncated":false}}
%---
%[output:89acbaec]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.054 rad\n","truncated":false}}
%---
%[output:197016a6]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.089 rad\n","truncated":false}}
%---
%[output:37525b52]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:9e2ca741]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:125b9e74]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5870ec8d]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:314bc609]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.88\n","truncated":false}}
%---
%[output:656a77e3]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.284 rad\n","truncated":false}}
%---
%[output:8bacf1e0]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.089 rad\n","truncated":false}}
%---
%[output:2efc865b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8d95a5cd]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:34d84f90]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:6eb6c145]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:624d29df]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:33f93f48]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.037 rad\n","truncated":false}}
%---
%[output:07862706]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:0dc19581]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:437179f2]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4de8208a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:4346ef67]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:9f6032e6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.90\n","truncated":false}}
%---
%[output:91d896cc]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.284 rad\n","truncated":false}}
%---
%[output:68fc9fee]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.107 rad\n","truncated":false}}
%---
%[output:75e4dc31]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:167dd0e0]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:69236fda]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5ea6d092]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:467df586]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:704feb0d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.019 rad\n","truncated":false}}
%---
%[output:196e85ba]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:706d58fd]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6af54e61]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1198dafc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:541bb44e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:5732c1f3]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:4e7b8c93]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -2.284 rad\n","truncated":false}}
%---
%[output:05be7b2a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:654ac61e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:93f4b3d1]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:11b0179a]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:060be829]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:550d03a6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:91da510b]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:5ec3a44a]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:9655a66e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:6be9be67]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:35127c07]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:1bd8c54b]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:1c8f2e3c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.93\n","truncated":false}}
%---
%[output:89b0ae6f]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:2a908f1c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.124 rad\n","truncated":false}}
%---
%[output:202441e5]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8c8fe766]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6cc2bf30]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:00a1cbcf]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:772d017b]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.96\n","truncated":false}}
%---
%[output:9049296c]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:52055c16]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:01ad002c]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:110447db]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:88ef61bb]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:00df6829]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:78171101]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.86\n","truncated":false}}
%---
%[output:0e649b16]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:23f8fbdb]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:4c55ad26]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:39ca297a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:1fa911a3]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:365f2326]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:8c1b0b5c]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.96\n","truncated":false}}
%---
%[output:50f79251]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:8422e754]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:7e27eec1]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:5ba8e2fe]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3bde15cb]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:251e0de8]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:39c19b37]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:40c3c99e]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:747eedfe]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:02f3020b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:7f914b95]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:4bfc59fe]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:03aa666c]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:37780d54]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.76\n","truncated":false}}
%---
%[output:260de38d]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:53d79914]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:38b71646]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:18649891]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:35e1abbe]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:5598a1ff]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:2237cffe]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.92\n","truncated":false}}
%---
%[output:5fd9364c]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:59515ede]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:2eba0693]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:0db71eb9]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:19fdab84]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:9b1f7f0e]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:705444c6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.83\n","truncated":false}}
%---
%[output:2757df76]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:60269051]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:6ef85526]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:1e38ad31]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:8e3febe9]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:83dc7ad1]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:68a303ee]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.78\n","truncated":false}}
%---
%[output:9de4ce98]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:3adeb785]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:8e77db1d]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:29fbd89b]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:60a0b138]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:218cc602]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:12ac9409]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.87\n","truncated":false}}
%---
%[output:12dc6a23]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:3f829f6c]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:4ca63e7e]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:42d50188]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:15d2b9d8]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:4c5763ce]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:934af6b1]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:4cf1f9c7]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:510b44f2]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:34c9ebb9]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3ecd4020]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:02679f9b]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:314b4b74]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:478b7388]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.98\n","truncated":false}}
%---
%[output:5203319a]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:20f922d9]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:4e2efd5a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8d8abb1c]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:888ec3cc]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:04f5ac00]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:21fc1bc6]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.87\n","truncated":false}}
%---
%[output:6aa4ed06]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:6bb1c631]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:02ed779a]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:846fa80a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6e19c625]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:879fb561]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:55d8dc95]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.81\n","truncated":false}}
%---
%[output:1da1cfa2]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:9cbd0a47]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:02840ec2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:8e43d84a]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:3720f53f]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:095db246]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:42648737]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.89\n","truncated":false}}
%---
%[output:19b92fba]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:2421b3eb]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:4791c48b]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:4f5c41d6]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:6e3d3cae]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:7159e085]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:52fb4e86]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.88\n","truncated":false}}
%---
%[output:7f33d9de]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:7568a05b]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
%[output:988d4fa4]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------------\n","truncated":false}}
%---
%[output:3e265b61]
%   data: {"dataType":"text","outputData":{"text":"Ranges : 360\n","truncated":false}}
%---
%[output:886c230e]
%   data: {"dataType":"text","outputData":{"text":"Angles : 360\n","truncated":false}}
%---
%[output:06ff1fda]
%   data: {"dataType":"text","outputData":{"text":"Range Min : 0.10\n","truncated":false}}
%---
%[output:7c03b868]
%   data: {"dataType":"text","outputData":{"text":"Range Max : 19.99\n","truncated":false}}
%---
%[output:03a6c8ab]
%   data: {"dataType":"text","outputData":{"text":"Angle Min : -3.142 rad\n","truncated":false}}
%---
%[output:78eca3a5]
%   data: {"dataType":"text","outputData":{"text":"Angle Max : 3.142 rad\n","truncated":false}}
%---
