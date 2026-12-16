/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58412cc584bb4213.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_4bda2887133143de;
#using script_678806a161fee2b3;
#using script_71717c2382b8911e;
#using script_9d7b1b99a878301;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_791b8fb7dc4f4007;

function private autoexec __init__system__() {
  system::register(#"hash_bc5541e4760f4f42", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"moving_laser", #"create", &function_9965d8dd3de14c53);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"moving_laser", #"hash_8cebbcca8d2f6a77", &function_ad2761b25ee2ea80);
}

function function_ad2761b25ee2ea80() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("moving_laser");

  foreach(hazard in var_20eee2a5921c6537) {
    function_9965d8dd3de14c53(hazard);
  }
}

function function_9965d8dd3de14c53(trap, var_d8cb42de70d3ce43) {
  trap.var_f024299ab90c2c36 = 0;
  trap function_830d3f6222618dd8();
  trap function_374025a1c7df07ef();
  trap thread namespace_7164796b1424405f::function_ab7a138d5123d51e(trap.var_3f497c75a85b6183);
  trap thread function_55cdcb1cfc634b55(trap.trigger);
  trap thread namespace_a719593e8a82de70::function_5acdf668c0f45cbd(trap.beam);
  trap thread function_9245ac097f4f05a7();

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    trap thread namespace_a719593e8a82de70::drawtrigger(trap.trigger);
  }
}

function function_830d3f6222618dd8(trap) {
  namespace_7164796b1424405f::function_1e2210d0aea2cda9(self);
  var_cd3237099efebe4c = strtok(self.script_label, ";");
  self.length = isDefined(var_cd3237099efebe4c[2]) ? int(var_cd3237099efebe4c[2]) : 128;
  self.var_da9e7b5d8108f874 = anglesToForward(self.angles ?? (0, 0, 0));
}

function function_374025a1c7df07ef() {
  if(!isDefined(self.var_3f497c75a85b6183)) {
    self.var_3f497c75a85b6183 = utility::function_1808878d1c511ce8(self.origin, self.angles);
  }

  if(!isDefined(self.var_7ed5fbd3d5fbdf39)) {
    self.var_7ed5fbd3d5fbdf39 = utility::function_1808878d1c511ce8(self.origin, (0, 0, 0));
    self.var_7ed5fbd3d5fbdf39 enablelinkTo();
    self.var_7ed5fbd3d5fbdf39 linkTo(self.var_3f497c75a85b6183);
  }

  if(!isDefined(self.var_7ed5f8d3d5fbd8a0)) {
    endpoint = vectorNormalize(self.var_da9e7b5d8108f874) * self.length + self.origin;
    self.var_7ed5f8d3d5fbd8a0 = utility::function_1808878d1c511ce8(endpoint, (0, 0, 0));
    self.var_7ed5f8d3d5fbd8a0 enablelinkTo();
    self.var_7ed5f8d3d5fbd8a0 linkTo(self.var_3f497c75a85b6183);
  }

  if(!isDefined(self.beam)) {
    self.beam = playfxontagsbetweenclients(utility::getfx("ztron_hazard_laser_trap"), self.var_7ed5fbd3d5fbdf39, "tag_origin", self.var_7ed5f8d3d5fbd8a0, "tag_origin");
  }

  if(!isDefined(self.trigger)) {
    size = (distance(self.var_7ed5fbd3d5fbdf39.origin, self.var_7ed5f8d3d5fbd8a0.origin) / 2, 4, 4);
    centerorigin = (self.var_7ed5f8d3d5fbd8a0.origin - self.var_7ed5fbd3d5fbdf39.origin) / 2 + self.var_7ed5fbd3d5fbdf39.origin;
    trigger = spawn("trigger_box", centerorigin, 0, size, size);
    trigger.angles = vectortoangles(self.var_7ed5f8d3d5fbd8a0.origin - self.var_7ed5fbd3d5fbdf39.origin);
    self.trigger = trigger;
    trigger.owner = self;
    self.trigger enablelinkTo();
    self.trigger linkTo(self.var_3f497c75a85b6183);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_laser_trap_active_lp", undefined, self.trigger);
  }
}

function function_9245ac097f4f05a7() {
  self notify(#"hash_3754dbb4dc991c4d");
  self endon(#"hash_3754dbb4dc991c4d");
  level endon(#"ztron_game_is_over");
  self waittill(#"destroy_hazard");

  if(isDefined(self.var_7ed5fbd3d5fbdf39)) {
    self.var_7ed5fbd3d5fbdf39 delete();
    self.var_7ed5fbd3d5fbdf39 = undefined;
  }

  if(isDefined(self.var_7ed5f8d3d5fbd8a0)) {
    self.var_7ed5f8d3d5fbd8a0 delete();
    self.var_7ed5f8d3d5fbd8a0 = undefined;
  }

  if(isDefined(self.trigger)) {
    namespace_c6844df2197438db::function_7f6675ec960961b3(self.trigger);
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.beam)) {
    self.beam delete();
    self.beam = undefined;
  }

  if(isDefined(self.var_3f497c75a85b6183)) {
    self.var_3f497c75a85b6183 delete();
    self.var_3f497c75a85b6183 = undefined;
  }
}

function function_55cdcb1cfc634b55(trigger) {
  self notify(#"hash_2b61a085dae000d1");
  self endon(#"hash_2b61a085dae000d1");
  trigger endon(#"death");
  self endon(#"destroy_hazard");

  while(isDefined(trigger)) {
    trigger waittill(#"trigger", ent);

    if(ent.var_3729e99427f12e73 || ent.ztron.boss) {
      continue;
    }

    if(isPlayer(ent) || ent vehicle::is_vehicle()) {
      ent dodamage(ent.maxhealth * function_46f0b3963ad6267f(), ent.origin, trigger, trigger, "MOD_UNKNOWN");
      continue;
    }

    if(isagent(ent)) {
      if(!ent.nogib) {
        ent namespace_a719593e8a82de70::function_135a2cb9e69b731b();
      }

      ent thread namespace_a719593e8a82de70::function_858959a905cca369();
      ent dodamage(ent.health, ent.origin, trigger, trigger);
    }
  }
}

function private function_46f0b3963ad6267f() {
  if(namespace_4ad55357f99ed963::function_4fd806686bdab01e()) {
    return 1;
  }

  return 0.3;
}