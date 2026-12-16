/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_612247297c9694c8.gsc
**********************************************/

#using script_142c4b49b738e3d8;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\asm\shared\variant_asm;
#using scripts\common\ai\aitypes\zombie_amalgam\zombie_amalgam;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_a60ccad3ba8b2b4f;

function function_8bf5e3edf86ea58d() {
  callback::get_template(self.animsetname) callback::add("on_is_melee_started", &on_is_melee_started);
  callback::get_template(self.animsetname) callback::add("zombie_melee_pre", &function_b5996c5d0bcfacdb);
  callback::get_template(self.animsetname) callback::add("zombie_melee", &function_9b83ff472c0cbb39);
  function_7b997cdc469d44cb();
}

function function_fd93cdc54b527779() {
  thread function_8918d82f04e82728();

  if(self.var_c8cf90daee0f67a3 > 0) {
    thread function_3714eae8891ac99d();
  }
}

function private function_8918d82f04e82728() {
  self endon(#"death");

  while(true) {
    self waittill(#"enemy");
    waitframe();
    variant_asm::function_1e9b4a2fe400d128("melee");
  }
}

function private function_3714eae8891ac99d() {
  self endon(#"death");

  while(true) {
    self waittill(#"melee_knockback");
    var_90ec0886f9ccf215 = self melee(anglesToForward(self.angles), 1, zombie_melee::function_b18453c9674478c1(), 16, 16);

    if(isPlayer(var_90ec0886f9ccf215)) {
      var_90ec0886f9ccf215 utility::knockback_flat(var_90ec0886f9ccf215.origin - self.origin, self.var_c8cf90daee0f67a3);
    }
  }
}

function private function_7b997cdc469d44cb() {
  variant_asm::function_84cb8a08b7472273("melee", &function_a51510d63b8a632, &function_3301a5711e996c8);
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, 0, undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, 0, undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, 1, "walk"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, 1, "run"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, 1, "sprint"));
}

function private function_774051f9d32fd993(var_7499a40b500af320, is_moving_melee, var_a0ba2bd8aec21d38) {
  struct = spawnStruct();
  struct.var_7499a40b500af320 = var_7499a40b500af320;
  struct.is_moving_melee = is_moving_melee;
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  return struct;
}

function private function_a51510d63b8a632(struct) {
  alias = "";

  if(struct.var_7499a40b500af320) {
    if(self.team == "team_hundred_eighty_nine" && isalive(self.enemy) && !isPlayer(self.enemy) && self.enemy.unittype == "zombie" && self.enemy.aicategory == "normal" || self.enemy.unittype == "soldier") {
      return "eat";
    }

    return;
  }

  if(isDefined(struct.is_moving_melee)) {
    if(istrue(self.is_moving_melee) != struct.is_moving_melee) {
      return;
    }

    if(self.is_moving_melee) {
      alias = "move";
    } else {
      alias = "static";

      if(isPlayer(self.enemy)) {
        dist_sqr = distancesquared(self.origin, self.enemy.origin);

        if(dist_sqr < 2025) {
          alias += "_short";
        }
      }
    }
  }

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }

    alias += "_" + struct.var_a0ba2bd8aec21d38;
  }

  return alias;
}

function private function_3301a5711e996c8(alias) {
  self function_695b8e1b655c2796("melee", alias);
}

function private on_is_melee_started(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_b5996c5d0bcfacdb(params) {
  if(self.team == "team_hundred_eighty_nine" && isent(params.meleetarget) && !isPlayer(params.meleetarget) && self function_9e71e576c68bf0a("melee") == "eat" && !isDefined(self.var_8da6b6c99fa544f5)) {
    var_7bf206d13e099edd = params.meleetarget.unittype == "zombie" && params.meleetarget.aicategory == "normal";

    if(var_7bf206d13e099edd || params.meleetarget.unittype == "soldier") {
      if(var_7bf206d13e099edd) {
        params.meleetarget.var_dd62e2042418b7e5 = 1;
      }

      params.meleetarget.forceannihilate = 1;
      params.meleetarget.killondamage = 1;
      self.var_cb036ff1f169c00d = params.meleetarget;
    }
  }
}

function private function_9b83ff472c0cbb39(params) {
  if(isDefined(params.var_2d2aab21299551f8)) {
    if(self.var_cb036ff1f169c00d === params.var_2d2aab21299551f8) {
      if(!isalive(params.var_2d2aab21299551f8)) {
        namespace_22232c840a00551b::function_a254372ad2b4129f(params.var_2d2aab21299551f8.unittype == "zombie");
      }
    } else if(self.var_9f7246ae16ecec5 > 1) {
      thread function_f5769425318426d(params.var_2d2aab21299551f8);
    }

    if(self.team == "team_hundred_eighty_nine") {
      zombie_amalgam::function_9db3d608d28ba510();
      variant_asm::function_1e9b4a2fe400d128("melee");
    }
  }

  self.var_cb036ff1f169c00d = undefined;
}

function private function_f5769425318426d(melee_hit_ent) {
  self endon(#"death");
  wait self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_505edc8671ce8e64;

  if(isalive(melee_hit_ent) && self.var_9f7246ae16ecec5 >= 1) {
    var_90ec0886f9ccf215 = self melee(undefined, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1f32a58e8569b771, self.melee_range, 16, 16);

    if(self.var_9f7246ae16ecec5 > 5) {
      wait self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_505edc8671ce8e64;

      if(isalive(melee_hit_ent) && self.var_9f7246ae16ecec5 >= 4) {
        var_90ec0886f9ccf215 = self melee(undefined, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1f32a58e8569b771, self.melee_range, 16, 16);
      }
    }
  }
}