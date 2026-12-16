/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5155c7ada2c7988a.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_a9ec2b8dd2cfd1e0;

function private autoexec __init__system__() {
  system::register(#"hash_5aa98d48e472963", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"pungi", #"create", &function_80b1e0915bf7e6c3);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"pungi", #"hash_8cebbcca8d2f6a77", &function_5eb78dd0703c9031);
  namespace_c6844df2197438db::function_4ac735395b173fe("pungi_deploy", "evt_ztron_hazard_pungi_spike_up");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pungi_spike_set", "evt_ztron_hazard_pungi_spike_set");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pungi_spike_down", "evt_ztron_hazard_pungi_spike_down");
}

function function_5eb78dd0703c9031() {
  level.ztron.var_83554ea9542796a9 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("pungi");

  foreach(trap in traps) {
    function_80b1e0915bf7e6c3(trap);
  }
}

function function_80b1e0915bf7e6c3(trap, page = 0) {
  if(page) {
    level.ztron.var_83554ea9542796a9[level.ztron.var_83554ea9542796a9.size] = trap;
    return;
  }

  function_53671a12e4f43700(trap);
}

function function_53671a12e4f43700(trap, var_d8cb42de70d3ce43 = 0) {
  trap.script_model = utility::spawn_model("sat_zm_ztron_props_pungi_sticks", trap.origin, trap.angles);
  trap.script_model notsolid();
  trap.script_model.var_2195964c8e7ab55e = "pungi";
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  trap thread function_ad4df9f51c3a563d();
  return trap;
}

function private function_427cc35a8fb04389() {
  self notify(#"hash_fd5347276ba38892");
  self endon(#"hash_fd5347276ba38892");
  self endon(#"destroy_hazard");
  radius = 50;

  while(true) {
    var_bbda65e9f1cd40b = function_955f614470e71cb2(self.origin, radius);

    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      namespace_9b1aa3bb57fcf203::drawsphere(self.origin, radius, 1, (0, 1, 0));
    }

    foreach(corpse in var_bbda65e9f1cd40b) {
      corpse thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.5);
    }

    wait 1;
  }
}

function function_ad4df9f51c3a563d() {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  thread function_7860fe1dfdfd24d3();
  self.state = 1;
  up = anglestoup(self.angles);
  var_8925a67c02267136 = up * -24;
  var_198116689d3dcf89 = up * -48;
  wait randomfloat(10);
  thread function_427cc35a8fb04389();

  while(isDefined(self.script_model)) {
    self notify(#"hash_ae87b3cbac4ea2e8");

    if(self.trigger) {
      self.trigger triggerdisable();
    }

    self.state = 1;
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pungi_spike_down", undefined, self.script_model);
    self.script_model moveTo(self.origin + var_198116689d3dcf89, 0.15);
    self.script_model waittill(#"movedone");
    self.script_model hide();
    wait 12;
    self.script_model show();
    self.state = 2;
    self.script_model moveTo(self.origin + var_8925a67c02267136, 0.15);
    self.script_model waittill(#"movedone");
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pungi_spike_set", undefined, self.script_model);
    playFXOnTag(utility::getfx("ztron_hazard_pungi_hint"), self.script_model, "tag_origin");
    wait 3;
    self.state = 3;
    thread function_10a80a6a3cc63f6c(0.15, 6);
    playFXOnTag(utility::getfx("ztron_hazard_pungi_activate"), self.script_model, "tag_origin");
    self.script_model moveTo(self.origin, 0.15);
    namespace_c6844df2197438db::function_877f67a87f79e14d("pungi_deploy", undefined, self.script_model);
    wait 6;
    stopFXOnTag(utility::getfx("ztron_hazard_pungi_hint"), self.script_model, "tag_origin");
  }
}

function function_10a80a6a3cc63f6c(movetime, lifetime) {
  self endon(#"destroy_hazard");
  self endon(#"hash_ae87b3cbac4ea2e8");
  utility::waittill_any_timeout(movetime + 0.1, "movedone");

  while(self.state === 3) {
    if(!self.trigger) {
      up = anglestoup(self.angles);
      offset = up * 12;
      triggersize = (32, 32, 32);
      self.trigger = spawn("trigger_box", self.origin + offset, 0, triggersize, triggersize);
      self.trigger.angles = self.angles;
      self.trigger.owner = self;
      continue;
    }

    thread function_4e919059bbf0fbc9(self.trigger);

    self.trigger triggerenable();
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

function function_7860fe1dfdfd24d3() {
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");

  if(self.var_d8cb42de70d3ce43) {
    arrayremove(level.ztron.var_83554ea9542796a9, self);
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

function private function_4e919059bbf0fbc9(trigger, owner) {
  level endon(#"ztron_game_is_over");
  self endon(#"hash_ae87b3cbac4ea2e8");

  while(isDefined(trigger)) {
    drawtrigger(trigger, (1, 0, 0), 0, 0, 0, (0, 1, 0));
    waitframe();
  }
}

# /