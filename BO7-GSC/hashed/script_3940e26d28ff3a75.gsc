/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3940e26d28ff3a75.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_27f04264fa1bb0cd;
#using script_46a67238111daff0;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_764cab28b23ab290;
#using scripts\common\ai;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_8898f05447e219f9;

function private autoexec __init__system__() {
  system::register(#"hash_213b72f521eeab55", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"air_horn", #"use", &function_95d484b2b51301d6);
  utility::add_fx("ztron_air_horn", "vfx_sat_zm_air_horn_shock_ztron");
  utility::add_fx("ztron_air_horn_fade", "vfx_sat_zm_air_horn_shock_fade_ztron");
  utility::add_fx("ztron_air_horn_contact", "vfx_sat_zm_air_horn_shock_imp_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("airhorn_blast_OS", "evt_ztron_pickup_airhorn_shockwave");
}

function function_14c306bcc0c9e83f(parent, origin) {
  if(!isDefined(parent)) {
    if(!isDefined(origin)) {
      return;
    }

    parent = spawn("script_model", origin);
    parent setModel("tag_origin");
    parent thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(1);
  }

  parent endon(#"death");
  trigger = spawn("trigger_radius", parent.origin, 9, 245, 60);

  if(!isDefined(trigger)) {
    return;
  }

  trigger thread namespace_52aba2f352ef9408::function_f7544bfa701db406(parent);
  trigger.targetname = "air_hornTrigger";
  trigger enablelinkTo();
  trigger linkTo(parent);
  trigger.opentime = 300;
  trigger.var_762a38322adba6f7 = gettime() + trigger.opentime;
  trigger.radius = 245;

  trigger thread function_162895828fc8b326();

  playFXOnTag(utility::getfx("concussion_explo"), parent, "tag_origin");
  trigger thread function_84d1749d6ac640ac();
  wait 0.25;
  physicsexplosionsphere(trigger.origin, 200, 64, 100);
  wait 0.25;
  trigger delete();
}

function private function_95d484b2b51301d6(params) {
  player = params.player;
  item = params.scriptable;
  var_f471fe400094f0fd = namespace_52aba2f352ef9408::function_3fe38741460a4a49(item.origin);
  origin = (item.origin[0], item.origin[1], var_f471fe400094f0fd[2] + 12);
  air_horn = utility::spawn_model("sat_zm_ztron_props_boat_horn", origin);
  air_horn.targetname = "air_horn";
  air_horn thread namespace_52aba2f352ef9408::function_b59665f20a2dbee(0.6, 0);
  timetowait = player namespace_5dacfe5e65973b06::function_10777122eee28fa8(20);
  var_b7378411f8b2383c = gettime() + timetowait * 1000;

  while(gettime() < var_b7378411f8b2383c) {
    level thread function_14c306bcc0c9e83f(air_horn);
    namespace_c6844df2197438db::function_877f67a87f79e14d("airhorn_blast_OS", air_horn.origin);
    msg = level utility::waittill_any_timeout(3, "ztron_exit_taken", "ztron_teleporter_taken", "ztron_game_is_over", "round_over");

    if(msg != "timeout") {
      break;
    }
  }

  if(isDefined(air_horn)) {
    air_horn delete();
  }
}

function private function_84d1749d6ac640ac() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", guy);

    if(!isagent(guy)) {
      continue;
    }

    if(guy.var_3fe264dfa4535223) {
      continue;
    }

    if(guy.disallow_knockdown || guy.ztron.boss) {
      continue;
    }

    if(!isalive(guy) || guy.health <= 0) {
      continue;
    }

    if(!guy zombie_knockdown::function_2eb6752428726543() || guy zombie_knockdown::function_19d6107cb6bdff5c()) {
      continue;
    }

    if(ai::function_4dfef669cb588e3f(guy)) {
      continue;
    }

    if(guy isragdoll()) {
      continue;
    }

    if(isDefined(self.var_762a38322adba6f7)) {
      time = gettime();

      if(time < self.var_762a38322adba6f7) {
        dist = distance(guy.origin, self.origin);
        frac = dist / self.radius;
        diff = time - self.birthtime;
        var_31bb62494c3f67fa = diff / self.opentime;

        if(frac > var_31bb62494c3f67fa) {
          continue;
        }
      }
    }

    guy thread knockdown(self);
  }
}

function private knockdown(trigger) {
  self notify(#"hash_ef91d3f8ed913059");
  self endon(#"hash_ef91d3f8ed913059");
  self endon(#"death");
  self.var_3fe264dfa4535223 = 1;
  namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("ztron_air_horn_contact"), self, "tag_origin");

  if(namespace_b76ff2659823e89d::is_crawling()) {
    dir = vectorNormalize(self.origin - trigger.origin);
    thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a(dir, 4000);
  } else {
    zombie_knockdown::function_6fc167d4a3590991(trigger.origin, 350, 60);
  }

  while(isalive(self) && isDefined(trigger) && self istouching(trigger) && zombie_knockdown::function_19d6107cb6bdff5c()) {
    wait 0.5;
  }

  namespace_b477ed59276103f8::function_e27a6bea74e7c33d(utility::getfx("ztron_air_horn_contact"), self, "tag_origin");
  wait 0.75;
  self.var_3fe264dfa4535223 = undefined;
}

function function_162895828fc8b326() {
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_82e1b74db13276ed", 0)) {
      drawtrigger(self, (1, 0, 0), 0, 0, 0, (1, 0, 0));
      deltatime = gettime() - self.birthtime;
      timefrac = deltatime / self.opentime;
      radius = min(self.radius, timefrac * self.radius);
      sphere(self.origin, radius, (0, 1, 0), 0, 1);
    }

    waitframe();
  }
}

# /