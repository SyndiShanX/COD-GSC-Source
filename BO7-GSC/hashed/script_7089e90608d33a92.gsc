/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7089e90608d33a92.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_356f861e48353864;

function private autoexec __init__system__() {
  system::register(#"hash_c9dc118f42a1587b", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"logdrop", #"create", &function_89f0d9a5a07b89db);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"logdrop", #"hash_8cebbcca8d2f6a77", &function_b50bfc7b1f496b79);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_traps_blade_lp", "zmb_traps_blade_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pungi_spike_impact", "evt_ztron_hazard_pungi_spike_impact");
}

function function_b50bfc7b1f496b79() {
  level.ztron.var_2a0ca30205a23a25 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("logdrop");

  foreach(trap in traps) {
    function_89f0d9a5a07b89db(trap);
  }
}

function function_89f0d9a5a07b89db(trap, page = 0) {
  if(page) {
    level.ztron.var_2a0ca30205a23a25[level.ztron.var_2a0ca30205a23a25.size] = trap;
    return;
  }

  function_817e27d0671e0984(trap);
}

function function_817e27d0671e0984(trap, var_d8cb42de70d3ce43 = 0) {
  trap.script_model = utility::spawn_model("sat_zm_trap_blade_fxanim", trap.origin, trap.angles);
  trap.script_model.var_2195964c8e7ab55e = "logdrop";
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  trap thread function_5aee8d16577090e9();
  return trap;
}

#using_animtree("script_model");

function function_5aee8d16577090e9() {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  thread function_35df174831788817();
  self.state = 0;
  var_5e11a894eb8bd20b = getanimlength(%sat_fxanim_zm_towers_trap_blade_01_start);
  var_fc2a54f5f7e6fe95 = getanimlength(%sat_fxanim_zm_towers_trap_blade_01_loop);
  var_8015fc4bc21e172c = getanimlength(%sat_fxanim_zm_towers_trap_blade_01_end);

  while(true) {
    if(self.trigger) {
      self.trigger hide();
    }

    self.script_model stopanimScripted();
    self.state = 0;
    wait 8 + randomint(5);
    self.script_model scriptmodelplayanim("sat_fxanim_zm_towers_trap_blade_01_start");
    self.script_model utility::waittill_any_timeout(var_5e11a894eb8bd20b, "end", "scriptedanim", "new_scripted_anim");
    self.state = 1;
    loops = randomintrange(5, 15);
    thread function_45eda3d6ac607568(loops * var_fc2a54f5f7e6fe95);

    while(loops) {
      self.script_model scriptmodelplayanim("sat_fxanim_zm_towers_trap_blade_01_loop");
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_traps_blade_lp", undefined, self.script_model);
      self.script_model utility::waittill_any_timeout(var_fc2a54f5f7e6fe95, "end", "scriptedanim", "new_scripted_anim");
      loops--;
    }

    self notify(#"hash_ae87b3cbac4ea2e8");
    self.state = 0;
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_traps_blade_lp", undefined, self.script_model);
    self.script_model scriptmodelplayanim("sat_fxanim_zm_towers_trap_blade_01_end");
    self.script_model utility::waittill_any_timeout(var_8015fc4bc21e172c, "end", "scriptedanim", "new_scripted_anim");
  }
}

function function_45eda3d6ac607568(movetime, lifetime) {
  self endon(#"destroy_hazard");
  self endon(#"hash_ae87b3cbac4ea2e8");

  while(self.state === 1) {
    if(!self.trigger) {
      self.trigger = spawn("trigger_box", self.origin + anglestoup(self.angles) * 50, undefined, (16, 32, 32), (16, 32, 32));
      self.trigger.angles = self.angles;
      self.trigger.owner = self;
      continue;
    }

    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      thread function_ea62240d39c1a11(self.trigger);
    }

    self.trigger show();
    self.trigger waittill(#"trigger", guy);

    if(isalive(guy)) {
      if(guy.var_3729e99427f12e73 || guy.ztron.boss) {
        continue;
      }

      if(guy vehicle::is_vehicle()) {
        continue;
      }

      if(!isDefined(guy.var_fc95b04081ec6fbc)) {
        guy.var_fc95b04081ec6fbc = 0;
      }

      if(guy.var_fc95b04081ec6fbc < gettime()) {
        namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pungi_spike_impact", undefined, guy);
        playFXOnTag(utility::getfx("ztron_hazard_pungi_damage"), guy, "tag_origin");
        guy.var_fc95b04081ec6fbc = gettime() + 1000;
      }

      if(isPlayer(guy)) {
        guy dodamage(guy.health + 100, guy.origin, self.trigger, self.script_model);
      } else if(!guy.marked_for_death) {
        guy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1, undefined, undefined, 0);
      }
    }

    continue;
  }
}

function function_35df174831788817() {
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");

  if(self.var_d8cb42de70d3ce43) {
    arrayremove(level.ztron.var_2a0ca30205a23a25, self);
    namespace_9b1aa3bb57fcf203::debugmsg("Deleting Pungi trap permenently at:" + self.origin);
  }

  waitframe();

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.script_model)) {
    self.script_model delete();
  }
}

function private function_ea62240d39c1a11(trigger, owner) {
  level endon(#"ztron_game_is_over");
  self endon(#"hash_ae87b3cbac4ea2e8");

  while(isDefined(trigger)) {
    drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    waitframe();
  }
}

# /