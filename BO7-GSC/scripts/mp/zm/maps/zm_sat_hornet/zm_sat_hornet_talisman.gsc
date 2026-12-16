/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_talisman.gsc
***********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_boss_fight.gsc;
#using script_5560f3066718e34c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7f0fdfedd9ca7570;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\objidpoolmanager;

#namespace zm_sat_hornet_talisman;

function private autoexec __init__system__() {
  system::register(#"talisman", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  if(getdvarint(@ "hash_632c7f1291e2d175", 0)) {
    return;
  }

  utility::add_fx("zm_sat_hornet_talisman_impact", "vfx_sat_gameplay_zm_ai_diana_talisman_charged_imp");
  utility::add_fx("zm_sat_hornet_talisman_banner_hornetww_impact", "vfx_sat_gameplay_zm_weapons_ww_hornet_impact");
}

function private function_b6be002ded91274c() {
  if(getdvarint(@ "hash_632c7f1291e2d175", 0)) {
    return;
  }

  level scriptable::scriptable_adddamagedcallback(&function_aea918576079ee14);

  if(!isDefined(level.var_93b46b352734308)) {
    level.var_93b46b352734308 = spawnStruct();
  }

  level.var_93b46b352734308.var_23366fc8363b2fd6 = &function_2f8ac1abfef1ef65;
  level.talisman_system = {};
  level.talisman_system.var_fc6581781f302d0e = [];
  level.talisman_system.var_7cab38f1d61bfe5 = [];
  level.talisman_system.var_af34bc9458b6a4ce = [];
  level.talisman_system.var_3c085193c76aee13 = [];
  level.talisman_system.var_231315f075770bbd = [];
  level.talisman_system.var_cacba977da4516c = [];
  level.talisman_system.var_557f3cd0c097ab37 = 50;
  level.talisman_system.var_b084bbe7334df291 = 20;
  var_88a75e6b9c978007 = [45, 135, 225, 315];
  var_4146f40fd25ecfe5 = utility::getStructArray("zm_sat_hornet_talisman", "targetname");

  foreach(var_105c90f1857c3e9 in var_4146f40fd25ecfe5) {
    TALISMAN = {};
    var_973d974a764cf4ed = utility::array_random(var_88a75e6b9c978007);
    var_bafc86b46059313c = randomfloatrange(-50, -40);
    TALISMAN.scriptable = spawnscriptable("zm_sat_hornet_talisman", var_105c90f1857c3e9.origin, var_105c90f1857c3e9.angles ?? (0, 0, 0));
    TALISMAN.trigger = spawn("noent_volume_trigger_rotatable_radius", var_105c90f1857c3e9.origin, 0, 240, 200);
    TALISMAN.banner = spawnscriptable("zm_sat_hornet_talisman_banner", var_105c90f1857c3e9.origin + (0, 0, 0), (0, var_973d974a764cf4ed + var_bafc86b46059313c, 0));
    TALISMAN.var_22c178ba78aafbf7 = var_105c90f1857c3e9.origin + (0, 0, 0);
    TALISMAN.var_2831fc59790b6c90 = var_973d974a764cf4ed + var_bafc86b46059313c;
    function_49e891a53cce9a02(TALISMAN, "hidden");
    level.talisman_system.var_fc6581781f302d0e = arraycombineunique(level.talisman_system.var_fc6581781f302d0e, [TALISMAN]);
    level.talisman_system.var_7cab38f1d61bfe5 = arraycombineunique(level.talisman_system.var_7cab38f1d61bfe5, [TALISMAN]);

    if(var_105c90f1857c3e9.target == "starting_tailsman_loc") {
      level.talisman_system.var_85405602b5bed610 = TALISMAN;
      TALISMAN.location = "center";
    }

    if(var_105c90f1857c3e9.script_noteworthy == "upper") {
      level.talisman_system.var_231315f075770bbd = arraycombineunique(level.talisman_system.var_231315f075770bbd, [TALISMAN]);

      if(var_105c90f1857c3e9.origin[0] < 33369) {
        TALISMAN.location = "upper_right";
      } else {
        TALISMAN.location = "upper_left";
      }

      continue;
    }

    if(var_105c90f1857c3e9.script_noteworthy == "lower") {
      level.talisman_system.var_cacba977da4516c = arraycombineunique(level.talisman_system.var_cacba977da4516c, [TALISMAN]);
      TALISMAN.location = "center";

      if(var_105c90f1857c3e9.origin[0] > 34000) {
        TALISMAN.location = "lower_left";
        continue;
      }

      TALISMAN.location = "lower_center";
    }
  }

  level.talisman_system.var_2c28be7abff7e769 = (0, 0, 0);
  level.talisman_system.init_complete = 1;

  function_b9e98ae1e76ea210();
}

function function_f0665edb8caafe15(searchorigin) {
  level.talisman_system.var_2c28be7abff7e769 = searchorigin;
}

function function_d2691457fcb21c95(var_8b6823e8677d5878, tetherradius) {
  level.talisman_system.var_c9011c3f44522697 = {
    #tetherradius: tetherradius, #var_8b6823e8677d5878: var_8b6823e8677d5878
  };
}

function function_96dd573261cf2dc6(points) {
  level.talisman_system.var_557f3cd0c097ab37 = points;
}

function function_c367c0ea85e3b628(var_ad3ff314c1292464) {
  level.talisman_system.var_b084bbe7334df291 = var_ad3ff314c1292464;
}

