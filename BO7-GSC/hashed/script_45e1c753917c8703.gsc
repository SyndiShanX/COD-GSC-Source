/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45e1c753917c8703.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_332bce966c069a17;

function private autoexec __init__system__() {
  system::register(#"hash_58c19ab4edc19c0d", undefined, undefined, &function_30d895cfc06a27d2);
}

function function_30d895cfc06a27d2() {
  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  if(!function_3ba206e6aace782()) {
    return;
  }

  level thread function_c185f1873d783577();
}

function function_c185f1873d783577() {
  utility::waittill_any_timeout(5, "create_script_initialized");

  if(!getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    level utility::flag_wait_or_timeout("cursed_mode_validation_set", 120);
  }

  if(game_utility::getgametype() == "zm_rb_r_mod_survival") {
    poiname = function_64c3a9143299dacb();
    utility::registersharedfunc(#"hash_efe8522d8b2513b7", #"hash_b06a933c350e9601", &function_64c3a9143299dacb);
    level.var_103d11662a9d894b = utility::getStructArray(poiname + "_mrp_event", "script_noteworthy");
  } else {
    level.var_103d11662a9d894b = utility::getStructArray("mrp_event", "targetname");
  }

  if(!level.var_103d11662a9d894b.size > 0) {
    return;
  }

  map_name = game_utility::getmapname();

  if(map_name == "zm_sat_scarab" && level.var_103d11662a9d894b.size == 10) {
    level.var_103d11662a9d894b = arrayremove(level.var_103d11662a9d894b, level.var_103d11662a9d894b[9]);
    level.var_103d11662a9d894b = arrayremove(level.var_103d11662a9d894b, level.var_103d11662a9d894b[8]);
    level.var_103d11662a9d894b = arrayremove(level.var_103d11662a9d894b, level.var_103d11662a9d894b[7]);
    level.var_103d11662a9d894b = arrayremove(level.var_103d11662a9d894b, level.var_103d11662a9d894b[6]);
    level.var_103d11662a9d894b = arrayremove(level.var_103d11662a9d894b, level.var_103d11662a9d894b[5]);
  }

  level.var_91763476a6e378fe = undefined;

  if(game_utility::getgametype() != "zm_rb_rh_mod") {
    level.var_966e7e1f42f9a195 = getscriptbundle(%"hash_2d453bdcd3bb8569");
  } else {
    level.var_966e7e1f42f9a195 = getscriptbundle(%"hash_1fa040df87f446e8");
  }

  level callback::add("on_round_start", &on_round_start);
  level callback::add(#"player_used_item", &function_c3d4d1a63fa0bf9d);
  scriptable::scriptable_addnotifycallback("relic_mrp_destroyed", &relic_mrp_destroyed);
  level._effect[#"hash_175109772941d943"] = loadfxasset("vfx_t10_gameplay_zm_magic_box_bunny_rarity_white_disappear");
  level._effect[#"hash_3b59ef50164a3dd0"] = loadfxasset("vfx_t10_gameplay_zm_magic_box_bunny_rarity_white");

  level thread function_5096f5d9217aada6();
}

function function_64c3a9143299dacb() {
  dvar_hash = hashcat(@ "scr_", level.mapname, "_survival_poi");
  return getDvar(dvar_hash, "null");
}

function private on_round_start(params) {
  if(!level.var_103d11662a9d894b.size > 0) {
    return;
  }

  if(getdvarint(@ "hash_f1113aa7ae2acb17", 0)) {
    foreach(var_c1725b874a9b98bf in level.var_103d11662a9d894b) {
      function_cc6cbe1b074934ea(var_c1725b874a9b98bf);
    }

    return;
  }

  var_d135f928b19777ae = level.var_966e7e1f42f9a195.spawnchance * 100;

  if(utility::percent_chance(var_d135f928b19777ae)) {
    index = randomintrange(0, level.var_103d11662a9d894b.size);
    spawn_struct = level.var_103d11662a9d894b[index];

    if(spawn_struct) {
      level function_cc6cbe1b074934ea(spawn_struct);
    }
  }
}

function private function_cc6cbe1b074934ea(spawn_struct) {
  if(!level.var_7b4a8d359bf67f40 > 0 && !getdvarint(@ "hash_f1113aa7ae2acb17", 0)) {
    return;
  }

  if(level.var_4857036439a479b5.var_88199b319e187762 && !getdvarint(@ "hash_f1113aa7ae2acb17", 0)) {
    level.var_4857036439a479b5 freescriptable();
  }

  if(level.var_91763476a6e378fe && !getdvarint(@ "hash_f1113aa7ae2acb17", 0)) {
    level function_5634bcc35b0cc156(level.var_91763476a6e378fe);
  }

  level.var_91763476a6e378fe = utility::spawn_model(level.var_966e7e1f42f9a195.eventmodel, spawn_struct.origin, spawn_struct.angles);
  level.var_91763476a6e378fe setscriptablepartstate(#"base", #"default", 0);
  level.var_91763476a6e378fe setscriptablepartstate(#"damage", #"alive", 0);
  level.var_91763476a6e378fe setscriptablepartstate(#"icon", #"active", 0);
  level.var_91763476a6e378fe = interaction::function_2558ae94964fd952(level.var_91763476a6e378fe getlinkedscriptableinstance(), &function_847f7bb734850ad7);
  level.var_91763476a6e378fe.var_14e0b9ed22714f4e = 1;
  level.var_91763476a6e378fe.spawn_struct = spawn_struct;
  level.var_91763476a6e378fe.entity setCanDamage(1);
  var_8ba819582d95df67 = undefined;
  var_e7a1ca4f89860f9e = level.var_91763476a6e378fe.entity gettagorigin("J_easter_egg");
  var_dce2a6c8e1732434 = level.var_91763476a6e378fe.entity gettagangles("J_easter_egg");

  if(level.var_7b4a8d359bf67f40 > 0) {
    spawnoptions = common_item::function_bc5ff2958b71a708(var_e7a1ca4f89860f9e, var_dce2a6c8e1732434);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.dropradiusscale = 0;
    spawnoptions.critical = 1;
    positioningdata = common_item::function_b4bee4333994e45a(var_e7a1ca4f89860f9e, var_dce2a6c8e1732434);
    var_18b64c6c1aca81ee = randomintrange(0, 100);
    tier1_chance = 0;
    tier2_chance = 0;
    tier3_chance = 0;
    var_18126b4d448ed35c = undefined;
    reward_tier = 0;
    var_b84e104ff308f65 = undefined;

    switch (level.var_7b4a8d359bf67f40) {
      case 1:
        var_18126b4d448ed35c = level.var_966e7e1f42f9a195.var_8ae17ca76487286a;
        break;
      case 2:
        var_18126b4d448ed35c = level.var_966e7e1f42f9a195.var_c4d4d230a2be4f85;
        break;
      case 3:
        var_18126b4d448ed35c = level.var_966e7e1f42f9a195.var_9c1d2891b1c97c08;
        break;
    }

    tier1_chance = var_18126b4d448ed35c.var_e9b519071e5a11e8 ?? 0;
    tier2_chance = var_18126b4d448ed35c.var_7a7362428327eb25 ?? 0;
    tier3_chance = var_18126b4d448ed35c.var_ebd4cae95e264b3e ?? 0;

    if(var_18b64c6c1aca81ee < tier3_chance) {
      reward_tier = 3;
    } else if(var_18b64c6c1aca81ee < tier2_chance + tier3_chance && var_18b64c6c1aca81ee >= tier3_chance) {
      reward_tier = 2;
    } else {
      reward_tier = 1;
    }

    switch (reward_tier) {
      case 1:
        var_b84e104ff308f65 = level.var_966e7e1f42f9a195.var_e812e904e6ed98e;
        break;
      case 2:
        var_b84e104ff308f65 = level.var_966e7e1f42f9a195.var_a5e2e996deb8f9ed;
        break;
      case 3:
        var_b84e104ff308f65 = level.var_966e7e1f42f9a195.var_e04bbe555cbd90d4;
        break;
    }

    if(var_b84e104ff308f65) {
      var_b5ed735e1ed20c04 = getscriptbundle(var_b84e104ff308f65);
      level.var_4857036439a479b5 = common_item::function_2352d25db9e97696(var_b5ed735e1ed20c04, 1, positioningdata, spawnoptions);
      level.var_4857036439a479b5 function_7653c765b6c7b815();
      level.var_4857036439a479b5.bundle = var_b5ed735e1ed20c04;
      level.var_4857036439a479b5.var_88199b319e187762 = 1;
      level.var_4857036439a479b5.tier = reward_tier;
      e_mover = utility::spawn_model("tag_origin", var_e7a1ca4f89860f9e, var_dce2a6c8e1732434);
      level.var_4857036439a479b5 utility::scriptable_setparententity(e_mover);
      e_mover linkTo(level.var_91763476a6e378fe.entity, "J_easter_egg");
    }

    level thread function_60f1589153d1e1fa();
  }
}

function private function_60f1589153d1e1fa() {
  level endon(#"hash_469f754a99c0d5f8");
  lifetime = level.var_966e7e1f42f9a195.lifetime;
  wait lifetime;

  if(level.var_4857036439a479b5.var_88199b319e187762) {
    level.var_4857036439a479b5 freescriptable();
  }

  if(level.var_91763476a6e378fe) {
    level thread function_5634bcc35b0cc156(level.var_91763476a6e378fe);
  }
}

function private function_5634bcc35b0cc156(var_b2e77f75af7b8165, var_d39c53f1e6835e32) {
  level notify(#"hash_469f754a99c0d5f8");

  if(var_b2e77f75af7b8165) {
    if(var_d39c53f1e6835e32) {
      var_b2e77f75af7b8165 setscriptablepartstate(#"damage", #"dead", 0);
    }

    if(var_b2e77f75af7b8165.entity) {
      var_b2e77f75af7b8165.entity setCanDamage(0);
      pos = var_b2e77f75af7b8165.entity.origin;
    }

    wait 0.3;

    if(pos) {
      playFX(level._effect[#"hash_175109772941d943"], pos);
    }

    if(var_b2e77f75af7b8165.entity) {
      var_b2e77f75af7b8165.entity delete();
    }
  }
}

function private function_847f7bb734850ad7(instance, note, param, var_64ffacba090c91be) {
  if(!instance.var_14e0b9ed22714f4e) {
    return;
  }

  instance thread function_84247bce09fb158e();
}

function private relic_mrp_destroyed(instance, note, param, var_64ffacba090c91be) {
  if(!instance.var_14e0b9ed22714f4e) {
    return;
  }

  level thread function_84247bce09fb158e(instance);
}

function function_84247bce09fb158e(var_9da707631d998828) {
  map_name = game_utility::getmapname();

  if(map_name == "zm_sat_scarab") {
    [var_a6365f40ac11641b] = utility::getStructArray(var_9da707631d998828.spawn_struct.target, "targetname");
  } else {
    var_a6365f40ac11641b = utility::getStruct(var_9da707631d998828.spawn_struct.target, "targetname");
  }

  level thread function_5634bcc35b0cc156(var_9da707631d998828, 1);

  if(level.var_4857036439a479b5) {
    origin = level.var_4857036439a479b5.origin;
    angles = level.var_4857036439a479b5.angles;
    bundle = level.var_4857036439a479b5.bundle;
    tier = level.var_4857036439a479b5.tier;
    level.var_4857036439a479b5 freescriptable();
    spawn_options = common_item::function_f5dfaa3bbdf99a33(var_a6365f40ac11641b.origin, origin);
    spawn_options.var_23d3495c57d61bdf = 1;
    spawn_options.var_b8402e625c429a31 = 1;
    spawn_options.var_90cdc5dbcd319e5d = 1;
    spawn_options.var_9161cf0784b6951d = 1;
    positioningdata = common_item::function_b4bee4333994e45a(origin, angles);
    level.var_4857036439a479b5 = common_item::function_61c2c0251e742ffd(bundle, 1, spawn_options);
    level.var_4857036439a479b5.var_ee6e77d4de743d14 = tier;
  }
}

function private function_c3d4d1a63fa0bf9d(params) {
  if(!params.item.var_ee6e77d4de743d14) {
    return;
  }

  tier = params.item.var_ee6e77d4de743d14;
  var_e9564cd22ae43276 = undefined;
  reward = undefined;
  count = 0;

  switch (tier) {
    case 1:
      var_e9564cd22ae43276 = level.var_966e7e1f42f9a195.var_11414237c992bf41.var_36ab00b9ea8953d4;
      reward = level.var_966e7e1f42f9a195.var_11414237c992bf41;
      count = 10;
      break;
    case 2:
      var_e9564cd22ae43276 = level.var_966e7e1f42f9a195.var_11413f37c992b8a8.var_36ab00b9ea8953d4;
      reward = level.var_966e7e1f42f9a195.var_11413f37c992b8a8;
      count = 22;
      break;
    case 3:
      var_e9564cd22ae43276 = level.var_966e7e1f42f9a195.var_11414037c992badb.var_36ab00b9ea8953d4;
      reward = level.var_966e7e1f42f9a195.var_11414037c992badb;
      count = 27;
      break;
  }

  if(var_e9564cd22ae43276) {
    spawnoptions = common_item::function_65c7b093a7001815(params.item.origin);
    common_item::function_577fe3f000fcb275(0.1, count, var_e9564cd22ae43276, spawnoptions);

    foreach(rewardref in reward.var_e03185bbc6167b4b) {
      switch (rewardref.var_e03185bbc6167b4b) {
        case #"map_wonder_weapon":
          if(level.mapname == "zm_sat_ruby" && !level utility::flag("ruby_wwq_complete")) {
            break;
          } else if(level.mapname == "zm_sat_locust" && !level utility::flag("ww_step_08")) {
            break;
          } else {
            var_a336d960051dc030 = level.var_8b6bf63f61fe01f9;
          }

          var_a336d960051dc030 = level.var_8b6bf63f61fe01f9;
          var_a8d9616bf2a0e802 = getscriptbundle(var_a336d960051dc030);
          possible_weapons = [];

          foreach(item in var_a8d9616bf2a0e802.itementries) {
            item_bundle = getscriptbundle(item.itemspawnentry);
            var_2e08e94c9cb1747c = getxhashasset(item_bundle.ref);

            if(level.weaponmetadata[var_2e08e94c9cb1747c].var_3e8739d232e1b023) {
              possible_weapons[possible_weapons.size] = item;
            }
          }

          if(possible_weapons.size > 0) {
            var_58a31def5c6857cf = utility::array_random(possible_weapons);
            common_item::function_57b88e025e5fb03e(var_58a31def5c6857cf.itemspawnentry, undefined, spawnoptions);
          }

          break;
        default:
          break;
      }
    }

    effect = spawnscriptable(level.var_966e7e1f42f9a195.rewardeffect, params.item.origin, params.item.angles);
    wait 5;
    effect setscriptablepartstate(#"base", #"hidden", 0);
    wait 2;

    if(effect) {
      effect freescriptable();
    }
  }
}

function private function_3ba206e6aace782() {
  if(game_utility::getgametype() == "zm_rb_echo") {
    return false;
  }

  return true;
}

function function_5096f5d9217aada6() {
  wait 5;
  devgui::function_9082edeb5db93280("<dev string:x24>");

  foreach(key, value in level.var_103d11662a9d894b) {
    devgui::function_cd4e263c1f3018ae("<dev string:x40>" + key, "<dev string:x53>" + key, &function_38a81e07e0685a36, 0);
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x7a>", &function_bc0060a49c7517c8);
  devgui::function_77df7fe7dd273e10();
}

function function_bc0060a49c7517c8(var_3b768c5ba5d5b8db) {
  if(level.var_91763476a6e378fe) {
    foreach(player in level.players) {
      origin = level.var_91763476a6e378fe.origin;
      angles = level.var_91763476a6e378fe.angles + (0, -90, 0);
      right = anglestoright(level.var_91763476a6e378fe.angles);
      var_d6256e22332206c6 = vectortoangles(right) + (0, 180, 0);
      var_dfcdb500ce642a84 = origin + anglesToForward(angles) * 24;
      var_dfcdb500ce642a84 = getgroundposition(var_dfcdb500ce642a84, 16);
      player setOrigin(var_dfcdb500ce642a84);
      player setplayerangles(var_d6256e22332206c6);
    }

    return;
  }

  iprintlnbold("<dev string:x95>");
}

function function_38a81e07e0685a36(params) {
  if(level.var_4857036439a479b5) {
    level.var_4857036439a479b5 freescriptable();
  }

  waitframe();
  level function_cc6cbe1b074934ea(level.var_103d11662a9d894b[int(script::stringtofloat(params[0]))]);
}

# /