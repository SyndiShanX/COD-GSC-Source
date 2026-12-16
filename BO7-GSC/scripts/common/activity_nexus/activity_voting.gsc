/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\activity_nexus\activity_voting.gsc
*************************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using scripts\common\activity_nexus\activity_nexus_debug.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\devgui;

#namespace activity_voting;

function function_43b7c6f27fc1a1f8(player) {
  if(!isDefined(player)) {
    assertmsg("<dev string:x24>");
    return;
  }

  focusedactivity = namespace_e55955ff7520be97::function_e811448130016c90(player);

  if(!isDefined(focusedactivity)) {
    println("<dev string:x64>" + "<dev string:xc1>" + "<dev string:x114>");
    return;
  }

  function_df77a410e3b3636d(focusedactivity, player);
}

function function_df77a410e3b3636d(activityinstance, player) {
  if(!function_ad89b4f5ea0ac1e4(activityinstance, player)) {
    return;
  }

  function_804f84dcf243a51(activityinstance);

  if(function_d8b0532736908c0e(activityinstance, player)) {
    println("<dev string:x12c>");
    return;
  }

  function_d03fe514c125c3b7(activityinstance, player);
  var_d8c5526fa9a1fb2d = function_45ed9e6ceee5269c(activityinstance, player);
  function_73ffb9c2ddf7d0ce(activityinstance, player, var_d8c5526fa9a1fb2d);
  function_a12ec129e298e037(activityinstance, player);
}

function function_601a46ed2df2bba0(activityinstance, player) {
  if(!function_ad89b4f5ea0ac1e4(activityinstance, player)) {
    return;
  }

  function_804f84dcf243a51(activityinstance);

  if(function_499200fb0a93daf(activityinstance, player)) {
    function_465ec53cf6a7f880(activityinstance, player);
    function_d03fe514c125c3b7(activityinstance, player);
    function_a12ec129e298e037(activityinstance, player, 1);
  }
}

function function_b3eff06557c09621(activityinstance, player) {
  if(!function_ad89b4f5ea0ac1e4(activityinstance, player)) {
    return;
  }

  function_804f84dcf243a51(activityinstance);

  if(function_499200fb0a93daf(activityinstance, player)) {
    function_dc5047765ee55080(activityinstance, player);
  }
}

function function_3cc8c3a2c239c29f(activityinstance, player) {
  if(!isDefined(activityinstance)) {
    println("<dev string:x192>");
    return;
  }

  function_c11aee29e715383c(activityinstance, player);
  function_291fc59785199b0a(activityinstance, player, "ActivityVoteResult_Cancelled");
}

function function_499200fb0a93daf(activityinstance, player) {
  if(!(isDefined(activityinstance) && isDefined(activityinstance.var_5ba6d53ea52cf892))) {
    return false;
  }

  return function_fb9809eaf94d845f(activityinstance, player) == "ActivityVoteResult_InProgress";
}

function function_ca6130966c47d21(activityinstance, votingpoolsize) {
  relevantinfostruct = spawnStruct();
  relevantinfostruct.votingpoolsize = votingpoolsize;
  activitytype = activityinstance.type;

  if(activity_common::getactivityfunction(activitytype, 8)) {
    return activity_common::runactivityfunction(activityinstance, 8, relevantinfostruct);
  }

  return function_bdcf1e61ded5586f(relevantinfostruct);
}

function function_bdcf1e61ded5586f(relevantinfostruct) {
  assert(isDefined(relevantinfostruct), "<dev string:x1da>");
  return relevantinfostruct.votingpoolsize;
}

function private function_73ffb9c2ddf7d0ce(activityinstance, player, var_d8c5526fa9a1fb2d) {
  votename = "ActivityVoteName_SquadAbandonVote";
  votes = function_6babc949be76f19f(activityinstance, player);
  voterpool = function_aed7f791124817ef(activityinstance, player);
  var_79d42084a1ea4799 = function_2db098b8c0111fd(activityinstance, votename, votes, voterpool, player, var_d8c5526fa9a1fb2d);
  activity_instance_common::announceactivitymoment(activityinstance, "VoteCast", var_79d42084a1ea4799);

  function_ff328507759cf54a(activityinstance, player);
}

