/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4bda2887133143de.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_2b3f8b011222f912;
#using script_30a611dc97bb45c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_a719593e8a82de70;

function private autoexec __init__system__() {
  system::register(#"ztron_hazard_laser_trap", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"laser_trap", #"create", &function_b4e3e9bc0f8b3824);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"laser_trap", #"hash_8cebbcca8d2f6a77", &function_b9dd59ce1135739d);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_laser_trap_warning", "evt_ztron_traps_laser_warning");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_laser_trap_active_lp", "evt_ztron_traps_laser_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_laser_trap_on", "evt_ztron_traps_laser_start");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_laser_trap_off", "evt_ztron_traps_laser_stop");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_laser_trap_impact", "evt_ztron_traps_laser_impact");
}

function function_b9dd59ce1135739d() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("laser_trap");

  foreach(hazard in var_20eee2a5921c6537) {
    if(isDefined(hazard.target)) {
      function_b4e3e9bc0f8b3824(hazard);
    }
  }
}

function function_b4e3e9bc0f8b3824(trap, var_d8cb42de70d3ce43) {
  trap function_830d3f6222618dd8();

  if(!isDefined(trap.activated) || !isDefined(trap.target)) {
    return;
  }

  trap function_374025a1c7df07ef();
  trap thread function_1a3bb6b70661757b();

  if(trap.activated && trap.duration == 0) {
    trap thread function_5acdf668c0f45cbd(trap.beam);
  }

  trap thread function_9245ac097f4f05a7();
  trap thread function_920d811a13d34719();
  trap thread function_55cdcb1cfc634b55(trap.trigger);

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    thread debug::drawsphere(trap.var_7ed5fbd3d5fbdf39.origin, 5, 100, (0, 1, 0));
    thread debug::drawsphere(trap.var_7ed5f8d3d5fbd8a0.origin, 5, 100, (0, 1, 0));
    trap thread drawtrigger(trap.trigger);
  }
}

function function_374025a1c7df07ef() {
  if(!isDefined(self.var_7ed5fbd3d5fbdf39)) {
    var_7ed5fbd3d5fbdf39 = utility::function_1808878d1c511ce8(self.origin, (0, 0, 0));
    self.var_7ed5fbd3d5fbdf39 = var_7ed5fbd3d5fbdf39;
  }

  if(!isDefined(self.var_7ed5f8d3d5fbd8a0)) {
    endstruct = utility::getStruct(self.target, "targetname");
    var_7ed5f8d3d5fbd8a0 = utility::function_1808878d1c511ce8(endstruct.origin, (0, 0, 0));
    self.var_7ed5f8d3d5fbd8a0 = var_7ed5f8d3d5fbd8a0;
  }

  if(!isDefined(self.trigger)) {
    size = (distance(self.var_7ed5fbd3d5fbdf39.origin, self.var_7ed5f8d3d5fbd8a0.origin) / 2, 3, 3);
    centerorigin = (self.var_7ed5f8d3d5fbd8a0.origin - self.var_7ed5fbd3d5fbdf39.origin) / 2 + self.var_7ed5fbd3d5fbdf39.origin;
    trigger = spawn("trigger_box", centerorigin, 0, size, size);
    trigger.owner = self;
    trigger.angles = vectortoangles(self.var_7ed5f8d3d5fbd8a0.origin - self.var_7ed5fbd3d5fbdf39.origin);
    trigger.isoneshot = 1;
    trigger.var_a2020bf17dd35c72 = size;
    trigger.var_25a91246420e99e = self.var_7ed5fbd3d5fbdf39.origin;
    trigger.var_7457b84496b96be2 = self.var_7ed5f8d3d5fbd8a0.origin;
    self.trigger = trigger;
  }

  if(!isDefined(self.beam)) {
    fx = self.var_3bb2e51468eadc4d == "red" ? "ztron_hazard_laser_trap_red" : "ztron_hazard_laser_trap";
    self.beam = playfxontagsbetweenclients(utility::getfx(fx), self.var_7ed5fbd3d5fbdf39, "tag_origin", self.var_7ed5f8d3d5fbd8a0, "tag_origin");
  }

  if(!isDefined(self.var_5a588f145c90fd40)) {
    self.var_5a588f145c90fd40 = playfxontagsbetweenclients(utility::getfx("ztron_hazard_laser_trap_hint"), self.var_7ed5fbd3d5fbdf39, "tag_origin", self.var_7ed5f8d3d5fbd8a0, "tag_origin");
  }
}

