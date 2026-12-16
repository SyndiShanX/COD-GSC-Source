/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31b000ce35ae6d42.gsc
**********************************************/

#using script_1637b912f50c85d2;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_400030cfadc03f31;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_65a9a12b46a1fac2;
#using script_762e73cd6088bff;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\loot\common_item_redeploy_token;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace namespace_266026a83ee842e2;

function private autoexec __init__system__() {
  system::register(#"hash_88077e5ca42b81f1", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_ROYALTY_WEAPON", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_ROYALTY_WEAPON"), &function_323fab1b62a2d5d4);
}

function private function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.postinitfunc = &postinitfunc;
  eventinfo.canactivatefunc = &canactivatefunc;
  level callback::add(#"hash_9aafcac01b1facc6", &function_66f463fe967bde5e);
  level callback::add(#"hash_40b53e494e67a409", &function_a0be15d05a58bf1f);
  level callback::add(#"hash_28245a6d2061f779", &function_7777c2710b3f61d9);
  level callback::add(#"player_damaged", &onplayerdamaged);
  level callback::add(#"player_laststand", &function_d8957f2712fd72c8);
  level callback::add(#"player_laststand_exit", &function_c614aaeb1d4d8bc6);
  level callback::add(#"hash_dddba5a09a399291", &onkillstreakbeginuse);
  level callback::add(#"killstreak_finish_use", &function_c35bf7a73f65a349);
  level callback::add(#"player_death", &onplayerdeath);
  level callback::add(#"hash_3a9399925470154c", &function_40b3e153303d109b);
  namespace_9f3964457e09acb7::function_d95b296cb7d6b294("saw_airdrop_royalty_weapon", &function_5dc741246e447f5d, &function_ec8dc3a0678c3953);
  level.var_d5476c962a50d85f = spawnStruct();
  level.var_d5476c962a50d85f.eventtype = eventinfo.event;
  level.var_d5476c962a50d85f.var_87aabc2d68ae365c = getdvarint(@ "hash_ef1bcad8f4903d8b", 0);
  level.var_d5476c962a50d85f.var_f6b881139e7cf6ae = getdvarint(@ "hash_f8cb68a4a5e7f8f0", 1) == 1;
  level.var_d5476c962a50d85f.var_7ee824591908dd21 = utility::function_b104528d84ca3561(getDvar(@ "hash_8eb73850361e57d7", "1,4"), ",");
  game["dialog"]["plane_enters_space"] = "rowe_wzan_esrw";
  game["dialog"]["crate_lands_ground"] = "rowe_wzan_eerw";
  game["dialog"]["ally_pick_up"] = "rowe_wzan_pprw";
  game["dialog"]["player_pick_up"] = "rowe_wzan_ssrw";
  game["dialog"]["enemy_pick_up"] = "rowe_wzan_eprw";
}

function private postinitfunc() {
  debug_init();

  if(!utility::issharedfuncdefined(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse")) {
    utility::registersharedfunc(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse", &namespace_b07ae935f75c3c1d::function_4059aab25747f034);
  }
}

function private canactivatefunc() {
  return !br_public::function_73ed6e27eb5e7544();
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ROYALTY_WEAPON", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ROYALTY_WEAPON", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ROYALTY_WEAPON", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ROYALTY_WEAPON", 3, &function_d4acef179eb9f9b2);
  utility::registersharedfunc(#"Royalty", #"hash_35860c8514e61bd1", &function_1e454b1553dbe04);
  utility::registersharedfunc(#"Royalty", #"hash_39fddefef2334f9b", &function_397a71e8d523f7d2);
}

function private activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  function_7f30a93f6172d466();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function private function_7f30a93f6172d466() {
  activity_instance = self;
  var_7bb241817fe75a50 = activity_instance.var_332f929de1894b2b;

  if(!isDefined(level.var_d5476c962a50d85f)) {
    level.var_d5476c962a50d85f = spawnStruct();
  }

  level.var_d5476c962a50d85f.var_934528bb6fb2f36 = var_7bb241817fe75a50.var_934528bb6fb2f36 ?? 13450;
  level.var_d5476c962a50d85f.var_3053cb191a06f71a = var_7bb241817fe75a50.var_3053cb191a06f71a ?? 7;
  level.var_d5476c962a50d85f.var_b0615b737e638e6c = utility::function_b104528d84ca3561(var_7bb241817fe75a50.var_b0615b737e638e6c ?? getDvar(@ "hash_dd2eb0efcbbdaabb", "1,3,5"), ",");
  level.var_d5476c962a50d85f.var_e63ff54092910a8e = utility::function_b104528d84ca3561(var_7bb241817fe75a50.var_e63ff54092910a8e ?? getDvar(@ "hash_9bc41fbaa1a70fef", "1,2,3"), ",");
  level.var_d5476c962a50d85f.var_1a8369ff1a22524c = utility::function_d2db822aceef856a(var_7bb241817fe75a50.var_1a8369ff1a22524c ?? getDvar(@ "hash_a708041cc0b68785", "0.15,0.25,0.4"), ",");
  level.var_d5476c962a50d85f.var_8aa6a2720bfb0796 = var_7bb241817fe75a50.var_8aa6a2720bfb0796 ?? 2400;
  level.var_d5476c962a50d85f.var_51c272459e6504c4 = var_7bb241817fe75a50.var_51c272459e6504c4 ?? 1575;
  level.var_d5476c962a50d85f.var_77c4119ccb95b85a = var_7bb241817fe75a50.var_77c4119ccb95b85a ?? 788;
  level.var_d5476c962a50d85f.var_b419afde9291d8d2 = utility::function_b104528d84ca3561(var_7bb241817fe75a50.var_b419afde9291d8d2 ?? getDvar(@ "hash_fef9895a1cc04361", "1420,4250,7090"), ",");
  level.var_d5476c962a50d85f.var_d6749e29b5094e5b = var_7bb241817fe75a50.var_d6749e29b5094e5b ?? 14000;
  level.var_d5476c962a50d85f.uavradius = var_7bb241817fe75a50.uavradius ?? 7000;
  level.var_d5476c962a50d85f.var_2a6a46f1e5442b6b = var_7bb241817fe75a50.var_2a6a46f1e5442b6b ?? 1500;
  level.var_d5476c962a50d85f.dropheight = var_7bb241817fe75a50.dropheight ?? 12000;
  level.var_d5476c962a50d85f.var_84b20951617728e4 = var_7bb241817fe75a50.var_84b20951617728e4 ?? 1000;
}

function private activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  lootspawnlist = activity_instance.var_332f929de1894b2b.lootspawnlist ?? "br_royalty_weapon";
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2(lootspawnlist);

  if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
    cachespawnlist = var_f67995529827f79.spawnlistname;
    spawncount = var_f67995529827f79.spawncount;
    var_8b5270de14dff72e = common_item::function_e36125b8d87d8baf(cachespawnlist, spawncount);
    level.var_d5d7151ae2404da = var_8b5270de14dff72e[randomint(var_8b5270de14dff72e.size)];
  }

  params = spawnStruct();
  params.intvar = function_a248e93ba82a3367(level.var_d5d7151ae2404da);
  level namespace_5c4d20478f7c27fb::displaysplashtoplayers(level.players, "br_pe_royaltyweapon_start", params);
  br_public::brleaderdialog("plane_enters_space", 1, undefined, 0, 0, undefined, "dx_br_brrw_");
  activitycustomproperties = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  leveldata = airdrop::getleveldata("saw_airdrop_royalty_weapon");
  leveldata.basemodel = activitycustomproperties.cratemodel ?? "military_carepackage_01_br_legendary_classified";
  leveldata.parachutemodel = activitycustomproperties.parachutemodel ?? "saw_mil_lnd_parachute_carepackage_br_classified";
  leveldata.minimapicon = "saw_ui_icon_splash_classified";
  leveldata.headicon = "saw_ui_icon_splash_classified";
  level thread utility::callsharedfunc(#"Royalty", #"hash_35860c8514e61bd1", activity_instance);
  eventduration = activitycustomproperties.duration;
  namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(eventduration, 24);
  activity_instance_common::endactivity(activity_instance, 1);
}

function private function_a248e93ba82a3367(var_41e10c3dd6531c7f) {
  var_3d9b7aae46198b03 = -1;

  if(!isDefined(var_41e10c3dd6531c7f) || var_41e10c3dd6531c7f == "") {
    return var_3d9b7aae46198b03;
  }

  subtype = common_item::function_8fb8bfe0d9780c2e(var_41e10c3dd6531c7f);

  if(subtype == "ar") {
    var_3d9b7aae46198b03 = 0;
  } else if(subtype == "sh") {
    var_3d9b7aae46198b03 = 1;
  } else if(subtype == "sn") {
    var_3d9b7aae46198b03 = 2;
  } else if(subtype == "dm") {
    var_3d9b7aae46198b03 = 3;
  } else if(subtype == "sm") {
    var_3d9b7aae46198b03 = 5;
  } else if(subtype == "lm") {
    var_3d9b7aae46198b03 = 4;
  }

  return var_3d9b7aae46198b03;
}

function private activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function private function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_2ac1cfe82f60b117(player) {
  if(!isDefined(player)) {
    return false;
  }

  return isDefined(player.var_6e0303b740f05d87);
}

function function_397a71e8d523f7d2(weaponobj) {
  player = self;

  if(!isDefined(weaponobj) || !isDefined(player)) {
    return false;
  }

  return player.var_6e0303b740f05d87 == weaponobj;
}

function private function_1e454b1553dbe04(crate) {
  overridestruct = {};
  overridestruct.droporigin = br_circle::getnextsafecircleorigin() ?? (0, 0, 0);
  overridestruct.dropheight = level.var_d5476c962a50d85f.dropheight;
  overridestruct.var_a04c79fab32daf76 = level.var_d5476c962a50d85f.var_84b20951617728e4;
  var_42a6d4e8eb3aba70 = int(gettime() / 1000);
  var_9a007a3e7fb189eb = namespace_9f3964457e09acb7::function_879c6e5ae52233df("saw_airdrop_royalty_weapon", undefined, undefined, overridestruct);

  foreach(crate in var_9a007a3e7fb189eb) {
    crate.var_42a6d4e8eb3aba70 = var_42a6d4e8eb3aba70;
    crate.var_58ac12c2eaa40e31 = int(gettime() / 1000);
  }
}

function private function_621441c3b0533110(player) {
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_carryoverReward");

  if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
    spawnlist = var_f67995529827f79.spawnlistname;
    spawncount = var_f67995529827f79.spawncount;
    spawnoptions = common_item::function_b5f9898fe07a29f9(self);
    common_item::function_38cde6a6acb68ea6(spawnlist, spawncount, spawnoptions);
  }

  player playsoundtoplayer("uin_wz2_loot_container_open_epic", player);
}

function private function_ec8dc3a0678c3953(player) {
  if(self.var_f35655ccb06b4e7c) {
    return;
  }

  params = spawnStruct();
  params.intvar = function_a248e93ba82a3367(level.var_d5d7151ae2404da);
  level namespace_5c4d20478f7c27fb::displaysplashtoplayers(level.players, "br_pe_royaltyweapon_end", params);
  br_public::brleaderdialog("crate_lands_ground", 1, undefined, 0, 0, undefined, "dx_br_brrw_");
  self.var_732f773cb5c27585 = int(gettime() / 1000);
  self.var_f35655ccb06b4e7c = 1;
}

function private function_5dc741246e447f5d(crate) {
  player = self;
  itembundle = getscriptbundle(level.var_d5d7151ae2404da);
  overridecount = 1;
  spawnoptions = common_item::function_65c7b093a7001815(crate.origin + (0, 0, 40), crate.angles);
  spawneditem = common_item::function_61c2c0251e742ffd(itembundle, overridecount, spawnoptions);
  spawneditem.var_90785604f45fe14e = 1;
  spawneditem.var_de25c8a26d4b507e = 1;
  player function_49fbd5f1b0b1bbe3(crate);
  wait 1.5;

  if(!isDefined(spawneditem)) {
    return;
  }

  id = objidpoolmanager::requestobjectiveid(1);
  spawneditem.var_86a7497a69a449d8 = id;

  if(id > -1) {
    objidpoolmanager::objective_add_objective(id, "current", spawneditem.origin ?? spawnoptions.baseorigin, "saw_ui_icon_splash_classified");
    objidpoolmanager::objective_set_play_intro(id, 0);
    objective_addalltomask(id);
    objective_showtoplayersinmask(id);
    objective_setbackground(id, 1);
    objective_setdescription(id, &"saw_classified_weapon/classified_weapon_name");
    objective_setzoffset(id, 40);
    function_ac9886e0e2860e18(id, level.var_d5476c962a50d85f.var_934528bb6fb2f36, level.var_d5476c962a50d85f.var_934528bb6fb2f36 + 550);
    function_44a344c68a68f28d(id, 0);
  }
}

function private function_66f463fe967bde5e(params) {
  player = params.player;

  if(!isDefined(params.instance) || !params.instance.var_90785604f45fe14e || !isDefined(player)) {
    return;
  }

  var_37857c8b8aed5390 = params.instance.var_de25c8a26d4b507e;
  var_273383de1d4a5408 = function_2ac1cfe82f60b117(player);
  player.var_6e0303b740f05d87 = params.objweapon;
  eventtype = var_37857c8b8aed5390 ? "pickup_first_time" : "pickup";
  player function_5932d7e0eb92925e(eventtype, params.objweapon.basename);
  player.var_e0fdb0117b61c2c9 = gettime();
  player thread function_9a6b89918817cdec();

  if(isDefined(params.instance.var_86a7497a69a449d8)) {
    objidpoolmanager::returnobjectiveid(params.instance.var_86a7497a69a449d8);
    params.instance.var_86a7497a69a449d8 = undefined;
  }

  if(!var_273383de1d4a5408 && !isDefined(player.var_d69291585b60436f)) {
    circleent = spawnStruct();
    circleent.targetplayer = player;
    circleent game_utility::questcircle_create("RoyaltyWeapon_Br_Held");
    circleent function_9a7bfd29c0939106(circleent.targetplayer);
    circleent game_utility::function_d46d8731ed9d281(level.var_d5476c962a50d85f.var_8aa6a2720bfb0796);
    circleent game_utility::questcircle_hidefromall();
    circleent thread function_23d99d84f94c5c58(player);
    circleent thread function_3d37d73fc2edfaa5(player);
    circleent thread function_91a7c24f0181ce3c(player);
    circleent thread function_6ffdbafbf00a948a(player);
    player.var_d69291585b60436f = circleent;
  }

  if(!var_273383de1d4a5408 && isDefined(level.var_d846c03ec30479ec)) {
    if(isDefined(player.perks[level.var_d846c03ec30479ec])) {
      spawnoptions = common_item::function_b5f9898fe07a29f9(player);
      player utility::callsharedfunc(#"perk", #"hash_1a4664060aa77a25", spawnoptions);
      player utility::callsharedfunc(#"perk", #"hash_8a48ff3859f080ec");
    }

    player utility::callsharedfunc(#"perk", #"hash_74e8b5fc11eb5789", level.var_d846c03ec30479ec);
    player perk::giveperk(level.var_d846c03ec30479ec);
    player utility::callsharedfunc(#"perk", #"hash_ff6f8c52b04ef8c2");
    var_1d75666ed4e50c3c = common_item::function_77600f92048df72d(level.perkbundles[level.var_d846c03ec30479ec], 1);
    itemdata = common_item::function_a48ae6cbf7e8c2d5(var_1d75666ed4e50c3c);
    itemcount = 1;
    player thread common_item::function_29cda7adf128f6fb(level.perkbundles[level.var_d846c03ec30479ec], itemcount, itemdata);
  }

  if(0 && !var_273383de1d4a5408 && !player br_public::hasrespawntoken()) {
    player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
  }

  if(var_37857c8b8aed5390) {
    player thread function_d9b5a70946614f7e(params.objweapon);
    params.instance.var_de25c8a26d4b507e = undefined;
    var_1b7f06b32a0c9129 = [player];
    teammates = level.teamdata[player.team]["players"];
    enemies = level.players;
    enemies = arrayremove(enemies, teammates);
    teammates = arrayremove(teammates, var_1b7f06b32a0c9129);
    br_public::brleaderdialog("ally_pick_up", 1, var_1b7f06b32a0c9129, undefined, 0, undefined, "dx_br_brrw_");
    br_public::brleaderdialog("player_pick_up", 1, teammates, undefined, 0, undefined, "dx_br_brrw_");
    br_public::brleaderdialog("enemy_pick_up", 1, enemies, undefined, 0, undefined, "dx_br_brrw_");
  }

  aliveteammates = level.teamdata[player.team]["alivePlayers"];
  aliveteammates = arrayremove(aliveteammates, player);
  allplayers = level.players;
  allplayers = arrayremove(allplayers, player);
  var_9dd7745b69674a91 = var_37857c8b8aed5390 ? allplayers : aliveteammates;
  var_4aa4154d300e7aeb = spawnStruct();
  var_4aa4154d300e7aeb.playerforplayercard = player;
  level namespace_5c4d20478f7c27fb::displaysplashtoplayers(var_9dd7745b69674a91, "br_pe_royaltyweapon_pickup", params);
  level notify(#"hash_17417d0cadddcb86");

  if(!var_273383de1d4a5408) {
    player thread function_edbdc9e9b86c9897();
  }
}

function private function_9a6b89918817cdec() {
  player = self;
  level endon(#"game_ended");
  player endon(#"hash_1499fb234fcd392f");

  while(true) {
    player waittill(#"weapon_change");

    if(!player function_397a71e8d523f7d2(player getcurrentweapon())) {
      if(isDefined(player.var_e0fdb0117b61c2c9)) {
        if(!isDefined(player.var_d8ecd7c472dc1d16)) {
          player.var_d8ecd7c472dc1d16 = 0;
        }

        player.var_d8ecd7c472dc1d16 += gettime() - player.var_e0fdb0117b61c2c9;
        player.var_e0fdb0117b61c2c9 = undefined;
      }

      continue;
    }

    player.var_e0fdb0117b61c2c9 = gettime();
  }
}

function private function_d9b5a70946614f7e(objweapon) {
  player = self;
  waitframe();
  var_4b0079de11bf5c6a = weaponmaxammo(objweapon) - player getweaponammostock(objweapon) + weaponclipsize(objweapon) - player getweaponammoclip(objweapon);
  player setweaponammoclip(objweapon, weaponclipsize(objweapon));
  player setweaponammostock(objweapon, weaponmaxammo(objweapon));
  ammotype = item_ammo::function_b162feeed34a4640(objweapon);
  itembundle = common_item::function_80af1e9daffacc7d(ammotype);
  ammoitem = common_item::function_77600f92048df72d(itembundle, 1);
  itemdata = common_item::function_a48ae6cbf7e8c2d5(ammoitem);
  itemcount = var_4b0079de11bf5c6a ?? 300;
  player thread common_item::function_29cda7adf128f6fb(itembundle, itemcount, itemdata);
}

function private function_edbdc9e9b86c9897() {
  player = self;
  level endon(#"game_ended");
  player endon(#"hash_1499fb234fcd392f");
  wait 4;

  while(function_2ac1cfe82f60b117(player)) {
    var_2ea137e4de0a7bc3 = player.var_4faf9703bb76fa2d ?? 0;
    var_2c5eb08c8bdd3c00 = level.activeadvanceduavs[player.team];

    if(var_2ea137e4de0a7bc3 <= 0 && var_2c5eb08c8bdd3c00 <= 0) {
      var_f00004f256641d01 = level.var_d5476c962a50d85f.uavradius;
      var_e6a7eafbbb470f6c = level.var_d5476c962a50d85f.var_2a6a46f1e5442b6b;
      triggerportableradarpingteam(player.origin, player.team, int(var_f00004f256641d01), int(var_e6a7eafbbb470f6c), -1);
    }

    wait 7;
  }
}

function private function_9a7bfd29c0939106(player) {
  circle_radius = 900;
  var_d61fccc12b3a51bf = 250;
  var_d5fcdac12b1428d1 = 600;
  search_location = (player.origin[0], player.origin[1], circle_radius);
  search_location += math::random_vector_2d() * randomfloatrange(var_d61fccc12b3a51bf, var_d5fcdac12b1428d1);
  game_utility::questcircle_move(search_location);
}

function private function_23d99d84f94c5c58(player) {
  level endon(#"game_ended");
  player endon(#"hash_1499fb234fcd392f");

  while(function_2ac1cfe82f60b117(player)) {
    function_9a7bfd29c0939106(player);
    wait level.var_d5476c962a50d85f.var_3053cb191a06f71a - (player.var_bc4e1f54f450ef57 ?? 0);
  }
}

function private function_3d37d73fc2edfaa5(player) {
  level endon(#"game_ended");
  player endon(#"hash_1499fb234fcd392f");

  while(function_2ac1cfe82f60b117(player)) {
    game_utility::questcircle_hidefromall();
    var_240edd04ac974884 = level.var_d5476c962a50d85f.var_d6749e29b5094e5b + (player.var_ae0f34cba132e23c ?? 0);
    var_9933b0cd854b77c1 = getplayersinradius(player.origin, var_240edd04ac974884);
    var_9933b0cd854b77c1 = arrayremove(var_9933b0cd854b77c1, level.teamdata[player.team]["players"]);

    foreach(enemy in var_9933b0cd854b77c1) {
      game_utility::questcircle_showtoplayer(enemy);
    }

    wait level.var_d5476c962a50d85f.var_3053cb191a06f71a - (player.var_bc4e1f54f450ef57 ?? 0);
  }
}

function private function_91a7c24f0181ce3c(player) {
  level endon(#"game_ended");
  player endon(#"hash_1499fb234fcd392f");
  circleindex = level.br_circle.circleindex;

  if(!isDefined(circleindex)) {
    game_utility::function_d46d8731ed9d281(level.var_d5476c962a50d85f.var_8aa6a2720bfb0796);
    return;
  }

  while(function_2ac1cfe82f60b117(player)) {
    circleindex = level.br_circle.circleindex;

    if(circleindex >= 6) {
      radiussize = level.var_d5476c962a50d85f.var_77c4119ccb95b85a;
    } else if(circleindex >= 4) {
      radiussize = level.var_d5476c962a50d85f.var_51c272459e6504c4;
    } else {
      radiussize = level.var_d5476c962a50d85f.var_8aa6a2720bfb0796;
    }

    if(player.var_850b013d6bae1800) {
      radiussize *= 1 - player.var_850b013d6bae1800;
    }

    game_utility::function_d46d8731ed9d281(radiussize);
    utility::waittill_any_ents_return_params(level, "br_circle_set", player, "royaltyWeaponHolderKill");
  }
}

function private function_6ffdbafbf00a948a(player) {
  player waittill(#"hash_1499fb234fcd392f");
  game_utility::questcircle_delete();
}

function private function_7777c2710b3f61d9(params) {
  player = self;

  if(function_2ac1cfe82f60b117(player)) {
    currentweapons = player getweaponslistprimaries();

    foreach(weapon in currentweapons) {
      if(player.var_6e0303b740f05d87 == weapon) {
        spawnoptions = common_item::function_b5f9898fe07a29f9(self);
        spawnoptions.isdeathevent = 1;
        player item_weapon::function_d5633f7b51532440({
          #spawnoptions: spawnoptions, #weapon: weapon
        });
      }
    }
  }
}

function private function_a0be15d05a58bf1f(params) {
  player = self;

  if(!isDefined(params.instance) || !isDefined(player) || !function_2ac1cfe82f60b117(player) || !params.weapon.baseweaponlootid) {
    return;
  }

  if(!player function_397a71e8d523f7d2(params.weapon)) {
    return;
  }

  params.instance.var_90785604f45fe14e = 1;
  params.instance.critical = 1;
  player.var_6e0303b740f05d87 = undefined;
  player.var_d69291585b60436f = undefined;
  player notify(#"hash_1499fb234fcd392f");
  id = objidpoolmanager::requestobjectiveid(1);

  if(id > -1) {
    objidpoolmanager::objective_add_objective(id, "current", params.instance.var_f3441fa93d95027a.finalorigin ?? params.instance.origin, "saw_ui_icon_splash_classified");
    objidpoolmanager::objective_set_play_intro(id, 0);
    objective_addalltomask(id);
    objective_showtoplayersinmask(id);
    objective_setbackground(id, 1);
    objective_setdescription(id, &"saw_classified_weapon/classified_weapon_name");
    objective_setzoffset(id, 40);
    function_ac9886e0e2860e18(id, level.var_d5476c962a50d85f.var_934528bb6fb2f36, level.var_d5476c962a50d85f.var_934528bb6fb2f36 + 550);
    function_44a344c68a68f28d(id, 0);
  }

  if(0 && player br_public::hasrespawntoken()) {
    player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
  }

  params.instance.var_86a7497a69a449d8 = id;
  player utility::callsharedfunc(#"perk", #"hash_8a48ff3859f080ec");
  player utility::callsharedfunc(#"perk", #"hash_ff6f8c52b04ef8c2");
  eventtype = player::isreallyalive(player) ? "drop" : "drop_death";

  if(isDefined(player.var_e0fdb0117b61c2c9)) {
    if(!isDefined(player.var_d8ecd7c472dc1d16)) {
      player.var_d8ecd7c472dc1d16 = 0;
    }

    player.var_d8ecd7c472dc1d16 += gettime() - player.var_e0fdb0117b61c2c9;
  }

  player function_5932d7e0eb92925e(eventtype, params.weapon.basename);
  level thread function_75c2b615e65e6e20(params.instance);
}

function private function_75c2b615e65e6e20(weaponinstance) {
  player = self;
  level endon(#"hash_17417d0cadddcb86");
  level endon(#"game_ended");
  var_300e731799ff16d3 = level.var_d5476c962a50d85f.var_7ee824591908dd21[0] > 0;
  var_586be67d7aca15a = level.var_d5476c962a50d85f.var_7ee824591908dd21[1];

  while(true) {
    var_89ed9f13198e75fe = namespace_ced282d18572587a::function_de377264e8bc9b24(weaponinstance);
    var_91a3b97c37a023ae = outofbounds::ispointinoutofbounds(weaponinstance.origin);
    var_fcc73ccf2b823962 = var_89ed9f13198e75fe || var_91a3b97c37a023ae;

    if(var_fcc73ccf2b823962) {
      weaponinstance freescriptable();
      objidpoolmanager::returnobjectiveid(weaponinstance.var_86a7497a69a449d8);
      currentcircleindex = level.br_circle.circleindex ?? -1;
      var_5d500340ef746827 = var_300e731799ff16d3 && var_fcc73ccf2b823962 && currentcircleindex <= var_586be67d7aca15a;

      if(var_5d500340ef746827) {
        function_9b8d8ca7b403fb62();
      }

      return;
    }

    wait 1;
  }
}

function private function_9b8d8ca7b403fb62() {
  player = self;
  deflist = namespace_9085ae059032a84f::function_326a5e04c9b438f5("BR_PUBLIC_EVENT_ROYALTY_WEAPON");

  if(deflist.size == 0) {
    return;
  }

  var_21801058b31e9e6b = [];

  foreach(variant, def in deflist) {
    var_21801058b31e9e6b[var_21801058b31e9e6b.size] = variant;
  }

  foreach(variant in var_21801058b31e9e6b) {
    activity_instance_common::function_9b387cb1af0d5b4b(variant);
    return;
  }
}

function private function_d8957f2712fd72c8(params) {
  player = self;

  if(function_2ac1cfe82f60b117(player)) {
    player utility::callsharedfunc(#"perk", #"hash_8a48ff3859f080ec");
    player utility::callsharedfunc(#"perk", #"hash_ff6f8c52b04ef8c2");
  }

  attacker = params.attacker;

  if(attacker && function_2ac1cfe82f60b117(attacker)) {
    player.var_e25b36cb2efc2c0d = 1;
  }
}

function private onkillstreakbeginuse(params) {
  player = params.streakinfo.owner;
  streakname = params.streakinfo.streakname;

  if(streakname == "uav") {
    if(!isDefined(player.var_4faf9703bb76fa2d)) {
      player.var_4faf9703bb76fa2d = 0;
    }

    player.var_4faf9703bb76fa2d++;
  }
}

function private function_c35bf7a73f65a349(params) {
  player = params.streakinfo.owner;
  streakname = params.streakinfo.streakname;

  if(isDefined(player.var_4faf9703bb76fa2d) && streakname == "uav") {
    player.var_4faf9703bb76fa2d--;
  }
}

function private function_c614aaeb1d4d8bc6(params) {
  player = self;

  if(function_2ac1cfe82f60b117(player)) {
    if(params.revived) {
      player perk::giveperk(level.var_d846c03ec30479ec);
      player utility::callsharedfunc(#"perk", #"hash_ff6f8c52b04ef8c2");
    } else {
      if(level.var_d5476c962a50d85f.var_87aabc2d68ae365c == 0) {
        return;
      }

      if(level.var_d5476c962a50d85f.var_87aabc2d68ae365c == 1) {
        var_4f870f86d63d7fe6 = getplayersinradius(player.origin, 17700);
      } else {
        var_4f870f86d63d7fe6 = level.players;
      }

      level namespace_5c4d20478f7c27fb::displaysplashtoplayers(var_4f870f86d63d7fe6, "br_pe_royaltyweapon_drop");
    }
  }

  if(params.revived && player.var_e25b36cb2efc2c0d) {
    player.var_e25b36cb2efc2c0d = undefined;
  }
}

function private onplayerdeath(params) {
  attacker = params.attacker ?? params.eattacker;
  victim = params.victim;

  if(level.var_d5476c962a50d85f.var_f6b881139e7cf6ae && function_2ac1cfe82f60b117(attacker)) {
    if(!isDefined(attacker.var_ee1f96b9223b0a87)) {
      attacker.var_ee1f96b9223b0a87 = 0;
    }

    attacker.var_ee1f96b9223b0a87++;
    var_b51f04b52d497249 = -1;

    for(i = 0; i < level.var_d5476c962a50d85f.var_b0615b737e638e6c.size; i++) {
      if(attacker.var_ee1f96b9223b0a87 >= level.var_d5476c962a50d85f.var_b0615b737e638e6c[i]) {
        var_b51f04b52d497249 = i;
      }
    }

    attacker.var_850b013d6bae1800 = level.var_d5476c962a50d85f.var_1a8369ff1a22524c[var_b51f04b52d497249];
    attacker.var_bc4e1f54f450ef57 = level.var_d5476c962a50d85f.var_e63ff54092910a8e[var_b51f04b52d497249];
    attacker.var_ae0f34cba132e23c = level.var_d5476c962a50d85f.var_b419afde9291d8d2[var_b51f04b52d497249];
    attacker notify(#"royaltyWeaponHolderKill");
  }

  if(victim.var_e25b36cb2efc2c0d) {
    victim.var_e25b36cb2efc2c0d = undefined;
  }
}

function private function_40b3e153303d109b(params) {
  player = self;

  if(function_2ac1cfe82f60b117(player)) {
    player utility::callsharedfunc(#"perk", #"hash_8a48ff3859f080ec");
    player utility::callsharedfunc(#"perk", #"hash_ff6f8c52b04ef8c2");
  }
}

function private onplayerdamaged(params) {
  attacker = params.eattacker;
  victim = self;

  if(1 || !isPlayer(attacker) || !isDefined(victim) || attacker == victim) {
    return;
  }

  if(function_2ac1cfe82f60b117(attacker) && (params.shitloc == "head" || params.shitloc == "helmet")) {
    var_c3e46e1cc51eb37e = attacker getcurrentweapon();

    if(attacker function_397a71e8d523f7d2(var_c3e46e1cc51eb37e)) {
      currentammo = attacker getweaponammoclip(var_c3e46e1cc51eb37e);
      attacker setweaponammoclip(var_c3e46e1cc51eb37e, currentammo + 1);
    }
  }
}

function private function_49fbd5f1b0b1bbe3(crate) {
  player = self;
  playersalive = [];

  foreach(player in level.players) {
    if(player::isreallyalive(player)) {
      playersalive[playersalive.size] = player;
    }
  }

  teamsalive = [];
  activeteams = [];

  for(i = 0; i < playersalive.size; i++) {
    player = playersalive[i];

    if(!isDefined(activeteams[player.team])) {
      activeteams[player.team] = 1;
      teamsalive[teamsalive.size] = player.team;
    }
  }

  eventparams = [];
  eventparams[eventparams.size] = "plane_spawning_time";
  eventparams[eventparams.size] = crate.var_42a6d4e8eb3aba70 ?? -1;
  eventparams[eventparams.size] = "crate_spawning_time";
  eventparams[eventparams.size] = crate.var_58ac12c2eaa40e31 ?? -1;
  eventparams[eventparams.size] = "crate_landing_time";
  eventparams[eventparams.size] = crate.var_732f773cb5c27585 ?? -1;
  eventparams[eventparams.size] = "crate_open_time";
  eventparams[eventparams.size] = int(gettime() / 1000) ?? -1;
  eventparams[eventparams.size] = "crate_x";
  eventparams[eventparams.size] = crate.origin[0] ?? -1;
  eventparams[eventparams.size] = "crate_y";
  eventparams[eventparams.size] = crate.origin[1] ?? -1;
  eventparams[eventparams.size] = "crate_z";
  eventparams[eventparams.size] = crate.origin[2] ?? -1;
  eventparams[eventparams.size] = "is_crate_in_water";
  eventparams[eventparams.size] = crate.inwater ?? 0;
  eventparams[eventparams.size] = "circle_index";
  eventparams[eventparams.size] = level.br_circle.circleindex ?? -1;
  eventparams[eventparams.size] = "number_players_alive";
  eventparams[eventparams.size] = playersalive.size ?? -1;
  eventparams[eventparams.size] = "number_teams_alive";
  eventparams[eventparams.size] = teamsalive.size ?? -1;
  eventparams[eventparams.size] = "playlist_name";
  eventparams[eventparams.size] = getplaylistname() ?? "";
  player dlog_recordplayerevent("dlog_event_br_royalty_weapon_crate_open", eventparams);
}

function private function_5932d7e0eb92925e(eventtype, weaponname) {
  player = self;
  keys = getarraykeys(player.perks);
  var_2be2bfaf3e12c3cb = (player.perks.size ?? 0) + " ";

  for(i = 0; i < keys.size; i++) {
    perk = keys[i];
    perk = getsubstr(perk, 10);

    if(var_2be2bfaf3e12c3cb == (player.perks.size ?? 0) + " ") {
      var_2be2bfaf3e12c3cb = perk;
      continue;
    }

    var_2be2bfaf3e12c3cb += ", " + perk;
  }

  eventparams = [];
  eventparams[eventparams.size] = "event_type";
  eventparams[eventparams.size] = eventtype ?? "";
  eventparams[eventparams.size] = "weapon_name";
  eventparams[eventparams.size] = weaponname ?? "";
  eventparams[eventparams.size] = "server_time";
  eventparams[eventparams.size] = int(gettime() / 1000) ?? -1;
  eventparams[eventparams.size] = "player_perks";
  eventparams[eventparams.size] = var_2be2bfaf3e12c3cb ?? "";
  eventparams[eventparams.size] = "player_x";
  eventparams[eventparams.size] = player.origin[0] ?? -1;
  eventparams[eventparams.size] = "player_y";
  eventparams[eventparams.size] = player.origin[1] ?? -1;
  eventparams[eventparams.size] = "player_z";
  eventparams[eventparams.size] = player.origin[2] ?? -1;
  eventparams[eventparams.size] = "kills_player_has_now";
  eventparams[eventparams.size] = player.pers["telemetry"].eliminations ?? -1;
  eventparams[eventparams.size] = "time_held_royalty_weapon_out";
  eventparams[eventparams.size] = int((player.var_d8ecd7c472dc1d16 ?? 0) / 1000) ?? -1;
  eventparams[eventparams.size] = "playlist_name";
  eventparams[eventparams.size] = getplaylistname() ?? "";
  player dlog_recordplayerevent("dlog_event_br_royalty_weapon_event", eventparams);
  player.var_e0fdb0117b61c2c9 = undefined;
  player.var_d8ecd7c472dc1d16 = undefined;
}

function __debug() {}

function private debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x36>", "<dev string:x48>", &function_8bbf4588d01d582d);
  devgui::function_77df7fe7dd273e10();
}

function private function_8bbf4588d01d582d() {
  gametype = game_utility::getgametype();
  var_c65e87dfd3ad82dd = gametype == "<dev string:x65>" ? "<dev string:x70>" : "<dev string:x9a>";
  level thread br_publicevents::function_3cacd19bcd0bc75b(var_c65e87dfd3ad82dd);
}

# /