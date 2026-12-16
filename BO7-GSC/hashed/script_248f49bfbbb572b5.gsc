/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_248f49bfbbb572b5.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_908f1fa2b485f116;

function autoexec main() {
  callback::add(#"hash_66f9c5f6c9b09f1d", &function_e2fae79dd7381628);
  callback::add(#"hash_bd6ca3ad421766ad", &function_561412d0888d1264);
}

function private function_e2fae79dd7381628(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  var_d031b184a86d9a05 = function_34db5e86a7dfd9d2();
  player setscriptablepartstate(var_d031b184a86d9a05.scriptable_part, var_d031b184a86d9a05.var_d65574c3fc844f52, 0);
  player thread function_72a6aef55b26d9b7();
  player thread function_ffdbc003152ea0e7(var_d031b184a86d9a05.var_45657119ec010a35, var_d031b184a86d9a05.var_32a86ede978f45b5, var_d031b184a86d9a05.var_c3c765459bb7d46c);
  player notify(#"hash_66f9c5f6c9b09f1d");
}

function private function_34db5e86a7dfd9d2() {
  data = {
    #var_d65574c3fc844f52: level.var_bb86f77304f193c4.wingsuitdata.var_f5aa4014b0fe262c, #var_22b100a37be8842e: level.var_bb86f77304f193c4.wingsuitdata.var_d9b624e3ffbd5fd0, #scriptable_part: level.var_bb86f77304f193c4.wingsuitdata.scriptablepart, #var_c3c765459bb7d46c: level.var_bb86f77304f193c4.wingsuitdata.pbgpostfxbundle, #var_32a86ede978f45b5: level.var_bb86f77304f193c4.wingsuitdata.var_9393229b393bf561, #var_45657119ec010a35: level.var_bb86f77304f193c4.wingsuitdata.var_f5ccfddeed0b90f1
  };
  return data;
}

function private function_561412d0888d1264(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  var_d031b184a86d9a05 = function_34db5e86a7dfd9d2();

  if(player.var_88e8ffcc17c3cb7c) {
    pbgpostfxbundleend(player, var_d031b184a86d9a05.var_c3c765459bb7d46c);
    player.var_88e8ffcc17c3cb7c = undefined;
  }

  player setscriptablepartstate(var_d031b184a86d9a05.scriptable_part, "off", 0);

  if(player isonground() && !player.var_59d95ba89a817f5a) {
    player setscriptablepartstate(var_d031b184a86d9a05.scriptable_part, var_d031b184a86d9a05.var_22b100a37be8842e, 0);
  }

  player notify(#"hash_bd6ca3ad421766ad");
  player.var_9be15e9050f368b6 = gettime();
  curorigin = player getorigin();
  delta = distance(curorigin, player.var_21bb80b3ef1005e);
  player.var_7950b2c08c578846 += delta;
  var_837a5d335e745ed = player.var_7950b2c08c578846;

  if(!var_837a5d335e745ed || var_837a5d335e745ed <= 0) {
    return;
  }

  level callback::callback(#"hash_4551d65bc8e0606f", {
    #var_e42bba4b7b58eff: var_837a5d335e745ed, #traversaltype: #"wingsuit", #player: player
  });
  distancemeter = int(0.0254 * var_837a5d335e745ed);

  if(!distancemeter || distancemeter <= 0) {
    return;
  }

  level callback::callback(#"hash_6c71d319dc089c27", {
    #distancemeter: distancemeter, #player: player, #event: #"hash_5a10347d25f1082c"});
}

function private function_ffdbc003152ea0e7(var_45657119ec010a35, var_32a86ede978f45b5, var_c3c765459bb7d46c) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"skydive_end");
  self endon(#"last_stand_enter");
  self.var_c23d050b033745b = 0;

  while(self iswingsuitdeployed()) {
    speed = length(self getvelocity());
    speed_mph = speed * 0.056818;

    if(speed_mph >= var_45657119ec010a35 && !self.var_88e8ffcc17c3cb7c) {
      pbgpostfxbundlestart(self, var_c3c765459bb7d46c);
      self.var_88e8ffcc17c3cb7c = 1;
    } else if(speed_mph < var_32a86ede978f45b5 && self.var_88e8ffcc17c3cb7c) {
      pbgpostfxbundleend(self, var_c3c765459bb7d46c);
      self.var_88e8ffcc17c3cb7c = undefined;
    }

    waitframe();
  }
}

function private function_72a6aef55b26d9b7() {
  level endon(#"game_ended");
  self endon(#"skydive_end");
  self endon(#"last_stand_enter");
  self endon(#"death_or_disconnect");
  self.var_7950b2c08c578846 = 0;
  self.var_21bb80b3ef1005e = self getorigin();

  while(self iswingsuitdeployed()) {
    curorigin = self getorigin();
    delta = distance(curorigin, self.var_21bb80b3ef1005e);
    self.var_7950b2c08c578846 += delta;
    self.var_21bb80b3ef1005e = curorigin;
    wait 0.5;
  }
}