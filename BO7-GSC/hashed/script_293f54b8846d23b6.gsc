/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_293f54b8846d23b6.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_jugg_common.gsc;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\hud_util;
#using scripts\mp\juggernaut;

#namespace namespace_379a29e1b0037e79;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"champion_juggernaut", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
  level.var_ed383266c014b22 = 1;
  level.var_c93ca2a1201216eb = 5000;
  level.var_6721bad5ee3a000e = &function_6721bad5ee3a000e;
  ai_mp_controller::function_71bf1a00b0b8d267();
  ai_mp_controller::init();
  jugg_init();
}

function function_6721bad5ee3a000e() {
  ai_mp_controller::function_73f5a63cb36c4c7(["elites"]);
}

function jugg_init() {
  level.var_efbb1e8a96a09aba = getdvarint(@ "hash_44f5a24f308cfc24", 2);
  level.var_12e953673de2a6e = 0;
  level.var_5c07e73988d335ab = getdvarfloat(@ "hash_4ca0fb9b9e03ee41", 0);
  level.var_6697c2de42c7367 = getdvarfloat(@ "hash_630260e41cbfdc4d", 2500);
  level.var_9790db6f259ff42c = getdvarint(@ "hash_b46ab23f0795bdda", 1);
  level.var_2a6012bfba95f75b = getdvarint(@ "hash_bbd7e58197ff9761", 100);
}

function postinitfunc() {}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function activatefunc() {
  droplocation = br_jugg_common::showdroplocations(1, 0);
  hud_util::showsplashtoall("br_champion_jugg_incoming");
  node = spawnStruct();
  node.origin = droplocation[0].origin;
  node.angle = (0, 0, 0);
  jugg = jugg_spawn("enemy_mp_jugg_mgl", node);
  jugg thread ai_behavior::behavior_GuardWander(jugg, 1024, 512);
}

function calculateeventstarttime() {
  minstarttime = getdvarfloat(@ "hash_dc49c56a963ec655", 60);
  maxstarttime = getdvarfloat(@ "hash_dc6caf6a9664ddab", 120);

  if(maxstarttime > minstarttime) {
    return randomfloatrange(minstarttime, maxstarttime);
  }

  return minstarttime;
}

function jugg_spawn(aitype, node) {
  jugg = ai_mp_controller::ai_mp_requestspawnagent(aitype, node.origin, node.angles, "absolute", "elites", "jugg", undefined, undefined, undefined, node.poi, 1, 0, 0);
  agent_utils::function_b2a6b18b708b3149(jugg);
  juggcontext = spawnStruct();
  juggcontext.partshealth = [];
  juggcontext.partshealth["head_health"] = 100;
  juggcontext.partshealth["damaged_helmet_health"] = 100;
  juggcontext.partshealth["torso_upper_health"] = 100;
  juggcontext.partshealth["torso_lower_health"] = 100;
  juggcontext.partshealth["right_upper_arm_health"] = 100;
  juggcontext.partshealth["right_lower_arm_health"] = 100;
  juggcontext.partshealth["left_upper_arm_health"] = 100;
  juggcontext.partshealth["left_lower_arm_health"] = 100;
  juggcontext.partshealth["right_leg_health"] = 100;
  juggcontext.partshealth["left_leg_health"] = 100;
  juggcontext.var_5bd2193fb4972677 = &function_1906b245e14fc6b9;
  juggcontext.lastpaintime = 0;
  juggcontext.paindamage = 0;
  juggcontext.var_17d6bfdbfca7e7bd = 6000;
  juggcontext.paincooldown = 20000;
  juggcontext.paindecay = 10;
  juggcontext.paindecaytime = 0.1;
  juggcontext.lastdamagedtime = 0;
  juggcontext.var_84756ab51a4bf8f = 250;
  jugg.juggcontext = juggcontext;
  jugg juggernaut::function_a1a46c7474f6db81(level.var_f3f8f12f590587b7, "pristine");
  return jugg;
}

function function_1906b245e14fc6b9(part, damage) {
  if(part == "head_health" && !isDefined(self.juggcontext.partshealth[part])) {
    if(isDefined(self.juggcontext.partshealth["damaged_helmet_health"])) {
      self.juggcontext.partshealth["damaged_helmet_health"] = self.juggcontext.partshealth["damaged_helmet_health"] - damage;

      if(self.juggcontext.partshealth["damaged_helmet_health"] <= 0) {
        self.juggcontext.partshealth["damaged_helmet_health"] = undefined;
        juggernaut::function_a1a46c7474f6db81("head_health", "destroyed");
      }
    }
  }
}