function private function_291fc59785199b0a(activityinstance, player, voteresult) {
  votename = "ActivityVoteName_SquadAbandonVote";
  votes = function_6babc949be76f19f(activityinstance, player);
  voterpool = function_aed7f791124817ef(activityinstance, player);
  var_9bf5022c762e8f6d = function_90f828ebb10eddef(activityinstance, votename, votes, voterpool, voteresult);
  activity_instance_common::announceactivitymoment(activityinstance, "VoteEnd", var_9bf5022c762e8f6d);

  function_fd1845450f07c6c3(activityinstance, player);
}

function private function_465ec53cf6a7f880(activityinstance, player) {
  votename = "ActivityVoteName_SquadAbandonVote";
  votes = function_6babc949be76f19f(activityinstance, player);
  voterpool = function_aed7f791124817ef(activityinstance, player);
  var_6fbb1fbb7ad69bcf = function_f3a4f38302dfda7d(activityinstance, votename, votes, voterpool, player);
  activity_instance_common::announceactivitymoment(activityinstance, "VoterLeft", var_6fbb1fbb7ad69bcf);

  function_867b77ff01ae92d8(activityinstance, player);
}

function private function_dc5047765ee55080(activityinstance, player) {
  votename = "ActivityVoteName_SquadAbandonVote";
  votes = function_6babc949be76f19f(activityinstance, player);
  voterpool = function_aed7f791124817ef(activityinstance, player);
  var_623ea2b6cee80dd7 = function_94e6ed80fcfa1c4d(activityinstance, votename, votes, voterpool, player);
  activity_instance_common::announceactivitymoment(activityinstance, "VoterJoined", var_623ea2b6cee80dd7);

  function_8ebf1a679e72e668(activityinstance, player);
}

function private function_ad89b4f5ea0ac1e4(activityinstance, player) {
  if(!isDefined(activityinstance)) {
    println("<dev string:x234>");
    return false;
  }

  if(!isDefined(player)) {
    assertmsg("<dev string:x2a7>");
    return false;
  }

  if(!isDefined(function_d9d91e84ebf53d67(player))) {
    assertmsg("<dev string:x2d5>");
    return false;
  }

  return true;
}

function private function_804f84dcf243a51(activityinstance) {
  if(isDefined(activityinstance) && !isDefined(activityinstance.var_5ba6d53ea52cf892)) {
    activityinstance.var_5ba6d53ea52cf892 = [];
  }
}

function private function_d03fe514c125c3b7(activityinstance, player) {
  squadid = function_d9d91e84ebf53d67(player);
  abandonvotes = function_6babc949be76f19f(activityinstance, player);
  activityinstance.var_5ba6d53ea52cf892[squadid] = function_b6fc189b1b726f10(abandonvotes, player);
}

function private function_a12ec129e298e037(activityinstance, player, isplayerleavingvote = 0) {
  voteresult = function_fb9809eaf94d845f(activityinstance, player, isplayerleavingvote);

  if(voteresult == "ActivityVoteResult_Success") {
    function_291fc59785199b0a(activityinstance, player, "ActivityVoteResult_Success");
    function_c11aee29e715383c(activityinstance, player);
    activity_participation::function_1b2fcd30f5842df5(activityinstance, player, 1);
  } else if(voteresult == "ActivityVoteResult_Cancelled") {
    function_3cc8c3a2c239c29f(activityinstance, player);
  }

  return voteresult;
}

function private function_fb9809eaf94d845f(activityinstance, player, isplayerleavingvote = 0) {
  if(function_45ed9e6ceee5269c(activityinstance, player)) {
    return "ActivityVoteResult_Success";
  }

  if(function_e604fadd5318c210(activityinstance, player, isplayerleavingvote)) {
    return "ActivityVoteResult_Cancelled";
  }

  return "ActivityVoteResult_InProgress";
}

function private function_6babc949be76f19f(activityinstance, player) {
  squadid = function_d9d91e84ebf53d67(player);
  return activityinstance.var_5ba6d53ea52cf892[squadid] ?? [];
}

function private function_c11aee29e715383c(activityinstance, player) {
  if(!isDefined(activityinstance.var_5ba6d53ea52cf892)) {
    function_804f84dcf243a51(activityinstance);
  }

  squadid = function_d9d91e84ebf53d67(player);
  activityinstance.var_5ba6d53ea52cf892[squadid] = undefined;
}

function private function_d8b0532736908c0e(activityinstance, player) {
  var_892bca9cadcf7a33 = function_6babc949be76f19f(activityinstance, player);
  return arraycontains(var_892bca9cadcf7a33, player);
}

