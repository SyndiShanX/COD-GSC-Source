/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_549039d84ee7a683.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_e7a4e93bdfe04b45;

function private autoexec __init__system__() {
  system::register(#"hash_f930152bf4af153a", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"flogger", #"create", &function_f91630ded89ad41a);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"flogger", #"hash_8cebbcca8d2f6a77", &function_eb5bbc5bb206e944);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_flogger_eng_start", "evt_ztron_hazard_flogger_eng_start");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_flogger_eng_loop", "evt_ztron_hazard_flogger_eng_loop", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_flogger_eng_stop", "evt_ztron_hazard_flogger_eng_stop");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_flogger_impact", "evt_ztron_hazard_flogger_impact");
}

function function_eb5bbc5bb206e944() {
  level.ztron.var_8b8d2de78e07aa9e = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("flogger");

  foreach(trap in traps) {
    function_f91630ded89ad41a(trap);
  }
}

function function_f91630ded89ad41a(trap, page = 0) {
  if(page) {
    level.ztron.var_8b8d2de78e07aa9e[level.ztron.var_8b8d2de78e07aa9e.size] = trap;
    return;
  }

  function_6b768bb0cd876d65(trap);
}

function function_6b768bb0cd876d65(trap, var_d8cb42de70d3ce43 = 0) {
  var_4d080f710fb8349e = utility::spawn_model("sat_zm_trap_flogger", trap.origin, trap.angles);
  var_4d080f710fb8349e.var_2195964c8e7ab55e = "flogger";
  trap.script_model = var_4d080f710fb8349e;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  trap.trigger = [];
  trap.var_d727c0db76a4d2c = 1;
  trap.minwait = 3;
  trap.maxwait = 5;
  trap.var_8c3d9355fa7cf03b = 11;

  if(isDefined(trap.script_parameters)) {
    args = strtok(trap.script_parameters, ";");

    if(args.size > 0) {
      trap.var_d727c0db76a4d2c = float(args[0]);
    }

    if(args.size > 1) {
      trap.minwait = float(args[1]);
    }

    if(args.size > 2) {
      trap.maxwait = float(args[2]);
    }

    if(args.size > 3) {
      trap.var_8c3d9355fa7cf03b = int(args[3]);
    }
  }

  trap thread function_57d96e9d431c55e8();
  return trap;
}

function private function_57d96e9d431c55e8() {
  self notify(#"hash_f6248ef53d63696c");
  self endon(#"hash_f6248ef53d63696c");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  thread function_39ec2ecdeae1bea();
  self.script_model solid();
  length = 10;
  self.triggers = [];
  triggersize = (12, 70, 12);

  for(i = 0; i < 2; i++) {
    trigger = spawn("trigger_box", self.origin, 0, triggersize, triggersize + (1, 1, 1));
    trigger.owner = self;
    trigger.isoneshot = 1;
    trigger enablelinkTo();
    trigger triggerdisable();
    self.triggers[self.triggers.size] = trigger;

    trigger thread function_785a71454d5bdf08();
  }

  tag = "tag_origin";
  self.triggers[0] linkTo(self.script_model, tag, (-100, 0, 0), (0, 0, 0));
  self.triggers[1] linkTo(self.script_model, tag, (100, 0, 0), (0, 0, 0));
  var_c3718cea45e640da = self.var_d727c0db76a4d2c;
  length /= var_c3718cea45e640da;

  while(true) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_flogger_eng_start", undefined, self.script_model);
    wait 1;

    foreach(trigger in self.triggers) {
      trigger triggerenable();
      trigger thread function_c81067b325ad27e4(self);
    }

    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_flogger_eng_loop", undefined, self.script_model);
    self.script_model rotatepitch(-360 * self.var_8c3d9355fa7cf03b, length, 0.5, 0.5);
    wait length;
    namespace_c6844df2197438db::function_7f6675ec960961b3(self.script_model);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_flogger_eng_stop", undefined, self.script_model);

    foreach(trigger in self.triggers) {
      trigger triggerdisable();
    }

    wait randomfloatrange(self.minwait, self.maxwait);
  }
}

function private function_c81067b325ad27e4(trap) {
  self notify(#"hash_a90b248cf760d9c7");
  self endon(#"hash_a90b248cf760d9c7");
  self endon(#"death", #"hash_5dc5b7f198cd1bec");
  var_7050a0443beaccd4 = 6000;

  while(isDefined(self)) {
    self waittill(#"trigger", guy);

    if(isDefined(guy)) {
      if(!isDefined(guy.var_fe7c8f5f718fd9d5)) {
        guy.var_fe7c8f5f718fd9d5 = 0;
      }

      if(guy.var_fe7c8f5f718fd9d5 < gettime()) {
        guy.var_fe7c8f5f718fd9d5 = gettime() + 500;
      }

      if(guy.var_3729e99427f12e73 || guy.ztron.boss) {
        continue;
      }

      if(isPlayer(guy) || guy vehicle::is_vehicle()) {
        guy dodamage((trap.damage ?? guy.health) + 100, guy.origin, self);
        guy playRumbleOnEntity("damage_heavy");
        continue;
      }

      if(!guy.no_ragdoll) {
        v_centroid = guy getcentroid();
        var_484a3a34fdafad8 = vectorNormalize(v_centroid - self.origin);
        var_484a3a34fdafad8 *= 512;
        var_484a3a34fdafad8 = (var_484a3a34fdafad8[0], var_484a3a34fdafad8[1], randomintrange(128, 200));
        guy thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a(var_484a3a34fdafad8, var_7050a0443beaccd4);
        continue;
      }

      guy.forceannihilate = 1;

      if(!guy.marked_for_death) {
        guy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.5, undefined, undefined, 0);
      }
    }
  }
}

function function_39ec2ecdeae1bea() {
  self notify(#"hash_a1050bcef46b02d3");
  self endon(#"hash_a1050bcef46b02d3");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");

  if(self.var_d8cb42de70d3ce43) {
    level.ztron.var_8b8d2de78e07aa9e = arrayremove(level.ztron.var_8b8d2de78e07aa9e, self);
  }

  if(isDefined(self.triggers)) {
    foreach(trigger in self.triggers) {
      trigger delete();
    }

    self.triggers = undefined;
  }

  if(isDefined(self.script_model)) {
    self.script_model delete();
    self.script_model = undefined;
  }

  self.var_d8cb42de70d3ce43 = undefined;
}

function function_785a71454d5bdf08() {
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      if(self function_b0b72d20769d0233()) {
        drawtrigger(self, (1, 0, 0), 0, 1, 0, (1, 0, 0));
      }
    }

    waitframe();
  }
}

# /