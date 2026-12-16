/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_cranked.gsc
*************************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\callbacks;
#using scripts\mp\cranked;

#namespace test_mp_gametype_cranked;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_gametype_cranked.gsc", #"test", &function_749fab9fb8e11de7, &function_d186dae8aa9c53df, &function_94a72e7164e569fc);
}

function function_d186dae8aa9c53df() {
  autotests::function_5c8c87763724c132();
  level.autotests.var_2d8db9854390eecd.var_ed68ea8f15ad393d = level.gametypebundle.var_8c1555a38733ae78;
  level.autotests.var_2d8db9854390eecd.var_f87a89a5ade902d8 = level.gametypebundle.var_1a770d7bb00956e0;
  level.autotests.var_2d8db9854390eecd.var_5dc833d2c7e5cf87 = level.gametypebundle.var_1771bb45f0bd76e8;
  level.autotests.var_2d8db9854390eecd.var_34848ba8e897199d = level.gametypebundle.var_bba4da52eaf1ff50;
  level.autotests.var_2d8db9854390eecd.var_33b564dc3a95d048 = level.gametypebundle.var_45cb4433e870ec92;
  level.autotests.var_2d8db9854390eecd.var_2c1db14395a321c2 = level.gametypebundle.var_44f713a56ca0cb5e;
  level.autotests.var_2d8db9854390eecd.var_2e432860d5dc9f4c = level.gametypebundle.var_f411bb185a8c306b;
  level.autotests.var_2d8db9854390eecd.var_c79600d30676f618 = level.matchmakingmatch;

  if(level.crankedbombtimer <= 0) {
    return false;
  }

  return level.gametypebundle.awardtiers.size > 0;
}

function function_94a72e7164e569fc() {
  function_e524f6aab45410e1();
  level.autotests.var_2d8db9854390eecd.var_ed68ea8f15ad393d = undefined;
  level.autotests.var_2d8db9854390eecd.var_f87a89a5ade902d8 = undefined;
  level.autotests.var_2d8db9854390eecd.var_5dc833d2c7e5cf87 = undefined;
  level.autotests.var_2d8db9854390eecd.var_34848ba8e897199d = undefined;
  level.autotests.var_2d8db9854390eecd.var_33b564dc3a95d048 = undefined;
  level.autotests.var_2d8db9854390eecd.var_2c1db14395a321c2 = undefined;
  level.autotests.var_2d8db9854390eecd.var_2e432860d5dc9f4c = undefined;
  level.autotests.var_2d8db9854390eecd.var_c79600d30676f618 = undefined;
}