function private function_45ed9e6ceee5269c(activityinstance, player) {
  squadvotecount = function_73c6775bdadf91be(activityinstance, player);
  squadmates = function_aed7f791124817ef(activityinstance, player);
  var_616737dbc22c0c94 = function_ca6130966c47d21(activityinstance, squadmates.size);
  return squadvotecount >= var_616737dbc22c0c94;
}

function private function_e604fadd5318c210(activityinstance, player, isplayerleavingvote = 0) {
  votes = function_c1410d4bdf3590e3(activityinstance, player);

  if(isplayerleavingvote) {
    votes = arrayremove(votes, player);
  }

  return votes.size == 0;
}

function private function_73c6775bdadf91be(activityinstance, player) {
  return function_c1410d4bdf3590e3(activityinstance, player).size;
}

function private function_c1410d4bdf3590e3(activityinstance, player) {
  squadvotes = function_6babc949be76f19f(activityinstance, player);
  squadmates = function_aed7f791124817ef(activityinstance, player);
  return function_96b3d4d45af013ce(squadvotes, squadmates);
}

function private function_aed7f791124817ef(activityinstance, player) {
  if(isDefined(level.var_45a4fa50edab5201)) {
    return level.var_45a4fa50edab5201[player.team][player.sessionsquadid].players;
  }

  return namespace_e55955ff7520be97::function_44ef43ff1f6d21d4(player);
}

function private function_d9d91e84ebf53d67(player) {
  return player.sessionsquadid;
}

function private function_b6fc189b1b726f10(votes, voter) {
  return arraycombineunique(votes, [voter]);
}

function private function_96b3d4d45af013ce(votes, voterpool) {
  if(!isDefined(votes)) {
    assertmsg("<dev string:x342>");
    return [];
  }

  if(!isDefined(voterpool)) {
    assertmsg("<dev string:x36b>");
    return [];
  }

  return arrayintersection(votes, voterpool);
}

function private function_e15169db62a7466f(votes, voterpool) {
  return function_96b3d4d45af013ce(votes, voterpool).size;
}

function private function_67f2c8fe60304942(activityinstance, votename, votes, voterpool) {
  var_802e4ea675e235e3 = spawnStruct();
  var_802e4ea675e235e3.activityinstance = activityinstance ?? undefined;
  var_802e4ea675e235e3.votename = votename ?? undefined;
  var_802e4ea675e235e3.votes = function_96b3d4d45af013ce(votes, voterpool);
  var_802e4ea675e235e3.voterpool = voterpool ?? [];
  return var_802e4ea675e235e3;
}

function private function_2db098b8c0111fd(activityinstance, votename, votes, voterpool, voter, var_d8c5526fa9a1fb2d) {
  var_5d8a51499dc22065 = function_67f2c8fe60304942(activityinstance, votename, votes, voterpool);
  var_5d8a51499dc22065.voter = voter ?? undefined;
  var_5d8a51499dc22065.var_d8c5526fa9a1fb2d = var_d8c5526fa9a1fb2d ?? undefined;
  return var_5d8a51499dc22065;
}

function private function_90f828ebb10eddef(activityinstance, votename, votes, voterpool, voteresult) {
  var_856022444b713797 = function_67f2c8fe60304942(activityinstance, votename, votes, voterpool);
  var_856022444b713797.voteresult = voteresult ?? undefined;
  return var_856022444b713797;
}

function private function_f3a4f38302dfda7d(activityinstance, votename, votes, voterpool, var_20b9721bf8f875ed) {
  var_730669da7e8c0fe5 = function_67f2c8fe60304942(activityinstance, votename, votes, voterpool);
  var_730669da7e8c0fe5.var_20b9721bf8f875ed = var_20b9721bf8f875ed;
  return var_730669da7e8c0fe5;
}

function private function_94e6ed80fcfa1c4d(activityinstance, votename, votes, voterpool, var_9e53a0536ce2272d) {
  var_e2a3847bf9425f25 = function_67f2c8fe60304942(activityinstance, votename, votes, voterpool);
  var_e2a3847bf9425f25.var_9e53a0536ce2272d = var_9e53a0536ce2272d;
  return var_e2a3847bf9425f25;
}

function private function_ff328507759cf54a(activityinstance, player) {
  squadmates = function_aed7f791124817ef(activityinstance, player);
  numvotes = function_73c6775bdadf91be(activityinstance, player);
  println("<dev string:x398>" + "<dev string:x3ba>" + activityinstance.type + "<dev string:x3cf>" + activityinstance.varianttag + "<dev string:x3dc>" + numvotes + "<dev string:x3e9>" + squadmates.size + "<dev string:x3f7>");
}

