/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\field_upgrades\field_upgrades.gsc
***************************************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\mp\supers;

#namespace field_upgrades;

function init(pausesuperpointsovertime) {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x45>");
  devgui::function_77df7fe7dd273e10();

  level.var_d8c17916fed09937 = level.gametypebundle.var_29b8e12f13ae8f00 ?? 0;
  callback::add(#"player_spawned", &function_808e4a616bdbba5a);
  callback::add(#"on_super_use_finished", &function_e20e87f531206b19);
  level.var_926e98bf69477553 = [];
  level.var_23c73a604b371f49 = pausesuperpointsovertime;
}

function function_1fcc83f10e7752e5(super_ref) {
  supers_mp::function_cd1719a14d935a1c();
  var_99aeefecc6ad2f37 = level.var_b72c376264827891[super_ref];

  if(var_99aeefecc6ad2f37) {
    superbundle = getscriptbundle(var_99aeefecc6ad2f37);
    level.var_926e98bf69477553[super_ref] = superbundle;
    return superbundle;
  }
}

function function_808e4a616bdbba5a(params) {
  if(!isDefined(self.var_6b07486215a175b0)) {
    self.var_6b07486215a175b0 = 0;
  }

  self.pausesuperpointsovertime = 1;

  if(isDefined(level.var_23c73a604b371f49)) {
    self.pausesuperpointsovertime = level.var_23c73a604b371f49;
  }

  superinfo = self.super;

  if(isDefined(superinfo) && isDefined(superinfo.staticdata)) {
    superinfo.staticdata.var_5afeac4251aa48da = &function_547d8d27c323ad0;
  }
}

function function_e20e87f531206b19(sparams) {
  if(level.var_d8c17916fed09937 > 0) {
    self.var_6b07486215a175b0 += level.var_d8c17916fed09937;
  }
}

function function_547d8d27c323ad0(superinfo) {
  if(isnumber(level.var_750a1cea39c9abc8)) {
    return level.var_750a1cea39c9abc8;
  }

  return function_d0c0de3e268577f0(self, superinfo.staticdata.ref);
}

function function_d0c0de3e268577f0(player, var_b112df1b5c8edfdb) {
  var_1a45e68905516dd8 = function_5f728868b18ef0c0(var_b112df1b5c8edfdb, "pointsNeeded") ?? 1;
  var_fe415bc3ec2d0386 = player.var_6b07486215a175b0 ?? 0;
  return var_1a45e68905516dd8 + var_fe415bc3ec2d0386;
}

function function_55abafe10f7fd36b(var_b112df1b5c8edfdb) {
  if(!isDefined(level.var_b72c376264827891)) {
    supers_mp::function_cd1719a14d935a1c();
  }

  var_99aeefecc6ad2f37 = level.var_b72c376264827891[var_b112df1b5c8edfdb];

  if(var_99aeefecc6ad2f37) {
    return getscriptbundle(var_99aeefecc6ad2f37);
  }
}

function function_5f728868b18ef0c0(var_b112df1b5c8edfdb, var_e65b4c02fc8308a9) {
  if(!isDefined(level.var_b72c376264827891)) {
    supers_mp::function_cd1719a14d935a1c();
  }

  var_99aeefecc6ad2f37 = level.var_b72c376264827891[var_b112df1b5c8edfdb];

  if(var_99aeefecc6ad2f37) {
    return getscriptbundlefieldvalue(var_99aeefecc6ad2f37, var_e65b4c02fc8308a9);
  }
}

function function_f08689a65bca024b(eventstring, victim, sweapon) {
  player = self;

  if(isPlayer(player)) {
    var_c0c4324d255baab3 = player supers_mp::getcurrentsuper();

    if(isDefined(var_c0c4324d255baab3) && !var_c0c4324d255baab3.isinuse) {
      var_c377bd274fee826b = var_c0c4324d255baab3.basepoints;
      player supers_mp::givesuperpoints(0, eventstring);
      var_d9b62a9bdf513210 = var_c0c4324d255baab3.basepoints - var_c377bd274fee826b;

      iprintlnbold("<dev string:x66>" + var_c0c4324d255baab3.basepoints + "<dev string:x87>" + var_c0c4324d255baab3.staticdata.pointsneeded);

      return var_d9b62a9bdf513210;
    }
  }

  return 0;
}

function function_f748d1ed10749747() {
  var_c0c4324d255baab3 = supers_mp::getcurrentsuper();
  var_7740b7b10253dd51 = var_c0c4324d255baab3.staticdata.var_7740b7b10253dd51 ?? 0;
  return var_7740b7b10253dd51;
}

function function_85291aac92653c7f() {
  super = supers_mp::getcurrentsuper();
  bundle = super.staticdata.bundle;
  return bundle;
}

function function_82a172dd661bf010(weapon_name, var_4170b0536e473773) {
  self endon(#"death");
  gestureweapon = makeweapon(weapon_name);
  firetime = gestureweapon.firetime;

  if(!function_cf934704c94c9f7d(weapon_name)) {
    self giveandfireoffhand(gestureweapon);
  }

  wait firetime;
  self playRumbleOnEntity("zombie_field_upgrade_wand_fire");
  params = spawnStruct();
  params.weaponname = weapon_name;
  params.ref = var_4170b0536e473773;
  callback::callback("field_upgrade_used", params);
  params = spawnStruct();
  params.weapon_name = weapon_name;
  callback::callback("zombie_field_upgrade_fired", params);
  return true;
}

function function_cf934704c94c9f7d(weapon_name) {
  switch (weapon_name) {
    case % "frenzied_guard_ob":
    case % "frenzied_guard_zm":
    case % "aether_shroud_zm":
    case % "aether_shroud_ob":
    case % "frost_blast_zm":
    case % "hash_1a63f1569c04ab1f":
    case % "healing_aura_ob":
    case % "healing_aura_zm":
    case % "wiley_fox_zm":
    case % "hash_482e353f4b586a81":
    case % "tesla_storm_zm":
    case % "hash_4a93aff5dc0f5030":
    case % "energy_mine_zm":
    case % "dark_flare_zm":
      return 1;
    default:
      return 0;
  }
}