/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e39fdab579d98bd.gsc
**********************************************/

#using scripts\mp\zm\zm_player.gsc;
#using script_380ce71bf263d28b;
#using script_407972ed40797fe5;
#using script_4478f81b31480314;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_4697217bbc76d2ed;

function init() {
  level thread function_99684d3aa1a46869();
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_bgb_machine_spawn", "evt_ztron_bgb_machine_appear");

  function_ac7ee3673d6e340d();
}

function private function_99684d3aa1a46869() {
  waitframe();
  utility::registersharedfunc(#"hash_ce62f84363d95682", #"hash_aafc637a8f249873", &function_714b45076a2319e);
}

function function_5034678ef8c91a09(origin, angles) {
  var_bf4fda2b7ac99bc3 = spawnStruct();
  var_bf4fda2b7ac99bc3.angles = angles;
  var_bf4fda2b7ac99bc3.origin = origin;
  var_bf4fda2b7ac99bc3 namespace_adb04aeb7ba103ef::function_9a3e81eb8357ad32(undefined, "sat_zm_gobblegum_machine_ztron");
  return var_bf4fda2b7ac99bc3;
}

function function_a6356b4f4c66e255() {
  if(!isDefined(self)) {
    return;
  }

  if(arraycontains(level.var_e0910c7bd4aab6fc, self)) {
    level.var_e0910c7bd4aab6fc = arrayremove(level.var_e0910c7bd4aab6fc, self);
  }

  if(self.var_31b963920e4331f3) {
    if(arraycontains(level.interacts, self.var_31b963920e4331f3.interact)) {
      level.interacts = arrayremove(level.interacts, self.var_31b963920e4331f3.interact);
    }

    destroynavobstacle(self.navobstruction);
    self.var_31b963920e4331f3 freescriptable();
    self.var_31b963920e4331f3 = undefined;
  }

  self notify(#"ztron_bgb_machine_delete");
}

function private function_4538014573ae310e() {
  return true;
}

function private function_714b45076a2319e(player) {
  var_23f5dda23530d048 = undefined;
  var_c54c030e4bd2dd2e = -1;

  if(isDefined(player.bgb) && isDefined(level.bgb[player.bgb])) {
    var_c54c030e4bd2dd2e = level.bgb[player.bgb].item_index;
  }

  var_23f5dda23530d048 = gettime();

  if(self.disabled) {
    wait 0.1;
    return;
  }

  cost = 0;

  if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) && function_4538014573ae310e()) {
    self.var_63b51af02d83e713 = player;
    self.var_15d2744d244af3ed = cost;
  } else {
    return;
  }

  if(isDefined(level.var_fae6e4a3f78b3a15)) {
    player thread[[level.var_fae6e4a3f78b3a15]]();
  }

  player thread namespace_adb04aeb7ba103ef::function_d678573c9dccd089();
  player.var_71280c614e54bce2++;
  self.var_63b51af02d83e713 = player;
  self.var_539dee4c827eb058 = 1;
  self.var_8c58cdcaa8138341 = namespace_adb04aeb7ba103ef::function_7a24f6084a281eac(player);
  thread namespace_adb04aeb7ba103ef::function_71d78524ff5f16e2("open");

  if(self.var_8c58cdcaa8138341 && isDefined(self.var_af4220017118ec4b)) {
    player callback::callback("on_gobblegum_purchased", {
      #cost: cost, #name: self.var_af4220017118ec4b
    });
  }

  self waittill(#"gumball_available");
  self.var_871b76b970146df8 = 1;
}

function function_98975c6fe78877b(origin, angles = (0, 0, 0)) {
  assert(!level.ztron.var_95d8c7a469393957, "<dev string:x24>");

  if(!level.ztron.var_c4ec2f93f5481420) {
    return;
  }

  if(!isDefined(origin)) {
    if(level.ztron.slayer.var_9b6f9b0f3846ad94) {
      origin = level.ztron.slayer.var_9b6f9b0f3846ad94.var_ef7f94860a23388b.origin;
    } else {
      currentarena = level.ztron.arenas[level.ztron.currentarena];
      origin = currentarena.center.origin;
    }
  }

  assert(isDefined(origin), "<dev string:x3c>");
  var_de370f6d6927a766 = [];

  foreach(player in level.players) {
    navobstacle = createnavobstaclebybounds(player.origin, (20, 20, 100), (0, 0, 0));
    var_de370f6d6927a766[var_de370f6d6927a766.size] = navobstacle;
  }

  waitframe();
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_bgb_machine_spawn", origin);
  spawnpoint = namespace_52aba2f352ef9408::function_4693a81423b56106(origin);
  var_1170928b927102c6 = function_5034678ef8c91a09(spawnpoint, angles);
  var_1170928b927102c6 thread function_e5415cea85370f7();

  foreach(navobstacle in var_de370f6d6927a766) {
    destroynavobstacle(navobstacle);
  }

  var_1170928b927102c6.navobstruction = createnavobstaclebybounds(var_1170928b927102c6.origin, (15, 15, 100), (0, 0, 0));
  return var_1170928b927102c6;
}

function private function_e5415cea85370f7() {
  self notify(#"hash_e8234e94d933d422");
  self endon(#"hash_e8234e94d933d422");
  self endon(#"ztron_bgb_machine_delete");

  while(true) {
    foreach(player in level.players) {
      if(player.ztron.var_a4c2f70bbc713f98) {
        continue;
      }

      if(player.ztron.var_5b9eb7a0800a4844) {
        continue;
      }

      if(!player bgb::function_c0286238eba807()) {
        continue;
      }

      if(distancesquared(self.var_31b963920e4331f3.origin, player.origin) <= 6400) {
        player thread function_4efc07d870b51ebf(self);
      }
    }

    wait 0.1;
  }
}

function private function_4efc07d870b51ebf(var_1170928b927102c6) {
  self notify(#"hash_c91c15e39f6a4f9f");
  self endon(#"hash_c91c15e39f6a4f9f");
  self endon(#"disconnect");
  level endon(#"papa_intro_begin");
  level endon(#"slayer_intro_begin");
  namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(0, 0, 0);
  self.ztron.var_5b9eb7a0800a4844 = var_1170928b927102c6;
  thread function_2f6966aa48dc4be6(var_1170928b927102c6);
  thread function_2a75e193ee9ca9b5(var_1170928b927102c6);
  utility::waittill_any_ents(var_1170928b927102c6, "ztron_bgb_machine_delete", self, "ztron_bgb_machine_out_of_distance");
  self.ztron.var_5b9eb7a0800a4844 = undefined;

  if(!self.ztron.var_a4c2f70bbc713f98) {
    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
      namespace_50e888b3bf11cfc3::function_9d5a55b239f1315a(0);
      return;
    }

    namespace_50e888b3bf11cfc3::function_9d2ce447580a6290(0);
  }
}

function private function_2f6966aa48dc4be6(var_1170928b927102c6) {
  self notify(#"hash_e5d4a34134e6388b");
  self endon(#"hash_e5d4a34134e6388b");
  self endon(#"disconnect");

  while(isDefined(var_1170928b927102c6.var_31b963920e4331f3)) {
    if(distancesquared(var_1170928b927102c6.var_31b963920e4331f3.origin, self.origin) > 6400) {
      self notify(#"ztron_bgb_machine_out_of_distance");
      return;
    }

    wait 0.1;
  }
}

function private function_2a75e193ee9ca9b5(var_1170928b927102c6) {
  self notify(#"hash_d4f638ed6e6e99bf");
  self endon(#"hash_d4f638ed6e6e99bf");

  if(!isDefined(var_1170928b927102c6)) {
    if(isDefined(self)) {
      self.ztron.var_5b9eb7a0800a4844 = undefined;
    }

    return;
  }

  self endon(#"disconnect");
  var_1170928b927102c6 endon(#"ztron_bgb_machine_delete");
  level utility::waittill_any("papa_intro_begin", "slayer_intro_begin");

  if(isDefined(self)) {
    self.ztron.var_5b9eb7a0800a4844 = undefined;
  }
}

function private function_ac7ee3673d6e340d() {
  devgui::function_9082edeb5db93280("<dev string:x57>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x64>", "<dev string:x7c>", &function_98975c6fe78877b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e>", "<dev string:xae>", &function_ca59376f1844192d);
  devgui::function_77df7fe7dd273e10();
}

function function_ca59376f1844192d() {
  if(!isDefined(level.ztron.var_f8ed1f37b6e13f4c)) {
    level.ztron.var_f8ed1f37b6e13f4c = 0;
  }

  level.ztron.var_f8ed1f37b6e13f4c = !level.ztron.var_f8ed1f37b6e13f4c;
}

# /