function function_e524f6aab45410e1() {
  level.gametypebundle.var_8c1555a38733ae78 = level.autotests.var_2d8db9854390eecd.var_ed68ea8f15ad393d;
  level.gametypebundle.var_bba4da52eaf1ff50 = level.autotests.var_2d8db9854390eecd.var_34848ba8e897199d;
  level.gametypebundle.var_1a770d7bb00956e0 = level.autotests.var_2d8db9854390eecd.var_f87a89a5ade902d8;
  level.gametypebundle.var_1771bb45f0bd76e8 = level.autotests.var_2d8db9854390eecd.var_5dc833d2c7e5cf87;
  level.gametypebundle.var_45cb4433e870ec92 = level.autotests.var_2d8db9854390eecd.var_33b564dc3a95d048;
  level.gametypebundle.var_44f713a56ca0cb5e = level.autotests.var_2d8db9854390eecd.var_2c1db14395a321c2;
  level.gametypebundle.var_f411bb185a8c306b = level.autotests.var_2d8db9854390eecd.var_2e432860d5dc9f4c;
  level.matchmakingmatch = level.autotests.var_2d8db9854390eecd.var_c79600d30676f618;

  if(!level.gametypebundle.var_1a770d7bb00956e0) {
    callback::remove(#"hash_d4bbb4278ed1fcab", &cranked::oncrankedhit);
  }

  player = autotests_utility_player::get_player();
  player cranked::cleanupcrankedplayertimer();
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found", isDefined(player), "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 84);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 86);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bot kill starts cranked");
  var_e0643153a905428 = function_e7597ea06198b116(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bot kill starts cranked", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 89);
  autotests::function_6bea76bb2060a98a("Test bot kill starts cranked");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bot kill initializes cranked kills to zero");
  var_e0643153a905428 = function_40ee81bd1188eed3(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bot kill initializes cranked kills to zero", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 90);
  autotests::function_6bea76bb2060a98a("Test bot kill initializes cranked kills to zero");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bot kill initializes cranked timer");
  var_e0643153a905428 = function_cad0930b2b092b6a(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bot kill initializes cranked timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 91);
  autotests::function_6bea76bb2060a98a("Test bot kill initializes cranked timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bot kill increases cranked kills");
  var_e0643153a905428 = function_9f9b2c892f5ced80(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bot kill increases cranked kills", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 92);
  autotests::function_6bea76bb2060a98a("Test bot kill increases cranked kills");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bot kill starts cranked and fills timer");
  var_e0643153a905428 = function_188a76419ec1147c(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bot kill starts cranked and fills timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 93);
  autotests::function_6bea76bb2060a98a("Test bot kill starts cranked and fills timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bot kill increases by elim tunable");
  var_e0643153a905428 = function_b834164889384c28(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bot kill increases by elim tunable", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 94);
  autotests::function_6bea76bb2060a98a("Test bot kill increases by elim tunable");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test on cranked grants award");
  var_e0643153a905428 = function_7d092516d88dd9f9(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test on cranked grants award", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 97);
  autotests::function_6bea76bb2060a98a("Test on cranked grants award");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test remove cranked removes awards");
  var_e0643153a905428 = function_d0274c5819fb7851(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test remove cranked removes awards", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 98);
  autotests::function_6bea76bb2060a98a("Test remove cranked removes awards");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test remove cranked removes multiple awards");
  var_e0643153a905428 = function_d2a2f491d111a434(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test remove cranked removes multiple awards", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 99);
  autotests::function_6bea76bb2060a98a("Test remove cranked removes multiple awards");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bot hit increases by hit tunable");
  var_e0643153a905428 = function_247c0e43f74d9e6f(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bot hit increases by hit tunable", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 102);
  autotests::function_6bea76bb2060a98a("Test bot hit increases by hit tunable");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test on zone entry starts cranked");
  var_e0643153a905428 = function_43a8a0931d4346be(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test on zone entry starts cranked", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 105);
  autotests::function_6bea76bb2060a98a("Test on zone entry starts cranked");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test on zone entry grants assist if cranked");
  var_e0643153a905428 = function_18e8f304ee56994b(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test on zone entry grants assist if cranked", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 106);
  autotests::function_6bea76bb2060a98a("Test on zone entry grants assist if cranked");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test on zone entry pauses cranked timer");
  var_e0643153a905428 = function_e1edf9e7c4ddd48(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test on zone entry pauses cranked timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 107);
  autotests::function_6bea76bb2060a98a("Test on zone entry pauses cranked timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test on zone exit unpauses cranked timer");
  var_e0643153a905428 = function_b9c9470baddadead(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test on zone exit unpauses cranked timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 108);
  autotests::function_6bea76bb2060a98a("Test on zone exit unpauses cranked timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test on zone moved unpauses cranked timer");
  var_e0643153a905428 = function_25c9ba6fbd12de90(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test on zone moved unpauses cranked timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 109);
  autotests::function_6bea76bb2060a98a("Test on zone moved unpauses cranked timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test friendly dog tag pickup starts cranked");
  var_e0643153a905428 = function_87d94a4896c4406c(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test friendly dog tag pickup starts cranked", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 112);
  autotests::function_6bea76bb2060a98a("Test friendly dog tag pickup starts cranked");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test friendly dog tag pickup increases timer");
  var_e0643153a905428 = function_9ae50b69a823b06e(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test friendly dog tag pickup increases timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 113);
  autotests::function_6bea76bb2060a98a("Test friendly dog tag pickup increases timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test enemy dog tag pickup starts cranked");
  var_e0643153a905428 = function_ff4e150e9432eb21(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test enemy dog tag pickup starts cranked", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 114);
  autotests::function_6bea76bb2060a98a("Test enemy dog tag pickup starts cranked");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test enemy dog tag pickup increases timer");
  var_e0643153a905428 = function_207f49d0f13427d3(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test enemy dog tag pickup increases timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 115);
  autotests::function_6bea76bb2060a98a("Test enemy dog tag pickup increases timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test grind tag pickup starts cranked");
  var_e0643153a905428 = function_f7adcad7ece734e(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test grind tag pickup starts cranked", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 118);
  autotests::function_6bea76bb2060a98a("Test grind tag pickup starts cranked");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test grind tag pickup increases timer");
  var_e0643153a905428 = function_c35d0637670246f8(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test grind tag pickup increases timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 119);
  autotests::function_6bea76bb2060a98a("Test grind tag pickup increases timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test grind tag dropoff increases timer");
  var_e0643153a905428 = function_97412f2660224724(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test grind tag dropoff increases timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 120);
  autotests::function_6bea76bb2060a98a("Test grind tag dropoff increases timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test score override when agent scores");
  var_e0643153a905428 = function_a229dfbf61dfdf82(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test score override when agent scores", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 123);
  autotests::function_6bea76bb2060a98a("Test score override when agent scores");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test score override disabled when agent scores");
  var_e0643153a905428 = function_1c91c4e6966e7409(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test score override disabled when agent scores", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 124);
  autotests::function_6bea76bb2060a98a("Test score override disabled when agent scores");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test score override when agent death");
  var_e0643153a905428 = function_87cec2882baa5809(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test score override when agent death", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 125);
  autotests::function_6bea76bb2060a98a("Test score override when agent death");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test score override disabled when agent death");
  var_e0643153a905428 = function_a84051d0dc83ad20(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test score override disabled when agent death", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 126);
  autotests::function_6bea76bb2060a98a("Test score override disabled when agent death");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bomb interact starts cranked");
  var_e0643153a905428 = function_40ae8d2f00aea7f3(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bomb interact starts cranked", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 129);
  autotests::function_6bea76bb2060a98a("Test bomb interact starts cranked");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bomb interact fills timer");
  var_e0643153a905428 = function_23635151ed95b77(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bomb interact fills timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 130);
  autotests::function_6bea76bb2060a98a("Test bomb interact fills timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bomb interact pauses timer");
  var_e0643153a905428 = function_5de7f2896b58eaae(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bomb interact pauses timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 131);
  autotests::function_6bea76bb2060a98a("Test bomb interact pauses timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bomb interact end unpauses timer");
  var_e0643153a905428 = function_57bfd0a37778159b(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bomb interact end unpauses timer", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 132);
  autotests::function_6bea76bb2060a98a("Test bomb interact end unpauses timer");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test bomb interact success grants all awards");
  var_e0643153a905428 = function_702ff6a5fdc50fff(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test bomb interact success grants all awards", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 133);
  autotests::function_6bea76bb2060a98a("Test bomb interact success grants all awards");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_e7597ea06198b116(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player not cranked before kill?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 140);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_9e40e78b823d078e(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player cranked after kill?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 144);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_40ee81bd1188eed3(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player has no cranked kills before kill?", player.var_85e9da50dccf58d, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 151);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_9e40e78b823d078e(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has cranked kills after kill?", player.var_85e9da50dccf58d == 0, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 155);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_9f9b2c892f5ced80(player) {
  function_9e40e78b823d078e(player);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player has no cranked kills before kill?", player.var_85e9da50dccf58d, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 164);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_72f86eb3c61b728d(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has cranked kills after kill?", player.var_85e9da50dccf58d, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 168);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_7d092516d88dd9f9(player) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("gametype bundle has awardTiers specified?", level.gametypebundle.awardtiers[0], "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 175);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[0], 0);
  function_9e40e78b823d078e(player);
  player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[0]);
  function_e524f6aab45410e1();
}

function private function_cad0930b2b092b6a(player) {
  function_bb9724c11a0c2578();
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player does not have timer before cranked?", player.cranked_end_time, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 190);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_9e40e78b823d078e(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has timer after kill?", player.cranked_end_time, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 194);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_188a76419ec1147c(player) {
  function_bb9724c11a0c2578();
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player does not have timer before cranked?", player.cranked_end_time, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 203);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_9e40e78b823d078e(player);
  var_3faf09058db1dbf6 = gettime();
  var_d698393a42519b2c = function_42170b112892822d(#"full") * 1000;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has correct timer after kill?", player.cranked_end_time == var_3faf09058db1dbf6 + var_d698393a42519b2c, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 210);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_b834164889384c28(player) {
  function_17d4190b273dae57();
  function_9e40e78b823d078e(player);
  var_a0981dfd4eca6cd9 = player.cranked_end_time;
  function_72f86eb3c61b728d(player);
  var_8280ed7eff22cc08 = player.cranked_end_time;
  function_ae516131ffc86172(var_8280ed7eff22cc08, var_a0981dfd4eca6cd9, #"kill");
  function_e524f6aab45410e1();
}

function private function_d0274c5819fb7851(player) {
  function_9e40e78b823d078e(player);
  var_fc5d733c422ed514 = player.var_85e9da50dccf58d;
  player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[var_fc5d733c422ed514]);
  player cranked::cleanupcrankedplayertimer();
  player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[var_fc5d733c422ed514], 0);
  function_e524f6aab45410e1();
}

function private function_d2a2f491d111a434(player) {
  function_9e40e78b823d078e(player);
  function_72f86eb3c61b728d(player);
  function_72f86eb3c61b728d(player);
  function_72f86eb3c61b728d(player);
  function_72f86eb3c61b728d(player);
  function_72f86eb3c61b728d(player);
  var_fc5d733c422ed514 = player.var_85e9da50dccf58d;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Is award tier greater than zero?", var_fc5d733c422ed514 > 0, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 259);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  while(var_fc5d733c422ed514 >= 0) {
    player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[var_fc5d733c422ed514]);
    var_fc5d733c422ed514--;
  }

  var_fc5d733c422ed514 = player.var_85e9da50dccf58d;
  player cranked::cleanupcrankedplayertimer();

  while(var_fc5d733c422ed514 >= 0) {
    player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[var_fc5d733c422ed514], 0);
    var_fc5d733c422ed514--;
  }

  function_e524f6aab45410e1();
}

function private function_247c0e43f74d9e6f(player) {
  function_68e9e872a42911c1();
  function_9e40e78b823d078e(player);
  var_e4d5f6728ce1a3ea = player.cranked_end_time;
  function_65af9d86da36c30d(player);
  var_a2badfcc4401eaed = player.cranked_end_time;
  function_ae516131ffc86172(var_a2badfcc4401eaed, var_e4d5f6728ce1a3ea, #"hit");
  function_e524f6aab45410e1();
}

function private function_43a8a0931d4346be(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player not cranked before zone entry?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 299);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_b160b02ce59474eb(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player cranked after zone entry?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 303);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_18e8f304ee56994b(player) {
  level.gametypebundle.var_bba4da52eaf1ff50 = 0.5;
  function_9e40e78b823d078e(player);
  var_151ea13df2d5f56c = player.cranked_end_time;
  function_b160b02ce59474eb(player);
  var_ae21d20c2a48f26d = player.cranked_end_time;
  function_ae516131ffc86172(var_ae21d20c2a48f26d, var_151ea13df2d5f56c, #"assist");
  function_e524f6aab45410e1();
}

function private function_e1edf9e7c4ddd48(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Timer not paused before zone entry?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 327);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_b160b02ce59474eb(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Timer not paused after zone entry?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 331);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_b9c9470baddadead(player) {
  function_b160b02ce59474eb(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Timer is paused after zone entry?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 340);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_a8b8b4299fb3149d(player);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Timer is unpaused after zone exit?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 344);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_25c9ba6fbd12de90(player) {
  function_b160b02ce59474eb(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Timer is paused after zone entry?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 353);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level notify(#"zone_moved");
  waitframe();
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Timer is unpaused after zone moved?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 359);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_87d94a4896c4406c(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player not cranked before friendly dog tag pickup?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 366);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_4862cf17037cc9f6(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player cranked after friendly dog tag pickup?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 370);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_9ae50b69a823b06e(player) {
  level.gametypebundle.var_45cb4433e870ec92 = 0.5;
  function_9e40e78b823d078e(player);
  var_65681db39433ce25 = player.cranked_end_time;
  function_4862cf17037cc9f6(player);
  var_309d69bda12dcd84 = player.cranked_end_time;
  function_ae516131ffc86172(var_309d69bda12dcd84, var_65681db39433ce25, #"friendly_tag");
  function_e524f6aab45410e1();
}

function private function_ff4e150e9432eb21(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player not cranked before enemy dog tag pickup?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 394);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_b1a77262017e5857(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player cranked after enemy dog tag pickup?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 398);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_207f49d0f13427d3(player) {
  function_17d4190b273dae57();
  function_9e40e78b823d078e(player);
  var_65681db39433ce25 = player.cranked_end_time;
  function_b1a77262017e5857(player);
  var_309d69bda12dcd84 = player.cranked_end_time;
  function_ae516131ffc86172(var_309d69bda12dcd84, var_65681db39433ce25, #"kill");
  function_e524f6aab45410e1();
}

function private function_f7adcad7ece734e(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player not cranked before grind tag pickup?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 422);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_62a17920130c60b0(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player cranked after grind tag pickup?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 426);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_c35d0637670246f8(player) {
  function_17d4190b273dae57();
  function_9e40e78b823d078e(player);
  var_65681db39433ce25 = player.cranked_end_time;
  function_62a17920130c60b0(player);
  var_309d69bda12dcd84 = player.cranked_end_time;
  function_ae516131ffc86172(var_309d69bda12dcd84, var_65681db39433ce25, #"kill");
  function_e524f6aab45410e1();
}

function private function_97412f2660224724(player) {
  function_17d4190b273dae57();
  function_9e40e78b823d078e(player);
  var_78c64e88c14eda11 = player.cranked_end_time;
  function_7e0e9d0a4c08e116(player);
  var_d817c234346ae78a = player.cranked_end_time;
  function_ae516131ffc86172(var_d817c234346ae78a, var_78c64e88c14eda11, #"kill");
  function_e524f6aab45410e1();
}

function private function_a229dfbf61dfdf82(player) {
  function_ee2d5a311081405f();
  function_9e40e78b823d078e(player);
  victim = function_dd80541d95cac407(player);
  score = function_f2a49b7fa22d3af9(1, player, victim);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Correct score?", score == 1 + level.gametypebundle.var_f411bb185a8c306b, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 475);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_1c91c4e6966e7409(player) {
  level.gametypebundle.var_44f713a56ca0cb5e = 0;
  function_9e40e78b823d078e(player);
  victim = function_dd80541d95cac407(player);
  score = function_92f040dcf6900eae(1, player, victim);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Correct score?", score == 1, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 490);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_87cec2882baa5809(player) {
  function_ee2d5a311081405f();
  function_9e40e78b823d078e(player);
  victim = function_dd80541d95cac407(player);
  score = function_92f040dcf6900eae(1, player, victim);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Correct score?", score == 1 + level.gametypebundle.var_f411bb185a8c306b, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 505);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_a84051d0dc83ad20(player) {
  level.gametypebundle.var_44f713a56ca0cb5e = 0;
  function_9e40e78b823d078e(player);
  victim = function_dd80541d95cac407(player);
  score = function_92f040dcf6900eae(1, player, victim);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Correct score?", score == 1, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 520);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_40ae8d2f00aea7f3(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player not cranked before bomb interact?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 527);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_d44ee68cfca34af9(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player cranked after bomb interact?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 531);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_23635151ed95b77(player) {
  function_9e40e78b823d078e(player);
  var_9a50947456e0f5af = player.cranked_end_time;
  function_d44ee68cfca34af9(player);
  var_aa58e70d5712014e = player.cranked_end_time;
  function_ae516131ffc86172(var_aa58e70d5712014e, var_9a50947456e0f5af, #"kill");
  function_e524f6aab45410e1();
}

function private function_5de7f2896b58eaae(player) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Timer not paused before bomb interact?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 553);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_d44ee68cfca34af9(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Timer not paused after bomb interact?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 557);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_57bfd0a37778159b(player) {
  function_d44ee68cfca34af9(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Timer not paused after bomb interact?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 566);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_71205a77ecb58a3f(player);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Timer not paused before bomb interact?", player.var_809ce60fdffd0fab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 570);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e524f6aab45410e1();
}

function private function_702ff6a5fdc50fff(player) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("gametype bundle has awardTiers specified?", level.gametypebundle.awardtiers[0], "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 577);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_d44ee68cfca34af9(player);
  player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[1], 0);
  function_71205a77ecb58a3f(player);

  for(i = 0; i < level.gametypebundle.awardtiers.size; i++) {
    player function_fbda2195f7d243b9(level.gametypebundle.awardtiers[i]);
  }

  function_e524f6aab45410e1();
}

function private function_dd80541d95cac407(player) {
  var_ffa3bce748a60c64 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  return namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, var_ffa3bce748a60c64);
}

function private function_65af9d86da36c30d(player) {
  bot = function_dd80541d95cac407(player);
  bot.attackers = [player];
  callback::callback(#"hash_d4bbb4278ed1fcab", {
    #attacker: player, #victim: bot
  });
}

function private function_72f86eb3c61b728d(player) {
  bot = function_dd80541d95cac407(player);
  bot.attackers = [player];
  callback::callback(#"hash_71281d183072c5e8", {
    #attacker: player, #victim: bot
  });
}

function private function_9e40e78b823d078e(player) {
  function_72f86eb3c61b728d(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player cranked after kill?", player.cranked, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 619);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_b160b02ce59474eb(player) {
  var_197cc19c729816f3 = {};
  callback::callback(#"hash_af5376dd4fc03b8f", {
    #zone: var_197cc19c729816f3, #var_a39190ea1b187bd9: player
  });
}

function private function_a8b8b4299fb3149d(player) {
  callback::callback(#"hash_dcaaf3c8d874eeab", {
    #var_dc957d5b5ea6ee83: player
  });
}

function private function_b1a77262017e5857(player) {
  var_3514b845e2bc0386 = {};
  var_3514b845e2bc0386.attackers = [];
  level[[level.var_5e3de022ab7dace1]](player, var_3514b845e2bc0386);
}

function private function_4862cf17037cc9f6(player) {
  player[[level.var_199ea879c219d932]]();
}

function private function_62a17920130c60b0(player) {
  player[[level.var_1d4d11b58cd611a0]]();
}

function private function_7e0e9d0a4c08e116(player) {
  player[[level.var_feb5ffcd580afd63]]();
}

function private function_f2a49b7fa22d3af9(score, player, bot) {
  return player[[level.var_1fccdf402d0756ac]](score, bot);
}

function private function_92f040dcf6900eae(score, player, bot) {
  return player[[level.var_2d8ab98961edff5f]](score, bot, 0, undefined);
}

function private function_d44ee68cfca34af9(player) {
  var_be66aad12d699ee5 = {};
  level callback::callback(#"hash_90e8659b0b441f02", {
    #bombplanted: var_be66aad12d699ee5, #player: player
  });
}

function private function_71205a77ecb58a3f(player, success = 1) {
  level callback::callback(#"hash_f1f1c4c5d121b7df", {
    #success: success, #player: player
  });
}

function private function_42170b112892822d(var_d203aaed116116ae) {
  switch (var_d203aaed116116ae) {
    case #"hit":
      return int(level.gametypebundle.var_1771bb45f0bd76e8 * level.gametypebundle.var_dd5874ef33b5421a);
    case #"kill":
      return int(level.gametypebundle.var_8c1555a38733ae78 * level.gametypebundle.var_dd5874ef33b5421a);
    case #"assist":
      return int(level.crankedbombtimer * level.gametypebundle.var_dd5874ef33b5421a * level.gametypebundle.var_bba4da52eaf1ff50);
    case #"friendly_tag":
      return int(level.crankedbombtimer * level.gametypebundle.var_dd5874ef33b5421a * level.gametypebundle.var_45cb4433e870ec92);
    case #"full":
    default:
      return int(level.crankedbombtimer * level.gametypebundle.var_dd5874ef33b5421a);
  }
}

function private function_ae516131ffc86172(var_a913b4b5a402612f, var_9bd278b59ac0d0e0, var_d203aaed116116ae) {
  var_d698393a42519b2c = function_42170b112892822d(var_d203aaed116116ae);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has correct timer after increase event?", function_b25817cae82671d3((var_a913b4b5a402612f - var_9bd278b59ac0d0e0) * 0.001) == var_d698393a42519b2c, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 700);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_fbda2195f7d243b9(var_fc5d733c422ed514, var_feed8c43a988e985 = 1) {
  if(!var_fc5d733c422ed514) {
    return;
  }

  foreach(tier in var_fc5d733c422ed514.var_9bc5fa0f0aa30f45) {
    switch (tier.awardtype) {
      case #"movespeed":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Is move speed award active (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_2d0e74f429afe5a0["awardTier_superSpeed"] : !self.var_2d0e74f429afe5a0["awardTier_superSpeed"], "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 715);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"perk":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has perk (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? arraycontains(self.var_14069be3be1a38be, tier.award) : !self.var_14069be3be1a38be || !arraycontains(self.var_14069be3be1a38be, tier.award), "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 718);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"hash_8e03401d34e9afc3":
        var_99e6c80c7f1f9eda = self.values["field_upgrade_recharge_mult"][#"hash_cc76deea07192667"];
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has recharge mult (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? var_99e6c80c7f1f9eda : !var_99e6c80c7f1f9eda, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 722);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"explosionupgrade":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has large explosion (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_69961061b3c77c74 : !self.var_69961061b3c77c74, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 725);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"hash_9dde49d9ed7c681a":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has melee damage increase (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_1204652ea34834f5 : !self.var_1204652ea34834f5, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 728);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"headshotdamage":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player headshot damage (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_d222e580804b1a07 : !self.var_d222e580804b1a07, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 731);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"hash_2190015c8a8134fd":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player upgraded health (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_9344a898a306ef7e : !self.var_9344a898a306ef7e, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 734);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"bonus":
      case #"streak":
        switch (tier.award) {
          case #"hash_148304198d02afc0":
            var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player harp active (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_f05cfcce888230bd : !self.var_f05cfcce888230bd, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 741);

            if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
              if(autotests::function_561cb32cd7469145()) {
                return;
              }

              autotests::function_fd908a9139754710(var_63a718d91714219d);
            }

            break;
          case #"hash_5f054fa72e77b8dd":
            var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player double jump enabled (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? getDvar(@ "hash_b9e0a0a687cd9e51", 0) : !getDvar(@ "hash_b9e0a0a687cd9e51", 0), "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 744);

            if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
              if(autotests::function_561cb32cd7469145()) {
                return;
              }

              autotests::function_fd908a9139754710(var_63a718d91714219d);
            }

            break;
          case #"hash_c2c5f76f15752ab6":
            var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player double objective points (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_208c55191cf6f7ab : !self.var_208c55191cf6f7ab, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 747);

            if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
              if(autotests::function_561cb32cd7469145()) {
                return;
              }

              autotests::function_fd908a9139754710(var_63a718d91714219d);
            }

            break;
          case #"hash_c6cc2bcd30793645":
            var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player double score (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.point_scalar : !self.point_scalar, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 750);

            if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
              if(autotests::function_561cb32cd7469145()) {
                return;
              }

              autotests::function_fd908a9139754710(var_63a718d91714219d);
            }

            break;
          case #"hash_fa6f637d8391884":
            var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player equip refresh on kill (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_97fdb3fabafcbe7b : !self.var_97fdb3fabafcbe7b, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 753);

            if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
              if(autotests::function_561cb32cd7469145()) {
                return;
              }

              autotests::function_fd908a9139754710(var_63a718d91714219d);
            }

            break;
          default:
            var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player bonus is not accounted for?", 0, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 756);

            if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
              if(autotests::function_561cb32cd7469145()) {
                return;
              }

              autotests::function_fd908a9139754710(var_63a718d91714219d);
            }

            break;
        }

        break;
      case #"scoremultiplier":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player score mult (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.point_scalar : !self.point_scalar, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 761);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      case #"hash_a916ca8427ae4624":
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player headshot mult (" + var_feed8c43a988e985 + ")?", var_feed8c43a988e985 ? self.var_4be23eb8a4efd9a : !self.var_4be23eb8a4efd9a, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 764);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
      default:
        var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player award is not accounted for?", 0, "scripts/autotests/mp/test_mp_gametype_cranked.gsc", 767);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        break;
    }
  }
}

function private function_68e9e872a42911c1() {
  level.gametypebundle.var_1a770d7bb00956e0 = 1;
  level.gametypebundle.var_1771bb45f0bd76e8 = 10;

  if(!callback::exists(#"hash_d4bbb4278ed1fcab", &cranked::oncrankedhit)) {
    callback::add(#"hash_d4bbb4278ed1fcab", &cranked::oncrankedhit);
  }
}

function private function_17d4190b273dae57() {
  level.gametypebundle.var_8c1555a38733ae78 = 10;
}

function private function_ee2d5a311081405f() {
  level.matchmakingmatch = 1;
  level.gametypebundle.var_44f713a56ca0cb5e = 1;
  level.gametypebundle.var_f411bb185a8c306b = 5;
}

function private function_bb9724c11a0c2578() {
  level.gametypebundle.var_8c1555a38733ae78 = level.crankedbombtimer;
}