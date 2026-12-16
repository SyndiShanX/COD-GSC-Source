/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1aa263aaeb3d6fdd.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using script_33e3590e7eb028f3;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_44a5e28f62623625;

function private autoexec __init__system__() {
  system::register(#"hash_b32f823ff427d8c0", undefined, &function_42f2c76b3c816e00, undefined);
}

function function_42f2c76b3c816e00() {
  level thread function_d5571e8bb9dfa891();
}

function function_d5571e8bb9dfa891() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"egg_hunt", &function_f0c96abe2cd3daa5, &function_4e5cf8897a116df8);
}

function function_f0c96abe2cd3daa5() {
  level.var_65cedb384457695e.var_7730f1c89d4d4372 = 0;
  level.var_65cedb384457695e.var_cf37752cc813ec98 = [];
  level.var_65cedb384457695e.var_314c989083fbb87d = [];

  for(i = 1; i <= 4; i++) {
    struct = utility::getStruct("ct_mb_" + i, "targetname");
    var_ef4b37d1aaab7eba = utility::getStruct("ct_mb_l_" + i, "targetname");
    var_d3b253ecd2119f3f = utility::getStruct("ct_mb_m_" + i, "targetname");

    if(struct) {
      wait 3;
      egg = spawn("script_model", struct.origin);
      egg setscale(5);
      egg setModel("vfx_misc_easter_egg_01");
      level.var_65cedb384457695e.var_cf37752cc813ec98[level.var_65cedb384457695e.var_cf37752cc813ec98.size] = egg;
      egg.var_ef4b37d1aaab7eba = var_ef4b37d1aaab7eba;
      egg.var_d3b253ecd2119f3f = var_d3b253ecd2119f3f;
      egg thread damage_watcher();
      level thread debug_utility::drawsphere(egg.origin, 30, 300, (0, 1, 0));
    }

    if(var_ef4b37d1aaab7eba) {
      level.var_65cedb384457695e.var_314c989083fbb87d[level.var_65cedb384457695e.var_314c989083fbb87d.size] = var_ef4b37d1aaab7eba;
    }
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_15d60f7c8869e4e3() {
  level.var_65cedb384457695e.var_c891e03ab66a7be5 = 300;
  var_4afbde91aae7019a = 1;

  while(var_4afbde91aae7019a) {
    wait 1;

    if(level.var_65cedb384457695e.var_c891e03ab66a7be5) {
      level.var_65cedb384457695e.var_c891e03ab66a7be5--;
    }

    if(!level.var_65cedb384457695e.var_c891e03ab66a7be5 || level.var_65cedb384457695e.var_c891e03ab66a7be5 <= 0) {
      var_4afbde91aae7019a = undefined;
      break;
    }
  }
}

function function_4e5cf8897a116df8() {
  wait 1;

  iprintlnbold("<dev string:x4c>");

  foreach(egg in level.var_65cedb384457695e.var_cf37752cc813ec98) {
    if(egg) {
      egg delete();
    }
  }
}

function damage_watcher() {
  self endon(#"death");
  level endon(#"hash_fdd9b3f6f53961fc");
  val::set("egg", "damage", 1);
  self.health = 99999;

  while(true) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker)) {
      if(!self.var_6a3f07743d392d69) {
        self.var_6a3f07743d392d69 = 1;
        level.var_65cedb384457695e.var_7730f1c89d4d4372++;
      }
    }

    round_number = zm_round_logic::function_c00961f92fc28240();
    playFXOnTag(level._effect[#"hash_4cb6afd5f8c35d31"], self, "tag_origin");
    waitframe();
    utility::function_8001268940441423(self.origin, self.var_ef4b37d1aaab7eba.origin, self.var_d3b253ecd2119f3f.origin, 1.5, undefined, 1);
    stopFXOnTag(level._effect[#"hash_4cb6afd5f8c35d31"], self, "tag_origin");
    level function_fcc576ce75ae207c(self.var_ef4b37d1aaab7eba, round_number);
    self.health += damage;
    break;
  }

  self delete();
}

function function_fcc576ce75ae207c(spawner, round_number) {
  level endon(#"hash_fdd9b3f6f53961fc");

  switch (level.var_65cedb384457695e.var_7730f1c89d4d4372) {
    case 1:
      zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_karkinos_hvt", spawner, round_number, "elite");
      break;
    case 2:
      zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_ghoul_hvt_relic", spawner, round_number, "elite");
      break;
    case 3:
      zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_amalgam_hvt", spawner, round_number, "elite");
      break;
    case 4:
      zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_callisto_hvt_relic", spawner, round_number, "elite");
      break;
  }

  if(!zombie) {
    zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_karkinos_hvt", spawner, round_number, "elite");
  }

  zombie callback::add(#"on_ai_killed", &function_70e62c4b5c856450);
}

function function_70e62c4b5c856450(params) {
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = level.var_65cedb384457695e.bundle.ref;
  var_fe0e62bba060478e = namespace_280f87ba3e1aae8a::function_2877e19d99dc6597(var_fe0e62bba060478e);
  level.var_65cedb384457695e.timer += 180;
  zm_quest::function_612a9ad0db22c29c(level.var_65cedb384457695e.timer * 1000, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  level.var_65cedb384457695e.kills++;
  var_ac59acecbb5adb61 = level.var_65cedb384457695e.kills;
  var_e4f9c7ba1ee3e69e = var_ac59acecbb5adb61;
  zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);

  if(level.var_65cedb384457695e.kills >= 4) {
    level namespace_280f87ba3e1aae8a::function_7a3ab9a462873d15();
  }
}