function private function_fd1845450f07c6c3(activityinstance, player) {
  println("<dev string:x406>" + "<dev string:x3ba>" + activityinstance.type + "<dev string:x3cf>" + activityinstance.varianttag + "<dev string:x42e>" + player.sessionsquadid + "<dev string:x437>");
}

function private function_867b77ff01ae92d8(activityinstance, player) {
  squadmates = function_aed7f791124817ef(activityinstance, player);
  numvotes = function_73c6775bdadf91be(activityinstance, player);
  println("<dev string:x453>" + "<dev string:x3ba>" + activityinstance.type + "<dev string:x3cf>" + activityinstance.varianttag + "<dev string:x3dc>" + numvotes + "<dev string:x3e9>" + squadmates.size + "<dev string:x3f7>");
}

function private function_8ebf1a679e72e668(activityinstance, player) {
  squadmates = function_aed7f791124817ef(activityinstance, player);
  numvotes = function_73c6775bdadf91be(activityinstance, player);
  println("<dev string:x48c>" + "<dev string:x3ba>" + activityinstance.type + "<dev string:x3cf>" + activityinstance.varianttag + "<dev string:x3dc>" + numvotes + "<dev string:x3e9>" + squadmates.size + "<dev string:x3f7>");
}

function function_52715f99efaf4a43() {
  var_72a41c61e0a93ba7 = namespace_b68ae985103a7a97::function_3a45e311cf4d30b7();
  devgui::function_9082edeb5db93280(var_72a41c61e0a93ba7 + "<dev string:x4c3>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4e6>", "<dev string:x507>", &function_448ed313f00336c6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x529>", "<dev string:x551>", &function_78f11c91ae3799b);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(var_72a41c61e0a93ba7 + "<dev string:x576>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5ae>", "<dev string:x5c4>", &function_31c200433c386439);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d8>", "<dev string:x507>", &function_448ed313f00336c6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x600>", "<dev string:x632>", &function_244f33a5b4230ce4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x661>", "<dev string:x693>", &function_244f36a5b423137d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6c2>", "<dev string:x6f4>", &function_244f35a5b423114a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x723>", "<dev string:x745>", &function_2d02a5b082e42f50);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x75c>", "<dev string:x77e>", &function_2d02a8b082e435e9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x795>", "<dev string:x7b7>", &function_2d02a7b082e433b6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7ce>", "<dev string:x7f5>", &function_a81d539b03801486);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x80a>", "<dev string:x832>", &function_8f2b40a9eb50e341);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(var_72a41c61e0a93ba7 + "<dev string:x848>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x87f>", "<dev string:x8b1>", &_info);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d8>", "<dev string:x507>", &function_448ed313f00336c6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8b7>", "<dev string:x8e0>", &function_e2459a14d85d8ea1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x90a>", "<dev string:x933>", &function_e2459714d85d8808);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x95d>", "<dev string:x986>", &function_e2459814d85d8a3b);
  devgui::function_77df7fe7dd273e10();
}

function private function_654efc1380781476() {
  if(isDefined(level.players)) {
    return level.players[0];
  }

  return level.player;
}

function private _info() {
  return;
}

function private function_448ed313f00336c6() {
  hostplayer = function_654efc1380781476();

  if(isPlayer(hostplayer)) {
    function_43b7c6f27fc1a1f8(hostplayer);
  }
}

function private function_e2459a14d85d8ea1() {
  player = level.players[1];

  if(isDefined(player)) {
    hostplayer = function_654efc1380781476();
    var_2faf8e06a4a3cec3 = namespace_e55955ff7520be97::function_e811448130016c90(hostplayer);
    function_df77a410e3b3636d(var_2faf8e06a4a3cec3, player);
  }
}

function private function_e2459714d85d8808() {
  player = level.players[2];

  if(isDefined(player)) {
    hostplayer = function_654efc1380781476();
    var_2faf8e06a4a3cec3 = namespace_e55955ff7520be97::function_e811448130016c90(hostplayer);
    function_df77a410e3b3636d(var_2faf8e06a4a3cec3, player);
  }
}

function private function_e2459814d85d8a3b() {
  player = level.players[3];

  if(isDefined(player)) {
    hostplayer = function_654efc1380781476();
    var_2faf8e06a4a3cec3 = namespace_e55955ff7520be97::function_e811448130016c90(hostplayer);
    function_df77a410e3b3636d(var_2faf8e06a4a3cec3, player);
  }
}

