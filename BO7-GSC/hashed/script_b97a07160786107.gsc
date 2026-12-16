/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b97a07160786107.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\asm\shared\mp\utility;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_wither;

function private function_ef37a583b9259b59() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["attack"] = "attack";
  level.scr_anim[self.animname]["rise"] = "rise";
  level.scr_anim[self.animname]["react"] = "react";
  level.scr_anim[self.animname]["move"] = "move";
  level.scr_anim[self.animname]["grappled"] = "grappled";
}

function function_6a29a724b2396239(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_ef37a583b9259b59);
  callback::add("killed_body_cloned", &function_aa40647fd314df22);
  self.noragdoll = 1;
  utility::ent_flag_set("zombie_asm_init_finished");

  if(utility::function_4c656524ecb504d6("spawn")) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn");
  }

  return anim.success;
}

function function_aa40647fd314df22(params) {
  if(isDefined(params.body)) {
    playworldsound(params.body.origin, #"evt_ai_shadowsoul_destroy");
    params.body utility::function_7c10ea82c1e305b8("shadow_soul_fx", "death");
    wait 1;

    if(isDefined(params.body)) {
      params.body delete();
    }
  }
}

function function_cdbe8de20930399a(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_8bd377b5da60d82a);

  if(self.subclass != "zombie_wither" && self.subclass != "zombie_wither_boss_fight") {
    callback::add("killed_body_cloned", &function_c3be7ce0980e2a52);
  }

  utility::ent_flag_set("zombie_asm_init_finished");

  if(utility::function_4c656524ecb504d6("spawn")) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn");
  }
}

function private function_8bd377b5da60d82a() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["laugh"] = "laugh";
}

function private function_c3be7ce0980e2a52(params) {
  if(isDefined(params.body)) {
    params.body utility::function_7c10ea82c1e305b8("wither_fx", "death");
    waitframe();

    if(isDefined(params.body)) {
      params.body delete();
    }
  }
}