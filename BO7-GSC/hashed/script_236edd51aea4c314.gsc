/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_236edd51aea4c314.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_5ad24b30e5045cbe;
#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\hud_util;

#namespace namespace_e625df044ece0a58;

function private autoexec __init__system__() {
  system::register(#"hash_22c103fa0779e1d", undefined, &pre_main, &post_main);
}

function private pre_main() {}

function private post_main() {
  var_f32b9305e5dde3f = utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");
  var_36afe086a5f9dc15 = utility::function_d0cb6b33aff40a94(#"hash_11a70248f1a9f7bf");
  assert(isDefined(var_f32b9305e5dde3f));

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = var_f32b9305e5dde3f;

  if(!isDefined(level.var_35e19e0af705d62e)) {
    level.var_35e19e0af705d62e = [];
  }

  level.var_35e19e0af705d62e[level.var_35e19e0af705d62e.size] = var_f32b9305e5dde3f;

  if(!isDefined(level.var_ef6fc50ff40f47a8)) {
    level.var_ef6fc50ff40f47a8 = [];
  }

  level.var_ef6fc50ff40f47a8[level.var_ef6fc50ff40f47a8.size] = var_f32b9305e5dde3f;
  level callback::add(#"player_weapon_change", &function_9e839a47aa5c4ddf, var_f32b9305e5dde3f);
  level callback::add(#"on_ai_killed", &function_469d9f6327f3ca55);
  level callback::add("on_powerup_pickup", &function_bd201b7db51f6757);
  level callback::add(#"hash_3e4093a7794b1a98", &function_d51da26af2e1168e);
  level callback::add(#"hash_2fc46531ebe36dde", &function_855be43f67b04cdd);
  level callback::add(#"hash_7f9d491bb0ff6a88", &function_6064a66aee501487);
  scene::function_85b13b837056bc8b(&function_550fc240c7cabf5c);
  scene::function_53de0775d8452750(&function_44be397e3ccb151a);
  level.var_f7d8c385fccc43b4[var_f32b9305e5dde3f] = &function_2631fd6016e01143;
  level.var_f7d8c385fccc43b4[var_36afe086a5f9dc15] = &function_2a2e34878c6c6595;
  utility::registersharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_d42fd0d16f5c3623", &function_a6be57da5326f349);
  utility::registersharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_75515290edb3968f", &function_5c33f8896eb22787);
  utility::registersharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_5f2e6769ea79096e", &function_efd685233b44b1a5);
  utility::registersharedfunc(#"hash_4ec2f0575cdb9a26", #"has_weapon", &function_184230d10f5a3bfd);
  level._effect["locust_ww_chain_blast_vfx"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_blast_strong_w");
  level._effect["locust_ww_chain_blast_vfx_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_blast_strong_pap_w");
  level._effect["locust_ww_on_hit_vfx"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_melee_impact");
  level._effect["locust_ww_on_hit_vfx_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_melee_impact_pap");
  level._effect["locust_ww_on_hit_left_vfx"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_melee_impact_ri");
  level._effect["locust_ww_on_hit_left_vfx_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_melee_impact_ri_pap");
  level._effect["locust_ww_on_hit_right_vfx"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_melee_impact_le");
  level._effect["locust_ww_on_hit_right_vfx_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_melee_impact_le_pap");
  level._effect["locust_ww_tendril_fx"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_tether_beam");
  level._effect["locust_ww_tendril_fx_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_tether_beam_pap");
  level._effect["ww_locust_tendril_hit"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_tether_beam_buff_w");
  level._effect["ww_locust_tendril_hit_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_locust_tether_beam_buff_pap_w");
  level.var_80b41dd94cf5bb1b = [];
  level.var_80b41dd94cf5bb1b[1] = 2;
  level.var_80b41dd94cf5bb1b[2] = 4;
  level.var_80b41dd94cf5bb1b[3] = 8;
  level.var_80b41dd94cf5bb1b[4] = 12;
  level.var_fe14fee093e2f74e = [];
  level.var_fe14fee093e2f74e[0] = 1;
  level.var_fe14fee093e2f74e[1] = 2;
  level.var_fe14fee093e2f74e[2] = 3;
  level.var_fe14fee093e2f74e[3] = 4;
  level.var_fe14fee093e2f74e[4] = 5;

  debug_init();
}

function function_9e839a47aa5c4ddf(params, weapon_name) {
  if(!isweapon(params.weapon)) {
    return;
  }

  if(params.weapon.basename == weapon_name) {
    if(!function_a6be57da5326f349()) {
      function_1873ace2fc909565(0);
    }

    thread function_836659818eb54851();
    thread function_19f029f13b831941(params, weapon_name);
    thread function_771654199f99429e(params, weapon_name);
    thread function_db102f3e5a246206(params, weapon_name);
    thread function_b4befc185db69bc2(params, weapon_name);
    thread function_18a5cad72fa7ddbc(params, weapon_name);
    function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90);

    if(!utility::ent_flag("locust_ww_tutorial")) {
      utility::ent_flag_set("locust_ww_tutorial");
      thread ww_shared::show_hud_tutorial_message(&"zm_sat_locust/ww_tutorial_message", 15);
    }
  } else {
    foreach(var_340b519b43d6921e, tendril in self.var_cf2db5a60ed4c5d8) {
      tendril delete();
      self.var_cf2db5a60ed4c5d8[var_340b519b43d6921e] = undefined;
    }

    utility::function_32b24db3127bff40("ww_locust_tether", "off");
    utility::function_32b24db3127bff40("ww_locust_charge", "off");
    utility::function_32b24db3127bff40("ww_locust_fireball_charge", "off");
    self notify(#"hash_ab64622ff9844c59");
  }

  self.var_dce7b5a89390451 = 0;
  self.var_7ef92b7af95f2256 = 0;
}

function function_18a5cad72fa7ddbc(params, weapon_name) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");

  while(true) {
    self waittill(#"weapon_inspect");
    var_e5853acfff9c9960 = self.var_8fc3bd58462d8f90;
    start_time = gettime();
    function_1873ace2fc909565(0);

    while(self function_985124b0e1e74f2e() && gettime() < start_time + 4640) {
      waitframe();
    }

    function_1873ace2fc909565(var_e5853acfff9c9960 + self.var_8fc3bd58462d8f90);
  }
}

function function_469d9f6327f3ca55(params) {
  corpse = self getcorpseentity();

  if(self.var_9fae86fa742c4263 && corpse) {
    stopFXOnTag(utility::getfx("ww_locust_tendril_hit"), corpse, "j_spine4");
    stopFXOnTag(utility::getfx("ww_locust_tendril_hit_pap"), corpse, "j_spine4");
  }

  var_f32b9305e5dde3f = utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");

  if(isPlayer(params.eattacker) && params.sweapon.basename == var_f32b9305e5dde3f) {
    params.eattacker function_5c33f8896eb22787(4);

    iprintlnbold("<dev string:x24>" + params.eattacker function_a6be57da5326f349());
  }
}

function private function_836659818eb54851() {
  self notify(#"hash_58510925285657e3");
  self endon(#"hash_58510925285657e3");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");

  while(true) {
    offhand = self getheldoffhand();

    if(offhand.basename != "none" && !self.var_3c847f761961a03a) {
      self.var_3c847f761961a03a = 1;

      if(offhand.type == "grenade" || offhand.type == "script") {
        thread function_d586ef9cb44225a(offhand);
      } else {
        function_797fd9f49f8e8302(offhand);
      }
    } else if(offhand.basename == "none" && self.var_3c847f761961a03a) {
      self.var_3c847f761961a03a = 0;
      self notify(#"hash_e60a880f147b4b9c");

      if(self.var_2c7a381c95d6dd8b) {
        if(self.var_2c7a381c95d6dd8b == "both") {
          self notify(#"locust_ww_offhand_both_unequipped");
        }

        self.var_2c7a381c95d6dd8b = undefined;
        function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90);
      }
    }

    waitframe();
  }
}

function function_797fd9f49f8e8302(offhand) {
  if(offhand.offhandtype == "primary" || offhand.basename == "sat_combataxe_zm" || offhand.basename == "sat_impact_grenade_zm" || offhand.basename == "sat_thermobaric_grenade_zm") {
    self.var_2c7a381c95d6dd8b = "both";
  } else {
    self.var_2c7a381c95d6dd8b = "left";
  }

  function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90);
}

function private function_d586ef9cb44225a(offhand) {
  self notify(#"hash_70b847b86e9c1ecc");
  self endon(#"hash_70b847b86e9c1ecc");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");
  self endon(#"hash_e60a880f147b4b9c");
  function_797fd9f49f8e8302(offhand);

  if(issubstr(offhand.basename, "perk")) {
    wait 2.5;
  } else {
    self waittill(#"grenade_fire", grenade, weapon);
  }

  if(offhand.offhandtype == "secondary") {
    wait 0.3;
    self.var_2c7a381c95d6dd8b = undefined;
    function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90);
    self notify(#"hash_e60a880f147b4b9c");
  }
}

function private function_b4befc185db69bc2(params, weapon_name) {
  self notify(#"hash_c187ca07e358dc1c");
  self endon(#"hash_c187ca07e358dc1c");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");

  while(true) {
    self waittill(#"melee_fired");
    current_time = gettime();

    if(!isDefined(self.var_7190727ec94749eb)) {
      self.var_7190727ec94749eb = 0;
    }

    if(!isDefined(self.var_7ef92b7af95f2256)) {
      self.var_7ef92b7af95f2256 = 0;
    }

    var_91a1b31e7a0b7c5 = self.var_7190727ec94749eb + 200 > current_time;
    var_5930a2e5389be280 = self.var_7ef92b7af95f2256 + 200 > current_time;

    if(!var_91a1b31e7a0b7c5 && !var_5930a2e5389be280) {
      var_1faa2f7a7df21c95 = utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"m_mod_faster_melee");
      wait_time = var_1faa2f7a7df21c95 ? 0.27 : 0.45;
      wait wait_time;
      dmg_struct = {
        #sweapon: params.weapon, #idamage: 1750
      };
      function_43cbce9601886ed1(dmg_struct, undefined, 3, 1);
      waitframe();
    }
  }
}

function private function_db102f3e5a246206(params, weapon_name) {
  self notify(#"hash_2a96e0a90bb45f19");
  self endon(#"hash_2a96e0a90bb45f19");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");

  if(!self.var_cf2db5a60ed4c5d8) {
    self.var_cf2db5a60ed4c5d8 = [];
  }

  while(true) {
    if(function_a6be57da5326f349() >= 100 && !self.var_740de866b8cf5ceb) {
      var_6dba8695187633e = 0;

      foreach(target_player in level.players) {
        var_5d422162957a0378 = target_player.var_cf2db5a60ed4c5d8[self.entnum] || self.var_cf2db5a60ed4c5d8[target_player.entnum];
        var_6dba8695187633e = !var_5d422162957a0378 && !target_player.var_740de866b8cf5ceb;

        if(var_6dba8695187633e && self != target_player && isPlayer(self) && isPlayer(target_player) && function_a512dfca5d3792ff(target_player, 512, weapon_name, 0)) {
          var_26e3d59458ae1395 = max(function_4db604a9108b8c1b(), target_player function_4db604a9108b8c1b());
          var_d96b0be254aa0d05 = var_26e3d59458ae1395 ? "_pap" : "";
          vfx_name = function_c4bdbd02b5d1c627("locust_ww_tendril_fx");
          self.var_cf2db5a60ed4c5d8[target_player.entnum] = playfxontagsbetweenclients(utility::getfx("locust_ww_tendril_fx" + var_d96b0be254aa0d05), self, "tag_fx_2", target_player, "tag_fx_2");
          thread function_d465438b086416c2(target_player, 512, weapon_name);
        }
      }
    } else {
      utility::function_32b24db3127bff40("ww_locust_tether", "off");
    }

    waitframe();
  }
}

function function_d465438b086416c2(player, var_49b50d9604d6df78, weapon_name) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");

  while(player function_a512dfca5d3792ff(self, var_49b50d9604d6df78, weapon_name, 1)) {
    wait 0.1;
  }

  if(self.var_cf2db5a60ed4c5d8[player.entnum]) {
    self.var_cf2db5a60ed4c5d8[player.entnum] delete();
    self.var_cf2db5a60ed4c5d8[player.entnum] = undefined;
  }
}

function function_a512dfca5d3792ff(player, var_49b50d9604d6df78, weapon_name, do_damage) {
  if(!(isDefined(player) && isDefined(self))) {
    return false;
  }

  if(player.var_740de866b8cf5ceb || self.var_740de866b8cf5ceb) {
    return false;
  }

  var_13cc7d9054ac7231 = self getcurrentweapon();
  player_weapon = player getcurrentweapon();
  var_90785d9b4ba07180 = var_13cc7d9054ac7231.basename == weapon_name && player_weapon.basename == weapon_name;
  var_a09d89fcf671659c = function_a6be57da5326f349() >= 100 && player function_a6be57da5326f349() >= 100;
  var_ea89917cf883873e = !isalive(self) || !isalive(player);
  var_35a9572dbb569360 = vehicle::is_in_vehicle() || player vehicle::is_in_vehicle();
  var_343afccde2833150 = player::isinlaststand(self) || player player::isinlaststand(player);
  var_e503994557e9877c = self.team == player.team;

  if(var_90785d9b4ba07180 && var_a09d89fcf671659c && !var_ea89917cf883873e && !var_35a9572dbb569360 && !var_343afccde2833150 && var_e503994557e9877c) {
    var_daef6b450b55b705 = self gettagorigin("tag_weapon_right");
    var_daef68450b55b06c = player gettagorigin("tag_weapon_right");
    var_9c9f604f49279920 = distancesquared(var_daef6b450b55b705, var_daef68450b55b06c) < var_49b50d9604d6df78 * var_49b50d9604d6df78;

    if(var_9c9f604f49279920) {
      contents = trace::create_solid_ai_contents();
      trace_results = trace::ray_trace_get_all_results(var_daef6b450b55b705, var_daef68450b55b06c, [player, self], contents);

      trace_results[#"debugdata"] = undefined;

      current_time = gettime();

      foreach(hit in trace_results) {
        var_bee4b6bbfed0c55b = hit["entity"];

        if(!var_bee4b6bbfed0c55b || !isai(var_bee4b6bbfed0c55b) && !isPlayer(var_bee4b6bbfed0c55b)) {
          return false;
        }
      }

      if(do_damage) {
        var_26e3d59458ae1395 = max(function_4db604a9108b8c1b(), player function_4db604a9108b8c1b());
        var_d96b0be254aa0d05 = var_26e3d59458ae1395 ? "_pap" : "";
        utility::function_32b24db3127bff40("ww_locust_tether", "on" + var_d96b0be254aa0d05);
        player utility::function_32b24db3127bff40("ww_locust_tether", "on" + var_d96b0be254aa0d05);
        var_13823dcc3247acd2 = level.var_fe14fee093e2f74e[var_26e3d59458ae1395] ?? 1;
        round_difficulty = self.var_13518fb33ec73cc ?? namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
        var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
        var_16418a56eb3ddecd = var_1a1c333cb875e7e1 * 0.05 * var_13823dcc3247acd2;

        foreach(hit in trace_results) {
          var_bee4b6bbfed0c55b = hit["entity"];
          position = hit["position"];

          if(var_bee4b6bbfed0c55b.team != self.team && isai(var_bee4b6bbfed0c55b) && !var_bee4b6bbfed0c55b isragdoll() && (!var_bee4b6bbfed0c55b.var_488f1e2ef639de11 || var_bee4b6bbfed0c55b.var_488f1e2ef639de11 < current_time)) {
            hitpos = hit["position"];
            var_bee4b6bbfed0c55b dodamage(var_16418a56eb3ddecd, position, self, self, "MOD_FIRE", var_13cc7d9054ac7231, hitpos, undefined, 65536);
            var_bee4b6bbfed0c55b dodamage(var_16418a56eb3ddecd, position, player, player, "MOD_FIRE", player_weapon, hitpos, undefined, 65536);
            var_bee4b6bbfed0c55b.var_a933ff6f2cf57681 = current_time;
            var_bee4b6bbfed0c55b.var_488f1e2ef639de11 = current_time + 1000;

            if(var_bee4b6bbfed0c55b.health > 0 && !var_bee4b6bbfed0c55b.var_9fae86fa742c4263) {
              vfx_name = var_26e3d59458ae1395 ? "ww_locust_tendril_hit_pap" : "ww_locust_tendril_hit";
              var_720829cf0f63b417 = utility::getfx(vfx_name);
              var_bee4b6bbfed0c55b.var_9fae86fa742c4263 = 1;
              playFXOnTag(var_720829cf0f63b417, var_bee4b6bbfed0c55b, "j_spine4");
              var_bee4b6bbfed0c55b thread function_1758d288f5a27706(var_720829cf0f63b417, "j_spine4");
            }
          }
        }
      }

      return true;
    }
  }

  return false;
}

function private function_1758d288f5a27706(vfx_name, tag_name) {
  self notify(#"hash_3a02615b1b1291a7");
  self endon(#"hash_3a02615b1b1291a7");
  level endon(#"game_ended");

  while(true) {
    if(!self.var_a933ff6f2cf57681 || self.var_a933ff6f2cf57681 + 1000 < gettime()) {
      if(isalive(self) && !self isragdoll()) {
        stopFXOnTag(vfx_name, self, tag_name);
      }

      self.var_9fae86fa742c4263 = 0;
      break;
    }

    wait 1;
  }
}

function private function_19f029f13b831941(params, weapon_name) {
  self notify(#"hash_43f37d0e19955215");
  self endon(#"hash_43f37d0e19955215");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");

  while(true) {
    self waittill(#"heavy_melee_in");

    if(self.var_8fc3bd58462d8f90 > 40) {
      utility::function_32b24db3127bff40("ww_locust_fireball_charge", "on");
    }

    var_83dd02b25113169a = utility::waittill_any_return("heavy_melee_start", "locust_ww_offhand_both_unequipped", "mantle_start");

    if(var_83dd02b25113169a != "heavy_melee_start") {
      utility::function_32b24db3127bff40("ww_locust_fireball_charge", "off");
      continue;
    }

    self waittill(#"melee_fired");
    var_34c56ad7156f6a53 = function_a6be57da5326f349();

    if(var_34c56ad7156f6a53 && var_34c56ad7156f6a53 >= 40) {
      thread function_1ee152b65a6bf46a(params, weapon_name);
    }

    self.var_7ef92b7af95f2256 = gettime();
    utility::function_32b24db3127bff40("ww_locust_fireball_charge", "off");
    waitframe();
  }
}

function private function_771654199f99429e(params, weapon_name) {
  self notify(#"hash_ac14ff55282a057c");
  self endon(#"hash_ac14ff55282a057c");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");

  while(true) {
    self waittill(#"hash_644acb9daca14c49");
    self.var_dce7b5a89390451 = 1;
    self waittill(#"melee_fired");
    var_1cbb67ee01fc8fe4 = anglesToForward(self getplayerangles()) * 15 + self getEye();
    var_4bb11d45f96aa15d = anglesToForward(self getplayerangles()) * 128 + self getEye();
    trace = trace::ray_trace(var_1cbb67ee01fc8fe4, var_4bb11d45f96aa15d);
    dmg_struct = {
      #sweapon: params.weapon, #vpoint: trace["position"]
    };
    function_5416e3717ab44ccc(dmg_struct, self);
    self.var_dce7b5a89390451 = 0;
    self.var_7190727ec94749eb = gettime();
    waitframe();
  }
}

function private function_1ee152b65a6bf46a(params, weapon_name) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ab64622ff9844c59");
  function_7393b46fd33b2ce6(params, weapon_name);
}

function private function_7393b46fd33b2ce6(params, weapon_name) {
  var_54525b29d016b37 = 0;
  var_ae4a4b027c8fd43e = [];
  var_ae4a4b027c8fd43e[0] = 0;
  var_ae4a4b027c8fd43e[1] = 5;
  var_ae4a4b027c8fd43e[2] = -5;
  var_ae4a4b027c8fd43e[3] = 10;
  var_ae4a4b027c8fd43e[4] = -10;
  var_cd7a6ec2a08f3dd1 = [];
  var_cd7a6ec2a08f3dd1[0] = 0;
  var_cd7a6ec2a08f3dd1[1] = -2.5;
  var_cd7a6ec2a08f3dd1[2] = -2.5;
  var_cd7a6ec2a08f3dd1[3] = 2.5;
  var_cd7a6ec2a08f3dd1[4] = 2.5;
  var_951c89546ec50477 = function_4db604a9108b8c1b();
  attachment_array = var_951c89546ec50477 ? ["sat_ww_locust_fireball_pack"] : [];
  var_68a7c3d3b3fe12a7 = makeweapon(utility::function_d0cb6b33aff40a94(#"hash_11a70248f1a9f7bf"), attachment_array);

  if(function_a6be57da5326f349() >= 40) {
    dir = anglesToForward(self getgunangles() + (var_cd7a6ec2a08f3dd1[var_54525b29d016b37], var_ae4a4b027c8fd43e[var_54525b29d016b37], 0));
    startpos = self getvieworigin() + dir * 25;
    endpos = startpos + dir * 5000;
    Fireball = weapon_utility::_magicbullet(var_68a7c3d3b3fe12a7, startpos, endpos, self);
    Fireball.glgrenadeparent = params.weapon;
    var_54525b29d016b37++;
    function_5c33f8896eb22787(-40);
  }

  iprintlnbold("<dev string:x24>" + function_a6be57da5326f349());
}

function function_2a2e34878c6c6595(dmg_struct) {
  if(!isent(self)) {
    return dmg_struct.idamage;
  }

  if(!isPlayer(dmg_struct.eattacker)) {
    return dmg_struct.idamage;
  }

  player = dmg_struct.eattacker;
  var_951c89546ec50477 = player function_4db604a9108b8c1b();

  if(level.var_80b41dd94cf5bb1b[var_951c89546ec50477]) {
    dmg_struct.idamage *= level.var_80b41dd94cf5bb1b[var_951c89546ec50477];
  }

  if(self.aicategory == "boss") {
    dmg_struct.idamage *= 1;
  }

  if(var_951c89546ec50477) {
    utility::ent_flag_set("locust_ww_burned_pap");
  } else {
    utility::ent_flag_set("locust_ww_burned");
  }

  var_bf7220629fffac55 = var_951c89546ec50477 ? "_locust_ww_pap" : "_locust_ww";

  if(!self.status_effects["burn"] || self.status_effects["burn"].size == 0) {
    weapon_name = utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");
    effect_burn::burn(5, 500, 1, player, weapon_name, var_bf7220629fffac55, player, "fire", 0, dmg_struct.sweapon);
  }

  return dmg_struct.idamage;
}

function function_2631fd6016e01143(dmg_struct) {
  zombie_damage::function_4c0271ca813287de(dmg_struct);

  if(self.aicategory == "boss") {
    dmg_struct.idamage *= 1;
  }

  if(dmg_struct.smeansofdeath != "MOD_MELEE") {
    return dmg_struct.idamage;
  }

  player = dmg_struct.eattacker;

  if(!isPlayer(player) || !isalive(player)) {
    return dmg_struct.idamage;
  }

  var_1a7a881c4d4ee823 = dmg_struct.idflags & 1;
  var_a733b80a976997ff = dmg_struct.idflags & 8388608;
  var_127835d004d24b49 = dmg_struct.idflags & 262144;
  var_535573a3993f7ceb = player.var_dce7b5a89390451;

  if(var_535573a3993f7ceb) {
    vfx_name = player function_c4bdbd02b5d1c627("locust_ww_on_hit_vfx");
    playFX(utility::getfx(vfx_name), dmg_struct.vpoint);
  } else if(var_127835d004d24b49) {
    vfx_name = player function_c4bdbd02b5d1c627("locust_ww_on_hit_left_vfx");
    playFX(utility::getfx(vfx_name), dmg_struct.vpoint);
  } else {
    vfx_name = player function_c4bdbd02b5d1c627("locust_ww_on_hit_right_vfx");
    playFX(utility::getfx(vfx_name), dmg_struct.vpoint);
  }

  if(!var_1a7a881c4d4ee823 && !var_a733b80a976997ff) {
    player thread function_43cbce9601886ed1(dmg_struct, self, 2);

    if(var_535573a3993f7ceb) {}
  }

  return dmg_struct.idamage;
}

function function_5416e3717ab44ccc(dmg_struct, player) {
  vfx_name = function_c4bdbd02b5d1c627("locust_ww_chain_blast_vfx");
  playFX(utility::getfx(vfx_name), dmg_struct.vpoint);
  zombies = getaiarrayinradius(dmg_struct.vpoint, 96, zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(isalive(zombie) && !zombie isragdoll()) {
      var_ec1a978aca4d77e7 = zombie tagexists("j_spine4") ? zombie gettagorigin("j_spine4") : zombie getcentroid();
      zombie dodamage(4750, var_ec1a978aca4d77e7, player, player, "MOD_FIRE", dmg_struct.sweapon, dmg_struct.shitloc, undefined, 8388608);
    }
  }
}

function private function_43cbce9601886ed1(dmg_struct, var_164142d9c29dd703, var_23eb83a1bbc168b2, var_afa8af79c2184f92) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_1cbb67ee01fc8fe4 = anglesToForward(self getplayerangles()) * 64 + self getEye();
  var_4bb11d45f96aa15d = anglesToForward(self getplayerangles()) * 80 + self getEye();
  ignore_ents = [self];

  if(isent(var_164142d9c29dd703)) {
    ignore_ents[ignore_ents.size] = var_164142d9c29dd703;
  }

  trace = trace::sphere_trace_get_all_results(var_1cbb67ee01fc8fe4, var_4bb11d45f96aa15d, 48, ignore_ents, undefined, undefined, 1);
  zombies = [];
  var_2d79a2fd69966a66 = [];

  foreach(trace_result in trace) {
    var_af1feabe896eff01 = isai(trace_result["entity"]) && isalive(trace_result["entity"]) && !isDefined(trace_result["entity"].var_bd22ba6c600a23a3) && isDefined(trace_result["entity"].aicategory);
    var_84246a001bf6c654 = trace_result["scriptable"] && trace_result["scriptable"].type == "sat_zm_blocker_ice";
    var_f43573d8e8f812d4 = trace_result["entity"] && (trace_result["entity"].var_3814183d80a695cf || trace_result["entity"].var_5c69e153a78b5603);

    if(var_af1feabe896eff01 || var_84246a001bf6c654 || var_f43573d8e8f812d4) {
      if(var_84246a001bf6c654) {
        var_2d79a2fd69966a66 = arraycombineunique(var_2d79a2fd69966a66, [trace_result["scriptable"]]);
        continue;
      }

      if(var_f43573d8e8f812d4) {
        var_2d79a2fd69966a66 = arraycombineunique(var_2d79a2fd69966a66, [trace_result["entity"]]);
        continue;
      }

      if(trace_result["entity"] val::get("damage")) {
        zombies[zombies.size] = trace_result["entity"];
      }
    }
  }

  hit_count = 0;
  var_c561bffa4b89afc7 = self.var_dce7b5a89390451 ? 10000 : 1750;
  dflags = var_23eb83a1bbc168b2 > 1 ? 1 : undefined;
  dflags |= var_afa8af79c2184f92 ? 262144 : 0;

  while(zombies.size > 0 && hit_count < var_23eb83a1bbc168b2) {
    zombie = utility::function_4113d68e8e0a401f(zombies);
    zombies = arrayremove(zombies, zombie);

    if(isalive(zombie) && !zombie isragdoll()) {
      hit_count++;
      var_ec1a978aca4d77e7 = zombie tagexists("j_spine4") ? zombie gettagorigin("j_spine4") : zombie getcentroid();
      zombie dodamage(var_c561bffa4b89afc7, var_ec1a978aca4d77e7, self, self, "MOD_MELEE", dmg_struct.sweapon, dmg_struct.shitloc, undefined, dflags);
    }
  }

  foreach(Ice in var_2d79a2fd69966a66) {
    if(isent(Ice)) {
      var_ec1a978aca4d77e7 = Ice tagexists("j_spine4") ? Ice gettagorigin("j_spine4") : Ice getcentroid();
      Ice dodamage(var_c561bffa4b89afc7, var_ec1a978aca4d77e7, self, self, "MOD_MELEE", dmg_struct.sweapon, dmg_struct.shitloc, undefined, dflags);
      continue;
    }

    if(Ice isscriptable()) {
      Ice scriptabledodamage(var_c561bffa4b89afc7, self, self, Ice.origin + (0, 0, 10), undefined, "MOD_MELEE", dmg_struct.sweapon);
    }
  }
}

function function_bd201b7db51f6757(params) {
  if(params.str_powerup == "full_ammo") {
    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      var_f32b9305e5dde3f = utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");
      var_2dee1c96fa1e744d = player getweaponslistprimaries();

      foreach(weapon in var_2dee1c96fa1e744d) {
        if(weapon.basename == var_f32b9305e5dde3f) {
          player function_1873ace2fc909565(100);
        }
      }
    }
  }
}

function function_550fc240c7cabf5c() {
  if(self.isskipping) {
    function_44be397e3ccb151a();
    return;
  }

  foreach(player in level.players) {
    player function_6bbdd2f7d72b2d60(0, 1);
    player.var_740de866b8cf5ceb = 1;
  }
}

function function_44be397e3ccb151a() {
  foreach(player in level.players) {
    player function_6bbdd2f7d72b2d60(player.var_8fc3bd58462d8f90);
    player.var_740de866b8cf5ceb = 0;
  }
}

function function_d51da26af2e1168e(params) {
  params.player function_6bbdd2f7d72b2d60(0, 1, 1);
  params.player thread function_3ea2cba8f0457785(params);
}

function function_3ea2cba8f0457785(params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self waittill(#"hash_27f6236b0086be3c");
  weapon = self getcurrentweapon();

  if(weapon && weapon.basename == utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131")) {
    function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90, undefined, 1);
  }
}

function function_855be43f67b04cdd(params) {
  self.var_eb14b48839f431a = 1;
  function_6bbdd2f7d72b2d60(0, 1, 1);
}

function function_6064a66aee501487(params) {
  self.var_eb14b48839f431a = undefined;
  function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90, undefined, 1);
}

function function_184230d10f5a3bfd() {
  weaponname = utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");
  inventory = self getweaponslistall();

  foreach(weapon in inventory) {
    if(weapon.basename == weaponname) {
      return true;
    }
  }

  return false;
}

function function_5c33f8896eb22787(amount) {
  if(self.var_eb14b48839f431a) {
    return;
  }

  if(!isDefined(self.var_8fc3bd58462d8f90)) {
    self.var_8fc3bd58462d8f90 = 0;
  }

  self.var_8fc3bd58462d8f90 = clamp(self.var_8fc3bd58462d8f90 + amount, 0, 100);
  function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90);
}

function function_1873ace2fc909565(amount) {
  if(self.var_eb14b48839f431a) {
    return;
  }

  self.var_8fc3bd58462d8f90 = clamp(amount, 0, 100);
  function_6bbdd2f7d72b2d60(self.var_8fc3bd58462d8f90);
}

function function_6bbdd2f7d72b2d60(amount, turn_off, var_7c706822c26bde7e) {
  var_d96b0be254aa0d05 = function_4db604a9108b8c1b() ? "_pap" : "";
  weapon = self getcurrentweapon();
  var_cd79299cd556298 = var_7c706822c26bde7e || weapon && weapon.basename == utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");

  if(!var_cd79299cd556298 || !isDefined(amount)) {
    return;
  }

  if(self.var_2c7a381c95d6dd8b == "both" || turn_off) {
    self.var_740de866b8cf5ceb = 1;
    utility::function_32b24db3127bff40("ww_locust_tether", "off");
    utility::function_32b24db3127bff40("ww_locust_charge", "off");
    utility::function_32b24db3127bff40("ww_locust_fireball_charge", "off");
    return;
  }

  self.var_740de866b8cf5ceb = 0;

  if(amount >= 100) {
    if(self.var_2c7a381c95d6dd8b == "left") {
      utility::function_32b24db3127bff40("ww_locust_charge", "max_charge_right" + var_d96b0be254aa0d05);
    } else {
      utility::function_32b24db3127bff40("ww_locust_charge", "max_charge" + var_d96b0be254aa0d05);
    }

    return;
  }

  if(amount >= 80) {
    utility::function_32b24db3127bff40("ww_locust_charge", "high_charge" + var_d96b0be254aa0d05);
    return;
  }

  if(amount >= 40) {
    utility::function_32b24db3127bff40("ww_locust_charge", "low_charge" + var_d96b0be254aa0d05);
    return;
  }

  utility::function_32b24db3127bff40("ww_locust_charge", "no_charge" + var_d96b0be254aa0d05);
}

function function_a6be57da5326f349() {
  return self.var_8fc3bd58462d8f90;
}

function function_efd685233b44b1a5() {
  foreach(player in utility::get_alive_players(0)) {
    weapon = player getcurrentweapon();
    var_cd79299cd556298 = weapon && weapon.basename == utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");
    var_1fd74ef6a2437555 = distancesquared(self.origin, player.origin) < 16384;

    if(var_cd79299cd556298 && player.var_8fc3bd58462d8f90 >= 40 && var_1fd74ef6a2437555) {
      return true;
    }
  }

  return false;
}

function function_cc1d76ab2e16d9c0() {
  self notify(#"hash_c7d3638b294bd120");
  self endon(#"hash_c7d3638b294bd120");
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_ccee6b247de0c042 = &"zm_sat_locust/ww_tutorial_message";

  if(self.var_6b84e9800289f90d) {
    elem = self.var_6b84e9800289f90d;
    elem.alpha = 1;
  } else {
    elem = hud_util::createfontstring("default", 1);
  }

  elem hud_util::setpoint("CENTER", "CENTER", 0, 55);
  elem.label = var_ccee6b247de0c042;
  elem.archived = 0;
  elem.sort = 10;
  elem.showinkillcam = 0;
  self.var_6b84e9800289f90d = elem;
  wait self.var_420915a121e1cc41 ? 15 : 15;
  elem fadeovertime(0.5);
  elem.alpha = 0;
  wait 0.6;
  elem destroy();
  self.var_6b84e9800289f90d = undefined;
}

function function_4db604a9108b8c1b() {
  var_951c89546ec50477 = 0;
  var_f32b9305e5dde3f = utility::function_d0cb6b33aff40a94(#"hash_33d91b4ed0d33131");
  var_2dee1c96fa1e744d = self getweaponslistprimaries();

  foreach(weapon in var_2dee1c96fa1e744d) {
    if(weapon.basename == var_f32b9305e5dde3f) {
      var_951c89546ec50477 = namespace_9d8e359c3b1041e5::function_1d4087075103b248(weapon);
      break;
    }
  }

  return var_951c89546ec50477;
}

function function_c531ee6013cf3d72(params, var_234c601eadc766b4 = 1, var_5570990b563f7801 = 1) {
  var_b3cbd266eebbbb50 = params.meansofdeath ?? params.smeansofdeath;
  assert(isDefined(var_b3cbd266eebbbb50));
  assert(isDefined(params.objweapon));

  if(var_234c601eadc766b4 && utility::ismeleedamage(var_b3cbd266eebbbb50) && params.objweapon.basenamehash == % "sat_ww_locust_zm") {
    return true;
  }

  if(var_5570990b563f7801 && (damage::isprojectiledamage(var_b3cbd266eebbbb50) || var_b3cbd266eebbbb50 == "MOD_PROJECTILE_SPLASH") && params.objweapon.basenamehash == % "sat_ww_locust_fireball") {
    return true;
  }

  return false;
}

function function_c4bdbd02b5d1c627(vfx_name) {
  var_951c89546ec50477 = function_4db604a9108b8c1b();
  return var_951c89546ec50477 ? vfx_name + "_pap" : vfx_name;
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x34>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x59>", "<dev string:x6b>", &function_4abbf2e5e180bd1f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7f>", "<dev string:x92>", &function_89087a2bf1ecf3d9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa7>", "<dev string:xb9>", &function_82fe442f563781b3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xcd>", "<dev string:xde>", &function_42497d27bd8e8728);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf1>", "<dev string:x101>", &function_a04e3a800002f2ad);
  devgui::function_77df7fe7dd273e10();
}

function private function_4abbf2e5e180bd1f() {
  foreach(player in level.players) {
    player function_1873ace2fc909565(100);
  }
}

function private function_89087a2bf1ecf3d9() {
  foreach(player in level.players) {
    player function_1873ace2fc909565(80);
  }
}

function private function_82fe442f563781b3() {
  foreach(player in level.players) {
    player function_1873ace2fc909565(40);
  }
}

function private function_42497d27bd8e8728() {
  foreach(player in level.players) {
    player function_1873ace2fc909565(0);
  }
}

function private function_a04e3a800002f2ad() {
  foreach(player in level.players) {
    player thread function_9c4f3cf3fed6a550();
  }
}

function private function_9c4f3cf3fed6a550() {
  if(utility::flag("<dev string:x11a>")) {
    utility::flag_clear("<dev string:x11a>");
    return;
  } else {
    utility::flag_set("<dev string:x11a>");
  }

  level endon(#"hash_abbb7facbc8796c1");
  self endon(#"death_or_disconnect");
  function_1873ace2fc909565(100);

  for(;;) {
    if(function_a6be57da5326f349() <= 40) {
      function_1873ace2fc909565(100);
    }

    wait 1;
  }
}

# /