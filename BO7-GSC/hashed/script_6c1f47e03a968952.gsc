/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c1f47e03a968952.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\points.gsc;
#using script_2734ab7e314a0bd3;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_ac28d65e8605696;
#using scripts\anim\shared;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_fa12a654fc909215;

function precache(classname, aitypescriptbundle) {
  init();
}

function init() {
  if(!level callback::exists(#"on_ai_killed", &function_d05be27bd12c0d11)) {
    level callback::add(#"on_ai_killed", &function_d05be27bd12c0d11);
  }

  if(!level callback::exists(#"hash_f2c79b44bf002ece", &function_c45014711cfb806)) {
    level callback::add(#"hash_f2c79b44bf002ece", &function_c45014711cfb806);
  }

  if(!level callback::exists(#"hash_4ee55d1a7046ff82", &function_11554f48a9592faa)) {
    level callback::add(#"hash_4ee55d1a7046ff82", &function_11554f48a9592faa);
  }

  level zombie_utils::function_dfae6a5bd222c586(&function_df427ff0f3f36028);
  callback::add(#"hash_beea74f72e2a35fe", &function_17af73cff065ccc4);
  callback::add(#"europa_activated", &function_c3ad7377964769a7);
  callback::add(#"hash_37755561c52ab458", &function_6ea5ad954c7692bc);
  callback::add(#"hash_bf2f3d5470c22e57", &function_22fc08d53be6ae);
  callback::add(#"hash_706274acea59a6d6", &function_8fed69491865c4c);
}

function private function_c3ad7377964769a7(params) {
  function_dc25cc97f7c6deae(1);
  thread function_db93ec3cb3a30df3();
}

function private function_6ea5ad954c7692bc(params) {
  level endon(#"game_ended");
  self endon(#"death");
  self waittill(#"europa_sit_on_chair");
  function_dc25cc97f7c6deae(2);
}

function private function_17af73cff065ccc4(params) {
  if(!level callback::exists("on_pluto_teleport", &on_pluto_teleport, self)) {
    level callback::add("on_pluto_teleport", &on_pluto_teleport, self);
  }

  if(!isDefined(level.var_2a58ea8b9fe43770)) {
    level.var_2a58ea8b9fe43770 = [];
  }

  level.var_2a58ea8b9fe43770[level.var_2a58ea8b9fe43770.size] = self;
  thread function_8011bd2ea8f953e9();
  function_60d18d9064fd517d();
}

function private function_8011bd2ea8f953e9() {
  settings = self.aisettings.var_b76e214e68c0b349;
  weapon = self getcurrentweapon();
  var_39044599845b54cf = weapon getnoaltweapon();
  ammo_mod = utility::callsharedfunc(#"ammo_mod", #"hash_cf1012c4d313de70", var_39044599845b54cf);
  var_101633ed971732ba = pack_a_punch::function_e190a315803e2870(var_39044599845b54cf, settings.paplevel, ammo_mod);
  shared::forceuseweapon(var_101633ed971732ba, "primary");
}

function private function_60d18d9064fd517d() {
  scriptable = spawnscriptable("zm_sat_firefly_europa_objective", self.origin, self.angles);

  if(scriptable) {
    self.europa.var_250b11029efb7cc6 = spawn("script_model", self.origin);
    scriptable scriptablesetparententity(self.europa.var_250b11029efb7cc6);
    self.europa.var_f4305ae5294fe540 = scriptable;
    function_dc25cc97f7c6deae(0);
    thread function_3b6e4c9cf3ac444a();
  }
}

function private function_3b6e4c9cf3ac444a() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self.europa.var_250b11029efb7cc6.origin = self.origin;
    waitframe();
  }
}

function private function_df427ff0f3f36028(params) {
  if(!europa::function_1c7c1c3fe6acdfd1(params.eattacker)) {
    return -1;
  }

  if(self.var_b7336f8de223f9ec) {
    return -1;
  }

  damage = -1;

  if(params.smeansofdeath == "MOD_RIFLE_BULLET") {
    europa = params.eattacker;
    victim = self;
    category = victim.aicategory ?? "normal";

    switch (category) {
      case #"hash_84fcf5e68d7230b2":
        multiplier = europa.aisettings.var_b76e214e68c0b349.damagemultipliernormal;
        damage = function_66abfdd54ffc9269(victim, multiplier);
        break;
      case #"hash_8c089e813083e510":
        multiplier = europa.aisettings.var_b76e214e68c0b349.damagemultiplierspecial;
        damage = function_66abfdd54ffc9269(victim, multiplier);
        break;
      case #"hash_7b0e2f2ed84f34":
        multiplier = europa.aisettings.var_b76e214e68c0b349.damagemultiplierelite;
        damage = function_66abfdd54ffc9269(victim, multiplier);
        break;
      case #"hash_4e47eb6c32f5b165":
        multiplier = europa.aisettings.var_b76e214e68c0b349.damagemultiplierhvt;
        damage = function_66abfdd54ffc9269(victim, multiplier);
        break;
      case #"hash_7e8a002ed096276c":
        if(europa.aisettings.var_b76e214e68c0b349.var_5ab277c708881307 > 0) {
          damage = europa.aisettings.var_b76e214e68c0b349.var_5ab277c708881307;
        }

        if(victim.health <= damage) {
          return 0;
        }

        break;
      default:
        damage = params.idamage;
        break;
    }

    damage = max(params.idamage, damage);
  } else if(params.smeansofdeath == "MOD_MELEE") {
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    damage = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  }

  return int(damage);
}

function private function_66abfdd54ffc9269(target, multiplier) {
  if(multiplier > 0) {
    return (target.maxhealth * multiplier);
  }

  return -1;
}

function function_dc25cc97f7c6deae(state) {
  scriptable = self.europa.var_f4305ae5294fe540;

  if(!scriptable) {
    return;
  }

  switch (state) {
    case 0:
      scriptable utility::function_32b24db3127bff40("objective", "off");
      break;
    case 1:
      scriptable utility::function_32b24db3127bff40("objective", "activated");
      break;
    case 2:
      scriptable utility::function_32b24db3127bff40("objective", "deactivated");
      break;
    default:
      break;
  }
}

function private function_22fc08d53be6ae(params) {
  if(!self || self.sessionstate == "dead" || self.sessionstate == "spectating") {
    return false;
  }

  foreach(ai in level.var_2a58ea8b9fe43770) {
    if(!ai europa::is_activated() || !ai europa::function_23cd7b201182ed4f()) {
      continue;
    }

    revivecount = ai.aisettings.var_b76e214e68c0b349.revivetimes;

    if(revivecount > 0 && ai.europa.var_ad376d3e41b6cd0 >= revivecount) {
      continue;
    }

    if(level.europa.var_f13b901f97986fb7) {
      continue;
    }

    return true;
  }

  return false;
}

function private function_d05be27bd12c0d11(params) {
  if(level.var_2a58ea8b9fe43770 && europa::function_1c7c1c3fe6acdfd1(self)) {
    level.var_2a58ea8b9fe43770 = arrayremove(level.var_2a58ea8b9fe43770, self);
  }

  if(!val::get("allow_give_point")) {
    return;
  }

  if(!europa::function_1c7c1c3fe6acdfd1(params.eattacker)) {
    return;
  }

  switch (self.aicategory) {
    case #"hash_8c089e813083e510":
      event = #"zombie_kia_europa_special";
      break;
    case #"hash_7b0e2f2ed84f34":
    case #"hash_4e47eb6c32f5b165":
      event = #"zombie_kia_europa_elite";
      break;
    default:
      event = #"zombie_kia_europa";
      break;
  }

  player = params.eattacker europa::function_9184cca58937bd7a();

  if(player) {
    player points::zm_do_score_event(event, undefined, undefined, undefined, self);
  }
}

function private function_c45014711cfb806(params) {
  if(self.var_7c12ff1f16e900ce && self.var_54a35883a8a17d8c) {
    utility::callsharedfunc(#"europa", #"hash_461d60a67b99be95");
    self.var_9b9d033de4d3ef5a = 1;
  }
}

function private function_11554f48a9592faa(params) {
  if(self.var_9b9d033de4d3ef5a) {
    utility::callsharedfunc(#"europa", #"hash_c7ca27e86991f1a7");
    self.var_9b9d033de4d3ef5a = 0;
  }
}

function private on_pluto_teleport(params, europa) {
  if(europa) {
    var_3c460e322bd02e92 = squared(100);

    if(distancesquared(europa.origin, params.teleportpos) < var_3c460e322bd02e92) {
      dir = params.teleportpos - europa.origin;
      europa thread europa::knock_back(dir, 200, 0.2);
    }
  }
}

function private function_db93ec3cb3a30df3() {
  self notify(#"hash_8f05a98eef3975c3");
  self endon(#"hash_8f05a98eef3975c3");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"europa_deactivated");
  var_4f173c7abd0f3385 = 64;
  var_6e31df150f482b4f = trace::create_contents(1);

  while(true) {
    if(namespace_80b5d0906f9b8d55::function_de2167ad4ee742f5()) {
      start = namespace_80b5d0906f9b8d55::function_2ba29d9c34f772b2();
      end = start + anglesToForward(self.angles) * var_4f173c7abd0f3385;
      results = trace::sphere_trace_get_all_results(start, end, self.radius, self, var_6e31df150f482b4f);

      foreach(result in results) {
        ent = result["entity"];

        if(isai(ent) && isalive(ent) && ent.team != self.team && ent.aicategory == "normal" && !ent zombie_knockdown::function_19d6107cb6bdff5c()) {
          ent zombie_knockdown::function_6fc167d4a3590991(ent.origin);
          waitframe();
        }
      }
    }

    wait 0.1;
  }
}

function function_8fed69491865c4c(params) {
  zone = zone_manager::function_90e5c3e2272b0130(params.origin);

  if(!zone.is_enabled) {
    return false;
  }

  return true;
}