function function_830d3f6222618dd8() {
  if(isDefined(self.script_parameters)) {
    var_cd3237099efebe4c = strtok(self.script_parameters, ";");
    self.var_7f897454143da7af = float(var_cd3237099efebe4c[0]);
    self.activated = int(var_cd3237099efebe4c[1]);
    self.cooldown = int(var_cd3237099efebe4c[2]);
    self.duration = int(var_cd3237099efebe4c[3]);
    self.var_3bb2e51468eadc4d = var_cd3237099efebe4c[4];
  }
}

function function_fb9c420dfbee98ef() {
  return !(self.activated ? self.duration == 0 : self.cooldown == 0);
}

function function_e1dc0c51a9ccbe54() {
  self notify(#"hash_28eececdec76f05b");
  self endon(#"hash_28eececdec76f05b");
  self endon(#"destroy_hazard");
  self.var_782045e4157dc5ab = 0;

  while(true) {
    while(!self.var_782045e4157dc5ab) {
      waitframe();
    }

    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_laser_trap_warning", undefined, self.trigger);

    while(self.var_782045e4157dc5ab) {
      waitframe();
    }

    namespace_c6844df2197438db::function_2a988d7c8125b7f9("ztron_laser_trap_warning");
  }
}

function function_1a3bb6b70661757b() {
  self notify(#"hash_4336d4b24e47b7b7");
  self endon(#"hash_4336d4b24e47b7b7");
  self endon(#"destroy_hazard");
  thread function_e1dc0c51a9ccbe54();
  function_ac21b0578b2a7fbd(self.activated, self.var_7f897454143da7af);

  while(isDefined(self.var_7ed5fbd3d5fbdf39) && isDefined(self.var_7ed5f8d3d5fbd8a0)) {
    if(function_fb9c420dfbee98ef()) {
      if(!self.activated && gettime() > self.var_83064dba5bafe44e - 4000) {
        self.var_782045e4157dc5ab = 1;
        self.var_5a588f145c90fd40 show();
      }

      if(gettime() > self.var_83064dba5bafe44e) {
        self.var_782045e4157dc5ab = 0;
        function_ac21b0578b2a7fbd(!self.activated);
      }
    }

    waitframe();
  }
}

function function_5acdf668c0f45cbd(beam) {
  self notify(#"hash_4c57a8365db6bf69");
  self endon(#"hash_4c57a8365db6bf69");
  beam endon(#"death");
  self endon(#"destroy_hazard");

  while(isDefined(beam)) {
    level waittill(#"hash_2bc51110a02eb3c3", player);
    player thread function_661ec88680c7353d(beam);
  }
}

function private function_661ec88680c7353d(beam) {
  beam endon(#"death");
  self endon(#"disconnect");

  while(!self.versusdone) {
    waitframe();
  }

  if(isDefined(beam)) {
    beam hidefromplayer(self);
    waitframe();

    if(isDefined(beam) && isDefined(self)) {
      beam show();
    }
  }
}

function function_ac21b0578b2a7fbd(activated, var_7f897454143da7af) {
  if(activated) {
    self.beam show();
    namespace_c6844df2197438db::function_7f6675ec960961b3(self.trigger);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_laser_trap_on", undefined, self.trigger);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_laser_trap_active_lp", undefined, self.trigger);
  } else {
    self.beam hide();
    namespace_c6844df2197438db::function_7f6675ec960961b3(self.trigger);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_laser_trap_off", undefined, self.trigger);
  }

  self.var_5a588f145c90fd40 hide();
  self.activated = activated;
  self.var_83064dba5bafe44e = gettime() + (self.activated ? self.duration : self.cooldown) * 1000;

  if(var_7f897454143da7af > 0) {
    self.var_83064dba5bafe44e += var_7f897454143da7af * 1000;
  }
}

function function_9245ac097f4f05a7() {
  self notify(#"hash_ff980bfce65e53dc");
  self endon(#"hash_ff980bfce65e53dc");
  level endon(#"ztron_game_is_over");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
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

  if(isDefined(self.var_5a588f145c90fd40)) {
    self.var_5a588f145c90fd40 delete();
    self.var_5a588f145c90fd40 = undefined;
  }
}

function function_920d811a13d34719() {
  self notify(#"hash_5aeea58e3aec94c8");
  self endon(#"hash_5aeea58e3aec94c8");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  level waittill(#"round_over");
  self notify(#"destroy_hazard");
}

function function_55cdcb1cfc634b55(trigger) {
  self notify(#"hash_ddc8b99f81e46401");
  self endon(#"hash_ddc8b99f81e46401");
  trigger endon(#"death");
  self endon(#"destroy_hazard");
  content = 0;
  contentcache = level.create_contents_cache ?? trace::function_63b69288208a3639();
  content |= contentcache._world | contentcache.vehicle | contentcache.playerclip | contentcache.vehicleclip;

  while(isDefined(trigger)) {
    trigger waittill(#"trigger", ent);

    if(!self.activated || ent.var_3729e99427f12e73 || ent.ztron.boss) {
      continue;
    }

    if(isPlayer(ent) || ent vehicle::is_vehicle()) {
      if(ent.var_36c9b449d0f1069d && !trigger function_764749df5399c352(trigger.var_25a91246420e99e, trigger.var_7457b84496b96be2, ent, content)) {
        continue;
      }

      ent dodamage(ent.maxhealth, ent.origin, trigger, trigger, "MOD_UNKNOWN");
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_laser_trap_impact", ent.origin);
      continue;
    }

    if(isagent(ent)) {
      if(ent namespace_b76ff2659823e89d::is_crawling() && ztron_ai_zombie::function_555a3760f7f13d53(ent)) {
        continue;
      }

      if(!ent.nogib) {
        ent function_135a2cb9e69b731b();
      }

      ent thread function_858959a905cca369();
      ent dodamage(ent.health, ent.origin, trigger, trigger);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_laser_trap_impact", ent.origin);
    }
  }
}

function function_764749df5399c352(tracestart, traceend, ent, content) {
  if(!(isDefined(tracestart) && isDefined(traceend) && isDefined(self.var_a2020bf17dd35c72))) {
    return true;
  }

  dir = traceend - tracestart;
  dirvec = vectorNormalize((0, dir[1], dir[2]));
  var_fef7ec4f61284092 = vectorNormalize(vectorcross(dirvec, (1, 0, 0)));
  offset = self.var_a2020bf17dd35c72[2] * var_fef7ec4f61284092;
  hitents = [];
  hitents[hitents.size] = ent;
  results = trace::ray_trace_ents(tracestart + offset, traceend + offset, hitents, content);
  var_4d9a24a84bd41886 = trace::ray_trace_ents(tracestart - offset, traceend - offset, hitents, content);

  if(results["entity"] || var_4d9a24a84bd41886["entity"]) {
    return true;
  }

  return false;
}

function function_858959a905cca369() {
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  utility::function_7c10ea82c1e305b8("darkFlareImpact", "vfx_start");

  if(!callback::exists("pre_killed_body_cloned", &function_5da8178bffbab10c)) {
    callback::add("pre_killed_body_cloned", &function_5da8178bffbab10c);
  }

  namespace_659599414270bd0a::function_80623a2279a4d888();

  if(isDefined(self getaiblackboarddynamic("death_dafg_dissolve"))) {
    self function_786bb6aa1b76c7ee("death_dafg_dissolve", 1);
  }

  wait 1;
  utility::function_7c10ea82c1e305b8("darkFlareImpact", "off");

  if(isDefined(self getaiblackboarddynamic("death_dafg_dissolve"))) {
    self function_786bb6aa1b76c7ee("death_dafg_dissolve", 0);
  }

  namespace_659599414270bd0a::function_341313cbbc642e59();
  callback::remove("pre_killed_body_cloned", &function_5da8178bffbab10c);
}

function private function_5da8178bffbab10c(params) {
  utility::ent_flag_set("dissolve_purple");
  utility::ent_flag_set("dark_aether_bubble");
}

function function_135a2cb9e69b731b() {
  chance = randomint(100);

  if(chance < 25) {
    namespace_b76ff2659823e89d::dismember_head();
    return;
  }

  if(chance < 50) {
    namespace_b76ff2659823e89d::function_ea9f5a702fae84ee();
    return;
  }

  if(chance < 70) {
    namespace_b76ff2659823e89d::function_a3c15cd570e1bb61();
    return;
  }

  if(chance < 90) {
    namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc();
    return;
  }

  namespace_b76ff2659823e89d::function_61b75f09c6601780();
}

function drawtrigger(trigger) {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");

  while(isDefined(trigger)) {
    drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));

    if(trigger.var_25a91246420e99e) {
      dir = trigger.var_7457b84496b96be2 - trigger.var_25a91246420e99e;
      dirvec = vectorNormalize((0, dir[1], dir[2]));
      var_fef7ec4f61284092 = vectorNormalize(vectorcross(dirvec, (1, 0, 0)));
      offset = trigger.var_a2020bf17dd35c72 * var_fef7ec4f61284092;
      thread namespace_9b1aa3bb57fcf203::drawline(trigger.var_25a91246420e99e + offset, trigger.var_7457b84496b96be2 + offset, 0.05, (0, 0, 1));
      thread namespace_9b1aa3bb57fcf203::drawline(trigger.var_25a91246420e99e - offset, trigger.var_7457b84496b96be2 - offset, 0.05, (0, 0, 1));
    }

    waitframe();
  }
}

# /