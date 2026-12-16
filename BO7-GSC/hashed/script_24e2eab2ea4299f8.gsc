/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24e2eab2ea4299f8.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vehicle_attack.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_8d5437a1322ea775;

function private autoexec __init__system__() {
  system::register("idle_eyes", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("idle_eyes", "time", 30, &enable, &disable, undefined);
  bgb::function_dbfbba0189f602fa("idle_eyes", 1);
  utility::registersharedfunc(#"bgb", #"hash_f48f602e45cbde7f", &function_5933d813eed82780);
  callback::add("on_agent_spawned", &on_ai_spawn);
  scene::function_85b13b837056bc8b(&function_231f32d6ac0137ed);
  scene::function_53de0775d8452750(&function_216e9d32999e2894);
}

function enable() {
  self endon(#"disconnect");

  if(!bgb::function_b87991eaf97e2279("idle_eyes")) {
    pbgpostfxbundlestart(#"all", %"cer_zm_gobblegum_idle_eyes");
  }

  a_ai = getaiarray();

  foreach(ai in a_ai) {
    if(ai.var_a8fa61d92872fc74 || isDefined(ai.var_3b1538350890a758)) {
      continue;
    }

    if(ai namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
      ai namespace_20f61628c2a5aebc::function_b6b04d95c27e889b(0);
      ai namespace_20f61628c2a5aebc::function_22391ae9d7a28a94(1);
      ai thread function_c9a6a0f1c5c5bf82();
      continue;
    }

    var_8ed7a8f36baa0b59 = spawnStruct();
    var_8ed7a8f36baa0b59.origin = ai.origin;
    var_8ed7a8f36baa0b59.angles = ai.angles;
    ai.var_3b1538350890a758 = ai zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_8ed7a8f36baa0b59, 4);
  }

  var_fc121eccdc6a11a5 = utility::get_alive_players();

  foreach(player in var_fc121eccdc6a11a5) {
    player playlocalsound(#"hash_42569f8444957b19");

    if(!isDefined(player.var_c7f27bb76041efea)) {
      player.var_c7f27bb76041efea = spawn("script_origin", self.origin);
      player.var_c7f27bb76041efea.targetname = "bgb_idle_eyes";
      player.var_c7f27bb76041efea showonlytoplayer(self);
      player.var_c7f27bb76041efea linkTo(self);
      player.var_c7f27bb76041efea playLoopSound(#"hash_36d20a3eb754d3f9");
    }
  }

  level thread function_a6e295a59173d637(self);
}

function disable() {
  self notify(#"hash_3ef5c470162991fa");
  deactivate();
}

function function_a6e295a59173d637(var_d6458b2568a03fdd) {
  level endon(#"hash_ef5b314788ab5239");
  var_d6458b2568a03fdd endon(#"hash_3ef5c470162991fa");
  var_d6458b2568a03fdd waittill(#"disconnect");
  deactivate();
}

function deactivate() {
  foreach(player in level.players) {
    player playlocalsound(#"hash_edc6b2e080586688");

    if(isDefined(player.var_c7f27bb76041efea)) {
      player.var_c7f27bb76041efea delete();
      player.var_c7f27bb76041efea = undefined;
    }
  }

  if(bgb::function_e46a4ef6b724b555("idle_eyes")) {
    return;
  }

  pbgpostfxbundleend(#"all", %"cer_zm_gobblegum_idle_eyes");
  a_ai = getaiarray();

  foreach(ai in a_ai) {
    if(!ai.var_3b1538350890a758) {
      continue;
    }

    if(ai namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
      ai namespace_20f61628c2a5aebc::function_b6b04d95c27e889b(1);
      ai namespace_20f61628c2a5aebc::function_22391ae9d7a28a94(0);
      continue;
    }

    ai zombie_attractor_manager::function_dcfb4c31f1d97cd2(ai.var_3b1538350890a758);
    ai.var_3b1538350890a758 = undefined;
  }

  level notify(#"hash_ef5b314788ab5239");
}

function private on_ai_spawn(params) {
  ent = params.agent;

  if(!ent.var_a8fa61d92872fc74) {
    foreach(e_player in level.players) {
      if(e_player bgb::is_enabled("idle_eyes")) {
        ent utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");

        if(!e_player bgb::is_enabled("idle_eyes")) {
          return;
        }

        if(ent.var_a8fa61d92872fc74) {
          continue;
        }

        var_8ed7a8f36baa0b59 = spawnStruct();
        var_8ed7a8f36baa0b59.origin = ent.origin;
        var_8ed7a8f36baa0b59.angles = ent.angles;
        ent.var_3b1538350890a758 = ent zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_8ed7a8f36baa0b59, 4);
        return;
      }
    }
  }
}

function function_231f32d6ac0137ed() {
  pbgpostfxbundlekill(#"all", %"cer_zm_gobblegum_idle_eyes");
}

function function_216e9d32999e2894() {
  foreach(player in level.players) {
    if(player bgb::is_enabled("idle_eyes")) {
      pbgpostfxbundlestart(#"all", %"cer_zm_gobblegum_idle_eyes");
      return;
    }
  }
}

function private function_c9a6a0f1c5c5bf82() {
  self endon(#"death");
  level endon(#"hash_ef5b314788ab5239");
  self waittill(#"vehicle_attack_end");
  var_8ed7a8f36baa0b59 = spawnStruct();
  var_8ed7a8f36baa0b59.origin = self.origin;
  var_8ed7a8f36baa0b59.angles = self.angles;
  self.var_3b1538350890a758 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_8ed7a8f36baa0b59, 4);
}

function function_5933d813eed82780(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    var_8ed7a8f36baa0b59 = {
      #angles: self.angles, #origin: self.origin
    };
    self.var_3b1538350890a758 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_8ed7a8f36baa0b59, 4);
    return;
  }

  if(isDefined(self.var_3b1538350890a758)) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_3b1538350890a758);
    self.var_3b1538350890a758 = undefined;
  }
}