function private function_78f11c91ae3799b() {
  hostplayer = function_654efc1380781476();

  if(isPlayer(hostplayer)) {
    var_2faf8e06a4a3cec3 = namespace_e55955ff7520be97::function_e811448130016c90(hostplayer);
    function_3cc8c3a2c239c29f(var_2faf8e06a4a3cec3, hostplayer);
    iprintlnbold("<dev string:x9b0>");
  }
}

function private function_31c200433c386439() {
  function_8b82d7e240eec5c6(1);
  var_43d8c16ca819cb2a = 3;

  for(i = 0; i < var_43d8c16ca819cb2a; i++) {
    function_116eeca2e8ad5c62();
  }

  iprintlnbold("<dev string:x9e7>" + var_43d8c16ca819cb2a + "<dev string:x9ee>");
}

function private function_8b82d7e240eec5c6(force) {
  if(!isDefined(force)) {
    force = 0;
  }

  if(!force || isDefined(level.var_45a4fa50edab5201)) {
    return;
  }

  hostplayer = function_654efc1380781476();
  level.var_45a4fa50edab5201 = [];
  level.var_45a4fa50edab5201[hostplayer.team] = [];
  level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid] = spawnStruct();
  level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players = [hostplayer];
}

function private function_116eeca2e8ad5c62() {
  if(!isDefined(level.var_9a0a400c30bf0347)) {
    level.var_9a0a400c30bf0347 = 1;
  }

  hostplayer = function_654efc1380781476();
  fakeplayer = spawnStruct();
  fakeplayer.sessionsquadid = hostplayer.sessionsquadid;
  fakeplayer.team = hostplayer.team;
  fakeplayer.fakeid = level.var_9a0a400c30bf0347;
  players = level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players;
  level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players[players.size] = fakeplayer;
  level.var_9a0a400c30bf0347++;
  return fakeplayer;
}

function private function_a81d539b03801486() {
  function_8b82d7e240eec5c6();
  hostplayer = function_654efc1380781476();
  fakeplayer = function_116eeca2e8ad5c62();
  var_2faf8e06a4a3cec3 = namespace_e55955ff7520be97::function_e811448130016c90(hostplayer);
  function_b3eff06557c09621(var_2faf8e06a4a3cec3, fakeplayer);
}

function private function_293391885cbbe65e(fakesquadmemberindex) {
  if(!isDefined(level.var_45a4fa50edab5201)) {
    return;
  }

  hostplayer = function_654efc1380781476();

  if(!isDefined(hostplayer)) {
    return;
  }

  squadmember = level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players[fakesquadmemberindex];

  if(!isDefined(squadmember)) {
    return;
  }

  var_2faf8e06a4a3cec3 = namespace_e55955ff7520be97::function_e811448130016c90(hostplayer);
  function_df77a410e3b3636d(var_2faf8e06a4a3cec3, squadmember);
}

function private function_244f33a5b4230ce4() {
  function_293391885cbbe65e(1);
}

function private function_244f36a5b423137d() {
  function_293391885cbbe65e(2);
}

function private function_244f35a5b423114a() {
  function_293391885cbbe65e(3);
}

function private function_8f2b40a9eb50e341(fakesquadmemberindex) {
  if(!isDefined(level.var_45a4fa50edab5201)) {
    return;
  }

  hostplayer = function_654efc1380781476();

  if(!isDefined(hostplayer)) {
    return;
  }

  if(!isDefined(fakesquadmemberindex)) {
    fakesquadmemberindex = level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players.size - 1;
  }

  squadmember = level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players[fakesquadmemberindex];

  if(!isDefined(squadmember) || squadmember == hostplayer) {
    return;
  }

  var_2faf8e06a4a3cec3 = namespace_e55955ff7520be97::function_e811448130016c90(hostplayer);
  function_601a46ed2df2bba0(var_2faf8e06a4a3cec3, squadmember);
  players = level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players;
  level.var_45a4fa50edab5201[hostplayer.team][hostplayer.sessionsquadid].players = arrayremove(players, squadmember);
}

function private function_2d02a5b082e42f50() {
  function_8f2b40a9eb50e341(1);
}

function private function_2d02a8b082e435e9() {
  function_8f2b40a9eb50e341(2);
}

function private function_2d02a7b082e433b6() {
  function_8f2b40a9eb50e341(3);
}

# /