function function_49e891a53cce9a02(TALISMAN, state, diana, var_a53620d5600638e5) {
  if(TALISMAN.state && state == "charged" && TALISMAN.state != "charged") {
    TALISMAN.scriptable notify(#"talisman_charged");

    if(!isDefined(level.talisman_system.var_4c8cb96d4e16ab5d)) {
      level.talisman_system.var_4c8cb96d4e16ab5d = [];
    }

    level.talisman_system.var_4c8cb96d4e16ab5d = arraycombineunique(level.talisman_system.var_4c8cb96d4e16ab5d, [TALISMAN]);

    if(level.talisman_system.var_4c8cb96d4e16ab5d.size == level.talisman_system.var_af34bc9458b6a4ce.size) {
      foreach(var_8e918b5f2578b5f9 in level.talisman_system.var_4c8cb96d4e16ab5d) {
        if(var_8e918b5f2578b5f9.scriptable == TALISMAN.scriptable) {
          var_5553af8acd1fae85 = var_8e918b5f2578b5f9;
        }

        level callback::callback("on_hornet_boss_talisman_charged", {
          #TALISMAN: TALISMAN
        });
        function_49e891a53cce9a02(var_8e918b5f2578b5f9, "active", diana);
      }

      if(var_5553af8acd1fae85) {
        level notify(#"all_talismans_charged");
        level.talisman_system.var_4c8cb96d4e16ab5d = [];
        return;
      }
    }
  }

  if(TALISMAN.state && TALISMAN.state == "hidden" && state != "hidden") {
    if(!level.talisman_system.var_500719c5c1826208) {
      level.talisman_system.var_500719c5c1826208 = 1;
      level thread function_a8d4794791369ce();
    }

    level.talisman_system.var_7cab38f1d61bfe5 = arrayremove(level.talisman_system.var_7cab38f1d61bfe5, TALISMAN);
    level.talisman_system.var_af34bc9458b6a4ce = arraycombineunique(level.talisman_system.var_af34bc9458b6a4ce, [TALISMAN]);
    function_a42769859da02826(TALISMAN);
  }

  if(TALISMAN.state && state == "inactive" && TALISMAN.state == "destroyed") {
    level.talisman_system.var_d37f51de51db2a2 = arrayremove(level.talisman_system.var_d37f51de51db2a2, TALISMAN);
  }

  if(TALISMAN.state == "active" && state == "destroyed") {
    if(!isDefined(level.var_c50a6791b09e24ba)) {
      level.var_c50a6791b09e24ba = 0;
    }

    level.var_c50a6791b09e24ba++;

    if(level.var_c50a6791b09e24ba == 2) {
      level notify(#"hash_c765e7a3c3acfaa9");
    }
  }

  switch (state) {
    case #"hash_2c6dd295e7428eef":
    case #"hash_61f1a95d6bf95699":
    case #"hash_bee8aefcdf5a9a8f":
    case #"hash_f2b431c975ba652c":
      function_30d19ebe1259c991(TALISMAN);
      break;
    case #"hash_174d75faff6dcf22":
    case #"hash_376a634585ba02b8":
    case #"hash_feb6a1f938941775":
      function_a42769859da02826(TALISMAN);
      break;
  }

  TALISMAN.state = state;
  TALISMAN.scriptable.state = state;

  if(level.talisman_system.init_complete && state != "decharging") {
    TALISMAN.scriptable utility::function_32b24db3127bff40("state", state);
  }

  if(TALISMAN.banner && level.talisman_system.init_complete) {
    switch (state) {
      case #"hash_174d75faff6dcf22":
      case #"hash_376a634585ba02b8":
        TALISMAN.banner utility::function_32b24db3127bff40("state", state);
        break;
      case #"hash_feb6a1f938941775":
        TALISMAN.banner utility::function_32b24db3127bff40("state", "decharging");
        break;
      case #"hash_2c6dd295e7428eef":
      case #"hash_61f1a95d6bf95699":
      case #"hash_bee8aefcdf5a9a8f":
      case #"hash_f2b431c975ba652c":
        TALISMAN.banner utility::function_32b24db3127bff40("state", "hidden");
        break;
    }
  }

  switch (state) {
    case #"hash_61f1a95d6bf95699":
      level.talisman_system.var_7cab38f1d61bfe5 = arraycombineunique(level.talisman_system.var_7cab38f1d61bfe5, [TALISMAN]);
      level.talisman_system.var_af34bc9458b6a4ce = arrayremove(level.talisman_system.var_af34bc9458b6a4ce, TALISMAN);
      TALISMAN.scriptable notify(#"talisman_hidden");
      break;
    case #"hash_376a634585ba02b8":
      TALISMAN.scriptable notify(#"hash_c688cc3895e406aa");
      level thread function_55e7491230fde072(TALISMAN, diana);
      break;
    case #"hash_174d75faff6dcf22":
      TALISMAN.scriptable notify(#"hash_1602a3143b7f8804");
      level thread function_cb12787847452ba8(TALISMAN, diana);
      break;
    case #"hash_feb6a1f938941775":
      TALISMAN.scriptable notify(#"hash_77ff6d49d3b0dccf");
      level thread function_a0bd5e7f3eea98e3(TALISMAN, diana);
      break;
    case #"hash_bee8aefcdf5a9a8f":
      level.talisman_system.var_3c085193c76aee13 = arraycombineunique(level.talisman_system.var_3c085193c76aee13, [TALISMAN]);
      level thread function_2935cfd1533704bf(TALISMAN, diana, var_a53620d5600638e5);
      break;
    case #"hash_f2b431c975ba652c":
      if(!isDefined(level.talisman_system.var_d37f51de51db2a2)) {
        level.talisman_system.var_d37f51de51db2a2 = [];
      }

      level.talisman_system.var_d37f51de51db2a2 = arraycombineunique(level.talisman_system.var_d37f51de51db2a2, [TALISMAN]);
      TALISMAN.scriptable notify(#"talisman_destroyed");
      level thread function_f63ce94c71aeea3f(TALISMAN, diana, var_a53620d5600638e5);
      break;
  }
}

function function_4a11d946b66c1758(var_3ca4c9c43c5967da) {
  var_3ca4c9c43c5967da.scriptable notify(#"hash_baf2ca2ae7346c23");

  if(var_3ca4c9c43c5967da.Orion) {
    if(var_3ca4c9c43c5967da.Orion.banner) {
      var_3ca4c9c43c5967da.Orion.banner delete();
    }

    var_3ca4c9c43c5967da.Orion.var_903fc8bde3d8fb01 = 1;
    var_3ca4c9c43c5967da.Orion kill();
    return;
  }

  if(var_3ca4c9c43c5967da.var_712c628c05be5736) {
    var_3ca4c9c43c5967da.var_712c628c05be5736 delete();
    var_3ca4c9c43c5967da.var_712c628c05be5736 = undefined;
    return;
  }

  if(var_3ca4c9c43c5967da.var_b64f47703d61478e) {
    if(var_3ca4c9c43c5967da.var_b64f47703d61478e.trigger) {
      var_3ca4c9c43c5967da.scriptable notify(#"hash_ad7f1f996c6c34f8");
      var_3ca4c9c43c5967da.var_b64f47703d61478e.trigger delete();
      var_3ca4c9c43c5967da.var_b64f47703d61478e.trigger = undefined;
    } else {
      var_3ca4c9c43c5967da.var_62b3d40b0824ee20.var_74112479b8333c3a = undefined;
      var_3ca4c9c43c5967da.var_62b3d40b0824ee20 notify(#"hash_c5d7a6cc65090420");

      if(var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::exists(#"player_disconnect", &function_ab5eddc5386c6c5e)) {
        var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::remove(#"player_disconnect", &function_ab5eddc5386c6c5e);
      }

      if(var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::exists(#"player_death", &function_306481ca7e8657c1)) {
        var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::remove(#"player_death", &function_306481ca7e8657c1);
      }

      if(var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::exists(#"player_laststand", &function_b50749195a106daa)) {
        var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::remove(#"player_laststand", &function_b50749195a106daa);
      }

      if(var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::exists(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac)) {
        var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::remove(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac);
      }

      if(var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::exists(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb)) {
        var_3ca4c9c43c5967da.var_62b3d40b0824ee20 callback::remove(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb);
      }

      var_3ca4c9c43c5967da.var_62b3d40b0824ee20 setclientomnvar("ui_hud_carried_item_index", 10);
      var_3ca4c9c43c5967da.var_62b3d40b0824ee20 setclientomnvar("ui_hud_carried_item_count", 0);
      var_3ca4c9c43c5967da.var_62b3d40b0824ee20 = undefined;
    }

    var_3ca4c9c43c5967da.var_b64f47703d61478e delete();
    var_3ca4c9c43c5967da.var_b64f47703d61478e = undefined;
  }
}

function function_34532b42a097d6b5() {
  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    switch (TALISMAN.state) {
      case #"hash_174d75faff6dcf22":
      case #"hash_2c6dd295e7428eef":
      case #"hash_bee8aefcdf5a9a8f":
      case #"hash_f2b431c975ba652c":
      case #"hash_feb6a1f938941775":
        function_4a11d946b66c1758(TALISMAN);
        break;
      case #"hash_61f1a95d6bf95699":
        continue;
    }

    function_49e891a53cce9a02(TALISMAN, "hidden");
  }

  level.talisman_system.var_500719c5c1826208 = undefined;
  level notify(#"hash_98398c0b734137ec");
}

function private function_55e7491230fde072(TALISMAN, diana) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"talisman_charged");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  TALISMAN.charge = 0;
  TALISMAN.trigger.var_3de0f5dfc82fe81d = [];

  while(true) {
    TALISMAN.trigger waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent, 0, 1) && (!TALISMAN.trigger.var_3de0f5dfc82fe81d || !arraycontains(TALISMAN.trigger.var_3de0f5dfc82fe81d, ent) || TALISMAN.var_e5b35d7d2ef5c8b2)) {
      if(TALISMAN.var_e5b35d7d2ef5c8b2) {
        TALISMAN.var_e5b35d7d2ef5c8b2 = undefined;
      }

      if(TALISMAN.state == "inactive" || TALISMAN.state == "decharging") {
        function_49e891a53cce9a02(TALISMAN, "charging", diana);
      }

      TALISMAN.trigger.var_3de0f5dfc82fe81d = arraycombineunique(TALISMAN.trigger.var_3de0f5dfc82fe81d, [ent]);

      if(TALISMAN.var_9bdd1ec64757bf55) {
        objidpoolmanager::objective_pin_player(TALISMAN.var_9bdd1ec64757bf55, ent);
        objidpoolmanager::function_b3b969f2930890eb(2, ent);
      }

      ent thread function_510226aba819a087(TALISMAN, diana);
    }
  }
}

function private function_510226aba819a087(TALISMAN, diana) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"talisman_charged");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  self endon(#"death_or_disconnect");
  var_f91915c5ed4119b0 = 15;
  var_f10794adbedb27a7 = squared(240 + var_f91915c5ed4119b0);
  thread function_c22c2afc0ccbcab6(TALISMAN, diana);

  while(true) {
    if(distance2dsquared(self.origin, TALISMAN.scriptable.origin) > var_f10794adbedb27a7) {
      if(TALISMAN.var_9bdd1ec64757bf55) {
        objidpoolmanager::objective_unpin_player(TALISMAN.var_9bdd1ec64757bf55, self);
        objidpoolmanager::function_b3b969f2930890eb(0, self);
      }

      TALISMAN.trigger.var_3de0f5dfc82fe81d = arrayremove(TALISMAN.trigger.var_3de0f5dfc82fe81d, self);

      if(TALISMAN.trigger.var_3de0f5dfc82fe81d.size == 0 && TALISMAN.state == "charging") {
        function_49e891a53cce9a02(TALISMAN, "decharging", diana);
      }

      return;
    }

    waitframe();
  }
}

function private function_c22c2afc0ccbcab6(TALISMAN, diana) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"talisman_charged");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  self waittill(#"death_or_disconnect");

  if(TALISMAN.var_9bdd1ec64757bf55) {
    objidpoolmanager::objective_unpin_player(TALISMAN.var_9bdd1ec64757bf55, self);
    objidpoolmanager::function_b3b969f2930890eb(0, self);
  }

  TALISMAN.trigger.var_3de0f5dfc82fe81d = arrayremove(TALISMAN.trigger.var_3de0f5dfc82fe81d, self);

  if(TALISMAN.trigger.var_3de0f5dfc82fe81d.size == 0 && TALISMAN.state == "charging") {
    function_49e891a53cce9a02(TALISMAN, "decharging", diana);
  }
}

function private function_cb12787847452ba8(TALISMAN, diana) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"hash_77ff6d49d3b0dccf");
  TALISMAN.scriptable endon(#"talisman_charged");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  var_a0da0f1f8520466e = gettime();

  if(level.var_62b3ff7bb81cf843) {
    level thread zm_quest::update_guidance(undefined, #"hash_9b93f734e06df935", #"hash_944dc33d139e9da0");
    level.var_62b3ff7bb81cf843 = undefined;
  }

  if(!level.talisman_system.var_42dd618734d04af2) {
    level.talisman_system.var_42dd618734d04af2 = 1;
    level thread function_8f37c6bba9068806();
    level thread function_26c8ca89fbcea7f2();
  }

  level thread function_c6bb7849ba397bf3(TALISMAN);
  var_9eb19c146134b2cc = TALISMAN.trigger.var_3de0f5dfc82fe81d.size == 0 ? gettime() : undefined;

  while(true) {
    if(gettime() - var_a0da0f1f8520466e >= 500) {
      var_a0da0f1f8520466e = gettime();
      var_6f47a89543a96d4c = TALISMAN.trigger.var_3de0f5dfc82fe81d.size;
      var_7589be1d135a74fe = level.talisman_system.var_2b0091f0c7d0a2fd && level.talisman_system.var_2b0091f0c7d0a2fd > 0 ? level.talisman_system.var_2b0091f0c7d0a2fd : 1;
      var_a5abf10fd441e88b = 10 / var_7589be1d135a74fe;
      TALISMAN.charge += var_6f47a89543a96d4c * var_a5abf10fd441e88b / 4;
      TALISMAN.banner function_f27ed9845d047a7a(TALISMAN.charge);

      if(TALISMAN.charge >= level.talisman_system.var_557f3cd0c097ab37) {
        TALISMAN.banner utility::function_32b24db3127bff40("reveal", "100_percent");
        level thread function_49e891a53cce9a02(TALISMAN, "charged", diana);
        return;
      }

      if(var_6f47a89543a96d4c == 0) {
        var_9eb19c146134b2cc = var_9eb19c146134b2cc ? var_9eb19c146134b2cc : gettime();

        if(gettime() - var_9eb19c146134b2cc >= 3000) {
          TALISMAN.var_184ffc498effed19 = 1;
          level thread function_49e891a53cce9a02(TALISMAN, "decharging", diana);
          return;
        }
      } else {
        var_9eb19c146134b2cc = undefined;
      }
    }

    waitframe();
  }
}

function private function_8f37c6bba9068806() {
  self notify(#"hash_e995bc9b7c07f8e1");
  self endon(#"hash_e995bc9b7c07f8e1");
  level endon(#"death");
  level endon(#"hash_cf893de1f65a21ac");

  if(!isDefined(level.talisman_system.search_for_nearby_alive_players_for_talisman_charging_throttle)) {
    level.talisman_system.search_for_nearby_alive_players_for_talisman_charging_throttle = throttle::throttle_initialize("search_for_nearby_alive_players_for_talisman_charging_throttle", 1, 1);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.talisman_system.search_for_nearby_alive_players_for_talisman_charging_throttle, self);
    nearbyplayers = getplayersinradius(level.talisman_system.var_2c28be7abff7e769, 3000);
    level.talisman_system.var_2b0091f0c7d0a2fd = nearbyplayers.size;
  }
}

function private function_26c8ca89fbcea7f2() {
  self notify(#"hash_34ff06a0f513fe52");
  self endon(#"hash_34ff06a0f513fe52");
  level endon(#"death");

  if(!isDefined(level.talisman_system.track_when_to_stop_tracking_nearby_alive_throttle)) {
    level.talisman_system.track_when_to_stop_tracking_nearby_alive_throttle = throttle::throttle_initialize("track_when_to_stop_tracking_nearby_alive_throttle", 1, 1);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.talisman_system.track_when_to_stop_tracking_nearby_alive_throttle, self);
    var_1386b9e2f161763e = 0;

    foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
      if(TALISMAN.state == "charging") {
        var_1386b9e2f161763e = 1;
        break;
      }
    }

    if(!var_1386b9e2f161763e) {
      level.talisman_system.var_42dd618734d04af2 = undefined;
      level.talisman_system.var_2b0091f0c7d0a2fd = undefined;
      level notify(#"hash_cf893de1f65a21ac");
      return;
    }
  }
}

function private function_a0bd5e7f3eea98e3(TALISMAN, diana) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"talisman_charged");
  TALISMAN.scriptable endon(#"hash_1602a3143b7f8804");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  level thread function_c6bb7849ba397bf3(TALISMAN);

  if(!TALISMAN.var_184ffc498effed19) {
    wait 3;
  }

  TALISMAN.var_184ffc498effed19 = undefined;
  TALISMAN.scriptable utility::function_32b24db3127bff40("state", "decharging");
  TALISMAN.banner utility::function_32b24db3127bff40("state", "decharging");
  var_ed59026bf3243f8d = gettime();

  while(true) {
    if(gettime() - var_ed59026bf3243f8d >= 250) {
      var_ed59026bf3243f8d = gettime();
      TALISMAN.charge -= 2.5;
      TALISMAN.banner function_f27ed9845d047a7a(TALISMAN.charge);

      if(TALISMAN.charge <= 0) {
        TALISMAN.charge = 0;
        TALISMAN.var_12338547eeaf98b3 = 0;
        TALISMAN.banner utility::function_32b24db3127bff40("reveal", "00_percent");
        function_29e16944a2cc199c(TALISMAN, 0);
        function_49e891a53cce9a02(TALISMAN, "inactive", diana);
        return;
      }
    }

    waitframe();
  }
}

function private function_f27ed9845d047a7a(charge) {
  var_3541b972c1bdef70 = charge / level.talisman_system.var_557f3cd0c097ab37 * 100;

  if(var_3541b972c1bdef70 <= 0) {
    utility::function_32b24db3127bff40("reveal", "00_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 10) {
    utility::function_32b24db3127bff40("reveal", "10_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 20) {
    utility::function_32b24db3127bff40("reveal", "20_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 30) {
    utility::function_32b24db3127bff40("reveal", "30_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 40) {
    utility::function_32b24db3127bff40("reveal", "40_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 50) {
    utility::function_32b24db3127bff40("reveal", "50_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 60) {
    utility::function_32b24db3127bff40("reveal", "60_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 70) {
    utility::function_32b24db3127bff40("reveal", "70_percent");
    return;
  }

  if(var_3541b972c1bdef70 < 80) {
    utility::function_32b24db3127bff40("reveal", "80_percent");
    return;
  }

  utility::function_32b24db3127bff40("reveal", "90_percent");
}

function private function_a42769859da02826(TALISMAN) {
  if(!TALISMAN.var_9bdd1ec64757bf55) {
    var_3017d07087bdb6c1 = level.var_a74764204d9643c;
    level.var_a74764204d9643c = undefined;
    TALISMAN.var_9bdd1ec64757bf55 = zm_quest::function_b98d4144845ffc13("tal_chg", 0, "sat_ui_hud_zm_assault_round_icon", undefined, "current", TALISMAN.scriptable.origin + (0, 0, 50), 0);
    objidpoolmanager::update_objective_setbackground(TALISMAN.var_9bdd1ec64757bf55, 1);
    objidpoolmanager::objective_set_show_progress(TALISMAN.var_9bdd1ec64757bf55, 1);
    objidpoolmanager::objective_set_progress(TALISMAN.var_9bdd1ec64757bf55, 0);
    level.var_a74764204d9643c = var_3017d07087bdb6c1;
  }
}

function private function_30d19ebe1259c991(TALISMAN) {
  if(TALISMAN.var_9bdd1ec64757bf55) {
    objidpoolmanager::returnobjectiveid(TALISMAN.var_9bdd1ec64757bf55);
    TALISMAN.var_9bdd1ec64757bf55 = undefined;
  }
}

function private function_29e16944a2cc199c(TALISMAN, progress = 0) {
  if(TALISMAN.var_9bdd1ec64757bf55) {
    progress = clamp(progress, 0, 1);
    objidpoolmanager::objective_set_progress(TALISMAN.var_9bdd1ec64757bf55, progress);

    if(progress > 0) {
      if(TALISMAN.state == "decharging") {
        objidpoolmanager::update_objective_setneutrallabel(TALISMAN.var_9bdd1ec64757bf55, &"ZM_SAT_HORNET/TALISMAN_DECHARGE_ICON_PIN");
      } else {
        objidpoolmanager::update_objective_setneutrallabel(TALISMAN.var_9bdd1ec64757bf55, &"ZM_SAT_HORNET/TALISMAN_CHARGE_ICON_PIN");
      }

      return;
    }

    objidpoolmanager::update_objective_setneutrallabel(TALISMAN.var_9bdd1ec64757bf55, &"");
  }
}

function private function_c6bb7849ba397bf3(TALISMAN) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"talisman_charged");
  TALISMAN.scriptable endon(#"hash_c688cc3895e406aa");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  TALISMAN.scriptable endon(#"hash_1602a3143b7f8804");
  TALISMAN.scriptable endon(#"hash_77ff6d49d3b0dccf");
  var_b3ed4344ff374c19 = TALISMAN.var_12338547eeaf98b3 ?? function_536a258ae17afc40(TALISMAN);
  var_913aa39733dfc5af = function_536a258ae17afc40(TALISMAN);
  var_eef2435b4425e4d3 = 0;
  var_a08731824a7c9a2f = 0;

  while(true) {
    var_e40e771c883c3094 = function_536a258ae17afc40(TALISMAN);

    if(var_e40e771c883c3094 != var_913aa39733dfc5af) {
      if(var_a08731824a7c9a2f > 0) {
        var_eef2435b4425e4d3 = (var_e40e771c883c3094 - var_913aa39733dfc5af) / var_a08731824a7c9a2f;
      }

      var_913aa39733dfc5af = var_e40e771c883c3094;
      var_a08731824a7c9a2f = 0;
    }

    var_26d1e9e9ac3dc9db = var_e40e771c883c3094 + var_eef2435b4425e4d3 * min(var_a08731824a7c9a2f, 1);
    var_26d1e9e9ac3dc9db = clamp(var_26d1e9e9ac3dc9db, 0, 1);
    var_b3ed4344ff374c19 += (var_26d1e9e9ac3dc9db - var_b3ed4344ff374c19) * min(0.2, 1);

    if(abs(var_26d1e9e9ac3dc9db - var_b3ed4344ff374c19) < 0.001) {
      var_b3ed4344ff374c19 = var_26d1e9e9ac3dc9db;
    }

    TALISMAN.var_12338547eeaf98b3 = var_b3ed4344ff374c19;
    function_29e16944a2cc199c(TALISMAN, var_b3ed4344ff374c19);
    var_a08731824a7c9a2f += 0.05;
    wait 0.05;
  }
}

function private function_536a258ae17afc40(TALISMAN) {
  charge = TALISMAN.charge ?? 0;
  return clamp(charge / level.talisman_system.var_557f3cd0c097ab37, 0, 1);
}

function private function_2935cfd1533704bf(TALISMAN, diana, var_a53620d5600638e5) {
  function_111c6a84c810ffd5(TALISMAN.scriptable.origin, 240);
  TALISMAN.var_81366c48cad1241d = gettime();

  if(diana && isalive(diana) && isDefined(diana.var_522fe5be5b52b8df) && !level.talisman_system.var_6e849cb6ef5166a9) {
    level.talisman_system.var_6e849cb6ef5166a9 = diana.var_522fe5be5b52b8df;
    diana namespace_a8526bd2e01c9b3e::function_c1f639281246500a(0);
  }

  if(!TALISMAN.var_833fa5c081e5e9e5) {
    TALISMAN.var_9812589bfcf2d959 = function_8bf6c5fe849106c4(TALISMAN.scriptable.origin, TALISMAN.scriptable.angles, 10, 240, 100);
    TALISMAN.var_cc208bbfff8ff140 = zombie_attractor_manager::add_attractor(TALISMAN.scriptable, 1, 240, 0, &function_56cc52510ed5b1db, &function_fd810fdeb06e25a2);
    level thread function_11599172dafbe6ff(TALISMAN);
    level notify(#"hash_7748191fb2849b3b", TALISMAN);
  } else {
    TALISMAN.var_833fa5c081e5e9e5 = undefined;
  }

  if(var_a53620d5600638e5) {
    level utility::waittill_notify_or_timeout("fast_travel_into_boss_arena_complete", 30);
  } else {
    var_c5718053c8bb323f = TALISMAN.scriptable utility::waittill_any_in_array_or_timeout(["talisman_destroyed", "talisman_hidden", "talisman_activated_via_locust_powerup", "death"], level.talisman_system.var_b084bbe7334df291);
  }

  if(diana && isalive(diana) && var_c5718053c8bb323f == "timeout") {
    if(diana getaiblackboarddynamic("in_necrotic_beam") || diana getaiblackboarddynamic("in_necrotic_projectile") || diana getaiblackboarddynamic("in_necrotic_fan")) {
      diana utility::waittill_any_in_array_or_timeout(["necrotic_beam_end", "necrotic_projectile_end", "necrotic_fan_aoe_finished"], 10);
    }

    if(level.var_d93860aec3ce5714) {
      level waittill(#"necrotic_fan_aoe_finished");
    }

    wait randomfloat(1);
  }

  if(var_a53620d5600638e5 || var_c5718053c8bb323f != "talisman_activated_via_locust_powerup") {
    if(TALISMAN.var_9812589bfcf2d959) {
      destroynavobstacle(TALISMAN.var_9812589bfcf2d959);
      TALISMAN.var_9812589bfcf2d959 = undefined;
    }

    if(TALISMAN.var_cc208bbfff8ff140) {
      zombie_attractor_manager::remove_attractor(TALISMAN.var_cc208bbfff8ff140);
      TALISMAN.var_cc208bbfff8ff140 = undefined;
    }

    level.talisman_system.var_3c085193c76aee13 = arrayremove(level.talisman_system.var_3c085193c76aee13, TALISMAN);

    if(isDefined(level.talisman_system.var_6e849cb6ef5166a9) && level.talisman_system.var_3c085193c76aee13.size == 0) {
      if(diana && isalive(diana)) {
        diana namespace_a8526bd2e01c9b3e::function_c1f639281246500a(level.talisman_system.var_6e849cb6ef5166a9);
      }

      level.talisman_system.var_6e849cb6ef5166a9 = undefined;
    }

    if(var_a53620d5600638e5 || var_c5718053c8bb323f == "timeout") {
      function_49e891a53cce9a02(TALISMAN, "destroyed", diana, var_a53620d5600638e5);
    }
  }
}

function private function_111c6a84c810ffd5(var_26ea947b7089df3b, var_d346497e1b44655d) {
  var_92e2905d6d306c4c = getaiarrayinradius(var_26ea947b7089df3b, var_d346497e1b44655d, "team_two_hundred");

  foreach(var_3dacb5c7d3509269 in var_92e2905d6d306c4c) {
    if(var_3dacb5c7d3509269.noragdoll || var_3dacb5c7d3509269.script_noragdoll) {
      var_3dacb5c7d3509269.forceannihilate = 1;
    } else {
      var_5578caa0fe2c139e = 2000;
      var_fae092e301affe78 = 15;
      var_94322c56585b8489 = vectornormalize2(var_3dacb5c7d3509269.origin - var_26ea947b7089df3b);
      var_81b926fa18ad27d6 = vectorcross(var_94322c56585b8489, (0, 0, 1));
      var_e404e8a66729064f = rotatepointaroundvector(var_81b926fa18ad27d6, var_94322c56585b8489, var_fae092e301affe78);
      var_3dacb5c7d3509269.ragdollimpactvector = var_e404e8a66729064f * var_5578caa0fe2c139e;
      var_3dacb5c7d3509269.ragdollhitloc = "torso_lower";
      var_3dacb5c7d3509269.ragdoll_damagelocation_none = "torso_lower";
      var_3dacb5c7d3509269.forceragdollimmediate = 1;
    }

    var_49f8800a24c64dee = anglesToForward(var_3dacb5c7d3509269.angles);

    if(var_49f8800a24c64dee == (0, 0, 0)) {
      var_49f8800a24c64dee = (0, 1, 0);
    }

    var_baa6c7c3d5ff08be = anglestoup(var_3dacb5c7d3509269.angles);

    if(var_baa6c7c3d5ff08be == (0, 0, 0)) {
      var_baa6c7c3d5ff08be = (0, 0, 1);
    }

    playFX(utility::getfx("zm_sat_hornet_talisman_impact"), var_3dacb5c7d3509269.origin + var_3dacb5c7d3509269 getboundsmidpoint(), var_49f8800a24c64dee, var_baa6c7c3d5ff08be);
    var_3dacb5c7d3509269 kill();
  }
}

function private function_56cc52510ed5b1db(attractor, zombie) {
  var_a2546a6592967b2c = attractor.source;
  offset = vectornormalize2(zombie.origin - var_a2546a6592967b2c.origin);

  if(var_a2546a6592967b2c.trigger.var_3de0f5dfc82fe81d && var_a2546a6592967b2c.trigger.var_3de0f5dfc82fe81d.size == level.players.size) {
    return (var_a2546a6592967b2c.origin + offset * 240);
  }

  goalpoint = var_a2546a6592967b2c.origin + offset;
  return goalpoint;
}

function private function_fd810fdeb06e25a2(attractor, zombie) {
  return attractor.source.trigger.var_3de0f5dfc82fe81d.size > 0;
}

function private function_11599172dafbe6ff(TALISMAN) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  TALISMAN.scriptable endon(#"talisman_hidden");

  while(true) {
    TALISMAN.trigger waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent, 0, 1) && !ent.var_f468cf5c9e75db1) {
      if(ent val::get("damage")) {
        ent val::set("talisman_shield", "damage", 0);
        ent val::set("talisman_shield", "ignoreme", 1);
        ent.var_f468cf5c9e75db1 = 1;
        pbgpostfxbundlestart(ent, "sat_zm_talisman_shield");
      }

      TALISMAN.trigger.var_3de0f5dfc82fe81d = arraycombineunique(TALISMAN.trigger.var_3de0f5dfc82fe81d, [ent]);
      ent thread function_f6d4fc413fd22226(TALISMAN);

      if(!TALISMAN.var_221539dbf1cc4bbb) {
        TALISMAN.var_221539dbf1cc4bbb = 1;
        level thread function_221539dbf1cc4bbb(TALISMAN);
      }
    }
  }
}

function private function_221539dbf1cc4bbb(TALISMAN) {
  TALISMAN.scriptable utility::waittill_any_in_array_or_timeout(["talisman_destroyed", "talisman_hidden"], level.talisman_system.var_b084bbe7334df291);

  foreach(player in TALISMAN.trigger.var_3de0f5dfc82fe81d) {
    player val::reset("talisman_shield", "damage");
    player val::reset("talisman_shield", "ignoreme");
    player.var_f468cf5c9e75db1 = undefined;
    pbgpostfxbundleend(player, "sat_zm_talisman_shield");
  }

  TALISMAN.var_221539dbf1cc4bbb = undefined;
}

function private function_f6d4fc413fd22226(TALISMAN) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  self endon(#"death_or_disconnect");
  var_f91915c5ed4119b0 = 15;
  var_f10794adbedb27a7 = squared(240 + var_f91915c5ed4119b0);
  thread function_6f25dddf8663694b(TALISMAN);

  while(true) {
    if(distance2dsquared(self.origin, TALISMAN.scriptable.origin) > var_f10794adbedb27a7) {
      val::reset("talisman_shield", "damage");
      val::reset("talisman_shield", "ignoreme");
      self.var_f468cf5c9e75db1 = undefined;
      pbgpostfxbundleend(self, "sat_zm_talisman_shield");
      TALISMAN.trigger.var_3de0f5dfc82fe81d = arrayremove(TALISMAN.trigger.var_3de0f5dfc82fe81d, self);
      return;
    }

    waitframe();
  }
}

function private function_6f25dddf8663694b(TALISMAN) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  self waittill(#"death_or_disconnect");
  val::reset("talisman_shield", "damage");
  val::reset("talisman_shield", "ignoreme");
  self.var_f468cf5c9e75db1 = undefined;
  pbgpostfxbundleend(self, "sat_zm_talisman_shield");
  TALISMAN.trigger.var_3de0f5dfc82fe81d = arrayremove(TALISMAN.trigger.var_3de0f5dfc82fe81d, self);
}

function function_aea918576079ee14(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!(isDefined(instance) && isDefined(instance.type)) || instance.type != "zm_sat_hornet_talisman" || isPlayer(eattacker) || weapon_utility::isbulletweapon(objweapon)) {
    return;
  }

  playFX(utility::getfx("zm_sat_hornet_talisman_impact"), vpoint, vectortoangles(vdir));
}

function private function_2f8ac1abfef1ef65(attacker, projectile) {
  level endon(#"game_ended");
  attacker endon(#"death_or_disconnect");
  var_d9e7a6316937016f = 135;
  var_33bb9f26c26585f5 = 0.9;

  if(!level.talisman_system) {
    return;
  }

  fireorigin = projectile.origin;
  var_bc54cb09cfd7b80d = anglesToForward(projectile.angles);
  var_472d70fd7ddeedb8 = undefined;
  closestdistsq = undefined;

  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    if(!TALISMAN.banner) {
      continue;
    }

    if(TALISMAN.state == "hidden" || TALISMAN.state == "charged" || TALISMAN.state == "active" || TALISMAN.state == "destroyed") {
      continue;
    }

    var_9b32067af83592aa = vectorNormalize(TALISMAN.banner.origin - fireorigin);

    if(vectordot(var_bc54cb09cfd7b80d, var_9b32067af83592aa) <= var_33bb9f26c26585f5) {
      continue;
    }

    distsq = distancesquared(fireorigin, TALISMAN.banner.origin);

    if(!closestdistsq || distsq < closestdistsq) {
      closestdistsq = distsq;
      var_472d70fd7ddeedb8 = TALISMAN;
    }
  }

  if(!var_472d70fd7ddeedb8) {
    return;
  }

  var_da3db4c334e3b942 = var_472d70fd7ddeedb8.banner.origin + (0, 0, var_d9e7a6316937016f);
  var_bb221e46ecf1d6c0 = var_472d70fd7ddeedb8.banner.angles;
  var_6a9c9df0b75ab0d = anglesToForward(var_bb221e46ecf1d6c0);
  var_c0f9c51afa1b0582 = anglestoright(var_bb221e46ecf1d6c0);
  var_41723c546a1640ad = anglestoup(var_bb221e46ecf1d6c0);
  prevorigin = projectile.origin;

  while(isDefined(projectile)) {
    if(getdvarint(@ "hash_f0707c8acd95ee2d", 0)) {
      var_58d699178829f58c = var_6a9c9df0b75ab0d * 1;
      HR = var_c0f9c51afa1b0582 * 25;
      HU = var_41723c546a1640ad * 55;
      c = [];
      c[0] = var_da3db4c334e3b942 + var_58d699178829f58c + HR + HU;
      c[1] = var_da3db4c334e3b942 + var_58d699178829f58c + HR - HU;
      c[2] = var_da3db4c334e3b942 + var_58d699178829f58c - HR - HU;
      c[3] = var_da3db4c334e3b942 + var_58d699178829f58c - HR + HU;
      c[4] = var_da3db4c334e3b942 - var_58d699178829f58c + HR + HU;
      c[5] = var_da3db4c334e3b942 - var_58d699178829f58c + HR - HU;
      c[6] = var_da3db4c334e3b942 - var_58d699178829f58c - HR - HU;
      c[7] = var_da3db4c334e3b942 - var_58d699178829f58c - HR + HU;

      for(i = 0; i < 4; i++) {
        j = i + 1;

        if(j == 4) {
          j = 0;
        }

        line(c[i], c[j], (1, 1, 0), 1, 0, 1);
        line(c[i + 4], c[j + 4], (1, 1, 0), 1, 0, 1);
        line(c[i], c[i + 4], (1, 1, 0), 1, 0, 1);
      }

      sphere(projectile.origin, 5);
    }

    var_4ad6c87dc67dbc30 = prevorigin - var_da3db4c334e3b942;
    curoffset = projectile.origin - var_da3db4c334e3b942;
    var_6bc90437de102272 = (vectordot(var_4ad6c87dc67dbc30, var_6a9c9df0b75ab0d), vectordot(var_4ad6c87dc67dbc30, var_c0f9c51afa1b0582), vectordot(var_4ad6c87dc67dbc30, var_41723c546a1640ad));
    var_efcf22abf4c552e7 = (vectordot(curoffset, var_6a9c9df0b75ab0d), vectordot(curoffset, var_c0f9c51afa1b0582), vectordot(curoffset, var_41723c546a1640ad));
    dir = var_efcf22abf4c552e7 - var_6bc90437de102272;
    var_595ba66dbc139a5b = (1, 25, 55);
    var_2956308ba09adb58 = 0;
    var_beb51f7fe5e6328b = 1;
    hit = 1;

    for(axis = 0; axis < 3; axis++) {
      if(abs(dir[axis]) < 0.001) {
        if(abs(var_6bc90437de102272[axis]) > var_595ba66dbc139a5b[axis]) {
          hit = 0;
          break;
        }

        continue;
      }

      var_2ca4afd4a9bb707 = 1 / dir[axis];
      t1 = (var_595ba66dbc139a5b[axis] * -1 - var_6bc90437de102272[axis]) * var_2ca4afd4a9bb707;
      t2 = (var_595ba66dbc139a5b[axis] - var_6bc90437de102272[axis]) * var_2ca4afd4a9bb707;

      if(t1 > t2) {
        temp = t1;
        t1 = t2;
        t2 = temp;
      }

      if(t1 > var_2956308ba09adb58) {
        var_2956308ba09adb58 = t1;
      }

      if(t2 < var_beb51f7fe5e6328b) {
        var_beb51f7fe5e6328b = t2;
      }

      if(var_2956308ba09adb58 > var_beb51f7fe5e6328b) {
        hit = 0;
        break;
      }
    }

    if(hit && var_2956308ba09adb58 <= 1 && var_beb51f7fe5e6328b >= 0) {
      var_f471fa400094e831 = max(var_2956308ba09adb58, 0);
      var_947af1d9e97ce417 = prevorigin + (projectile.origin - prevorigin) * var_f471fa400094e831;
      vdir = vectorNormalize(var_da3db4c334e3b942 - var_947af1d9e97ce417);
      playFX(utility::getfx("zm_sat_hornet_talisman_banner_hornetww_impact"), var_947af1d9e97ce417, vectortoangles(vdir));
      level thread function_3195cad9f5c00cdd(var_472d70fd7ddeedb8);
      projectile delete();
    }

    prevorigin = projectile.origin;
    waitframe();
  }
}

function private function_3195cad9f5c00cdd(TALISMAN) {
  TALISMAN.charge = min((TALISMAN.charge ?? 0) + 0.5, level.talisman_system.var_557f3cd0c097ab37);
  TALISMAN.banner function_f27ed9845d047a7a(TALISMAN.charge);

  if(TALISMAN.charge >= level.talisman_system.var_557f3cd0c097ab37) {
    TALISMAN.banner utility::function_32b24db3127bff40("reveal", "100_percent");
    level thread function_49e891a53cce9a02(TALISMAN, "charged");
    return;
  }

  if(TALISMAN.state == "inactive" || TALISMAN.state == "decharging") {
    level thread function_49e891a53cce9a02(TALISMAN, "charging");
  }
}

function private function_f63ce94c71aeea3f(TALISMAN, diana, var_816207f294094f8c) {
  TALISMAN.scriptable endon(#"hash_baf2ca2ae7346c23");
  var_344e54e22d04a279 = 4;
  level thread function_179bdb5657d84a4e(TALISMAN, diana);

  if(var_816207f294094f8c) {
    var_bb19d3b1cd41498 = utility::drop_to_ground((33349, 41664, 16683));
  } else {
    var_bb19d3b1cd41498 = function_c50b1dcb6d3a8aaa(TALISMAN);
    wait randomfloatrange(7, 13);
  }

  level thread function_337951b39c5dd9bd(TALISMAN, var_bb19d3b1cd41498);
  TALISMAN.scriptable utility::waittill_notify_or_timeout("transition_trails_done", var_344e54e22d04a279);

  if(var_816207f294094f8c) {
    TALISMAN.var_b64f47703d61478e = utility::spawn_model("zm_sat_hornet_talisman_orion_banner", var_bb19d3b1cd41498, (0, 45, 0));
    TALISMAN.var_b64f47703d61478e utility::function_32b24db3127bff40("state", "on_ground");
    TALISMAN.var_b64f47703d61478e.trigger = spawn("noent_volume_trigger_rotatable_radius", var_bb19d3b1cd41498, 0, 76, 76);
    level thread function_77630afda3d0852d(TALISMAN, var_816207f294094f8c);
    return;
  }

  var_1ade6a9a35cab429 = function_b3988325430ce242("zombie_orion");

  if(!isDefined(var_1ade6a9a35cab429)) {
    return;
  }

  var_8ca0da1b08830826 = vectortoangles(var_bb19d3b1cd41498 - TALISMAN.scriptable.origin);
  Orion = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_1ade6a9a35cab429, var_bb19d3b1cd41498, var_8ca0da1b08830826, "team_two_hundred");

  while(!Orion) {
    zombies = arrayrandomize(getaiarray(zm_utility::function_bd2c15d9f0354e97()));

    foreach(zombie in zombies) {
      if(!isalive(zombie) || zombie.subclass == "zombie_diana") {
        continue;
      }

      zombie.nocorpse = 1;
      zombie kill();
      waitframe();
      waitframe();
      break;
    }

    Orion = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_1ade6a9a35cab429, var_bb19d3b1cd41498, var_8ca0da1b08830826, "team_two_hundred");

    if(Orion) {
      break;
    }

    waitframe();
  }

  if(Orion) {
    TALISMAN.Orion = Orion;
    Orion.spawn_fast = 1;
    Orion thread function_415bf80f35f4ed56();
    var_bbeabea519bce53a = Orion gettagorigin("J_SpineLower");
    Orion.banner = utility::spawn_model("zm_sat_hornet_talisman_orion_banner", var_bbeabea519bce53a, Orion.angles);
    Orion.banner utility::function_32b24db3127bff40("state", "orion_carrying");
    Orion.banner linkTo(Orion, "J_SpineLower", (getdvarfloat(@ "hash_a474fc92daba1156", 0), getdvarfloat(@ "hash_a474fd92daba1389", 4.2), 0), (90, 0, 0));
    Orion.TALISMAN = TALISMAN;
    n_round = zm_utility::get_round_number();
    n_round = max(n_round, namespace_81501eb340cfbb7e::function_b80976b7930587b4() ?? 30);

    if(Orion zombie_utils::function_4bf8f8029470b1a() < n_round) {
      Orion zombie_utils::function_b9f07a39b299f9d6(n_round, 1, 1);
    }

    Orion.no_powerups = 1;
    Orion zombie_utils::function_a8ce00e0448cb6f0("sprint", "talisman", 1);
    Orion val::set("talisman_system", "ammomod_immune", 1);
    Orion callback::add("on_zombie_ai_killed", &function_b502cfd8de0bdcfc);
  }
}

function private function_415bf80f35f4ed56() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  wait 0.5;
  utility::function_32b24db3127bff40("icon", "active_force_top");
}

function private function_c50b1dcb6d3a8aaa(TALISMAN) {
  var_b6dca47e2f373aa0 = 20;

  for(var_7c4b354d7b13cb9e = 0; var_7c4b354d7b13cb9e <= var_b6dca47e2f373aa0; var_7c4b354d7b13cb9e++) {
    var_c546775ba48c1d2a = ai::function_7bcb54b16c07d1ec(1, TALISMAN.scriptable.origin, 80, 600, 400, undefined, undefined, undefined, undefined, var_b6dca47e2f373aa0);

    if(var_c546775ba48c1d2a.size > 0) {
      if(level.talisman_system.var_c9011c3f44522697) {
        var_3e3f7c8ef0a5dda5 = var_c546775ba48c1d2a[0];

        if(distance2dsquared(var_3e3f7c8ef0a5dda5, level.talisman_system.var_c9011c3f44522697.var_8b6823e8677d5878) <= squared(level.talisman_system.var_c9011c3f44522697.tetherradius)) {
          return var_3e3f7c8ef0a5dda5;
        }

        continue;
      }

      return var_c546775ba48c1d2a[0];
    }
  }

  return TALISMAN.scriptable.origin;
}

function private function_179bdb5657d84a4e(TALISMAN, diana) {
  TALISMAN.scriptable endon(#"death");
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.scriptable endon(#"hash_c688cc3895e406aa");
  TALISMAN.scriptable endon(#"hash_baf2ca2ae7346c23");
  TALISMAN.scriptable endon(#"talisman_destroyed");

  while(true) {
    TALISMAN.trigger waittill(#"trigger", ent);

    if(ent.var_74112479b8333c3a) {
      level.talisman_system.var_e82e1fde1eac3e75 = arrayremove(level.talisman_system.var_e82e1fde1eac3e75, ent);

      if(level.talisman_system.var_e82e1fde1eac3e75.size == 0) {
        foreach(var_3ca4c9c43c5967da in level.talisman_system.var_d37f51de51db2a2) {
          var_3ca4c9c43c5967da.scriptable utility::function_32b24db3127bff40("state", "destroyed");
        }
      }

      var_7ce4b32e6fd23fae = ent.var_74112479b8333c3a;
      ent callback::remove(#"player_disconnect", &function_ab5eddc5386c6c5e);
      ent callback::remove(#"player_death", &function_306481ca7e8657c1);
      ent callback::remove(#"player_laststand", &function_b50749195a106daa);
      ent callback::remove(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac);
      ent callback::remove(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb);
      var_7ce4b32e6fd23fae.var_b64f47703d61478e delete();
      var_7ce4b32e6fd23fae.var_b64f47703d61478e = undefined;
      var_7ce4b32e6fd23fae.var_62b3d40b0824ee20 = undefined;
      ent.var_74112479b8333c3a = undefined;
      TALISMAN.var_e5b35d7d2ef5c8b2 = 1;
      ent notify(#"hash_c5d7a6cc65090420");
      ent setclientomnvar("ui_hud_carried_item_index", 10);
      ent setclientomnvar("ui_hud_carried_item_count", 0);

      if(ent.var_6f5a1af8d811af87) {
        level thread zm_quest::update_guidance(undefined, #"hash_9b93f734e06df935", #"hash_13c4871a69bb91c5");
        ent.var_6f5a1af8d811af87 = undefined;
        level.var_62b3ff7bb81cf843 = 1;
      }

      level callback::callback("on_hornet_boss_talisman_repaired", {
        #TALISMAN: TALISMAN, #player: ent
      });
      level thread function_49e891a53cce9a02(TALISMAN, "inactive", diana);
    }
  }
}

function private function_337951b39c5dd9bd(TALISMAN, var_bb19d3b1cd41498) {
  level endon(#"game_ended");
  TALISMAN.scriptable endon(#"hash_baf2ca2ae7346c23");
  TALISMAN.scriptable endon(#"talisman_destroyed");
  var_48eaf7a66133360d = 4;
  var_a2a135273c789693 = 50;
  var_dd0f62546f87db3d = 300;
  var_8990d6d7140b3622 = 1;
  var_5ce1d3d8ebdbb850 = TALISMAN.scriptable.origin + (0, 0, 0 + var_a2a135273c789693);
  TALISMAN.var_712c628c05be5736 = utility::spawn_model("zm_sat_hornet_talisman_orion_trail", var_5ce1d3d8ebdbb850);
  TALISMAN.var_712c628c05be5736 utility::function_7c10ea82c1e305b8("transition_trail", "on");
  TALISMAN.var_712c628c05be5736 thread utility::function_9a9165839779317f(TALISMAN.var_712c628c05be5736, "talisman_destroyed");
  TALISMAN.var_712c628c05be5736 utility::delaycall(var_48eaf7a66133360d, &delete);
  var_35c5d54ae028c5cb = (var_bb19d3b1cd41498 + var_5ce1d3d8ebdbb850) / 2 + (0, 0, randomintrange(int(var_dd0f62546f87db3d / 2), int(var_dd0f62546f87db3d * 2)));
  TALISMAN.var_712c628c05be5736 thread utility::function_8001268940441423(var_5ce1d3d8ebdbb850, var_bb19d3b1cd41498, var_35c5d54ae028c5cb, var_48eaf7a66133360d, 0, 1, 1);
  wait var_48eaf7a66133360d;

  if(TALISMAN.var_712c628c05be5736) {
    TALISMAN.var_712c628c05be5736 utility::function_32b24db3127bff40("impact", "on");
  }

  wait var_8990d6d7140b3622;

  if(TALISMAN.var_712c628c05be5736) {
    TALISMAN.var_712c628c05be5736 delete();
    TALISMAN.var_712c628c05be5736 = undefined;
  }

  if(TALISMAN.scriptable) {
    TALISMAN.scriptable notify(#"transition_trails_done");
  }
}

function private function_b502cfd8de0bdcfc(params) {
  if(self.banner) {
    self.banner delete();
  }

  TALISMAN = self.TALISMAN;

  if(!self.var_903fc8bde3d8fb01) {
    TALISMAN.var_b64f47703d61478e = utility::spawn_model("zm_sat_hornet_talisman_orion_banner", self.origin, self.angles);
    TALISMAN.var_b64f47703d61478e utility::function_32b24db3127bff40("state", "on_ground");
    TALISMAN.var_b64f47703d61478e.trigger = spawn("noent_volume_trigger_rotatable_radius", self.origin, 0, 76, 76);

    if(TALISMAN.var_b64f47703d61478e.trigger) {
      level thread function_77630afda3d0852d(TALISMAN);
    } else if(TALISMAN.var_b64f47703d61478e) {
      TALISMAN.var_b64f47703d61478e delete();
    }
  }

  TALISMAN.Orion = undefined;
}

function private function_77630afda3d0852d(TALISMAN, var_816207f294094f8c) {
  TALISMAN.scriptable endon(#"hash_ad7f1f996c6c34f8");

  while(TALISMAN.var_b64f47703d61478e.trigger) {
    TALISMAN.var_b64f47703d61478e.trigger waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent, 0, 0) && !ent.var_74112479b8333c3a && (!ent.var_6ce1b4bb7c7cdeb9 || gettime() >= ent.var_6ce1b4bb7c7cdeb9) && !ent.var_9dabcc4edb9438f) {
      ent.var_6ce1b4bb7c7cdeb9 = undefined;
      ent function_91051d84a210e74e(TALISMAN, var_816207f294094f8c);
    }
  }
}

function private function_91051d84a210e74e(TALISMAN, var_816207f294094f8c) {
  self.var_74112479b8333c3a = TALISMAN;

  if(!isDefined(level.talisman_system.var_e82e1fde1eac3e75)) {
    level.talisman_system.var_e82e1fde1eac3e75 = [];
  }

  level.talisman_system.var_e82e1fde1eac3e75 = arraycombineunique(level.talisman_system.var_e82e1fde1eac3e75, [self]);
  var_c83739ff04573fc1 = self gettagorigin("tag_shield_back", 1);
  var_df6e65e2e39ac1cf = self gettagangles("tag_shield_back", 1);

  if(!var_c83739ff04573fc1 && !var_df6e65e2e39ac1cf) {
    return;
  }

  if(var_816207f294094f8c && zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::update_guidance(undefined, #"hash_9b93f734e06df935", #"hash_13c4871a69bb91c5");
    self.var_6f5a1af8d811af87 = 1;
    params = {
      #var_b0e2d22682bc49e2: 1
    };
  }

  var_b00d2a2b31ddb4a9 = utility::spawn_model("zm_sat_hornet_talisman_orion_banner", var_c83739ff04573fc1, var_df6e65e2e39ac1cf);
  var_b00d2a2b31ddb4a9 utility::function_32b24db3127bff40("state", "player_carrying");
  var_b00d2a2b31ddb4a9 linkTo(self, "J_SpineLower", (getdvarfloat(@ "hash_a474fc92daba1156", -25), 4.2, 0), (90, 0, 0));

  if(!self getcamerathirdperson()) {
    var_b00d2a2b31ddb4a9 hidefromplayer(self);
    var_b00d2a2b31ddb4a9.var_b8e0555630cd7c3a = 0;
  } else {
    var_b00d2a2b31ddb4a9.var_b8e0555630cd7c3a = 1;
  }

  thread function_4827087fd1f54643();
  TALISMAN.var_62b3d40b0824ee20 = self;
  thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  callback::add(#"player_disconnect", &function_ab5eddc5386c6c5e, params);
  callback::add(#"player_death", &function_306481ca7e8657c1, params);
  callback::add(#"player_laststand", &function_b50749195a106daa, params);
  callback::add(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac, params);
  callback::add(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb, params);
  thread function_4a51c21e389ef090(TALISMAN);

  if(TALISMAN.var_b64f47703d61478e) {
    TALISMAN.var_b64f47703d61478e.trigger delete();
    TALISMAN.var_b64f47703d61478e delete();
    TALISMAN.var_b64f47703d61478e.trigger = undefined;
  }

  TALISMAN.var_b64f47703d61478e = var_b00d2a2b31ddb4a9;
  level callback::callback("on_hornet_boss_banner_picked_up", {
    #TALISMAN: TALISMAN, #player: self
  });

  if(level.talisman_system.var_e82e1fde1eac3e75.size == 1) {
    foreach(var_3ca4c9c43c5967da in level.talisman_system.var_d37f51de51db2a2) {
      var_3ca4c9c43c5967da.scriptable utility::function_32b24db3127bff40("state", "banner_picked_up");
      var_3ca4c9c43c5967da.banner utility::function_32b24db3127bff40("state", "destroyed");
    }
  }

  self setclientomnvar("ui_hud_carried_item_index", 10);
  self setclientomnvar("ui_hud_carried_item_count", 1);
  TALISMAN.scriptable notify(#"hash_ad7f1f996c6c34f8");
}

function private function_4827087fd1f54643() {
  self notify(#"hash_4e876d879cb0e616");
  self endon(#"hash_4e876d879cb0e616");
  self endon(#"death");

  while(self.var_74112479b8333c3a.var_b64f47703d61478e) {
    self waittill(#"toggle_third_person");

    if(self.var_74112479b8333c3a.var_b64f47703d61478e.var_b8e0555630cd7c3a) {
      self.var_74112479b8333c3a.var_b64f47703d61478e hidefromplayer(self);
      self.var_74112479b8333c3a.var_b64f47703d61478e.var_b8e0555630cd7c3a = 0;
      continue;
    }

    if(self.var_74112479b8333c3a.var_b64f47703d61478e) {
      self.var_74112479b8333c3a.var_b64f47703d61478e showtoplayer(self);
      self.var_74112479b8333c3a.var_b64f47703d61478e.var_b8e0555630cd7c3a = 1;
    }
  }
}

function private function_4a51c21e389ef090(TALISMAN) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_c5d7a6cc65090420");

  if(getdvarint(@ "hash_e5f722886d4a403", 0) && !isbot(self)) {
    self notifyonplayercommand("talisman_drop_banner_notify", "+stance");
    self notifyonplayercommand("talisman_drop_banner_notify", "+prone");
    self notifyonplayercommand("talisman_drop_banner_notify", "+movedown");
  }

  while(true) {
    self waittill(#"talisman_drop_banner_notify");
    function_781bd7cbefd28418(TALISMAN);
    return;
  }
}

function private function_781bd7cbefd28418(TALISMAN, var_b0e2d22682bc49e2) {
  level.talisman_system.var_e82e1fde1eac3e75 = arrayremove(level.talisman_system.var_e82e1fde1eac3e75, self);

  if(level.talisman_system.var_e82e1fde1eac3e75.size == 0) {
    foreach(var_3ca4c9c43c5967da in level.talisman_system.var_d37f51de51db2a2) {
      var_3ca4c9c43c5967da.scriptable utility::function_32b24db3127bff40("state", "destroyed");
    }
  }

  TALISMAN.var_b64f47703d61478e delete();
  TALISMAN.var_b64f47703d61478e = undefined;
  TALISMAN.var_62b3d40b0824ee20 = undefined;
  self.var_74112479b8333c3a = undefined;
  var_716c241e1f99afba = utility::drop_to_ground(getclosestpointonnavmesh(self.origin));
  TALISMAN.var_b64f47703d61478e = utility::spawn_model("zm_sat_hornet_talisman_orion_banner", var_716c241e1f99afba, self.angles);
  TALISMAN.var_b64f47703d61478e utility::function_32b24db3127bff40("state", "on_ground");
  TALISMAN.var_b64f47703d61478e.trigger = spawn("noent_volume_trigger_rotatable_radius", var_716c241e1f99afba, 0, 76, 76);
  level thread function_77630afda3d0852d(TALISMAN, var_b0e2d22682bc49e2);
  callback::remove(#"player_disconnect", &function_ab5eddc5386c6c5e);
  callback::remove(#"player_death", &function_306481ca7e8657c1);
  callback::remove(#"player_laststand", &function_b50749195a106daa);
  callback::remove(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac);
  callback::remove(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb);
  self.var_6ce1b4bb7c7cdeb9 = gettime() + 1500;
  self setclientomnvar("ui_hud_carried_item_index", 10);
  self setclientomnvar("ui_hud_carried_item_count", 0);
  self notify(#"hash_c5d7a6cc65090420");
}

function function_ab5eddc5386c6c5e(params) {
  self.var_6f5a1af8d811af87 = undefined;
  var_b0e2d22682bc49e2 = params.var_b0e2d22682bc49e2;
  TALISMAN = self.var_74112479b8333c3a;
  function_781bd7cbefd28418(TALISMAN, var_b0e2d22682bc49e2);
}

function function_306481ca7e8657c1(params) {
  self.var_6f5a1af8d811af87 = undefined;
  var_b0e2d22682bc49e2 = params.var_b0e2d22682bc49e2;
  TALISMAN = self.var_74112479b8333c3a;
  function_781bd7cbefd28418(TALISMAN, var_b0e2d22682bc49e2);
}

function function_b50749195a106daa(params) {
  self.var_6f5a1af8d811af87 = undefined;
  var_b0e2d22682bc49e2 = params.var_b0e2d22682bc49e2;
  TALISMAN = self.var_74112479b8333c3a;
  function_781bd7cbefd28418(TALISMAN, var_b0e2d22682bc49e2);
}

function function_15d45e40acfbebac(params) {
  if(params.streakname == "zm_dinj" && self.var_74112479b8333c3a) {
    self.var_6f5a1af8d811af87 = undefined;
    var_b0e2d22682bc49e2 = params.var_b0e2d22682bc49e2;
    TALISMAN = self.var_74112479b8333c3a;
    function_781bd7cbefd28418(TALISMAN, var_b0e2d22682bc49e2);
  }
}

function function_ae5b33fac9103bfb(params) {
  if(self.var_74112479b8333c3a) {
    self.var_6f5a1af8d811af87 = undefined;
    var_b0e2d22682bc49e2 = params.var_b0e2d22682bc49e2;
    TALISMAN = self.var_74112479b8333c3a;
    function_781bd7cbefd28418(TALISMAN, var_b0e2d22682bc49e2);
  }
}

function private function_a8d4794791369ce() {
  self notify(#"hash_a59ebbcc242b83f1");
  self endon(#"hash_a59ebbcc242b83f1");
  level endon(#"game_ended");
  level endon(#"hash_98398c0b734137ec");

  while(true) {
    wait 3;

    if(!level.talisman_system.var_e82e1fde1eac3e75.size) {
      continue;
    }

    var_6e6c7276b09be891 = function_2e8a809e41c71455();
    var_93dd3ac8b1c31eee = [];

    foreach(player in level.talisman_system.var_e82e1fde1eac3e75) {
      if(!isDefined(player) || !player.var_74112479b8333c3a) {
        var_93dd3ac8b1c31eee[var_93dd3ac8b1c31eee.size] = player;
        continue;
      }

      if(var_6e6c7276b09be891) {
        player.var_ed9cae73e9852022 = undefined;
        continue;
      }

      if(!isDefined(player.var_ed9cae73e9852022)) {
        player.var_ed9cae73e9852022 = gettime();
      }

      if(utility::time_has_passed(player.var_ed9cae73e9852022, 10)) {
        var_93dd3ac8b1c31eee[var_93dd3ac8b1c31eee.size] = player;
      }
    }

    foreach(player in var_93dd3ac8b1c31eee) {
      if(isDefined(player)) {
        player function_3585bb5f92f09aa7();
        continue;
      }

      level.talisman_system.var_e82e1fde1eac3e75 = arrayremove(level.talisman_system.var_e82e1fde1eac3e75, player);
    }
  }
}

function private function_2e8a809e41c71455() {
  if(!level.talisman_system.var_d37f51de51db2a2.size) {
    return false;
  }

  foreach(TALISMAN in level.talisman_system.var_d37f51de51db2a2) {
    if(TALISMAN.state == "destroyed" && TALISMAN.trigger) {
      return true;
    }
  }

  return false;
}

function private function_3585bb5f92f09aa7() {
  TALISMAN = self.var_74112479b8333c3a;
  level.talisman_system.var_e82e1fde1eac3e75 = arrayremove(level.talisman_system.var_e82e1fde1eac3e75, self);

  if(callback::exists(#"player_disconnect", &function_ab5eddc5386c6c5e)) {
    callback::remove(#"player_disconnect", &function_ab5eddc5386c6c5e);
    callback::remove(#"player_death", &function_306481ca7e8657c1);
    callback::remove(#"player_laststand", &function_b50749195a106daa);
    callback::remove(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac);
    callback::remove(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb);
  }

  if(TALISMAN) {
    if(TALISMAN.var_b64f47703d61478e) {
      TALISMAN.var_b64f47703d61478e delete();
      TALISMAN.var_b64f47703d61478e = undefined;
    }

    TALISMAN.var_62b3d40b0824ee20 = undefined;
  }

  self.var_74112479b8333c3a = undefined;
  self.var_ed9cae73e9852022 = undefined;
  self.var_6ce1b4bb7c7cdeb9 = gettime() + 1500;
  self setclientomnvar("ui_hud_carried_item_index", 10);
  self setclientomnvar("ui_hud_carried_item_count", 0);
  self notify(#"hash_c5d7a6cc65090420");
}

function private function_5d570a5f83f8c702(TALISMAN) {
  TALISMAN.scriptable endon(#"talisman_hidden");
  TALISMAN.banner endon(#"death");
  baseorigin = TALISMAN.var_22c178ba78aafbf7;
  baseyaw = TALISMAN.var_2831fc59790b6c90;
  time = 0;
  currentyaw = baseyaw;
  var_d412ff3ce3911401 = 0;
  dt = 0.05;
  lasttime = gettime();
  var_bede65062a1b7992 = undefined;
  var_49a1d05e81173973 = 0;
  var_c2182f88863206c3 = 0;

  while(true) {
    now = gettime();
    dt = (now - lasttime) / 1000;

    if(dt <= 0) {
      dt = 0.05;
    }

    lasttime = now;
    time += clamp(getdvarfloat(@ "hash_9d545b3a25dc14a4", 0.1) / 4, 0, 4);
    offset = sin(time * 360) * 5;
    TALISMAN.banner.origin = baseorigin + (0, 0, offset);

    if(getdvarint(@ "hash_6e5cf6a1e7476509", 0)) {
      var_cb20bffee52418aa = function_536a258ae17afc40(TALISMAN);
      var_ff3f6f2f9bdb9b53 = (TALISMAN.state == "charging" || TALISMAN.state == "decharging") && var_cb20bffee52418aa > 0;
      var_3983a921f064c699 = var_ff3f6f2f9bdb9b53 ? 0 + var_cb20bffee52418aa * 1440 : 0;

      if(var_3983a921f064c699 > var_d412ff3ce3911401) {
        var_35398cc252b67ade = 3;
      } else {
        var_35398cc252b67ade = 6;
      }

      var_d412ff3ce3911401 += (var_3983a921f064c699 - var_d412ff3ce3911401) * min(var_35398cc252b67ade * dt, 1);

      if(abs(var_3983a921f064c699 - var_d412ff3ce3911401) < 0.5) {
        var_d412ff3ce3911401 = var_3983a921f064c699;
      }

      if(var_d412ff3ce3911401 > 0.5 && TALISMAN.state != "decharging") {
        currentyaw += var_d412ff3ce3911401 * dt;
        var_bede65062a1b7992 = undefined;
        var_c2182f88863206c3 = 0;
      } else if(TALISMAN.state == "decharging") {
        if(!isDefined(var_bede65062a1b7992)) {
          var_bede65062a1b7992 = currentyaw;
          var_c2182f88863206c3 = 0;
          var_ced06c0ff23bcfef = var_d412ff3ce3911401 * 3 * 0.5;
          var_fe56c7794670091c = angleclamp180(baseyaw - currentyaw);
          var_aa0cef90e3cfa931 = int((var_ced06c0ff23bcfef - var_fe56c7794670091c) / 360 + 0.5);

          if(var_aa0cef90e3cfa931 < 0) {
            var_aa0cef90e3cfa931 = 0;
          }

          var_49a1d05e81173973 = var_aa0cef90e3cfa931 * 360 + var_fe56c7794670091c;

          if(var_49a1d05e81173973 < 0) {
            var_49a1d05e81173973 += 360;
          }
        }

        var_c2182f88863206c3 += dt;
        frac = clamp(var_c2182f88863206c3 / 3, 0, 1);
        var_7df3e77444c4c3fc = 2 * frac - 2 * frac * frac * frac + frac * frac * frac * frac;
        currentyaw = var_bede65062a1b7992 + var_49a1d05e81173973 * var_7df3e77444c4c3fc;
        var_c5842e52beadd099 = 2 - 6 * frac * frac + 4 * frac * frac * frac;
        var_d412ff3ce3911401 = var_49a1d05e81173973 * var_c5842e52beadd099 / 3;
      } else {
        currentyaw = baseyaw + angleclamp180(currentyaw - baseyaw);
        yawdiff = angleclamp180(baseyaw - currentyaw);

        if(abs(yawdiff) > 0.5) {
          currentyaw += yawdiff * min(4 * dt, 1);
        } else {
          currentyaw = baseyaw;
        }

        var_bede65062a1b7992 = undefined;
        var_c2182f88863206c3 = 0;
      }

      TALISMAN.banner.angles = (0, currentyaw, 0);
    }

    waitframe();
  }
}

function function_96e2e12ddf2498e5(taskid, params) {
  if(!level.talisman_system || !level.talisman_system.var_3c085193c76aee13 || level.talisman_system.var_3c085193c76aee13.size == 0) {
    return 1;
  }

  aliveplayers = [];

  foreach(player in level.players) {
    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 1)) {
      aliveplayers[aliveplayers.size] = player;
    }
  }

  if(aliveplayers.size == 0) {
    return 1;
  }

  foreach(player in aliveplayers) {
    var_14c8415c1c16410f = 0;

    foreach(TALISMAN in level.talisman_system.var_3c085193c76aee13) {
      if(TALISMAN.trigger.var_3de0f5dfc82fe81d && arraycontains(TALISMAN.trigger.var_3de0f5dfc82fe81d, player)) {
        var_14c8415c1c16410f = 1;
        break;
      }
    }

    if(!var_14c8415c1c16410f) {
      return 1;
    }
  }

  foreach(TALISMAN in level.talisman_system.var_3c085193c76aee13) {
    var_29db1bceb3e7b21b = (gettime() - (TALISMAN.var_81366c48cad1241d ?? 0)) / 1000;
    var_4bcf1114af79679b = level.talisman_system.var_b084bbe7334df291 - var_29db1bceb3e7b21b;

    if(var_4bcf1114af79679b > 10) {
      return 1;
    }
  }

  return 1.5;
}

function private function_b9e98ae1e76ea210() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x40>", "<dev string:x52>", &function_af589556ec230ce3, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d>", "<dev string:x88>", &function_e8d84f12f16b4ea0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa5>", "<dev string:xc3>", &function_e0ae54a2433b47f3, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe3>", "<dev string:x100>", &function_94faca9da9a32493, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x11f>", "<dev string:x13b>", &function_9c5505acea5a5689, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x156>", "<dev string:x177>", &function_693a18e47fdd470e, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x196>", "<dev string:x1b1>", &function_4d852308d2ac649a, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1cc>", "<dev string:x1e9>", &function_f0bb2ed1fc68b33, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20c>", "<dev string:x21f>", &function_c4ee5f52a9d5a9ac, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x238>", "<dev string:x24c>", &function_cbf163e0a532d1e8, 1);
  devgui::function_77df7fe7dd273e10();
  level thread function_b018a1807f5dfbf3();
}

function private function_b018a1807f5dfbf3() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_f1c12a3165e958f8", 0)) {
      foreach(index, TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
        function_aa8f75070ee0e371(TALISMAN, index);
      }

      function_2b28bf82dc983ddd();
    }

    if(getdvarint(@ "hash_5c47f3de2a4792bb", 0)) {
      foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
        color = function_93185f149a79ef8e(TALISMAN.state ?? "<dev string:x269>");
        sphere(TALISMAN.scriptable.origin, 240, color, 0, 1);
      }
    }

    waitframe();
  }
}

function private function_aa8f75070ee0e371(TALISMAN, index) {
  var_6376c56c52259359 = 24;
  var_e3b5c8d2f4cbbc28 = 1.2;
  var_c27d33ae5293d45a = 14;
  state = TALISMAN.state ?? "<dev string:x269>";
  color = function_93185f149a79ef8e(state);
  origin = TALISMAN.scriptable.origin;
  function_522a0df9525dbdfd(origin, 240, color, var_6376c56c52259359);
  function_522a0df9525dbdfd(origin + (0, 0, 200), 240, color, var_6376c56c52259359);

  for(i = 0; i < 4; i++) {
    angle = i * 90;
    offsetx = cos(angle) * 240;
    offsety = sin(angle) * 240;
    var_ae72a4375a0d5cd5 = origin + (offsetx, offsety, 0);
    toppoint = origin + (offsetx, offsety, 200);
    line(var_ae72a4375a0d5cd5, toppoint, color, 0, 1);
  }

  debugstar(origin, color, 10, 1);
  var_6740e6960ea9c977 = origin + (0, 0, 280);
  linenum = 0;
  print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x271>" + index + "<dev string:x27f>", color, 1, var_e3b5c8d2f4cbbc28, 1);
  linenum++;
  print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x284>" + state, color, 1, var_e3b5c8d2f4cbbc28, 1);
  linenum++;
  charge = TALISMAN.charge ?? 0;
  var_696b107166a55407 = int(charge / level.talisman_system.var_557f3cd0c097ab37 * 100);

  if(var_696b107166a55407 > 100) {
    var_696b107166a55407 = 100;
  }

  var_e3f5162213392031 = function_ce595874f37fbd3b(var_696b107166a55407);
  print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x28c>" + int(charge) + "<dev string:x295>" + level.talisman_system.var_557f3cd0c097ab37 + "<dev string:x297>" + var_696b107166a55407 + "<dev string:x29a>", var_e3f5162213392031, 1, var_e3b5c8d2f4cbbc28, 1);
  linenum++;

  if(charge > 0) {
    var_455c76da00cf0f9d = 200;
    var_b8148bbc6351dc25 = origin + (0, 0, 230);
    var_4c450c76e44bf574 = var_b8148bbc6351dc25 - (var_455c76da00cf0f9d / 2, 0, 0);
    var_7183421bcf7d795a = var_b8148bbc6351dc25 + (var_455c76da00cf0f9d / 2, 0, 0);
    var_beb29c48e3e0b407 = var_4c450c76e44bf574 + (var_455c76da00cf0f9d * var_696b107166a55407 / 100, 0, 0);
    line(var_4c450c76e44bf574, var_7183421bcf7d795a, (0.3, 0.3, 0.3), 0, 1);
    line(var_4c450c76e44bf574, var_beb29c48e3e0b407, var_e3f5162213392031, 0, 1);
  }

  playersinside = 0;

  if(isDefined(TALISMAN.trigger) && isDefined(TALISMAN.trigger.var_3de0f5dfc82fe81d)) {
    playersinside = TALISMAN.trigger.var_3de0f5dfc82fe81d.size;
  }

  var_1d418495c225e613 = playersinside > 0 ? (0, 1, 0) : (1, 1, 1);
  print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x29d>" + playersinside, var_1d418495c225e613, 1, var_e3b5c8d2f4cbbc28, 1);
  linenum++;

  if(level.players.size > 0) {
    dist = int(distance(origin, level.players[0].origin));
    print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x2ae>" + dist, (1, 1, 1), 1, var_e3b5c8d2f4cbbc28, 1);
    linenum++;
  }

  if(state == "<dev string:x2bb>" && isDefined(TALISMAN.var_81366c48cad1241d)) {
    var_29db1bceb3e7b21b = (gettime() - TALISMAN.var_81366c48cad1241d) / 1000;
    var_39f6dc14a12b2e74 = level.talisman_system.var_b084bbe7334df291 - var_29db1bceb3e7b21b;
    var_4bcf1114af79679b = var_39f6dc14a12b2e74 > 0 ? var_39f6dc14a12b2e74 : 0;
    var_56d3379eac75ca9e = (1, 1, 1);

    if(var_4bcf1114af79679b <= 5) {
      var_56d3379eac75ca9e = (1, 0, 0);
    } else if(var_4bcf1114af79679b <= 15) {
      var_56d3379eac75ca9e = (1, 1, 0);
    }

    print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x2c2>" + int(var_4bcf1114af79679b) + "<dev string:x2d1>" + int(level.talisman_system.var_b084bbe7334df291) + "<dev string:x2d6>", var_56d3379eac75ca9e, 1, var_e3b5c8d2f4cbbc28, 1);
    linenum++;
  }

  if(isDefined(TALISMAN.var_9812589bfcf2d959)) {
    print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x2d8>", (0, 0.5, 1), 1, var_e3b5c8d2f4cbbc28, 1);
    linenum++;
  }

  if(isDefined(TALISMAN.var_cc208bbfff8ff140)) {
    print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x2ed>", (0, 0.5, 1), 1, var_e3b5c8d2f4cbbc28, 1);
    linenum++;
  }

  if(state == "<dev string:x2ff>") {
    if(isDefined(TALISMAN.Orion) && isalive(TALISMAN.Orion)) {
      var_51b5044df55fe931 = TALISMAN.Orion.health;
      var_2b0e866ded92556f = TALISMAN.Orion.maxhealth ?? var_51b5044df55fe931;
      var_6a2e5929a48099d7 = int(distance(origin, TALISMAN.Orion.origin));
      print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x309>" + var_51b5044df55fe931 + "<dev string:x295>" + var_2b0e866ded92556f + "<dev string:x31b>" + var_6a2e5929a48099d7, (1, 0.3, 0.3), 1, var_e3b5c8d2f4cbbc28, 1);
      linenum++;
      line(origin + (0, 0, 50), TALISMAN.Orion.origin + (0, 0, 36), (1, 0, 0), 0, 1);
      debugstar(TALISMAN.Orion.origin + (0, 0, 72), (1, 0, 0), 8, 1);
    } else {
      print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x323>", (0.5, 0.5, 0.5), 1, var_e3b5c8d2f4cbbc28, 1);
      linenum++;
    }

    if(isDefined(level.talisman_system.var_c9011c3f44522697)) {
      function_522a0df9525dbdfd(level.talisman_system.var_c9011c3f44522697.var_8b6823e8677d5878, level.talisman_system.var_c9011c3f44522697.tetherradius, (1, 0.2, 0.2), 16);
    }
  }

  if(isDefined(TALISMAN.var_62b3d40b0824ee20)) {
    print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x336>" + TALISMAN.var_62b3d40b0824ee20.name, (1, 0.8, 0), 1, var_e3b5c8d2f4cbbc28, 1);
    linenum++;
    line(origin + (0, 0, 50), TALISMAN.var_62b3d40b0824ee20.origin + (0, 0, 60), (1, 0.8, 0), 0, 1);
  }

  if(isDefined(TALISMAN.var_b64f47703d61478e) && !isDefined(TALISMAN.var_62b3d40b0824ee20)) {
    var_da3db4c334e3b942 = TALISMAN.var_b64f47703d61478e.origin;
    print3d(var_6740e6960ea9c977 - (0, 0, var_c27d33ae5293d45a * linenum), "<dev string:x347>", (1, 0.5, 0), 1, var_e3b5c8d2f4cbbc28, 1);
    linenum++;
    debugstar(var_da3db4c334e3b942 + (0, 0, 20), (1, 0.5, 0), 8, 1);
    function_522a0df9525dbdfd(var_da3db4c334e3b942, 76, (1, 0.5, 0), 12);
  }
}

function private function_2b28bf82dc983ddd() {
  if(!isDefined(level.talisman_system.var_42dd618734d04af2) || !level.talisman_system.var_42dd618734d04af2) {
    return;
  }

  searchorigin = level.talisman_system.var_2c28be7abff7e769;
  var_b024ad36e1bd223 = level.talisman_system.var_2b0091f0c7d0a2fd ?? 0;
  function_522a0df9525dbdfd(searchorigin, 3000, (0.3, 1, 0.3), 32);
  print3d(searchorigin + (0, 0, 100), "<dev string:x359>" + var_b024ad36e1bd223, (0.3, 1, 0.3), 1, 1, 1);
}

function private function_522a0df9525dbdfd(center, radius, color, segments) {
  anglestep = 360 / segments;

  for(i = 0; i < segments; i++) {
    var_ebb5a4dd27af9458 = i * anglestep;
    var_ebb5a7dd27af9af1 = (i + 1) * anglestep;
    point1 = center + (cos(var_ebb5a4dd27af9458) * radius, sin(var_ebb5a4dd27af9458) * radius, 0);
    point2 = center + (cos(var_ebb5a7dd27af9af1) * radius, sin(var_ebb5a7dd27af9af1) * radius, 0);
    line(point1, point2, color, 0, 1);
  }
}

function private function_93185f149a79ef8e(state) {
  switch (state) {
    case #"hash_61f1a95d6bf95699":
      return (0.5, 0.5, 0.5);
    case #"hash_376a634585ba02b8":
      return (1, 1, 1);
    case #"hash_174d75faff6dcf22":
      return (1, 1, 0);
    case #"hash_feb6a1f938941775":
      return (1, 0.5, 0);
    case #"hash_2c6dd295e7428eef":
      return (0, 1, 0);
    case #"hash_bee8aefcdf5a9a8f":
      return (0, 0.5, 1);
    case #"hash_f2b431c975ba652c":
      return (1, 0, 0);
    default:
      return (1, 0, 1);
  }
}

function private function_ce595874f37fbd3b(var_696b107166a55407) {
  if(var_696b107166a55407 >= 100) {
    return (0, 1, 0);
  } else if(var_696b107166a55407 >= 75) {
    return (0.5, 1, 0);
  } else if(var_696b107166a55407 >= 25) {
    return (1, 1, 0);
  } else if(var_696b107166a55407 > 0) {
    return (1, 0.5, 0);
  }

  return (1, 1, 1);
}

function private function_af589556ec230ce3() {
  currentval = getdvarint(@ "hash_f1c12a3165e958f8", 0);
  setDvar(@ "hash_f1c12a3165e958f8", currentval ? 0 : 1);
}

function private function_cbf163e0a532d1e8() {
  currentval = getdvarint(@ "hash_5c47f3de2a4792bb", 0);
  setDvar(@ "hash_5c47f3de2a4792bb", currentval ? 0 : 1);
}

function private function_e8d84f12f16b4ea0() {
  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    function_49e891a53cce9a02(TALISMAN, "<dev string:x2bb>");
  }
}

function private function_e0ae54a2433b47f3() {
  var_70df512d075372e6 = function_29e3ab11fda8cf0c();

  if(isDefined(var_70df512d075372e6)) {
    function_49e891a53cce9a02(var_70df512d075372e6, "<dev string:x2bb>");
  }
}

function private function_94faca9da9a32493() {
  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    function_49e891a53cce9a02(TALISMAN, "<dev string:x386>");
  }
}

function private function_9c5505acea5a5689() {
  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    TALISMAN.charge = level.talisman_system.var_557f3cd0c097ab37;
    function_49e891a53cce9a02(TALISMAN, "<dev string:x3a3>");
  }
}

function private function_693a18e47fdd470e() {
  var_70df512d075372e6 = function_29e3ab11fda8cf0c();

  if(isDefined(var_70df512d075372e6)) {
    function_49e891a53cce9a02(var_70df512d075372e6, "<dev string:x2ff>");
  }
}

function private function_4d852308d2ac649a() {
  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    if(TALISMAN.state == "<dev string:x37f>") {
      function_49e891a53cce9a02(TALISMAN, "<dev string:x386>");
    }
  }
}

function private function_f0bb2ed1fc68b33() {
  if(level.players.size == 0) {
    return;
  }

  var_70df512d075372e6 = function_29e3ab11fda8cf0c();

  if(isDefined(var_70df512d075372e6)) {
    teleportpos = var_70df512d075372e6.scriptable.origin + (290, 0, 0);
    level.players[0] setOrigin(teleportpos);
  }
}

function private function_c4ee5f52a9d5a9ac() {
  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    if(isDefined(TALISMAN.Orion) && isalive(TALISMAN.Orion)) {
      TALISMAN.Orion kill();
    }
  }
}

function private function_29e3ab11fda8cf0c() {
  if(level.players.size == 0 || level.talisman_system.var_fc6581781f302d0e.size == 0) {
    return;
  }

  playerorigin = level.players[0].origin;
  var_70df512d075372e6 = level.talisman_system.var_fc6581781f302d0e[0];
  closestdistsq = distancesquared(var_70df512d075372e6.scriptable.origin, playerorigin);

  foreach(TALISMAN in level.talisman_system.var_fc6581781f302d0e) {
    distsq = distancesquared(TALISMAN.scriptable.origin, playerorigin);

    if(distsq < closestdistsq) {
      var_70df512d075372e6 = TALISMAN;
      closestdistsq = distsq;
    }
  }

  return var_70df512d075372e6;
}

# /