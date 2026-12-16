/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a3b4c41843af3da.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_7e83ad81bddd240;

function private autoexec __init__system__() {
  system::register(#"hash_f766d26998febd75", undefined, undefined, &init);
}

function init() {
  level endon(#"game_ended");
  level utility::flag_wait_all("zm_quest_initialized", "scriptables_ready");

  if(!getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    return;
  }

  level.var_2b6982932b3afba3 = zm_quest::get_quest(#"hash_cf9b2fa99529bc3c");
  level.var_2b6982932b3afba3.var_4cd01941158e784c = [];
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce = getEnt("hose_p", #targetname);
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce thread function_1cae5fee0c4d1536();
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_893a9e4975b60d9f = utility::spawn_tag_origin(level.var_2b6982932b3afba3.var_633a2f83821fc2ce.origin + (0, 0, 28), level.var_2b6982932b3afba3.var_633a2f83821fc2ce.angles);
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_893a9e4975b60d9f show();
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce linkTo(level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_893a9e4975b60d9f);
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_e7b887eec9312fb6 = getEnt("hose_t", #targetname);

  if(level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_e7b887eec9312fb6) {
    level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_e7b887eec9312fb6 setCanDamage(0);
  }

  level.var_2b6982932b3afba3.var_708dfb7fe7257d19 = utility::getStruct("hose_r", "targetname");
  level.var_2b6982932b3afba3.var_708dfb7fe7257d19.var_d80062320aad3dac = spawnscriptable("sat_zm_quest_scarab_hose_ee_sound", level.var_2b6982932b3afba3.var_708dfb7fe7257d19.origin, level.var_2b6982932b3afba3.var_708dfb7fe7257d19.angles);
  level utility::add_fx("hose_shared_fx", "vfx_t10_gameplay_zm_powerup_glow_green");
  level utility::add_fx("hose_fx_float", "vfx_sat_levels_zm_scarab_super_ee_reward");
  level.var_2b6982932b3afba3.var_6ed4a862674683dd = [undefined, #"1", #"2", #"3", #"4"].size - 1;
  level callback::add("on_round_start", &function_6817cea94108c4f7);
  level callback::add("zone_changed", &function_df076a29f68b34b9);
  level zm_quest::register_quest_step(#"hash_cf9b2fa99529bc3c", #"hash_678a7bd241731417", &function_7afd3f4509fbee16, &function_66dbc6276a8307f3);
  level zm_save::function_1f44a48caae2acbf();
  var_5303d71c1189452 = level zm_quest::function_73720cdf21c3cfd7(#"hash_cf9b2fa99529bc3c", #"hash_70bfa3b8a6ae4da0");

  if(var_5303d71c1189452) {
    level utility::flag_set("c_sat_zmb_scarab_hose_ee_mask_mask_redeemed");
  }

  level thread zm_quest::start_quest(#"hash_cf9b2fa99529bc3c");

  level thread function_481db36d29ca48bf();
}

function private function_1cae5fee0c4d1536() {
  level endon(#"game_ended");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.health = 100000;
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce setCanDamage(1);
  var_f48780e24e9d11d1 = 0;

  do {
    level.var_2b6982932b3afba3.var_633a2f83821fc2ce waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);
    level.var_2b6982932b3afba3.var_633a2f83821fc2ce.health = 100000;

    if(level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_closing") || level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_opening")) {
      continue;
    }

    if(!isPlayer(eattacker)) {
      continue;
    }

    if(smeansofdeath != "MOD_MELEE") {
      continue;
    }

    var_a4eaa7ae35cd12f4 = 0;
    rewardstruct = level.var_2b6982932b3afba3.var_4cd01941158e784c[eattacker getentitynumber()][2];

    if(rewardstruct.rewardtier >= [undefined, #"1", #"2", #"3", #"4"].size - 1 && !level utility::flag("c_sat_zmb_scarab_hose_ee_mask_mask_redeemed")) {
      var_a4eaa7ae35cd12f4 = 1;
    } else if(rewardstruct && !level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_open")) {
      if(!isDefined(level.var_2b6982932b3afba3.var_4cd01941158e784c[eattacker getentitynumber()][3])) {
        level.var_2b6982932b3afba3.var_4cd01941158e784c[eattacker getentitynumber()][3] = 0;
      }

      if(rewardstruct.rewardtier == var_f48780e24e9d11d1) {
        level.var_2b6982932b3afba3.var_4cd01941158e784c[eattacker getentitynumber()][3]++;
      } else {
        level.var_2b6982932b3afba3.var_4cd01941158e784c[eattacker getentitynumber()][3] = 0;
      }

      if(level.var_2b6982932b3afba3.var_4cd01941158e784c[eattacker getentitynumber()][3] >= 3) {
        level thread function_6817cea94108c4f7({
          #roundnumber: zm_utility::get_round_number()
        });
      }
    }

    var_f48780e24e9d11d1 = rewardstruct.rewardtier;

    if(level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_open")) {
      if(eattacker utility::ent_flag("perk_m_mod_active")) {
        playereyepos = eattacker getEye();
        endtracepos = playereyepos + anglesToForward(eattacker getplayerangles()) * 10000;
        a_trace = trace::ray_trace_ents(playereyepos, endtracepos, level.var_2b6982932b3afba3.var_633a2f83821fc2ce, undefined, undefined, undefined, 1);

        if(a_trace["hittype"] != "hittype_entity") {
          continue;
        }
      }

      level thread function_8d7bcbaadc68033(var_a4eaa7ae35cd12f4);
      continue;
    }

    level.var_2b6982932b3afba3.var_633a2f83821fc2ce thread function_f9fcd6557ea18dab(eattacker, var_a4eaa7ae35cd12f4);
  }
  while(true);
}

function private function_7afd3f4509fbee16(b_skipped, var_97787b06ac7d7c0f) {
  foreach(player in level.players) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      return;
    }

    navmeshpos = getclosestpointonnavmesh(player.origin);
    zone = zone_manager::function_90e5c3e2272b0130(navmeshpos);

    if(!namespace_b390d82c7dc91370::function_95af7a773f7c57d1(zone.zone_name)) {
      return;
    }

    var_28a0c73aa8cdb408 = level zm_quest::function_73720cdf21c3cfd7(#"hash_cf9b2fa99529bc3c", #"hash_8a35ae9dc24d329d") ?? zm_utility::get_round_number();
    level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][1] = var_28a0c73aa8cdb408;
  }

  level utility::flag_wait("init_pu_ee_models");
  var_7d1749d76868cceb = utility::getStructArray("pu_ee_spawn", "targetname");

  foreach(s_spawn in var_7d1749d76868cceb) {
    if(s_spawn.script_noteworthy != "full_ammo") {
      continue;
    }

    scriptable = s_spawn.scriptable;

    if(!scriptable.origin) {
      continue;
    }

    if(distancesquared(scriptable.origin, level.var_2b6982932b3afba3.var_633a2f83821fc2ce.origin) > squared(300)) {
      continue;
    }

    if(!isDefined(scriptable.var_d3160b7951e076d5)) {
      scriptable.var_d3160b7951e076d5 = [];
    }

    scriptable.var_d3160b7951e076d5[scriptable.var_d3160b7951e076d5.size] = &function_92a18c94f3757d52;
  }

  level waittill(#"never");
}

function private function_92a18c94f3757d52(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(smeansofdeath == "MOD_MELEE" && isPlayer(eattacker) && instance getscriptablehaspart("powerup_ee_model")) {
    return true;
  }

  return false;
}

function private function_df076a29f68b34b9(sparams) {
  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self)) {
    return;
  }

  if(utility::ent_flag("dance_ee_returning_to_safehouse")) {
    return;
  }

  var_8ae71adf8dda3776 = sparams.var_8ae71adf8dda3776;
  var_4150b9a37a00e385 = sparams.zone_struct;

  if(!namespace_b390d82c7dc91370::function_95af7a773f7c57d1(var_4150b9a37a00e385.zone_name)) {
    level.var_2b6982932b3afba3.var_4cd01941158e784c[self getentitynumber()] = undefined;
    level zm_quest::function_6265be8d0549e1b1(#"hash_cf9b2fa99529bc3c", #"hash_8a35ae9dc24d329d");
    return;
  }

  if(!namespace_b390d82c7dc91370::function_95af7a773f7c57d1(var_8ae71adf8dda3776.zone_name)) {
    var_28a0c73aa8cdb408 = level zm_quest::function_73720cdf21c3cfd7(#"hash_cf9b2fa99529bc3c", #"hash_8a35ae9dc24d329d") ?? zm_utility::get_round_number();
    level.var_2b6982932b3afba3.var_4cd01941158e784c[self getentitynumber()][1] = var_28a0c73aa8cdb408;
    level zm_quest::function_4eefe6de31f5ddab(#"hash_cf9b2fa99529bc3c", #"hash_8a35ae9dc24d329d", var_28a0c73aa8cdb408);
  }
}

function private function_6817cea94108c4f7(sparams) {
  roundnumber = sparams.roundnumber;
  level.var_2b6982932b3afba3.var_6fcefdda23136b8e = 0;

  foreach(player in level.players) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    if(!level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()]) {
      continue;
    }

    if(roundnumber < 5) {
      continue;
    }

    var_b0359416dc7807d7 = max(level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][1], 3);
    var_416d38fd620861ff = roundnumber - var_b0359416dc7807d7;
    rewardtier = int(var_416d38fd620861ff / 2);
    rewardtier = clamp(rewardtier, 0, [undefined, #"1", #"2", #"3", #"4"].size - 1);

    if(rewardtier < 1 || !rewardtier) {
      continue;
    }

    level.var_2b6982932b3afba3.var_6fcefdda23136b8e = max(level.var_2b6982932b3afba3.var_6fcefdda23136b8e, rewardtier);
    var_8a2288b435eb7df4 = level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][3] ?? 0;
    var_d81c51556ec99a50 = level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][2].rewardtier;

    if(var_d81c51556ec99a50 >= rewardtier && var_8a2288b435eb7df4 < 3) {
      continue;
    }

    level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][3] = 0;
    var_a2df0c82c76f136f = function_6f890c5547e3be36(rewardtier);
    spawnoptions = function_d08245f3ec2217eb(var_a2df0c82c76f136f);
    level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][2] = {
      #spawnoptions: spawnoptions, #var_a2df0c82c76f136f: var_a2df0c82c76f136f, #rewardtier: rewardtier
    };
    level.var_2b6982932b3afba3.var_708dfb7fe7257d19.var_d80062320aad3dac utility::function_32b24db3127bff40("sfx", "loop");
  }
}

function function_6f890c5547e3be36(rewardtier) {
  if(!isDefined(var_8b5270de14dff72e)) {
    var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1(%"hash_6cf7e4f22e034174", [undefined, #"1", #"2", #"3", #"4"][rewardtier]);
  }

  var_a2df0c82c76f136f = var_8b5270de14dff72e[0];
  return var_a2df0c82c76f136f;
}

function function_d08245f3ec2217eb(var_a2df0c82c76f136f, var_94266d263cb07c7e = 0) {
  spawnoffsets = function_207960beac5b1f9e(var_a2df0c82c76f136f, var_94266d263cb07c7e);
  spawnoptions = common_item::function_bc5ff2958b71a708(spawnoffsets.var_a8c6af7cb9b2202c, spawnoffsets.var_2eca63365db8f6e6);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.fxoriginoffset = spawnoffsets.fxoriginoffset;
  spawnoptions.var_8bd38228b6eddec7 = spawnoffsets.var_8bd38228b6eddec7;
  return spawnoptions;
}

function private function_207960beac5b1f9e(var_a2df0c82c76f136f, var_94266d263cb07c7e = 0) {
  itembundle = undefined;
  itemtype = undefined;

  if(!var_94266d263cb07c7e) {
    itembundle = getscriptbundle(var_a2df0c82c76f136f);
    itemtype = common_item::function_16e8c106491eeaca(itembundle);
  }

  var_a8c6af7cb9b2202c = level.var_2b6982932b3afba3.var_708dfb7fe7257d19.origin;
  var_2eca63365db8f6e6 = level.var_2b6982932b3afba3.var_708dfb7fe7257d19.angles;
  fxoriginoffset = undefined;
  var_8bd38228b6eddec7 = 0;

  if(itemtype == "weapon") {
    var_a8c6af7cb9b2202c += (4, 4, 6);
    var_2eca63365db8f6e6 += (-10, -90, 5);
    fxoriginoffset = anglestoup(var_2eca63365db8f6e6) * 1;
    fxoriginoffset += anglesToForward(var_2eca63365db8f6e6) * 6;
  } else if(itemtype == "revive") {
    var_a8c6af7cb9b2202c += (0, 0, 10);
    var_2eca63365db8f6e6 += (-90, 0, 0);
  } else if(itemtype == "perk") {
    var_a8c6af7cb9b2202c += (0, 0, 5);
    var_2eca63365db8f6e6 += (-10, 175, 5);
  } else if(itembundle.subtype == "aethertool") {
    var_a8c6af7cb9b2202c += (0, 0, -4);
    var_2eca63365db8f6e6 += (0, 90, 5);
  } else if(itemtype == "ammo") {
    var_a8c6af7cb9b2202c += (0, 0, 6);
  } else if(itembundle.ref == "t10_aethercrystal2" || itembundle.ref == "t10_aethercrystal3") {
    var_a8c6af7cb9b2202c += (-4, 0, 12.15);
    var_8bd38228b6eddec7 = 1;
  } else if(itembundle.ref == "zm_dinj") {
    var_a8c6af7cb9b2202c += (0, 0, 7);
  } else if(var_94266d263cb07c7e) {
    var_a8c6af7cb9b2202c += (-4, 0, 40) + anglesToForward(level.var_2b6982932b3afba3.var_708dfb7fe7257d19.angles) * 8;
    var_2eca63365db8f6e6 += (0, 90, 5);
  }

  return {
    #var_8bd38228b6eddec7: var_8bd38228b6eddec7, #fxoriginoffset: fxoriginoffset, #var_2eca63365db8f6e6: var_2eca63365db8f6e6, #var_a8c6af7cb9b2202c: var_a8c6af7cb9b2202c
  };
}

function private function_f9fcd6557ea18dab(player, var_a4eaa7ae35cd12f4 = 0) {
  level endon(#"game_ended");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce endon(#"painting_closed");

  if(isDefined(player) && player.interactions_disabled || !namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
    return;
  }

  if(level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_closing")) {
    return;
  }

  if(level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_open")) {
    return;
  }

  level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag_set("is_open");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag_set("is_opening");

  if(!isDefined(level.var_2b6982932b3afba3.var_e2372bf8baa9b078)) {
    level.var_2b6982932b3afba3.var_e2372bf8baa9b078 = [];
  }

  if(!level.var_2b6982932b3afba3.var_723ffd063b6b8807) {
    level.var_2b6982932b3afba3.var_723ffd063b6b8807 = 1;
    level thread player_banter::function_3b5ae9db63bad39(#"hash_e97d47e9bace091a", [player]);
  }

  rewardstruct = level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][2];

  if(rewardstruct) {
    if(var_a4eaa7ae35cd12f4) {
      var_a2df0c82c76f136f = function_6f890c5547e3be36(4);
      spawnoptions = function_d08245f3ec2217eb(var_a2df0c82c76f136f, 1);
      spawneditem = common_item::function_61c2c0251e742ffd(var_a2df0c82c76f136f, undefined, spawnoptions);
      playsoundatpos(level.var_2b6982932b3afba3.var_708dfb7fe7257d19.var_d80062320aad3dac.origin, "evt_ee_complete_success_stinger");
      spawneditem.var_94266d263cb07c7e = 1;
      spawneditem.var_54fed9d34b23024c = 0;
      fxoriginoffset = spawnoptions.fxoriginoffset;
    } else {
      spawneditem = common_item::function_61c2c0251e742ffd(rewardstruct.var_a2df0c82c76f136f, undefined, rewardstruct.spawnoptions);
      fxoriginoffset = rewardstruct.spawnoptions.fxoriginoffset;
      spawneditem.var_8bd38228b6eddec7 = rewardstruct.spawnoptions.var_8bd38228b6eddec7;
    }

    level.var_2b6982932b3afba3.var_e2372bf8baa9b078 = arraycombineunique(level.var_2b6982932b3afba3.var_e2372bf8baa9b078, [spawneditem]);
    spawneditem thread function_91837b2c3f32a056(player, var_a4eaa7ae35cd12f4, fxoriginoffset);
  }

  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_893a9e4975b60d9f rotateby((0, 0, -65), 0.75, 0.6, 0.15);
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce playSound("evt_scarab_painting_open");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::function_a9cdce367aa4fef5("painting_close_uid", 10, ["painting_closing", "painting_closed"], &function_8d7bcbaadc68033, var_a4eaa7ae35cd12f4);
  wait 0.75;
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag_clear("is_opening");
}

function private function_91837b2c3f32a056(player, var_94266d263cb07c7e = 0, fxoriginoffset) {
  level endon(#"game_ended");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce endon(#"painting_closed");
  var_a36109cfe0380749 = self.origin;
  var_af9c373e57bc48d7 = self.angles;
  fxangles = level.var_2b6982932b3afba3.var_708dfb7fe7257d19.angles;
  self.var_8b185b8b9d102c9e = utility::spawn_tag_origin(var_a36109cfe0380749, fxangles);
  self.var_8b185b8b9d102c9e show();
  thread utility::delete_on_death(self.var_8b185b8b9d102c9e);
  var_1ffe676c20f1ab14 = rotatevectorinverted(var_a36109cfe0380749 - self.var_8b185b8b9d102c9e.origin, self.var_8b185b8b9d102c9e.angles);

  if(fxoriginoffset) {
    var_1ffe676c20f1ab14 += fxoriginoffset;
  }

  var_fd2c51be9a30310e = combineanglesinverted(self.var_8b185b8b9d102c9e.angles, var_af9c373e57bc48d7);

  if(isent(self)) {
    self linkTo(self.var_8b185b8b9d102c9e, "tag_origin", var_1ffe676c20f1ab14, var_fd2c51be9a30310e);
  } else {
    utility::scriptable_setparententity(self.var_8b185b8b9d102c9e, var_1ffe676c20f1ab14, var_fd2c51be9a30310e);
  }

  playFXOnTag(utility::getfx("hose_fx_float"), self.var_8b185b8b9d102c9e, "tag_origin");

  if(var_94266d263cb07c7e) {
    foreach(var_be3ecae2182baa9 in level.players) {
      if(var_be3ecae2182baa9 == player) {
        continue;
      }

      self disablescriptableplayeruse(var_be3ecae2182baa9);
    }

    var_90029e1a8839ea9c = self.var_8b185b8b9d102c9e.origin + (0, 0, -42);
    self.var_8b185b8b9d102c9e moveTo(var_90029e1a8839ea9c, 0.75);
    wait 0.75;
    self.var_54fed9d34b23024c = 1;
  } else {
    thread function_d76273b09dea1897(player);
  }

  self.var_8b185b8b9d102c9e bobbing(anglestoup(fxangles), 2, 5, 5);
  self.var_35de80c7b58c9a95 = 1;
  self waittill(#"death");
  stopFXOnTag(utility::getfx("hose_fx_float"), self.var_8b185b8b9d102c9e, "tag_origin");

  if(self.var_f8919af0abdb8361) {
    stopFXOnTag(utility::getfx("hose_shared_fx"), self.var_f8919af0abdb8361, "tag_origin");
  }

  level.var_2b6982932b3afba3.var_e2372bf8baa9b078 = arrayremove(level.var_2b6982932b3afba3.var_e2372bf8baa9b078, self);

  if(self.pickedup) {
    level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][1] = zm_utility::get_round_number();
    level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][2] = undefined;
    level zm_quest::function_6265be8d0549e1b1(#"hash_cf9b2fa99529bc3c", #"hash_8a35ae9dc24d329d");

    if(var_94266d263cb07c7e) {
      level utility::flag_set("c_sat_zmb_scarab_hose_ee_mask_mask_redeemed");
      level zm_quest::function_4eefe6de31f5ddab(#"hash_cf9b2fa99529bc3c", #"hash_70bfa3b8a6ae4da0", 1);
    }
  }

  if(level.var_2b6982932b3afba3.var_e2372bf8baa9b078.size < 1) {
    var_49718a47ac4b6e86 = function_bed4b3a4e4fa0d4();

    if(level.var_2b6982932b3afba3.var_708dfb7fe7257d19.var_d80062320aad3dac utility::function_9f2c41c1dcc8c94("sfx", "loop") && var_49718a47ac4b6e86 < 1) {
      level.var_2b6982932b3afba3.var_708dfb7fe7257d19.var_d80062320aad3dac utility::function_32b24db3127bff40("sfx", "off");
    }

    level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::function_a9cdce367aa4fef5("painting_close_uid", 1.5, ["painting_closing", "painting_closed"], &function_8d7bcbaadc68033, var_94266d263cb07c7e);
  }

  if(self) {
    if(isent(self)) {
      self delete();
      return;
    }

    self freescriptable();
  }
}

function private function_d76273b09dea1897(owner) {
  level endon(#"game_ended");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce endon(#"painting_closed");
  self endon(#"death");
  owner endon(#"death_or_disconnect");

  foreach(var_be3ecae2182baa9 in level.players) {
    self disablescriptableplayeruse(var_be3ecae2182baa9);
  }

  wait 0.75;

  foreach(var_be3ecae2182baa9 in level.players) {
    if(var_be3ecae2182baa9 == owner) {
      self enablescriptableplayeruse(var_be3ecae2182baa9);
      continue;
    }

    self disablescriptableplayeruse(var_be3ecae2182baa9);
  }

  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_e7b887eec9312fb6.health = 100000;
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_e7b887eec9312fb6 setCanDamage(1);

  do {
    level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_e7b887eec9312fb6 waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);
  }
  while(smeansofdeath != "MOD_MELEE" || eattacker != owner);

  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_e7b887eec9312fb6 setCanDamage(0);
  stopFXOnTag(utility::getfx("hose_fx_float"), self.var_8b185b8b9d102c9e, "tag_origin");
  self.var_f8919af0abdb8361 = utility::spawn_tag_origin(self.origin, level.var_2b6982932b3afba3.var_708dfb7fe7257d19.angles);
  self.var_f8919af0abdb8361 show();
  thread utility::delete_on_death(self.var_f8919af0abdb8361);
  self.var_f8919af0abdb8361 linkTo(self.var_8b185b8b9d102c9e);
  playFXOnTag(utility::getfx("hose_shared_fx"), self.var_f8919af0abdb8361, "tag_origin");

  foreach(var_be3ecae2182baa9 in level.players) {
    if(var_be3ecae2182baa9 == owner) {
      continue;
    }

    self enablescriptableplayeruse(var_be3ecae2182baa9);
  }
}

function private function_bed4b3a4e4fa0d4() {
  var_49718a47ac4b6e86 = 0;

  foreach(player in level.players) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    if(level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][2]) {
      var_49718a47ac4b6e86++;
    }
  }

  return var_49718a47ac4b6e86;
}

function private function_8d7bcbaadc68033(var_94266d263cb07c7e) {
  if(!level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_open") || level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_opening") || level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag("is_closing")) {
    return;
  }

  level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag_set("is_closing");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce.var_893a9e4975b60d9f rotateby((0, 0, 65), 0.75, 0.6, 0.15);
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce playSound("evt_scarab_painting_close");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag_clear("is_open");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce notify(#"painting_closing");

  if(!var_94266d263cb07c7e) {
    wait 0.75;
  }

  foreach(spawneditem in level.var_2b6982932b3afba3.var_e2372bf8baa9b078) {
    if(spawneditem.var_94266d263cb07c7e || spawneditem.var_8bd38228b6eddec7) {
      var_2e5a0a5ffebde714 = spawneditem.var_8b185b8b9d102c9e.origin + anglesToForward(level.var_2b6982932b3afba3.var_708dfb7fe7257d19.angles) * 8 * -1;
      spawneditem.var_8b185b8b9d102c9e moveTo(var_2e5a0a5ffebde714, 1);
      wait 1;
    }

    if(spawneditem) {
      if(isent(spawneditem)) {
        spawneditem delete();
        continue;
      }

      spawneditem freescriptable();
    }
  }

  level.var_2b6982932b3afba3.var_e2372bf8baa9b078 = [];
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce utility::ent_flag_clear("is_closing");
  level.var_2b6982932b3afba3.var_633a2f83821fc2ce notify(#"painting_closed");
}

function private function_66dbc6276a8307f3(b_skipped, var_97787b06ac7d7c0f) {}

function function_481db36d29ca48bf() {
  zm_quest::function_bc99f123a684344f(#"hash_cf9b2fa99529bc3c");
  devgui::function_cd4e263c1f3018ae("<dev string:x24>", "<dev string:x36>", &function_d28f2a894398d88d);
  devgui::function_cd4e263c1f3018ae("<dev string:x48>", "<dev string:x5a>", &function_d28f2a894398d88d);
  devgui::function_cd4e263c1f3018ae("<dev string:x6c>", "<dev string:x7e>", &function_d28f2a894398d88d);
  zm_quest::function_394bdba74beda0aa();
}

function private function_d28f2a894398d88d(sparams) {
  rewardtier = int(sparams[0] ?? 0);

  foreach(player in level.players) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    var_a2df0c82c76f136f = function_6f890c5547e3be36(rewardtier);

    iprintlnbold("<dev string:x90>" + getxhashsourcename(var_a2df0c82c76f136f));

    spawnoptions = function_d08245f3ec2217eb(var_a2df0c82c76f136f);
    level.var_2b6982932b3afba3.var_4cd01941158e784c[player getentitynumber()][2] = {
      #spawnoptions: spawnoptions, #var_a2df0c82c76f136f: var_a2df0c82c76f136f, #rewardtier: rewardtier
    };
  }
}

# /