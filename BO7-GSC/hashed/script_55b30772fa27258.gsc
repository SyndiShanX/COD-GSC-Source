/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55b30772fa27258.gsc
*********************************************/

#using script_148f412c569f3293;
#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using script_2ac9beb1e2a3768f;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6995a3eb7d571a9f;
#using script_6b10011ac07f7291;
#using script_74256c1eb0dd700f;
#using script_7e49e414c2648d6f;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\laststand;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_4759598db99787a0;

function function_45df75d7cdcb6f3d() {
  var_ae8a55db6e6b142c = getEntArray("mech_base", "script_noteworthy");

  foreach(base in var_ae8a55db6e6b142c) {
    base hide();
    base notsolid();
  }
}

function function_d1b5458560cc92c4(var_1aa87fdc5abd09cb, linktoent) {
  var_7e9c756e8f490810 = getEntArray(var_1aa87fdc5abd09cb.target, "targetname");

  foreach(bit in var_7e9c756e8f490810) {
    bit show();
    bit solid();
    bit linkTo(linktoent);
  }

  self waittill(#"death");
  utility::array_delete(var_7e9c756e8f490810);
}

function function_46f2480ae7dc20(var_cbaab2ed6edf8fc7, forwardvector) {
  player = self;
  spawncenterpos = (0, 0, 0);

  if(isDefined(level.var_bc2fb4331f4527a8[0])) {
    spawncenterpos = level.var_bc2fb4331f4527a8[0].origin;
  } else {
    guys = getaiarray();

    if(guys.size == 0) {
      spawncenterpos = player.origin + anglesToForward(player.angles) * 512;
    } else {
      foreach(guy in guys) {
        spawncenterpos += guy.origin;
      }

      spawncenterpos /= guys.size;
    }
  }

  forwardvector = vectornormalize2(spawncenterpos - player.origin);
  heightent = namespace_9d8e359c3b1041e5::getkillstreakairstrikeheightentsharedfunc();
  heightoffset = isDefined(heightent) ? heightent.origin[2] + 7000 : 10000;
  missileoffset = spawncenterpos + (0, 0, heightoffset);
  var_cbaab2ed6edf8fc7 += 3000;
  startpos = missileoffset - forwardvector * var_cbaab2ed6edf8fc7;
  targetpos = spawncenterpos + (0, 0, int(heightoffset * 0.5));
  return [startpos, targetpos];
}

function function_d809107d214b0382() {
  var_ddf418d05908b2d6 = utility::getStruct("ability_struct_boss", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_active_camo", "super_survival_life_drain", #"default");
  }

  utility::registersharedfunc(#"hellstorm_missile", #"getcustomstartandtargetposition", &function_46f2480ae7dc20);

  if(!utility::issharedfuncdefined(#"dawg", #"hash_70fa1fdad51f3de7")) {
    utility::registersharedfunc(#"dawg", #"hash_70fa1fdad51f3de7", &function_d58be594fd97c04);
  }

  level thread function_43b3df9f8d922932();
  locs = utility::getStructArray("preplaced_care_package", "targetname");
  i = 0;

  if(locs.size > 0) {
    foreach(loc in locs) {
      owner = level.players[i];
      crate = ob_story_mission_utils::function_53ca684fc4aa8af3(owner, loc.origin, %"hash_1f9d4339f18de3bd", 1, 1, 0, 1);
      crate hudoutlineenable("outline_depth_purple");
      i++;

      if(i >= level.players.size) {
        i = 0;
      }
    }
  }
}

function function_e001ffa85988a1d() {
  self.var_124e2de335679c9a = [];
  self.var_124e2de335679c9a["hellstorm"] = [0, "ALL"];
  self.var_124e2de335679c9a["valkyrie"] = [0.5, "MOD_EXPLOSIVE"];
  self.var_124e2de335679c9a["_la_"] = [0.25, "ALL"];
  self.var_27df02d03462da8a["warmachine"] = [0.125, "MOD_GRENADE"];
  self.var_124e2de335679c9a["c4"] = [0.15, "MOD_EXPLOSIVE"];
  self.var_124e2de335679c9a["default_exp"] = [[0.5, "MOD_SPECIAL_KILL"], [0.125, "MOD_EXPLOSIVE"], [0.125, "MOD_GRENADE"], [0.1, "MOD_GRENADE_SPLASH"], [0.125, "MOD_PROJECTILE"], [0.1, "MOD_PROJECTILE_SPLASH"]];
}

function function_3dd28a8806ca671c(player) {
  var_d3fab306685486b8 = 0.2;
  var_de6ce1aa2d9a3789 = 0.15;
  var_2524163f2901595b = 0.2;
  var_e1cea5c2756a9cca = 0.15;
  var_24a1cba3b3b582f2 = 0.5;
  killstreaks = [%"hash_60f1f213ae016f4d", %"hash_2b306e9e970d1ee", %"hash_60f1f213ae016f4d", %"hash_2b306e9e970d1ee", %"hash_1f9d4339f18de3bd"];
  grenades = [[%"hash_408896eb553a943", %"hash_408896eb553a943", %"hash_408896eb553a943"], [%"hash_1e23d25496def26b", %"hash_1e23d25496def26b", %"hash_1e23d25496def26b"], [%"hash_73a788088dd890a9", %"hash_73a788088dd890a9", %"hash_73a788088dd890a9"], [%"hash_5b1b1d795bff9ea4", %"hash_5b1b1d795bff9ea4", %"hash_5b1b1d795bff9ea4"]];
  var_7b17acdf52aaca78 = [[%"hash_118b43ac86066420"], [%"hash_31db596db2877bef"], [%"hash_7c295908634509a0"], [%"hash_76bc8d3110cf0ac0"], [%"hash_1fd2164334010e2e"]];
  i = randomint(grenades.size);

  do {
    var_2d38aaa311c05ac2 = grenades[i];
    i = i == grenades.size - 1 ? 0 : i + 1;
  }
  while(var_2d38aaa311c05ac2[0] == level.var_aa57605ac9ef3be2);

  var_3b9083fbf404d968 = 0;

  foreach(weap in player.primaryweapons) {
    if(issubstr(weap.basename, "_ar_") || issubstr(weap.basename, "_ar_") || issubstr(weap.basename, "_dm_") || issubstr(weap.basename, "_sm_") || issubstr(weap.basename, "_lm_")) {
      var_3b9083fbf404d968 = 1;
      break;
    }
  }

  chance = var_3b9083fbf404d968 == 1 ? var_e1cea5c2756a9cca : var_24a1cba3b3b582f2;

  if(randomfloat(1) < chance) {
    var_2d38aaa311c05ac2 = utility::array_random(var_7b17acdf52aaca78);
  }

  var_e5123ab40c4e8867 = level.players.size == 1 && player laststand::function_7072b516e6cffb7c() <= 0;
  chance = var_e5123ab40c4e8867 ? var_2524163f2901595b : var_de6ce1aa2d9a3789;

  if(randomfloat(1) < chance) {
    var_2d38aaa311c05ac2 = [%"hash_35298bd2d2aff71f"];
  }

  if(level.players.size == 1) {
    if(randomfloat(1) < var_d3fab306685486b8) {
      var_2d38aaa311c05ac2 = [%"hash_39b0b8cd58bae2a0"];
    }
  }

  i = randomint(killstreaks.size);

  do {
    var_2d38aaa311c05ac2[var_2d38aaa311c05ac2.size] = killstreaks[i];
    i = i == killstreaks.size - 1 ? 0 : i + 1;
  }
  while(var_2d38aaa311c05ac2[var_2d38aaa311c05ac2.size] == level.var_b9435fe8e201d4d8);

  level.var_aa57605ac9ef3be2 = var_2d38aaa311c05ac2[0];
  level.var_b9435fe8e201d4d8 = var_2d38aaa311c05ac2[var_2d38aaa311c05ac2.size];
  return var_2d38aaa311c05ac2;
}

function function_9bedda19f128fc83(var_a420eb94012ab428) {
  if(!isDefined(level.var_e933362795125403)) {
    level.var_e933362795125403 = [];
  }

  if(!isDefined(level.var_4d488dbfc2f7794c)) {
    level.var_4d488dbfc2f7794c = [];
  }

  var_1d4c72ee77b47426 = [];

  foreach(crate in level.var_4d488dbfc2f7794c) {
    if(isDefined(crate)) {
      var_1d4c72ee77b47426[var_1d4c72ee77b47426.size] = crate;
    }
  }

  level.var_4d488dbfc2f7794c = var_1d4c72ee77b47426;
  var_364f19f9d42dce27 = var_a420eb94012ab428;
  var_4b0ae0b3bf4d7f48 = 3;

  if(level.players.size > 2) {
    var_4b0ae0b3bf4d7f48 = 4;
  }

  if(!isDefined(var_364f19f9d42dce27)) {
    var_364f19f9d42dce27 = var_4b0ae0b3bf4d7f48 - level.var_4d488dbfc2f7794c.size;
  }

  locs = utility::getStructArray("boss_supply_drop", "targetname");

  if(level.players.size > 1) {
    locs = arraycombine(locs, utility::getStructArray("boss_supply_drop_MP", "targetname"));
  }

  if(locs.size > 0) {
    var_a4d52433fc7000d = 0;

    for(i = 0; i < var_364f19f9d42dce27; i++) {
      if(var_a4d52433fc7000d >= level.players.size) {
        var_a4d52433fc7000d = 0;
      }

      owner = level.players[var_a4d52433fc7000d];
      var_f1d9ad602eff4890 = randomint(locs.size);
      var_4b5633bb09f45692 = var_f1d9ad602eff4890;
      var_8343f78d74b92f97 = undefined;

      do {
        loc = locs[var_f1d9ad602eff4890];
        var_57cd06008bb5f7f7 = 1;

        foreach(var_e264babd83487310 in level.var_e933362795125403) {
          if(loc != var_e264babd83487310) {
            var_8343f78d74b92f97 = loc;
          }

          if(loc == var_e264babd83487310 || distance2dsquared(loc.origin, var_e264babd83487310.origin) <= 1000000) {
            var_57cd06008bb5f7f7 = 0;
            break;
          }
        }

        if(!var_57cd06008bb5f7f7) {
          var_f1d9ad602eff4890++;

          if(var_f1d9ad602eff4890 >= locs.size) {
            var_f1d9ad602eff4890 = 0;
          }
        }

        if(var_f1d9ad602eff4890 == var_4b5633bb09f45692) {
          var_57cd06008bb5f7f7 = 1;

          if(isDefined(var_8343f78d74b92f97)) {
            loc = var_8343f78d74b92f97;
            continue;
          }

          loc = locs[var_4b5633bb09f45692];
        }
      }
      while(!var_57cd06008bb5f7f7 && var_4b5633bb09f45692 != var_f1d9ad602eff4890);

      level.var_e933362795125403 = arraycombine(level.var_e933362795125403, [loc]);
      position = loc.origin + (0, 0, 1000);
      spawnpoint = position;
      crate = ob_story_mission_utils::function_53ca684fc4aa8af3(owner, spawnpoint, undefined, 1, 1, 0, 1, &function_3dd28a8806ca671c);
      level notify(#"supply_drop");
      crate hudoutlineenable("outline_depth_purple");
      wait randomfloatrange(2, 5);
      crate thread function_9a40f18fadd2f5d0(loc);
      level.var_4d488dbfc2f7794c[level.var_4d488dbfc2f7794c.size] = crate;
      var_a4d52433fc7000d++;
    }
  }
}

function function_9a40f18fadd2f5d0(var_3c2ad75ba4b37100) {
  self waittill(#"death");
  level.var_e933362795125403 = arrayremove(level.var_e933362795125403, var_3c2ad75ba4b37100);
  wait 60;
  function_9bedda19f128fc83(1);
}

function function_4b52f294889aaf79(timer) {
  level endon(#"pause_minions");
  wait timer;
  utility::flag_clear("pause_minions");
}

function function_22aab5bb430883d9(activity, var_e91c35dda89df0a5) {
  self waittill(#"death");
  var_e09ea0a8e4ba4790 = self.var_e09ea0a8e4ba4790;
  activity ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15);
  level notify(#"hash_e8f0de6723d4e4c1");
  wait 10;

  if(isalive(var_e09ea0a8e4ba4790)) {
    var_e09ea0a8e4ba4790 namespace_49f5e05301c3fe38::function_9f8a59a3fc229213();
  }
}

function function_d2c2b06ddeb71db5(requestid, userdata) {
  if(utility::flag(userdata) || utility::flag("pause_minions") || isDefined(level.var_bc2fb4331f4527a8[0]) && level.var_bc2fb4331f4527a8[0] utility::ent_flag("disabled")) {
    return 1;
  }
}

function function_e5fb51e234237279(angle_step, height_offset, rotate_time, end_flag) {
  if(isDefined(end_flag)) {
    level endon(end_flag);
  }

  var_27fe11ac37bf2d94 = rotate_time / 3;

  while(!utility::flag(end_flag)) {
    self rotateTo(self.angles + angle_step, rotate_time, 0, 0);

    if(isDefined(height_offset)) {
      self moveTo(self.origin + height_offset, rotate_time, var_27fe11ac37bf2d94, var_27fe11ac37bf2d94);
    }

    wait rotate_time;
    self rotateTo(self.angles + angle_step, rotate_time, 0, 0);

    if(isDefined(height_offset)) {
      self moveTo(self.origin - height_offset, rotate_time, var_27fe11ac37bf2d94, var_27fe11ac37bf2d94);
    }

    wait rotate_time;
  }
}

function function_cd9e1f9a1a041792() {
  ents = getEntArray("temp_valkyrie_pickup", "targetname");

  foreach(ent in ents) {
    ent delete();
  }
}

function function_b7d4027a74dde1f1() {
  function_cd9e1f9a1a041792();
}

function function_4108c0bf68d1800c(var_75d3f386e5049e75, killstreak_name, hint_text, var_b906b12f841fbf6 = 0, z_offset = 0) {
  if(isent(var_75d3f386e5049e75) || isstruct(var_75d3f386e5049e75)) {
    struct = var_75d3f386e5049e75;
  } else {
    struct = utility::getStruct(var_75d3f386e5049e75, "targetname");
  }

  offset = (0, 0, z_offset);
  interact = interaction::register_interact(struct.origin + offset, 64, &function_ed4162782ca9223f, hint_text);
  interact setusableenabled(1);
  interact setuseholdduration("duration_medium");
  interact setuserange(48);
  interact.killstreak_name = killstreak_name;
  interact.var_b906b12f841fbf6 = var_b906b12f841fbf6;
  interact.ent = struct;
}

function function_ed4162782ca9223f(player) {
  self makeunusable();
  player killstreaks::awardkillstreak(self.killstreak_name);

  if(self.var_b906b12f841fbf6) {
    self.ent delete();
    return;
  }

  wait 3;
  self makeusable();
}

function function_f70ed84fe274b1b6(start_pos, base, activity, complete_flag, difficulty, var_51255efc04786ca0, var_927bf72ba354f366, var_ca9784364bd51ddf) {
  self endon(#"disabled");
  var_5aef8dd3d94f48e1 = 0.9;

  if(isDefined(base)) {
    base hide();
  }

  mech = self;
  mech.base = base;
  mech.ignoreall = 1;
  mech function_e001ffa85988a1d();

  if(level.players.size > 2) {
    mech.var_c4a8c2044cd7841b = 3;
  }

  thread namespace_bb2bd5f5af696f59::function_67e8df158fe9ce29();
  function_f98eda081cedaeff();
  mech val::set("mech", "death", 0);
  mech namespace_49f5e05301c3fe38::function_dcdb69dc09717b57(1);
  mech thread function_b54604fbe86a0ef9(activity, complete_flag, var_51255efc04786ca0, var_ca9784364bd51ddf);
  thread function_ee4e51185e3ec85c();
  mech thread namespace_49f5e05301c3fe38::showhealthbar();
  mech namespace_49f5e05301c3fe38::function_7fab323d73cd9077(var_5aef8dd3d94f48e1, "stop_spin");
  mech namespace_49f5e05301c3fe38::function_b61001a6d1d4412b(1);
  mech function_4b819102971da534();
  mech namespace_49f5e05301c3fe38::function_b61001a6d1d4412b(0);
  mech notify(#"landed");
  level notify(#"hash_e684436f9ec295d9");
  thread namespace_bb2bd5f5af696f59::function_f1436a95780d3552();
  var_55c089864d623417 = [1, 2, 3];

  if(getdvarint(@ "hash_5d83c5e65867f90e")) {
    mech thread namespace_49f5e05301c3fe38::function_44f88a399bba3744();
    wait 0.1;
    level notify(#"hash_42bf2389a88d055f");
  }

  if(!getdvarint(@ "hash_5d83c5e65867f90e")) {
    mech thread namespace_49f5e05301c3fe38::function_1f05f85c6d5cc5fd();
    var_c033cbe93a5e32e9 = 360;

    if(getdvarint(@ "hash_996b1afb6b81eeb1", 0)) {
      var_c033cbe93a5e32e9 = undefined;
    }

    var_f43861d710da92fe = level.players.size > 1;
    waitframe();
    mech thread namespace_49f5e05301c3fe38::function_d5988d1b28360f6a(min(var_55c089864d623417[difficulty] * 3, 4), var_c033cbe93a5e32e9, var_f43861d710da92fe);
    mech namespace_275c1ca75ab16d5::function_d47549347432056e();

    if(mech.health / mech.maxhealth > var_5aef8dd3d94f48e1) {
      utility::waittill_any_timeout(10, "spin_complete", "stop_spin");
    }

    mech notify(#"hash_5588a9fdca62f361");
    mech namespace_49f5e05301c3fe38::function_b61001a6d1d4412b(1);
    mech namespace_49f5e05301c3fe38::function_7fab323d73cd9077(0.5, "next_stage");
    var_33162a19b78484c6 = function_30dac490ca1c11f8();
    mech function_a6c278e91eb2eac(var_33162a19b78484c6);
    mech thread function_ad270acf70cb66b9();
    mech namespace_49f5e05301c3fe38::function_b61001a6d1d4412b(0);
    level notify(#"hash_42bf2389a88d055f");

    if(level.players.size > 2) {
      mech utility::delaythread(10, &namespace_49f5e05301c3fe38::function_9f8a59a3fc229213);
    }

    mech waittill(#"next_stage");
    mech namespace_49f5e05301c3fe38::function_b61001a6d1d4412b(1);
    mech namespace_49f5e05301c3fe38::function_7fab323d73cd9077(undefined, undefined);
    return_pos = mech.origin;
    mech function_4b819102971da534();
    level notify(#"mech_in_middle");
    mech namespace_49f5e05301c3fe38::function_b61001a6d1d4412b(0);
    var_f43861d710da92fe = level.players.size > 1;
    mech thread namespace_49f5e05301c3fe38::function_d5988d1b28360f6a(var_55c089864d623417[difficulty], undefined, var_f43861d710da92fe);
    mech thread namespace_275c1ca75ab16d5::function_946cc0027706220b();
    mech utility::delaythread(5, &namespace_49f5e05301c3fe38::function_9f8a59a3fc229213);
    pct = 1;
  }
}

function function_b54604fbe86a0ef9(activity, complete_flag, var_51255efc04786ca0, var_ca9784364bd51ddf) {
  mech = self;

  if(isDefined(var_51255efc04786ca0)) {
    var_51255efc04786ca0 thread scene::pre_stream(undefined, undefined, -1, var_51255efc04786ca0.script_noteworthy);
  }

  mech waittill(#"disabled");
  mech thread namespace_275c1ca75ab16d5::function_44f88a399bba3744();
  level notify(#"hash_7e2e909f4802e5e9");
  utility::flag_clear("mech_rotating");
  mech namespace_49f5e05301c3fe38::function_96c39e4482dfe299();
  var_9b1f620add7c1320 = complete_flag + "_use";
  var_12b7672edd09ad74 = mech gettagorigin("tag_barrel");
  var_26c7b42c8eeda510 = utility::spawn_script_origin(var_12b7672edd09ad74);
  var_26c7b42c8eeda510 linkTo(mech, "tag_barrel", (0, 0, 16), (0, 0, 0));
  objidpoolmanager::update_objective_onentity(mech.var_8029d4363972e15, var_26c7b42c8eeda510);
  objidpoolmanager::update_objective_setzoffset(mech.var_8029d4363972e15, 16);
  level.var_6fe05155beb36355++;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_6fe05155beb36355, 3);
  mech.interact = interaction::register_interact(var_26c7b42c8eeda510, 200, &finish_mech, &"sat_ob_story_missions/interact_commandeer", undefined, undefined, undefined, "HINT_BUTTON");
  mech.interact sethintdisplayrange(400);
  mech.interact sethintdisplayfov(360);
  mech.interact setusefov(60);
  level notify(#"finish_mech");
  level waittill(#"hash_ad45311b34cc0f29");
  utility::flag_set(var_9b1f620add7c1320);

  if(isDefined(var_51255efc04786ca0)) {
    mech namespace_49f5e05301c3fe38::function_ccda665fb3bc2582();
    ob_story_mission_utils::function_f20a9fe6c594f5b3(1);
    utility::array_call(level.var_16bcb99dd9df160c, &hide);
    level thread namespace_6d6019dc2e6fcbab::function_70013396bb42f6cc(level.players, "scene_sat_cin_libra_boss_phase_trans_01");
    level coop::function_520fd73ba7d8bf31(0, 0);
    var_51255efc04786ca0 scene::play(undefined, undefined, var_51255efc04786ca0.script_noteworthy);
    level thread namespace_6d6019dc2e6fcbab::function_52bc8194809997e8(level.players, "scene_sat_cin_libra_boss_phase_trans_01");
    ob_story_mission_utils::function_f20a9fe6c594f5b3(0);

    if(isDefined(var_ca9784364bd51ddf)) {
      model = getEnt("mech_control_room_destruction", "targetname");

      if(isDefined(model)) {
        model setModel(var_ca9784364bd51ddf);
      }
    }

    utility::array_call(level.var_16bcb99dd9df160c, &show);
  } else {
    mech thread utility::delaythread(10, &namespace_49f5e05301c3fe38::function_ccda665fb3bc2582);
  }

  utility::flag_set(complete_flag);
  var_26c7b42c8eeda510 delete();
}

function finish_mech(player) {
  level notify(#"hash_ad45311b34cc0f29");
}

function function_4b819102971da534() {
  self notify(#"hash_7602dae318a31755");
  thread namespace_275c1ca75ab16d5::function_4b819102971da534();
  self.var_e59e24fbb46d7d5e = 1;
  utility::flag_clear("mech_rotating");
  var_e06f22affc52b803 = utility::getStruct("mech_center", "targetname");
  self setgoalpos(self.origin);
  namespace_49f5e05301c3fe38::function_3cc8731d810f2b1a(var_e06f22affc52b803.origin);
  self.var_e59e24fbb46d7d5e = 0;
}

function function_a6c278e91eb2eac(var_67454c388e4d006a) {
  var_9b891661a90322ad = var_67454c388e4d006a.origin;

  if(self.var_e59e24fbb46d7d5e) {
    return;
  }

  self.var_e59e24fbb46d7d5e = 1;
  thread namespace_275c1ca75ab16d5::function_a6c278e91eb2eac();
  utility::flag_clear("mech_rotating");
  self notify(#"hash_d82eda0e495cc401");
  self setgoalpos(self.origin);
  namespace_49f5e05301c3fe38::function_be370ee8d86e6772(var_9b891661a90322ad);
  utility::flag_set("mech_rotating");
  self.var_e59e24fbb46d7d5e = 0;
  thread function_e86547dfffa718d1(var_67454c388e4d006a);
}

function function_e86547dfffa718d1(start_struct, direction) {
  self notify(#"hash_355c1c5d3183722b");
  self endon(#"hash_355c1c5d3183722b");
  self endon(#"hash_d82eda0e495cc401");
  self endon(#"death");
  self endon(#"hash_7602dae318a31755");
  target_player = self.var_76593250a908528e;

  if(!isDefined(target_player)) {
    [target_player] = sortbydistance(level.players, self.origin);
  }

  if(!isDefined(direction)) {
    var_1fb4002a3e328bb1 = function_2cdb8dc94cb3cf27(target_player);
    self.var_2666ca801f908f54 = var_1fb4002a3e328bb1;
    direction = var_1fb4002a3e328bb1;
  }

  if(!isDefined(start_struct)) {
    var_15c271c632374380 = vectorNormalize(target_player.origin - self.origin);
    start_struct = function_d072262753c68c4e(var_15c271c632374380);
  }

  path = function_2cdf7d05d7d53bd6(start_struct, direction);
  self setgoalpath(path);
  self waittill(#"goal");
  thread function_e86547dfffa718d1();
}

function function_2cdb8dc94cb3cf27(target_player) {
  center = utility::getStruct("mech_center", "targetname");

  if(isDefined(target_player) && isDefined(target_player.origin)) {
    var_c3b9b4327c03407 = vectorNormalize(target_player.origin - self.origin);
    var_348ca143d16bd3ae = vectorNormalize(center.origin - self.origin);
    var_348ca143d16bd3ae = (var_348ca143d16bd3ae[0], var_348ca143d16bd3ae[1], 0);
    var_4fdd7403f3db291 = vectortoangles(var_348ca143d16bd3ae);
    right_vec = anglestoright(var_4fdd7403f3db291);
    var_e5506b2b8bc72c18 = vectordot(right_vec, var_c3b9b4327c03407);

    if(var_e5506b2b8bc72c18 > 0) {
      return true;
    }
  }

  return false;
}

function function_2cdf7d05d7d53bd6(start_node, var_917187b60d7f0717 = 1) {
  path = [start_node];

  for(next_node = utility::getStruct(start_node.target, "targetname"); next_node != start_node && path.size < 16; next_node = utility::getStruct(next_node.target, "targetname")) {
    path[path.size] = next_node;
  }

  if(!var_917187b60d7f0717) {
    path = arrayreverse(path);
  }

  return path;
}

function function_f0b83a2a1383da24(var_9fa78644dbbd278a, end_flag) {
  utility::flag_wait("mech_rotating");

  while(!utility::flag(end_flag)) {
    var_9fa78644dbbd278a thread function_e5fb51e234237279((0, level.var_751f25d6e3a9d179 * 90, 0), (0, 0, 120), 60, "stop_mech_rotation");
    level utility::waittill_any("mech_rotating", "change_directions");
    var_9fa78644dbbd278a moveTo(var_9fa78644dbbd278a.origin, 0.1);
    var_9fa78644dbbd278a rotateTo(var_9fa78644dbbd278a.angles, 0.1);

    if(!utility::flag("mech_rotating")) {
      utility::flag_set("stop_mech_rotation");
      utility::flag_wait("mech_rotating");
      utility::flag_clear("stop_mech_rotation");
    }

    wait 0.1;
  }
}

function function_6ee49cd9718a9edf() {
  ents = getEntArray("dst_hull_front_panel", "script_noteworthy");
  ents = arraycombine(getEntArray("dst_hull_back_panel", "script_noteworthy"), ents);

  foreach(ent in ents) {
    ent.health = 500;
    ent setCanDamage(1);
    ent thread function_5cf7cdf07986a3a8();
  }
}

function function_5cf7cdf07986a3a8() {
  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, damagetype, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(damagetype == "MOD_EXPLOSIVE" || damagetype == "MOD_PROJECTILE" || damagetype == "MOD_PROJECTILE_SPLASH" || damagetype == "MOD_GRENADE_SPLASH") {
      self.health -= damage;
    }

    if(self.health <= 0) {
      var_4e150d63f7211cdc = utility::getStruct(self.target, "targetname");
      playFX(level._effect["boss_panel_destruction"], var_4e150d63f7211cdc.origin);
      self delete();
    }
  }
}

function function_ad270acf70cb66b9() {
  self notify(#"hash_810766fe06fc0973");
  self endon(#"hash_810766fe06fc0973");
  self endon(#"death");
  self endon(#"hash_7602dae318a31755");
  far_dist = squared(2000);
  buffer_time = utility::function_4b74c15943231980(10);
  var_3c1a6cc7fedd92e8 = utility::function_4b74c15943231980(10);
  var_c88b2e23277d47e9 = cos(22);

  if(!isDefined(level.var_751f25d6e3a9d179)) {
    level.var_751f25d6e3a9d179 = 1;
  }

  if(level.var_2707c74457c7e5fa.size < 1) {
    return;
  }

  jumptime = undefined;
  var_1f572417ab57178a = gettime();

  while(true) {
    var_1454decc673539de = undefined;
    curtime = gettime();

    if(isDefined(self.var_76593250a908528e) && curtime >= var_1f572417ab57178a) {
      if(distance2dsquared(self.var_76593250a908528e.origin, self.origin) > squared(1000)) {
        center = utility::getStruct("mech_center", "targetname");
        var_c3b9b4327c03407 = vectorNormalize(self.var_76593250a908528e.origin - self.origin);
        var_348ca143d16bd3ae = center.origin - self.origin;
        var_348ca143d16bd3ae = (var_348ca143d16bd3ae[0], var_348ca143d16bd3ae[1], 0);
        var_348ca143d16bd3ae = vectorNormalize(var_348ca143d16bd3ae);
        var_4fdd7403f3db291 = vectortoangles(var_348ca143d16bd3ae);
        var_c3b9b4327c03407 = vectorNormalize(self.var_76593250a908528e.origin - self.origin);
        var_94aa6b03eb88eff6 = vectordot(var_348ca143d16bd3ae, var_c3b9b4327c03407);

        if(var_94aa6b03eb88eff6 < var_c88b2e23277d47e9) {
          right_vec = anglestoright(var_4fdd7403f3db291);
          var_e5506b2b8bc72c18 = vectordot(right_vec, var_c3b9b4327c03407);

          if(var_e5506b2b8bc72c18 > 0) {
            var_2666ca801f908f54 = 1;
            var_15c271c632374380 = right_vec;
          } else {
            var_2666ca801f908f54 = 0;
            var_15c271c632374380 = anglestoleft(var_4fdd7403f3db291);
          }

          if(self.var_2666ca801f908f54 != var_2666ca801f908f54) {
            self.var_2666ca801f908f54 = var_2666ca801f908f54;
            level notify(#"change_directions");
            var_1f572417ab57178a = curtime + var_3c1a6cc7fedd92e8;
            start_node = function_d072262753c68c4e(var_15c271c632374380);
            thread function_e86547dfffa718d1(start_node, var_2666ca801f908f54);
          }
        }
      }
    }

    foreach(player in level.players) {
      if(isalive(player)) {
        if(player utility::isusingremote()) {
          waitframe();

          if(isDefined(jumptime)) {
            jumptime = curtime + buffer_time;
          }

          continue;
        }

        dist2 = distance2dsquared(self.origin, player.origin);

        if(dist2 < far_dist) {
          var_1454decc673539de = player;
          break;
        }
      }
    }

    if(!isDefined(var_1454decc673539de)) {
      if(!isDefined(jumptime)) {
        jumptime = curtime + buffer_time;
      }

      if(curtime >= jumptime) {
        var_862b4b715b2cf41 = function_30dac490ca1c11f8();
        function_a6c278e91eb2eac(var_862b4b715b2cf41);
        jumptime = undefined;
        var_1f572417ab57178a = curtime + var_3c1a6cc7fedd92e8;
      }
    } else {
      jumptime = undefined;
    }

    wait 0.2;
  }
}

function function_d072262753c68c4e(var_38e70b28c9e579ca) {
  nodes = utility::getStructArray("mech_path", "script_noteworthy");
  nodes = sortbydistance(nodes, self.origin);

  foreach(node in nodes) {
    var_1176eb1de39c18b7 = vectorNormalize(node.origin - self.origin);
    facing = vectordot(var_1176eb1de39c18b7, var_38e70b28c9e579ca);

    if(facing) {
      return node;
    }
  }
}

function function_30dac490ca1c11f8(var_80eb65c29de32dad) {
  if(!isDefined(level.var_2707c74457c7e5fa)) {
    level.var_2707c74457c7e5fa = [];
    structs = utility::getStructArray("mech_path", "script_noteworthy");

    foreach(struct in structs) {
      if(struct.script_parameters == "mech_jump_spot") {
        level.var_2707c74457c7e5fa[level.var_2707c74457c7e5fa.size] = struct;
      }
    }
  }

  level.var_2707c74457c7e5fa = function_628bac9faa9d1e86(level.var_2707c74457c7e5fa, self.origin, 1);
  var_862b4b715b2cf41 = undefined;
  var_e509721b282dd586 = undefined;
  var_4aab1759def536c8 = undefined;

  foreach(spot in level.var_2707c74457c7e5fa) {
    alive_players = function_46f9072493651dc9(level.players);
    alive_players = function_628bac9faa9d1e86(alive_players, spot.origin);
    var_e0af82a51db11137 = distance2dsquared(spot.origin, self.origin);

    foreach(player in alive_players) {
      var_2a5260d58ba8f19c = distance2dsquared(spot.origin, player.origin);

      if(var_e0af82a51db11137 > squared(1000) && var_2a5260d58ba8f19c <= squared(1000)) {
        var_862b4b715b2cf41 = spot;
        break;
      }

      if(var_e0af82a51db11137 > squared(1000) && (!isDefined(var_4aab1759def536c8) || var_2a5260d58ba8f19c < var_4aab1759def536c8)) {
        var_e509721b282dd586 = spot;
        var_4aab1759def536c8 = var_2a5260d58ba8f19c;
      }
    }

    if(isDefined(var_862b4b715b2cf41)) {
      break;
    }
  }

  if(!isDefined(var_862b4b715b2cf41)) {
    if(isDefined(var_e509721b282dd586)) {
      var_862b4b715b2cf41 = var_e509721b282dd586;
    } else {
      var_862b4b715b2cf41 = level.var_2707c74457c7e5fa[0];
    }
  }

  return var_862b4b715b2cf41;
}

function function_ee4e51185e3ec85c() {
  level notify(#"hash_fb2b24978142a68");
  level endon(#"hash_fb2b24978142a68");

  while(true) {
    foreach(idx, player in level.players) {
      if(player utility::isusingremote()) {
        player val::set("boss_remote", "ignoreme", 1);

        if(level.players.size == 1) {
          player.var_174539c022ebeb2a = "player" + string(idx);
          createnavrepulsor(player.var_174539c022ebeb2a, -1, player, 100, 1, "all");
        }

        continue;
      }

      player val::reset_all("boss_remote");

      if(isDefined(player.var_174539c022ebeb2a)) {
        destroynavrepulsor(player.var_174539c022ebeb2a);
        player.var_174539c022ebeb2a = undefined;
      }
    }

    waitframe();
  }
}

function function_12cfdd9aff763010() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, damagetype, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(!isPlayer(attacker)) {
      damage *= 10;
      self dodamage(damage, origin, attacker, inflictor, damagetype, objweapon, point);
    }
  }
}

function function_265bd78c35b9b392(targetname = "boss_teleport_trig") {
  level endon(#"hash_75fca2b07f009805");
  level.var_f38592aa86470a1 = utility::getStructArray("boss_teleport_spot", "targetname");
  trig = getEnt(targetname, #targetname);

  if(isDefined(trig)) {
    while(true) {
      trig waittill(#"trigger", player);

      if(isalive(player) && isPlayer(player)) {
        player thread function_252ab15d4a3e589c();
      }
    }
  }
}

function function_252ab15d4a3e589c() {
  self notify(#"hash_ffcf6132a9557bd7");
  self endon(#"hash_ffcf6132a9557bd7");
  self endon(#"death_or_disconnect");
  player = self;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 1, undefined, player);
  coop::teleport_player(player, utility::array_random(level.var_f38592aa86470a1), 1);
  player playsoundtoplayer("evt_libra_boss_escape_plr_reset", player);
}

function function_9fa25b5bd728adde() {
  wait 5;
  mech = self;

  if(!isDefined(level.var_e0815e5d5de8d6b7)) {
    var_f06c3d8143b76949 = mech gettagorigin("tag_turret_animate");

    sphere(var_f06c3d8143b76949, 200, (1, 0, 0), 0, 5000);

    mech.var_5af7b2900d5f8d01 = utility::spawn_script_origin(var_f06c3d8143b76949);
    mech.var_5af7b2900d5f8d01 linkTo(mech, "tag_turret_animate", (0, 0, 36), (0, 0, 0));
    objidpoolmanager::update_objective_onentity(mech.var_8029d4363972e15, mech.var_5af7b2900d5f8d01);
  }
}

function function_9ef33ab8ff32a8b0(entity, zoffset) {
  obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_boss");
  objidpoolmanager::update_objective_setzoffset(obj_id, zoffset);
  objidpoolmanager::objective_set_play_intro(obj_id, 1);
  objidpoolmanager::update_objective_onentity(obj_id, entity);
  return obj_id;
}

function function_f98eda081cedaeff() {
  if(isDefined(level.var_dff6459fcda4954e)) {
    return;
  }

  level.var_dff6459fcda4954e = 1;
  level.var_f480eef40cf3242c = squared(500);
  utility::registersharedfunc(#"hellstorm_missile", #"explode", &function_7d91b8b94ce52d79);
}

function function_7d91b8b94ce52d79(var_b7b609abde6844aa) {
  foreach(mech in level.var_bc2fb4331f4527a8) {
    if(distancesquared(mech.origin, var_b7b609abde6844aa) <= level.var_f480eef40cf3242c) {
      mech dodamage(mech.maxhealth * 0.5, var_b7b609abde6844aa, level.players[0], undefined, "MOD_SPECIAL_KILL");
    }
  }
}

function private function_d58be594fd97c04() {
  self function_78a8bbd6805e6296("custom_default_off", 1);
}

function private function_43b3df9f8d922932() {
  if(level.var_c6d8c0bfbbd2006b) {
    return;
  }

  volumes = getEntArray("bad_place_vol_dawg", "targetname");

  foreach(vol in volumes) {
    vol.bad_place = function_aafd9c2a00b86dba(vol, "custom_default_off");
  }

  level.var_c6d8c0bfbbd2006b = 1;
  level utility::flag_wait("stage3_done_use");

  foreach(vol in volumes) {
    if(vol.bad_place) {
      destroynavobstacle(vol.bad_place);
      vol delete();
    }
  }
}

function function_ae870145fa18889e() {
  level utility::flag_wait("scriptables_ready");
  var_1e4789c484eb49d7 = utility::getStructArray("boss_ff_base", "targetname");
  utility::array_thread(var_1e4789c484eb49d7, &function_8511bf2391abd491);
  utility::flag_wait("show_ffs");

  if(!utility::flag("skip_boss_ff_fx")) {
    thread namespace_bb2bd5f5af696f59::function_bf06f14babb043ae();
  }
}

function private function_8511bf2391abd491() {
  models = utility::getStructArray(self.target, "targetname");
  parts = getEntArray(self.target, "targetname");

  foreach(part in parts) {
    if(part.script_noteworthy == "boss_ff_clip") {
      part connectpaths();
    }

    part notsolid();
    part hide();
  }

  utility::flag_wait("show_ffs");

  if(!utility::flag("skip_boss_ff_fx")) {
    wait randomfloatrange(0, 7);
  }

  FF = undefined;

  foreach(part in parts) {
    if(part.script_noteworthy == "boss_ff") {
      var_f16b0dee4d05adb5 = part;
      continue;
    }

    if(part.script_noteworthy == "boss_ff_scriptable") {
      continue;
    }

    if(part.script_noteworthy == "boss_ff_clip") {
      part show();
      part solid();
      part disconnectPaths();
      continue;
    }

    part thread function_8154dc68e8dbfd82();

    if(!utility::flag("skip_boss_ff_fx")) {
      wait 1;
    }
  }

  foreach(struct in models) {
    part = spawn("script_model", struct.origin);
    part.angles = struct.angles;
    part hide();
    part setModel(struct.script_noteworthy);
    part thread function_8154dc68e8dbfd82();
    parts[parts.size] = part;
  }

  if(!utility::flag("skip_boss_ff_fx")) {
    wait randomfloatrange(1.5, 2.5);
  }

  if(isDefined(var_f16b0dee4d05adb5)) {
    var_f16b0dee4d05adb5 show();
    var_f16b0dee4d05adb5 solid();
    var_f16b0dee4d05adb5.audio_loop = snd::play("amb_force_field_lp", var_f16b0dee4d05adb5.origin);
    thread snd::play("amb_force_field_switch_on", var_f16b0dee4d05adb5.origin);
  }

  FF = spawnscriptable(self.script_noteworthy, self.origin, self.angles);
  FF setscriptablepartstate(#"main", #"Startup");
  utility::flag_wait("stage3_done");

  if(isDefined(FF.audio_loop)) {
    snd::stop(FF.audio_loop);
    FF.audio_loop = undefined;
  }

  utility::array_delete(parts);
}

function function_8154dc68e8dbfd82() {
  final_pos = self.origin;
  fx_tag = undefined;

  if(!utility::flag("skip_boss_ff_fx")) {
    var_582ff014313634f9 = randomfloatrange(0.2, 0.22);
    fx_tag = spawn("script_model", self.origin, 0, 1);
    fx_tag.angles = vectortoangles(anglestoup(self.angles));
    fx_tag setModel("tag_origin");
    waitframe();
    wait randomfloatrange(0.2, 0.8);
    playFXOnTag(utility::getfx("vfx_sat_levels_mp_ob_libra_cradle_sphere_valve_release_1"), fx_tag, "tag_origin");
    wait 0.182564;
    self.origin -= anglestoup(self.angles) * 112;
  }

  self show();
  self solid();

  if(!utility::flag("skip_boss_ff_fx")) {
    self moveTo(final_pos, var_582ff014313634f9);
    stopFXOnTag(utility::getfx("vfx_sat_levels_mp_ob_libra_cradle_sphere_valve_release_1"), fx_tag, "tag_origin");
    wait 5;
    fx_tag delete();
  }
}

function function_2d37e08140a1a007() {
  level utility::flag_wait("scriptables_ready");
  spots = utility::getStructArray("boss_cradle_crate_pos", "targetname");

  if(!isDefined(crates)) {
    crates = [];
  }

  foreach(spot in spots) {
    if(!isDefined(spot.angles)) {
      spot.angles = (0, 0, 0);
    }

    crate = spawnscriptable("sat_storage_lift_bot_crate", spot.origin, spot.angles);
    crate function_7653c765b6c7b815();
    crate setscriptablepartstate(#"cradle_shipment_crate", #"visible");
    crates[crates.size] = crate;
  }

  utility::flag_wait("enable_boss_cradle_crates");
  thread namespace_bb2bd5f5af696f59::function_5b0f2ff22ee2d9cb();
  utility::array_thread(crates, &function_7281b85917a955d6);
}

function function_7281b85917a955d6() {
  crate = self;
  wait randomfloatrange(0.1, 5.9562);
  crate setscriptablepartstate(#"cradle_shipment_crate", #"unusable_trap_sprung");
  var_2f38e25b9bc92af4 = crate.origin;
  snd::play([0.1, "eqp_bomb_beep_mock_test_01", 0], var_2f38e25b9bc92af4);
  wait 2.5;
  playFX(utility::getfx("boss_cradle_bomb_explode"), crate.origin);
  snd::play("exp_cradle_crate", var_2f38e25b9bc92af4);
  crate thread function_8eee4c197d16ef2c();
}

function function_8eee4c197d16ef2c() {
  var_250c778d5d10419a = 165;
  crate = self;
  var_2f38e25b9bc92af4 = crate.origin;
  playFX(utility::getfx("boss_cradle_bomb_cloud"), crate.origin - (0, 0, 4));
  crate freescriptable();
  trigger = spawn("trigger_radius", var_2f38e25b9bc92af4, 0, var_250c778d5d10419a, 120);

  while(true) {
    trigger waittill(#"trigger", player);
    thread function_50ec7e34d059dab7(player);
  }

  trigger delete();
}

function function_50ec7e34d059dab7(player) {
  var_e4c29202c791e7e2 = 3;

  if(!isDefined(player.var_fab69ddee1af6edf)) {
    player.var_fab69ddee1af6edf = 1;
    var_b90be963b4b0bb7e = [player];
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_e4c29202c791e7e2, undefined, var_b90be963b4b0bb7e, undefined, undefined, 1);
    wait var_e4c29202c791e7e2;
    player.var_fab69ddee1af6edf = undefined;
  }
}

function function_95ebb5b311234fc8(start_pos, base, activity, complete_flag, difficulty, var_51255efc04786ca0, var_927bf72ba354f366, var_ca9784364bd51ddf, var_4a4f75fef51ead17) {
  self endon(#"disabled");
  var_5aef8dd3d94f48e1 = 0.9;

  if(isDefined(base)) {
    base hide();
  }

  mech = self;
  mech.base = base;
  mech.ignoreall = 1;
  mech function_e001ffa85988a1d();

  if(level.players.size > 2) {
    mech.var_c4a8c2044cd7841b = 3;
  }

  function_f98eda081cedaeff();
  mech val::set("mech", "death", 0);
  thread function_ee4e51185e3ec85c();
  mech thread namespace_49f5e05301c3fe38::showhealthbar();
  mech utility::ent_flag_set("boss_bar_initialized");
  mech function_4b819102971da534();
  mech notify(#"landed");
  level notify(#"hash_e684436f9ec295d9");
  var_55c089864d623417 = [1, 2, 3];

  if(!getdvarint(@ "hash_5d83c5e65867f90e")) {
    mech thread namespace_49f5e05301c3fe38::function_1f05f85c6d5cc5fd();
    var_c033cbe93a5e32e9 = 360;

    if(getdvarint(@ "hash_996b1afb6b81eeb1", 0)) {
      var_c033cbe93a5e32e9 = undefined;
    }

    var_f43861d710da92fe = level.players.size > 1;

    if(ob::nightmare()) {
      var_f43861d710da92fe = 0;
    }

    waitframe();
    mech thread namespace_49f5e05301c3fe38::function_d5988d1b28360f6a(min(var_55c089864d623417[difficulty] * 3, 4), var_c033cbe93a5e32e9, var_f43861d710da92fe);
    mech namespace_275c1ca75ab16d5::function_d47549347432056e();

    if(mech.health / mech.maxhealth > var_5aef8dd3d94f48e1) {
      utility::waittill_any_timeout(10, "spin_complete", "stop_spin");
    }

    mech notify(#"hash_5588a9fdca62f361");
    mech.var_80eb65c29de32dad = 2;

    if(!mech.var_769b5f956f24d26b.disabled) {
      mech.var_769b5f956f24d26b.turreton = 1;
    }

    if(!mech.var_cc68585d473df8c2.disabled) {
      mech.var_cc68585d473df8c2.turreton = 1;
    }

    mech.var_69744639c4ce9f0 = mech.var_cbbaa03e3d35a64c;
    mech.var_cbbaa03e3d35a64c = undefined;
    mech thread namespace_49f5e05301c3fe38::function_8c62ee3a032b4b7();
    mech namespace_49f5e05301c3fe38::function_679bfd7407402152();
    mech namespace_49f5e05301c3fe38::function_7ffb938bb92ed685();
    mech utility::flag_set("mech_rotating");
  }
}

function function_9f96e43783063faa() {
  mech = self;
  mech endon(#"death");
  return_pos = mech.origin;
  mech function_4b819102971da534();
  level notify(#"mech_in_middle");
  mech namespace_49f5e05301c3fe38::function_b61001a6d1d4412b(0);
  mech thread namespace_49f5e05301c3fe38::function_1f05f85c6d5cc5fd();
  mech thread namespace_49f5e05301c3fe38::function_d5988d1b28360f6a(3, undefined, 1);
  mech thread namespace_275c1ca75ab16d5::function_946cc0027706220b();
  utility::waittill_any_timeout(10, "spin_complete", "stop_spin");
  mech notify(#"hash_5588a9fdca62f361");

  if(!mech.var_769b5f956f24d26b.disabled) {
    mech.var_769b5f956f24d26b.turreton = 1;
  }

  if(!mech.var_cc68585d473df8c2.disabled) {
    mech.var_cc68585d473df8c2.turreton = 1;
  }

  mech.var_69744639c4ce9f0 = mech.var_cbbaa03e3d35a64c;
  mech.var_cbbaa03e3d35a64c = undefined;
  mech thread namespace_49f5e05301c3fe38::function_8c62ee3a032b4b7();
  mech namespace_49f5e05301c3fe38::function_679bfd7407402152();
  mech namespace_49f5e05301c3fe38::function_7ffb938bb92ed685();
  mech utility::flag_set("mech_rotating");
}

function function_249fb430a585902() {
  mech = self;
  var_33162a19b78484c6 = function_30dac490ca1c11f8();
  mech function_a6c278e91eb2eac(var_33162a19b78484c6);
  mech thread function_ad270acf70cb66b9();
}