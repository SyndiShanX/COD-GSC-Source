/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\uav_tower.gsc
**************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\mp\talking_gun.gsc;
#using script_208a12cbcccbfa63;
#using scripts\mp\interaction.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\currency.gsc;
#using script_40ba88e19d658263;
#using scripts\mp\structspawnconfig.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_5fcd2d34484df23e;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_7b1e082b2533e255;
#using script_d661692006989e6;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\anim;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\obj_dom;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;

#namespace uav_tower;

function private autoexec __init__system__() {
  system::register(#"uav_tower", undefined, &init, undefined);
}

function init() {
  if(!function_d54bbc8100ac0b16() || isDefined(level.uavtowers)) {
    return;
  }

  thread function_d5c9bb9644692c4e();
}

function private function_d5c9bb9644692c4e() {
  scriptmodelanims();
  function_78940006ccf09082();
  seticonnames();
  setwaypoints();
  level.var_dfe8fdf9c0076a23 = [];
  level.activetowers = [];
  level.uavtowers = [];

  if(level.uavtowerssc && getdvarint(@ "scr_ssc_enabled", 1)) {
    function_34ba2d9a2e228917();
  }

  if(getdvarint(@ "hash_d378a3f6f115229a", 1)) {
    level endon(#"game_ended");
    level waittill(#"prematch_fade_done");
  }

  scriptable::scriptable_addusedcallbackbypart("uav_tower", &tower_used);

  if(utility::ismp()) {
    utility::registersharedfunc(#"uav_tower", #"tower_disable", &tower_disable);
    utility::registersharedfunc(#"uav_tower", #"hash_f6cd96249db374f6", &function_59ad13ac6dc2a221);
  }

  level callback::add("ob_content_process_create_script", &function_de20f9d952ccf97a);

  if(getdvarint(@ "hash_132aa99ae926c59c", 1) && utility::issharedfuncdefined(#"br", #"registercirclecallbacks")) {
    br_circle::registercirclecallbacks(14, &dangercircletick, &dangermulticircletick);
  }

  callback::add(#"player_assimilated", &function_2550892140fff0c1);

  if(level.var_bed6c01c0c143027) {
    assert(isDefined(game["<dev string:x24>"]));
    game["dialog"]["uav_tower_use_first_person"] = "uav1_wzan_klls";
    game["dialog"]["uav_tower_use_friendly"] = "uav1_wzan_kllc";
    game["dialog"]["uav_tower_use_enemy"] = "uav1_wzan_klnc";
    game["dialog"]["uav_tower_time_expired"] = "uavt_wzan_xprd";
    game["dialog"]["uav_tower_stolen"] = "uavt_wzan_cptr";
  }

  utility::flag_init("uav_towers_created");
  var_d39902740476091 = 0;

  if(utility::issharedfuncdefined(#"mission_manager", #"isenabled")) {
    var_d39902740476091 = utility::callsharedfunc(#"mission_manager", #"isenabled");
  }

  if(!var_d39902740476091 && (!level.uavtowerssc || !getdvarint(@ "scr_ssc_enabled", 1))) {
    level thread function_f9ac5b32ab7f7f10();
  }

  level thread function_3802ba933a143e2b();
  level.var_f1e585bc3f7a2e35 = getdvarint(@ "hash_3cee7c513ae578f7", 0);

  level thread uavtowers_debug();
}

function private function_34ba2d9a2e228917() {
  level endon(#"game_ended");
  utility::flag_wait("ssc_initialized");
  structspawnconfig::function_7418a260adaec05("uav_tower", &function_139d58d75da4222);
  structspawnconfig::function_8c0a09968efe9138("uav_tower", &function_355286b36027791c);
  structspawnconfig::function_36050499b5f48983("uav_tower", &function_f85eb124e4de116a);
}

function private function_78940006ccf09082() {
  level.var_be56c651557bc33c = getdvarfloat(@ "hash_e6cff9732582a0d5", level.gametypebundle.var_1a54aa4018bce76d ?? 0);
  level.uavtowerssc = getdvarint(@ "scr_ssc_use_uav_tower", level.gametypebundle.uavtowerssc ?? 0);
  level.towerusetime = getdvarfloat(@ "scr_uav_tower_use_time", level.gametypebundle.towerusetime ?? 3.4);
  level.var_73b0db0ae4b5b606 = getdvarint(@ "hash_bd581b3a13b81db8", level.gametypebundle.var_73b0db0ae4b5b606 ?? 5000);
  level.var_ed1d437905997e43 = level.var_73b0db0ae4b5b606 * level.var_73b0db0ae4b5b606;
  level.var_91770bcd2cf3d204 = getdvarint(@ "hash_e466d59282ecb790", level.gametypebundle.var_91770bcd2cf3d204 ?? 3) * 1000;
  level.var_49394ae30544646e = getdvarint(@ "hash_d6193a209d3948a4", level.gametypebundle.var_49394ae30544646e ?? 3);
  level.toweruptime = getdvarint(@ "scr_uav_tower_uptime", level.gametypebundle.toweruptime ?? 45);
  level.var_9bb2993c2475a372 = getdvarint(@ "hash_42ba93b094050d0", level.gametypebundle.var_9bb2993c2475a372 ?? 0);
  level.var_89117951191889f3 = getdvarint(@ "hash_c7c9d45312dd7ec", level.gametypebundle.var_89117951191889f3 ?? 1);
  level.var_2f0e39a9b33aa7ad = getdvarint(@ "hash_2b04c9b89da1c476", level.gametypebundle.var_2f0e39a9b33aa7ad ?? 0);
  level.towercooldown = getdvarint(@ "hash_2fd1561a14bc4d7d", level.gametypebundle.towercooldown ?? 1);
  level.var_a5bbb57efb42b3dd = getdvarint(@ "scr_uav_tower_cost", level.gametypebundle.var_a5bbb57efb42b3dd ?? 0);
  level.uavtowersounds = getdvarint(@ "scr_uav_tower_sound", level.gametypebundle.uavtowersounds ?? 0);
  level.var_bed6c01c0c143027 = getdvarint(@ "hash_5569456c0eff0d5b", level.gametypebundle.var_bed6c01c0c143027 ?? 0);
  level.var_ebb8313d767c6dbd = getdvarint(@ "hash_b447447f129aacf9", level.gametypebundle.var_ebb8313d767c6dbd ?? 1);
  level.var_bfd9f8ac7836d9dc = getdvarint(@ "hash_2d4b53ed39fc8215", level.gametypebundle.var_bfd9f8ac7836d9dc ?? 1);
  level.var_5ee9a89b9f9b984b = getdvarint(@ "hash_9d7a6b692b6e84ae", level.gametypebundle.var_5ee9a89b9f9b984b ?? 0);
  level.var_7eb46e155e4238bb = getdvarfloat(@ "hash_806065bf3c06e24", level.gametypebundle.var_7eb46e155e4238bb ?? 30);
  level.var_9fadae9240ce9194 = getdvarint(@ "hash_21c230525b7cf2be", level.gametypebundle.var_9fadae9240ce9194 ?? 1);
  level.var_946dd4556e9713a = getdvarint(@ "hash_25af310c5bc4bc7c", level.gametypebundle.var_946dd4556e9713a ?? 3);
  level.var_8863d28f3af3d010 = getdvarint(@ "hash_4704cc015db60ad2", level.gametypebundle.var_8863d28f3af3d010 ?? 3);
  level.var_c21cfab853ea20c4 = getdvarint(@ "hash_f741c76d2b72d5c5", level.gametypebundle.var_c21cfab853ea20c4 ?? 1);
  level.var_e517df15a0000c5a = getdvarint(@ "hash_d78433447211bc33", level.gametypebundle.var_e517df15a0000c5a ?? 1);
  level.var_f03e848c8d418c36 = randomintrange(level.var_946dd4556e9713a, level.var_8863d28f3af3d010 + 1);
  level.var_1946d3120ad89768 = getdvarint(@ "hash_939ab4119a3db356", level.gametypebundle.var_1946d3120ad89768 ?? 0);
  level.var_8b7e4bdd0f125f51 = getdvarint(@ "hash_7131733d65e51232", level.gametypebundle.var_8b7e4bdd0f125f51 ?? 0);
  level.var_1135b5091e4b8cc6 = getdvarint(@ "hash_b0255eabac0d7ca5", level.gametypebundle.var_b9132424f73d2fac ?? 0);
  level.toweruseradius = getdvarfloat(@ "hash_f98cc4d31047c4a6", level.gametypebundle.toweruseradius ?? 128);
  level.var_ed85cae984aadba9 = getdvarint(@ "hash_87c657d03f6da2c5", level.gametypebundle.var_2b90de19a8d047b4 ?? 0);
}

#using_animtree("script_model");

function scriptmodelanims() {
  level.scr_animtree["uav_tower"] = #animtree;
  level.scr_anim["uav_tower"]["use_uav_tower_enter"] = % uav_tower_enter;
  level.scr_eventanim["uav_tower"]["use_uav_tower_enter"] = % "use_uav_tower_enter";
  level.scr_viewmodelanim["uav_tower"]["use_uav_tower_enter"] = "uav_tower_enter";
  level.scr_anim["uav_tower"]["use_uav_tower_idle"] = % uav_tower_idle;
  level.scr_eventanim["uav_tower"]["use_uav_tower_idle"] = % "use_uav_tower_idle";
  level.scr_viewmodelanim["uav_tower"]["use_uav_tower_idle"] = "uav_tower_idle";
  level.scr_anim["uav_tower"]["use_uav_tower_exit"] = % uav_tower_exit;
  level.scr_eventanim["uav_tower"]["use_uav_tower_exit"] = % "use_uav_tower_exit";
  level.scr_viewmodelanim["uav_tower"]["use_uav_tower_exit"] = "uav_tower_exit";
}

function create_player_rig(animname, spawnpos, spawnang, uav_tower) {
  self.animname = animname;

  if(!isDefined(spawnpos)) {
    spawnpos = (0, 0, 0);
  }

  if(!isDefined(spawnang)) {
    spawnang = (0, 0, 0);
  }

  self function_e19ccf4da1a61ba7(spawnpos);
  player_rig = spawn("script_arms", self.origin, 0, 0, self);
  self.player_rig = player_rig;
  player_rig.origin = spawnpos;
  player_rig.angles = spawnang;
  player_rig.player = self;
  player_rig hide(1);
  player_rig.animname = animname;
  player_rig useanimtree(#animtree);
  player_rig.updatedversion = 1;
  self playerlinktoabsolute(player_rig, "tag_player");

  if(isDefined(uav_tower) && isDefined(uav_tower.linkedparent)) {
    player_rig linkTo(uav_tower.linkedparent);
  } else {
    self playerlinktoblend(self.player_rig, "tag_player", 1, 0, 0, 1, 1);
  }

  self notify(#"rig_created");
  utility::waittill_any("remove_rig", "player_free_spot", "disconnect");

  if(level.gameended) {
    return;
  }

  if(isDefined(self)) {
    self unlink();
    self stopviewmodelanim();
    hackwaitframes = level.var_f1e585bc3f7a2e35;

    while(hackwaitframes > 0) {
      waitframe();
      hackwaitframes -= 1;
    }

    thread inventory_utility::takegunlessweapon();
  }

  if(isDefined(player_rig) && player_rig islinked()) {
    player_rig unlink();
  }

  if(isDefined(player_rig)) {
    player_rig delete();
  }

  if(isDefined(self) && isDefined(uav_tower) && isDefined(uav_tower.linkedparent)) {
    parent = uav_tower.linkedparent;

    if(isDefined(parent.velocity)) {
      local_vel = coordtransformtranspose(parent.velocity, (0, 0, 0), parent.angles);
      local_vel = (local_vel[0], local_vel[1], 0);
      world_vel = coordtransform(local_vel, (0, 0, 0), parent.angles);
      horizontaloffset = getdvarfloat(@ "hash_70433558c51dfcfd", 5);
      var_a380614e02b3fc96 = anglesToForward(self.angles) * (horizontaloffset * -1, horizontaloffset * -1, 0);
      test_origin = self.origin + world_vel * getframeduration() / 1000 * 0.25 + var_a380614e02b3fc96;
      point_start = test_origin + (0, 0, 50);
      point_end = test_origin - (0, 0, 50);
      traceresult = trace::capsule_trace(point_start, point_end, 10, 72, undefined, self);
      point_on_ground = traceresult["position"];
      self setvelocity(world_vel * 0.5);
      verticaloffset = getdvarfloat(@ "hash_6b0f27e366b9165f", 2);
      offset = (0, 0, verticaloffset);
      self setOrigin(point_on_ground + offset);
    }
  }
}

function function_355286b36027791c(structname, towerstruct) {
  if(!isDefined(level.var_c83f680688caa42c)) {
    level.var_c83f680688caa42c = [];
  }

  level.var_c83f680688caa42c[level.var_c83f680688caa42c.size] = towerstruct;
  return towerstruct;
}

function function_f85eb124e4de116a(structname) {
  level endon(#"game_ended");
  level waittill(#"prematch_fade_done");
  waitframe();

  if(!isDefined(level.var_c83f680688caa42c) || level.var_c83f680688caa42c.size == 0) {
    return;
  }

  foreach(loc in level.var_c83f680688caa42c) {
    function_e9d70c7951442090(loc);
  }

  level.var_c83f680688caa42c = undefined;
}

function function_e9d70c7951442090(towerstruct, var_72018eec9bcac4be, var_6752d816058c2289, var_6a989ccbb4376550) {
  assert(isDefined(level.uavtowers));
  towersspawned = level.uavtowers.size;
  towerscriptable = function_848d717ef8204434(towerstruct, towersspawned, var_72018eec9bcac4be, var_6752d816058c2289, var_6a989ccbb4376550);
  return towerscriptable;
}

function function_848d717ef8204434(towerstruct, identifier, scriptablename, partnametower = "uav_tower", var_5963b3d4bded7e20 = "uav_tower_laptop") {
  if(!isDefined(towerstruct.angles)) {
    towerstruct.angles = (0, 0, 0);
  }

  scriptable = towerstruct;

  if(!isDefined(scriptablename)) {
    scriptablename = level.gamemodebundle.var_b122ae1af751ab34 ?? "scriptable_uav_tower";
  }

  if(isstruct(towerstruct)) {
    scriptable = spawnscriptable(scriptablename, towerstruct.origin, towerstruct.angles);
  }

  if(level.gamemodebundle.var_6c5872f3b39fec6f && scriptable getscriptableparthasstate(partnametower, level.gamemodebundle.var_6c5872f3b39fec6f)) {
    scriptable setscriptablepartstate(partnametower, level.gamemodebundle.var_6c5872f3b39fec6f);
  }

  scriptable setscriptablepartstate(var_5963b3d4bded7e20, "laptop_closed");

  if(level.var_1135b5091e4b8cc6 || level.var_ed85cae984aadba9) {
    scriptable setscriptablepartstate("objective", "none");
    scriptable setscriptablepartstate(partnametower, "unusable");
  }

  towerstruct.uav_station = scriptable;
  scriptable.towerstruct = towerstruct;
  scriptable.identifier = identifier;
  scriptable.gasdisabled = 0;
  scriptable.var_30629e995e498243 = -1;

  if(level.var_5ee9a89b9f9b984b) {
    towerstruct.uav_station emp_debuff::set_apply_emp_callback(&function_b8d3eba6464bdaff);
    towerstruct.uav_station.var_5b3dbacfeda0fd01 = &function_b8d3eba6464bdaff;
  }

  if(!isDefined(towerstruct.script_poi) && isDefined(towerstruct.fortress) && isDefined(towerstruct.fortress.poiname)) {
    towerstruct.script_poi = towerstruct.fortress.poiname;
  }

  if(!isDefined(towerstruct.script_poi)) {
    towerstruct.script_poi = poi::poi_findpoioriginisin(towerstruct.origin);
  }

  level.uavtowers[level.uavtowers.size] = towerstruct;

  if(level.var_9bb2993c2475a372) {
    scriptable.teamscooldown = [];
  }

  function_59ad13ac6dc2a221(scriptable, "inactive");
  scriptable interaction::function_316e9b54139e4683(&function_9d46067e231b6377);

  if(utility::issharedfuncdefined(#"logging", #"addevent")) {
    [[utility::getsharedfunc(#"logging", #"addevent")]]("<dev string:x2b>", "<dev string:x2b>", undefined, "<dev string:x35>", undefined, undefined, towerstruct.script_poi, towerstruct.origin);
  }

  callback::callback(#"uav_tower_spawned", {
    #instance: scriptable
  });
  return scriptable;
}

function function_12a25d840b3063a5(scriptable) {
  assert(scriptable);
  tower_disable(scriptable, "despawning");
  function_59ad13ac6dc2a221(scriptable, "none");

  if(scriptable.towerstruct) {
    level.uavtowers = arrayremove(level.uavtowers, scriptable.towerstruct);
  }

  scriptable freescriptable();
}

function seticonnames() {
  level.var_1d8f5a9874de2d3b = {
    #iconlocked: "tower_locked", #var_16f8e815334af83b: "tower_reinforcing", #iconclearing: "tower_clearing", #iconlosing: "tower_losing", #icontaking: "tower_taking", #iconcontested: "tower_contested", #icondefending: "tower_defending", #icondefend: "defend_tower", #iconcapture: "capture_tower", #iconneutral: "capture_tower"};
}

function setwaypoints() {
  level.var_3b442e6e976785cc = ["_a", "_b", "_c", "_d", "_e", "_f", "_g", "_h", "_i"];
  gamelogic_mp::setwaypointiconinfo("capture_tower", 1, "neutral", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("defend_tower", 1, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_contested", 1, "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_contested", 1, "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_taking", 1, "friendly", "MP_INGAME_ONLY/OBJ_CAPTURING_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_losing", 1, "enemy", "MP_INGAME_ONLY/OBJ_LOSING_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_clearing", 1, "friendly", "MP_INGAME_ONLY/OBJ_CLEARING_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_reinforcing", 1, "friendly", "MP_INGAME_ONLY/OBJ_REINFORCING_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_defending", 1, "friendly", "MP_INGAME_ONLY/OBJ_DEFENDING_CAPS", "ui_map_icon_uav_tower", 0);
  gamelogic_mp::setwaypointiconinfo("tower_locked", 0, "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", "icon_waypoint_locked", 0, 2);

  foreach(objkey in level.var_3b442e6e976785cc) {
    gamelogic_mp::setwaypointiconinfo("capture_tower" + objkey, 1, "neutral", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("defend_tower" + objkey, 1, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("tower_contested" + objkey, 1, "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("tower_taking" + objkey, 1, "friendly", "MP_INGAME_ONLY/OBJ_CAPTURING_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("tower_losing" + objkey, 1, "enemy", "MP_INGAME_ONLY/OBJ_LOSING_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("tower_clearing" + objkey, 1, "friendly", "MP_INGAME_ONLY/OBJ_CLEARING_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("tower_reinforcing" + objkey, 1, "friendly", "MP_INGAME_ONLY/OBJ_REINFORCING_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("tower_defending" + objkey, 1, "friendly", "MP_INGAME_ONLY/OBJ_DEFENDING_CAPS", "ui_map_icon_uav_tower", 0);
    gamelogic_mp::setwaypointiconinfo("tower_locked" + objkey, 0, "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", "icon_waypoint_locked", 0, 2);
  }
}

function private function_9d46067e231b6377(usable, player) {
  var_4205df8ba061e9f6 = {
    #string: &"", #type: "HINT_NOICON"};

  if(!isDefined(player)) {
    return var_4205df8ba061e9f6;
  }

  if(utility::issharedfuncdefined(#"uav_tower", #"hash_25ad04b77ac29bad")) {
    if(!player[[utility::getsharedfunc(#"uav_tower", #"hash_25ad04b77ac29bad")]]()) {
      return var_4205df8ba061e9f6;
    }
  }

  cooldown = usable function_aabf6ff0dd88e819(player.team);

  if(cooldown) {
    return {
      #params: [int(max(level.toweruptime + level.towercooldown - (gettime() - cooldown) * 0.001, 0))], #string: &"dmz/inactive_uav_tower_time", #type: "HINT_NOBUTTON"};
  }

  if(usable.var_326ff8bcb914ca8b[player.team]) {
    return {
      #string: usable.var_326ff8bcb914ca8b[player.team], #type: "HINT_BUTTON"};
  }

  playercost = player function_ff10f32a6723540a(usable);

  if(playercost) {
    displaycost = playercost * getdvarint(@ "playlist_ui_cash_scalar", 10);

    if(!player currency::function_a1686337d9f29f1f("cash", playercost)) {
      return {
        #params: [displaycost], #string: &"dmz/insufficient_money_uav_tower_hint", #type: "HINT_NOBUTTON"};
    }

    return {
      #params: [displaycost], #string: &"dmz/activate_uav_tower_cost", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"dmz/activate_uav_tower", #type: "HINT_BUTTON"};
}

function function_93ae24b85961c554(scriptable) {
  trigger = spawn("trigger_radius", scriptable.origin, 0, level.toweruseradius, 90);
  trigger.objectivekey = level.var_3b442e6e976785cc[level.uavtowers.size - 1];
  trigger.iconname = level.var_3b442e6e976785cc[level.uavtowers.size - 1];
  capturezone = obj_dom::setupobjective(trigger, "neutral", undefined, undefined, undefined, level.var_1d8f5a9874de2d3b);
  capturezone.offset3d = (0, 0, 300);
  capturezone gameobjects::allowuse("any");
  capturezone gameobjects::setcapturebehavior("persistent");
  capturezone.scriptable delete();
  capturezone.flagmodel delete();
  capturezone.var_c95f5d841e441c5b = 1;
  capturezone gameobjects::setusetime(level.towerusetime);
  capturezone obj_dom::domflag_setneutral();
  capturezone.var_13edf71915945035 = &function_a96ff97caf239ab0;
  capturezone gameobjects::setobjectivestatusicons(capturezone.icons.iconcapture);
  capturezone objidpoolmanager::update_objective_setzoffset(capturezone.objidnum, capturezone.offset3d[2]);
  capturestring = gameobjects::getwaypointstring(capturezone.icons.iconcapture + trigger.objectivekey);
  objidpoolmanager::update_objective_ownerteam(capturezone.objidnum, undefined);
  objective_setlabel(capturezone.objidnum, capturestring);
  scriptable.capturezone = capturezone;
  capturezone.towerscriptable = scriptable;
}

function function_a96ff97caf239ab0(player) {
  if(!isDefined(self.towerscriptable)) {
    return;
  }

  gameobjects::setownerteam(player.team);
  gameobjects::allowuse("enemy");
  function_ad35065b87cb760c(self.towerscriptable, undefined, undefined, player, undefined, undefined, undefined, level.players);
}

function function_b959726e6647858e(towerscriptable) {
  towerscriptable.gameobject = gameobjects::function_19468713681caa1d("neutral", towerscriptable.origin, [towerscriptable], (0, 0, 300));
  towerscriptable.gameobject.icons = level.var_1d8f5a9874de2d3b;
  towerscriptable.gameobject gameobjects::requestid(1, 1, 1);
  towerscriptable.gameobject gameobjects::setvisibleteam("any", undefined, 1);
  towerscriptable.gameobject gameobjects::setobjectivestatusicons(towerscriptable.gameobject.icons.iconcapture);
}

function function_139d58d75da4222(structname = "uav_tower") {
  var_83d3e238e9728e9d = utility::getStructArray(structname, "targetname");

  if(!isDefined(var_83d3e238e9728e9d) || var_83d3e238e9728e9d.size < 1) {
    var_83d3e238e9728e9d = utility::getStructArray("uav_tower", "targetname");
  }

  if(isDefined(level.var_f5f810e5ea804904)) {
    var_83d3e238e9728e9d = [[level.var_f5f810e5ea804904]]();
  }

  return var_83d3e238e9728e9d;
}

function private function_de20f9d952ccf97a(sparams) {
  function_f9ac5b32ab7f7f10();
}

function private function_f9ac5b32ab7f7f10() {
  level endon(#"game_ended");

  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  var_83d3e238e9728e9d = function_139d58d75da4222("uav_tower");

  if(var_83d3e238e9728e9d.size == 0) {
    utility::flag_set("uav_towers_created");
    return;
  }

  var_83d3e238e9728e9d = arrayrandomize(var_83d3e238e9728e9d);
  var_60108f3a12434d1d = isDefined(level.areas);

  if(level.var_bfd9f8ac7836d9dc) {
    foreach(tower in var_83d3e238e9728e9d) {
      if(var_60108f3a12434d1d) {
        tower.script_poi = utility::callsharedfunc(#"poi", #"area_findoriginisin", tower.origin, 0);
        continue;
      }

      tower.script_poi = poi::poi_findpoioriginisin(tower.origin);
    }
  }

  towersspawned = 0;
  var_5bfa24b285fac405 = utility::callsharedfunc(#"poi", #"poi_issystemactive");

  if(!level.var_1946d3120ad89768 && !level.var_8b7e4bdd0f125f51 && var_5bfa24b285fac405) {
    var_6358a67673e8d868 = [];
    var_8fe66ef623f10eae = [];
    var_c69eb4a6b6fd6e69 = utility::issharedfuncdefined(#"poi", #"poi_ispoiactive", 0);

    for(towerindex = 0; towerindex < var_83d3e238e9728e9d.size; towerindex++) {
      uavtower = var_83d3e238e9728e9d[towerindex];

      if(!isDefined(uavtower.script_poi)) {
        continue;
      }

      if(!isDefined(var_6358a67673e8d868[uavtower.script_poi])) {
        var_6358a67673e8d868[uavtower.script_poi] = [];
        var_8fe66ef623f10eae[var_8fe66ef623f10eae.size] = uavtower.script_poi;
      }

      var_6358a67673e8d868[uavtower.script_poi][var_6358a67673e8d868[uavtower.script_poi].size] = uavtower;
    }

    var_8fe66ef623f10eae = arrayrandomize(var_8fe66ef623f10eae);
    var_a501d76d3d738a72 = 0;

    foreach(var_a79ef3a57eed54e9 in var_8fe66ef623f10eae) {
      if(var_a501d76d3d738a72 == level.var_f03e848c8d418c36) {
        break;
      }

      if(!var_60108f3a12434d1d && var_c69eb4a6b6fd6e69 && ![[utility::getsharedfunc(#"poi", #"poi_ispoiactive")]](var_a79ef3a57eed54e9)) {
        continue;
      }

      var_a501d76d3d738a72++;
      var_e0c4ee351ef51dd1 = var_6358a67673e8d868[var_a79ef3a57eed54e9];
      var_c21cfab853ea20c4 = getdvarint(hashcat(@ "hash_72de7f7dbae2d115", var_a79ef3a57eed54e9), level.var_c21cfab853ea20c4);
      var_e517df15a0000c5a = getdvarint(hashcat(@ "hash_ea59c77e13b98a07", var_a79ef3a57eed54e9), level.var_e517df15a0000c5a);
      var_88a3b0449d6474fb = randomintrange(var_c21cfab853ea20c4, var_e517df15a0000c5a + 1);

      if(var_88a3b0449d6474fb > var_e0c4ee351ef51dd1.size) {
        var_88a3b0449d6474fb = var_e0c4ee351ef51dd1.size;
      }

      var_e0c4ee351ef51dd1 = utility::array_slice(arrayrandomize(var_e0c4ee351ef51dd1), 0, var_88a3b0449d6474fb);

      for(towerindex = 0; towerindex < var_e0c4ee351ef51dd1.size; towerindex++) {
        towerstruct = var_e0c4ee351ef51dd1[towerindex];
        function_848d717ef8204434(towerstruct, towersspawned);
        towersspawned++;
      }
    }

    utility::flag_set("uav_towers_created");
    return;
  } else if(!level.var_8b7e4bdd0f125f51 || !var_5bfa24b285fac405) {
    var_cf57420ea0ae2530 = randomintrange(level.var_c21cfab853ea20c4, level.var_e517df15a0000c5a + 1);

    if(var_cf57420ea0ae2530 < var_83d3e238e9728e9d.size) {
      var_83d3e238e9728e9d = utility::array_slice(arrayrandomize(var_83d3e238e9728e9d), 0, var_cf57420ea0ae2530);
    }
  }

  for(towerindex = 0; towerindex < var_83d3e238e9728e9d.size; towerindex++) {
    towerstruct = var_83d3e238e9728e9d[towerindex];
    function_848d717ef8204434(towerstruct, towersspawned);
    towersspawned++;
  }

  utility::flag_set("uav_towers_created");
}

function _ping(scriptable, playerteam, var_32745f1dee3c9ef3) {
  scriptable endon(#"death");
  scriptable endon(#"tower_disable");
  level endon(#"game_ended");
  players = teams::getteamdata(playerteam, "players");

  foreach(player in players) {
    player player::showminimap();
  }

  if(var_32745f1dee3c9ef3) {
    radius = int(level.var_73b0db0ae4b5b606 * (level.var_2ab3ff8456131beb ?? 1));
  } else {
    radius = int(level.var_73b0db0ae4b5b606);
  }

  if(level.var_9bb2993c2475a372) {
    if(utility::issharedfuncdefined(#"uav_tower", #"ontowerpingstart")) {
      [[utility::getsharedfunc(#"uav_tower", #"ontowerpingstart")]](scriptable, radius, level.var_49394ae30544646e);
    }
  }

  while(true) {
    scriptable.scanradius = radius;

    foreach(player in players) {
      player.var_f3e321c35a85e44b = gettime();
      player.var_43fc4e9032b52638 = gettime() + level.var_91770bcd2cf3d204;
      player.var_b448d58f0f40f9a8 = radius;
      player.var_f5cbb7e69e156fec = scriptable.origin;
    }

    triggerportableradarpingteam(scriptable.origin, playerteam, radius, level.var_91770bcd2cf3d204, scriptable.var_30629e995e498243);
    uav_bigmap::function_c0b3b2a1f1e2ac5e(playerteam, scriptable.origin, radius, (level.var_91770bcd2cf3d204 + 50) / 1000);
    wait level.var_49394ae30544646e;
    scriptable.pulseindex++;
    function_49b564bacaa49917(scriptable, var_32745f1dee3c9ef3);
  }
}

function tower_disable(scriptable, disablereason) {
  player = scriptable.var_8c953eb201608663;

  if(isDefined(player)) {
    players = teams::getteamdata(player.team, "players");

    foreach(teamplayer in players) {
      teamplayer player::hideminimap();
    }
  }

  if(level.var_bed6c01c0c143027 && isDefined(player) && disablereason != "different_team_activated") {
    level thread br_public::brleaderdialogteam("uav_tower_time_expired", player.team, 1, 2);
  }

  scriptable function_63d9871fe3d84749(disablereason);
  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_9fc9df1d399ba02d", scriptable.activeteam);
  scriptable setscriptablepartstate("uav_tower_antenna", "active_end");
  scriptable setscriptablepartstate("activated_alarm_tell", "off");
  state = "inactive";

  if(disablereason == "EMP_DDOS") {
    state = "disabled";
  }

  function_59ad13ac6dc2a221(scriptable, state);
  scriptable.var_8c953eb201608663 = undefined;
  scriptable.activeteam = undefined;
  level.activetowers = arrayremove(level.activetowers, scriptable);

  if(level.var_89117951191889f3) {
    scriptable function_d12441c6647bce40();
  }

  scriptable notify(#"tower_disable");
}

function function_66689aa7a978b5bc(scriptable, var_32745f1dee3c9ef3) {
  scriptable endon(#"death");
  scriptable endon(#"tower_disable");
  level endon(#"game_ended");

  if(var_32745f1dee3c9ef3) {
    wait scriptable.uptime * (level.var_1099f076e66a8a09 ?? 1);
  } else {
    wait scriptable.uptime;
  }

  tower_disable(scriptable, "timeout");
}

function function_ac5b68ec8d4ade0e(scriptable) {
  scriptable endon(#"death");
  scriptable endon(#"hash_e49b4d1e9609033d");
  level endon(#"game_ended");
  var_5f5239ddc86d397a = namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(8, level.toweruptime);

  if(!level.var_9bb2993c2475a372) {
    level.var_dfe8fdf9c0076a23[scriptable.index] = gettime();
    wait var_5f5239ddc86d397a + level.towercooldown;
    level.var_dfe8fdf9c0076a23[scriptable.index] = 0;
  } else {
    scriptable.teamscooldown[self.team] = gettime();
    scriptable utility::waittill_any_timeout(var_5f5239ddc86d397a, "tower_disable");
    wait level.towercooldown;
    scriptable.teamscooldown[self.team] = 0;
  }

  if(utility::issharedfuncdefined(#"ops", #"hash_8c02104a8323540")) {
    utility::callsharedfunc(#"ops", #"hash_8c02104a8323540", level.gamemodebundle.var_19e54969e5b5b9cb, scriptable);
  }
}

function tower_used(instance, part, state, player, bautouse, usestring) {
  if(!tower_canuse(player)) {
    return;
  }

  canuse = !level.var_dfe8fdf9c0076a23[instance.index];
  takeover = 0;
  oldteam = undefined;
  cooldowntime = !canuse ? level.var_dfe8fdf9c0076a23[instance.index] : 0;

  if(level.var_9bb2993c2475a372) {
    canuse = !instance.teamscooldown[player.team];

    if(canuse) {
      takeover = 1;
    }

    foreach(playerteam, value in instance.teamscooldown) {
      if(value == 1) {
        oldteam = playerteam;
        break;
      }
    }

    cooldowntime = !canuse ? instance.teamscooldown[player.team] : 0;
  }

  var_e3c6c1bbc4b40b36 = 1;
  cost = player function_ff10f32a6723540a(instance);

  if(cost > 0) {
    var_e3c6c1bbc4b40b36 = player currency::get_currency_amount("cash") >= cost;

    if(canuse && !var_e3c6c1bbc4b40b36) {
      canuse = 0;
    }
  }

  if(canuse) {
    player callback::callback(#"hash_ca44ad5f271063ac", {
      #cost: cost, #instance: instance, #player: player
    });
    instance setscriptablepartstate("uav_tower", "unusable");
    instance.capturingteam = player.team;

    if(level.var_9bb2993c2475a372) {
      utility::callsharedfunc(#"uav_tower", #"oncapturedchange", instance, 1);
    }

    instance.successfuluse = level.var_be56c651557bc33c;

    if(!level.var_be56c651557bc33c) {
      instance function_f62c2471b7b672e(player);
    }

    state = instance getscriptablepartstate("uav_tower_laptop");

    if(state == "laptop_closed" && !instance.gasdisabled) {
      instance setscriptablepartstate("uav_tower_laptop", "laptop_opened");
    }

    instance setscriptablepartstate("uav_tower", "usable");

    if(!isDefined(player)) {
      return;
    }

    player setclientomnvar("ui_uav_tower_screen", 0);

    if(!isbot(player)) {
      player notifyonplayercommandremove("interact_cancelled", "+weapnext");
    }

    instance setscriptablepartstate("uav_tower", "usable");

    if(cost > 0) {
      var_e3c6c1bbc4b40b36 = player currency::get_currency_amount("cash") >= cost;

      if(var_e3c6c1bbc4b40b36 && instance.successfuluse) {
        players = level.players;
        instance thread function_ad35065b87cb760c(instance, part, state, player, bautouse, usestring, players, oldteam, takeover);
      } else if(var_e3c6c1bbc4b40b36 && !instance.successfuluse) {} else {
        if(soundexists("ui_select_purchase_deny") && level.uavtowersounds) {
          player playlocalsound("ui_select_purchase_deny");
        }

        if(isDefined(level.showerrormessagefunc)) {
          player[[level.showerrormessagefunc]](%"dmz/insufficient_money_uav_tower");
        }
      }
    } else if(isDefined(instance.successfuluse) && instance.successfuluse) {
      players = level.players;
      instance thread function_ad35065b87cb760c(instance, part, state, player, bautouse, usestring, players, oldteam, takeover);
    }

    return;
  }

  if(!var_e3c6c1bbc4b40b36) {
    if(soundexists("ui_select_purchase_deny") && level.uavtowersounds) {
      player playlocalsound("ui_select_purchase_deny");
    }

    if(isDefined(level.showerrormessagefunc)) {
      player[[level.showerrormessagefunc]](%"dmz/insufficient_money_uav_tower");
    }

    return;
  }

  if(soundexists("fly_pickup_deny") && level.uavtowersounds) {
    player playlocalsound("fly_pickup_deny");
  }

  if(isDefined(level.showerrormessagefunc)) {
    if(cooldowntime > 0 && (!isDefined(instance.capturingteam) || isDefined(instance.capturingteam) && instance.capturingteam != player.team)) {
      totalcooldown = (!level.var_9bb2993c2475a372 ? level.toweruptime + level.towercooldown : level.towercooldown) * 1000;
      timeremaining = (cooldowntime + totalcooldown - gettime()) / 1000;

      if(timeremaining < 0) {
        player[[level.showerrormessagefunc]](%"dmz/inactive_uav_tower");
      } else {
        timeremaining = int(max(0, timeremaining));
        player[[level.showerrormessagefunc]](%"dmz/inactive_uav_tower_time", timeremaining);
      }

      return;
    }

    player[[level.showerrormessagefunc]](%"dmz/inactive_uav_tower");
  }
}

function function_f62c2471b7b672e(player) {
  if(self.var_9b44b630662e4ee8) {
    self.successfuluse = 1;
    return;
  }

  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player endon(#"interact_interrupt");
  time = gettime();
  player playSound("uav_tower_foley_npc", player, player);
  thread watchplayerdeathordisconnect(player);
  typinganimstart(player);
  player setclientomnvar("ui_uav_tower_screen", 1);
  thread function_ce98cd34c0ed4269(player);
  function_9cf05c516bcb29fa(player);
  function_c1019aaab7226574(player);
  player notify(#"interact_finished");
  endtime = gettime();
  player function_3cb1db2ab7f88b85(1);

  if(level.gameended) {
    return;
  }

  if(isDefined(player)) {
    player notify(#"remove_rig");
  }
}

function private function_23f6e0dd27c4dc16() {
  var_fb3b8dc2943e4687 = self.var_fb3b8dc2943e4687 ?? (-1.279, -55.632, 0);
  return self.origin + rotatevector(var_fb3b8dc2943e4687, self.angles);
}

function private function_ffd02ecbd376936c() {
  var_55076c73b671c9c = self.var_55076c73b671c9c ?? (0, 90, 0);
  return combineangles(self.angles, var_55076c73b671c9c);
}

function watchgunlessweapon() {
  self endon(#"hash_2d66abd493d720d1");
  utility::waittill_any("death_or_disconnect", "enter_live_ragdoll", "interact_interrupt");

  if(isDefined(self)) {
    thread inventory_utility::takegunlessweapon();
  }
}

function typinganimstart(player) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player function_3cb1db2ab7f88b85(0);
  player.linktoent = player utility::spawn_tag_origin(player.origin, player getplayerangles(0));
  player playerlinktodelta(player.linktoent, "tag_origin", 1, 0, 0, 0, 0, 1, 0);
  var_fb3b8dc2943e4687 = self.var_fb3b8dc2943e4687 ?? (-1.279, -55.632, 0);
  var_55076c73b671c9c = self.var_55076c73b671c9c ?? (0, 90, 0);
  goalpos = function_23f6e0dd27c4dc16();
  var_9a2195688e618184 = (10, 0, 0);
  targetlocalangles = combineangles(var_55076c73b671c9c, var_9a2195688e618184);
  goalangles = combineangles(self.angles, targetlocalangles);
  movetotime = 0.5;

  if(isDefined(self.linkedparent)) {
    player.linktoent childthread function_ff6a9e0fd2df659f(self, var_fb3b8dc2943e4687, targetlocalangles, movetotime);
  } else {
    player.linktoent moveTo(goalpos, movetotime, 0.1, 0.1);
    player.linktoent rotateTo(goalangles, movetotime, 0.1, 0.1);
  }

  player setstance("crouch");
  player thread watchgunlessweapon();
  var_a0892d74cbac4dc7 = gettime();
  player inventory_utility::givegunlessweapon();
  var_1cf22deb50656964 = gettime();
  var_ed2a546b70aa8095 = max(0, movetotime - (var_1cf22deb50656964 - var_a0892d74cbac4dc7) / 1000);
  wait var_ed2a546b70aa8095;
  player unlink();

  if(player.linktoent islinked()) {
    player.linktoent unlink();
  }

  player.linktoent delete();
  player.linktoent = undefined;
  player setOrigin(function_23f6e0dd27c4dc16());
  player setplayerangles(function_ffd02ecbd376936c());
  animname = "use_uav_tower_enter";
  player notify(#"hash_2d66abd493d720d1");
  player thread create_player_rig("uav_tower", function_23f6e0dd27c4dc16(), function_ffd02ecbd376936c(), self);
  player.player_rig showonlytoplayer(player);

  if(!isDefined(self.animstruct)) {
    if(isDefined(self.linkedparent)) {
      animstruct = utility::spawn_tag_origin();
    } else {
      animstruct = spawnStruct();
    }

    animstruct.origin = self.origin;
    animstruct.angles = combineangles(self.angles, combineangles((0, 180, 0), var_55076c73b671c9c));
    self.animstruct = animstruct;
  }

  if(isDefined(self.linkedparent)) {
    self.animstruct linkTo(self.linkedparent);
  }

  self.animstruct anim_mp::anim_player_solo(player, player.player_rig, animname);
}

function private function_ff6a9e0fd2df659f(uav_tower, goaloffset, goalangles, movetotime) {
  start_time_ms = gettime();
  end_time_ms = gettime() + movetotime * 1000;
  startoffset = rotatevectorinverted(self.origin - uav_tower.origin, uav_tower.angles);
  startangles = combineanglesinverted(uav_tower.angles, self.angles);
  var_f662ace189f06564 = uav_tower.origin;

  while(isDefined(self) && gettime() < end_time_ms) {
    var_3189bf96c8d6923f = gettime() + getframeduration();
    t = (var_3189bf96c8d6923f - start_time_ms) / movetotime * 1000;
    deltapos = uav_tower.origin - var_f662ace189f06564;
    targetoffset = vectorlerp(startoffset, goaloffset, t);
    self.origin = uav_tower.origin + rotatevector(targetoffset, uav_tower.angles) + deltapos;
    worldangles = combineangles(uav_tower.angles, anglelerpquatfrac(startangles, goalangles, t));
    self.angles = worldangles;
    var_f662ace189f06564 = uav_tower.origin;
    waitframe();
  }
}

function function_ce98cd34c0ed4269(player) {
  player endon(#"interact_interrupt");
  player endon(#"disconnect");
  waitframe();

  if(!isbot(player)) {
    player notifyonplayercommand("interact_cancelled", "+weapnext");
  }

  self.cancel = 0;
  msg = player utility::waittill_any_timeout_no_endon_death(level.towerusetime, "interact_cancelled");
  self.cancel = 1;

  if(msg == "interact_cancelled") {
    wait 0.25;
    player setclientomnvar("ui_uav_tower_screen", 0);
  } else {
    self.successfuluse = 1;
    player notify(#"hash_84e77c8027679f26");
  }

  player stoploopsound("uav_tower_foley_lp");
}

function watchplayerdeathordisconnect(player) {
  player endon(#"interact_cancelled");
  player endon(#"interact_finished");
  player utility::waittill_any("death_or_disconnect", "enter_live_ragdoll", "last_stand_enter");

  if(!isDefined(player)) {
    return;
  }

  player notify(#"interact_interrupt");
  player stopanimscriptsceneevent();

  if(isDefined(player.linktoent)) {
    player unlink();
    player.linktoent delete();
    player.linktoent = undefined;
  }

  player notify(#"remove_rig");
  player function_3cb1db2ab7f88b85(1);
}

function function_9cf05c516bcb29fa(player, instance) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player endon(#"hash_84e77c8027679f26");
  player endon(#"interact_cancelled");

  while(player::isreallyalive(player)) {
    self.animstruct anim_mp::anim_player_solo(player, player.player_rig, "use_uav_tower_idle");
  }
}

function function_c1019aaab7226574(player) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player endon(#"interact_interrupt");

  if(player::isreallyalive(player)) {
    self.animstruct anim_mp::anim_player_solo(player, player.player_rig, "use_uav_tower_exit");
  }

  if(isent(self.animstruct)) {
    self.animstruct delete();
    self.animstruct = undefined;
  }
}

function function_3cb1db2ab7f88b85(isallowed) {
  if(!isallowed) {
    val::set("typing", "allow_jump", 0);
    val::set("typing", "gesture", 0);
    val::set("typing", "melee", 0);
    val::set("typing", "mantle", 0);
    val::set("typing", "offhand_weapons", 0);
    val::set("typing", "allow_movement", 0);
    val::set("typing", "sprint", 0);
    val::set("typing", "fire", 0);
    val::set("typing", "reload", 0);
    val::set("typing", "weapon_pickup", 0);
    val::set("typing", "weapon_switch", 0);
    val::set("typing", "offhand_weapons", 0);
    val::set("typing", "execution_victim", 0);
    val::set("typing", "supers", 0);
    val::set("typing", "usability", 0);
    val::set("typing", "allow_toggle_third_person", 0);
    self setclientomnvar("ui_br_inventory_disabled", 1);
    self function_60e112d2e106b00a();
    return;
  }

  val::reset_all("typing");
  self setclientomnvar("ui_br_inventory_disabled", 0);
  self function_7d73d6786e51ae1f();
}

function private function_75f7c1bb7427d366(player) {
  count = 0;

  foreach(tower in level.activetowers) {
    if(tower.activeteam == player.team) {
      count++;
    }
  }

  return count;
}

function private function_f5083f9dac6d4f16(player) {
  count = 0;

  foreach(tower in level.activetowers) {
    if(tower.var_8c953eb201608663 == player) {
      count++;
    }
  }

  return count;
}

function private function_f73586e5634b356e(instance, var_cfe0d114504b5e14) {
  activeteam = instance.activeteam;
  radius = level.var_73b0db0ae4b5b606 * int(var_cfe0d114504b5e14 ? getdvarfloat(@ "hash_be8418001822e32e", 1.5) : 1);
  maxdist = radius * radius;
  count = 0;

  foreach(player in level.players) {
    if(player.team == activeteam) {
      continue;
    }

    dist = distance2dsquared(instance.origin, player.origin);

    if(dist < maxdist) {
      count++;
    }
  }

  return count;
}

function private function_49b564bacaa49917(instance, var_cfe0d114504b5e14) {
  player = instance.var_8c953eb201608663;
  numpulse = instance.pulseindex;
  numplayersdetected = function_f73586e5634b356e(instance, var_cfe0d114504b5e14);

  if(isDefined(player)) {
    player challenges::function_49b564bacaa49917(numpulse, numplayersdetected);
  }
}

function private function_1789ccf1b2a11905(capturingplayer) {
  function_59ad13ac6dc2a221(self, "inactive");
  waitframe();
  function_59ad13ac6dc2a221(self, "active", capturingplayer);
}

function function_ad35065b87cb760c(instance, part, state, player, bautouse, usestring, players, oldteam, takeover) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  level notify(#"hash_ca096a6d1d46bd9", instance);

  if(isDefined(instance.var_8c953eb201608663)) {
    tower_disable(instance, "different_team_activated");
  }

  cost = player function_ff10f32a6723540a(instance);

  if(cost > 0) {
    player function_d2960f8b768f4d37(cost, instance);
  }

  instance.activeteam = player.team;
  instance.uavused = 1;
  instance setscriptablepartstate("uav_tower_antenna", "active_start");
  function_59ad13ac6dc2a221(instance, "active", player);
  player thread function_ac5b68ec8d4ade0e(instance);
  instance.var_8c953eb201608663 = player;
  instance.pulseindex = 0;
  level.activetowers[level.activetowers.size] = instance;

  if(!level.var_1135b5091e4b8cc6 && !level.var_ed85cae984aadba9) {
    instance function_474bcbb86b733bef("objective", instance.activeteam);
    instance thread function_1789ccf1b2a11905(player);
  }

  if(level.var_ebb8313d767c6dbd) {
    instance thread function_bf33bc181ffadce9(instance);
  }

  thread talking_gun::function_a151347084cb61ff(player);
  var_32745f1dee3c9ef3 = 0;

  if(isDefined(player.perks["specialty_uav_buff"])) {
    var_32745f1dee3c9ef3 = 1;
  }

  if(level.var_89117951191889f3) {
    instance function_863e65711ea8d553(player.team, var_32745f1dee3c9ef3);

    if(isDefined(instance.towerstruct) && instance.towerstruct.var_237005472a482004) {
      instance thread function_943f24f57cef78b6();
    }
  }

  instance.uptime = player namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(8, level.toweruptime) * (level.var_2ab3ff8456131beb ?? 1);
  instance thread _ping(instance, player.team, var_32745f1dee3c9ef3);

  if(level.toweruptime > 0) {
    instance thread function_66689aa7a978b5bc(instance, var_32745f1dee3c9ef3);
  }

  instance function_63d9871fe3d84749(undefined);
  instance.lasttimeactivated = gettime();

  if(utility::issharedfuncdefined(#"game", #"getsquadmates")) {
    squadmates = [[utility::getsharedfunc(#"game", #"getsquadmates")]](player.team, player.sessionsquadid, 1);

    foreach(ent in squadmates) {
      if(!isDefined(ent.var_eb6903e216bd4dd)) {
        ent.var_eb6903e216bd4dd = 0;
      }

      ent.var_eb6903e216bd4dd++;
      ent namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"uav_tower_used");
    }

    players = undefined;

    if(!isDefined(instance.towerstruct.script_poi) && isDefined(instance.towerstruct.var_b94953c653a8555f)) {
      instance.towerstruct.script_poi = poi::function_c14b808f44505866(instance.origin, 0, 0, 1);
    }

    if(isDefined(instance.towerstruct.script_poi)) {
      players = level.poi[instance.towerstruct.script_poi]["players"];

      if(!isDefined(players)) {
        players = level.areas[instance.towerstruct.script_poi]["players"];
      }

      if(isDefined(players)) {
        players = arrayremove(players, squadmates);

        if(level.var_9fadae9240ce9194) {
          utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_5865cbdce27b0063", players);
        }
      }
    }

    function_fd7407adf9c161f0(squadmates, player.team);
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"uav_tower_used", squadmates);

    if(level.uavtowersounds && level.var_a5bbb57efb42b3dd && !instance.var_cba25aeb0b0992a9) {
      wait 1;
    }

    if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
      if(isDefined(instance.towerstruct.script_poi)) {
        var_d39902740476091 = 0;

        if(utility::issharedfuncdefined(#"mission_manager", #"isenabled")) {
          var_d39902740476091 = utility::callsharedfunc(#"mission_manager", #"isenabled");
        }

        if(utility::issharedfuncdefined(#"splash", #"hash_1cdff8916d495428")) {
          if(isDefined(players)) {
            [[utility::getsharedfunc(#"splash", #"hash_1cdff8916d495428")]]("dmz_uav_tower_activated_others", players, instance.towerstruct.script_poi);
          }

          if(!var_d39902740476091) {
            [[utility::getsharedfunc(#"splash", #"hash_1cdff8916d495428")]]("dmz_uav_tower_activated_team", squadmates, instance.towerstruct.script_poi);
          } else if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash") && var_d39902740476091) {
            var_7b3b0bb97dfc81e4 = utility::callsharedfunc(#"mission_manager", #"hash_ca30f847ff80ecd4", instance, 1);

            foreach(step in var_7b3b0bb97dfc81e4) {
              utility::callsharedfunc(#"mission_manager", #"hash_a91636b8ac0b4912", step, 1, player.team);
              waitframe();
            }
          }
        } else if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
          if(level.var_9fadae9240ce9194 && isDefined(players)) {
            [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_uav_tower_activated_others", players, instance.towerstruct.script_poi);
          }

          [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_uav_tower_activated_team", squadmates, instance.towerstruct.script_poi);
        }
      }
    }

    if(level.var_bed6c01c0c143027) {
      level thread br_public::brleaderdialogteamexcludeplayer("uav_tower_use_friendly", player.team, player, 1, undefined, 2);
      level thread br_public::brleaderdialogplayer("uav_tower_use_first_person", player, 1, undefined, 2);
      team_players = teams::getteamdata(player.team, "players");
      var_4b6662842d97bb99 = player_utility::script_getplayersinradius(instance.origin, level.var_73b0db0ae4b5b606 * 1.1, undefined, team_players);

      foreach(player in var_4b6662842d97bb99) {
        level thread br_public::brleaderdialogplayer("uav_tower_use_enemy", player, 1, undefined, 2);
      }

      if(isDefined(oldteam)) {
        level thread br_public::brleaderdialogteam("uav_tower_stolen", oldteam, 1, 2);
      }
    }
  }

  player callback::callback(#"uav_tower_used", {
    #cost: cost, #instance: instance, #player: player
  });
}

function function_3802ba933a143e2b() {
  level endon(#"game_ended");

  while(true) {
    for(i = 0; i < level.uavtowers.size; i++) {
      if(isDefined(level.uavtowers[i]) && isDefined(level.uavtowers[i].uav_station)) {
        instance = level.uavtowers[i].uav_station;
        state = "";

        if(instance getscriptablehaspart("uav_tower_laptop")) {
          state = instance getscriptablepartstate("uav_tower_laptop");
        }

        if(!instance.uavused || state == "laptop_closed") {
          if(level.uavtowers[i].generatordisabled) {
            continue;
          }

          players = utility::playersnear(instance.origin, 600);

          if(isDefined(players) && players.size > 0) {
            if(state == "laptop_closed" && !instance.gasdisabled) {
              instance setscriptablepartstate("uav_tower_laptop", "laptop_opened");
            }
          } else if(state == "laptop_opened" && !instance.uavused) {
            instance setscriptablepartstate("uav_tower_laptop", "laptop_closed");
          }
        }
      }

      wait 0.25;
    }

    wait 0.25;
  }
}

function function_d54bbc8100ac0b16() {
  if(!isDefined(level.gametypebundle)) {
    assertmsg("<dev string:x46>");
    return 0;
  }

  if(!isDefined(level.var_85772f457b0c1629)) {
    level.var_85772f457b0c1629 = getdvarint(@ "scr_enable_uav_towers", istrue(level.gametypebundle.var_4725961d52ef12f1));
  }

  return level.var_85772f457b0c1629;
}

function tower_canuse(player) {
  if(utility::issharedfuncdefined(#"uav_tower", #"hash_25ad04b77ac29bad")) {
    if(!player[[utility::getsharedfunc(#"uav_tower", #"hash_25ad04b77ac29bad")]]()) {
      return false;
    }
  }

  if(isDefined(player) && player.var_7d8f815745a82164) {
    if(isDefined(level.showerrormessagefunc) && isDefined(level.br_pickups.var_9d247aba85e39454)) {
      player[[level.showerrormessagefunc]](level.br_pickups.var_9d247aba85e39454);
    }

    return false;
  }

  if(!common_item::function_9af4a186249f7df1(player)) {
    if(isDefined(level.showerrormessagefunc) && isDefined(level.br_pickups.var_e42dab6eb0ce5dec)) {
      player[[level.showerrormessagefunc]](level.br_pickups.var_e42dab6eb0ce5dec);
    }

    return false;
  }

  if(isDefined(player.vehicle)) {
    return false;
  }

  if(player isthrowinggrenade() || player isswitchingweapon() || isDefined(player getheldoffhand()) && !isnullweapon(player getheldoffhand())) {
    if(isDefined(level.showerrormessagefunc) && isDefined(level.br_pickups.var_e42dab6eb0ce5dec)) {
      player[[level.showerrormessagefunc]](level.br_pickups.var_e42dab6eb0ce5dec);
    }

    return false;
  }

  return true;
}

function function_aabf6ff0dd88e819(team) {
  if(!level.var_9bb2993c2475a372) {
    return level.var_dfe8fdf9c0076a23[self.index];
  }

  return self.teamscooldown[team];
}

function function_bf33bc181ffadce9(instance) {
  level endon(#"game_ended");
  wait 1;
  instance setscriptablepartstate("activated_oneshot_audio", "on");
  instance setscriptablepartstate("activated_alarm_tell", "on");
}

function function_d2960f8b768f4d37(amount, data) {
  currencytype = level.gametypebundle.currencytype ?? #"essence";
  assert(currency::function_a1686337d9f29f1f(currencytype, amount), "<dev string:x9d>");
  currency::function_b5fe1e05c892a7f3(currencytype, amount, #"uav_tower");
  self.endmatchstats["cashSpent"] = (self.endmatchstats["cashSpent"] ?? 0) + amount;

  if(soundexists("ui_select_purchase_confirm") && level.uavtowersounds && !data.var_cba25aeb0b0992a9) {
    self playlocalsound("ui_select_purchase_confirm");
  }

  perskey = "highestPurchaseCost";

  if(!isDefined(self.pers[perskey]) || self.pers[perskey] < amount) {
    self.pers[perskey] = amount;
  }

  br_plunder::function_d7efc5a9b599e020(4, amount);
}

function dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius) {
  if(!utility::issharedfuncdefined(#"br", #"ispointindangercircle")) {
    return;
  }

  var_1bdc861911b3625e = dangercircleradius + thresholdradius;

  if(isDefined(level.uavtowers)) {
    foreach(tower in level.uavtowers) {
      if(tower.uav_station.ignore_gas) {
        continue;
      }

      incircle = 1;

      if(distance2dsquared(dangercircleorigin, tower.uav_station.origin) > var_1bdc861911b3625e * var_1bdc861911b3625e) {
        incircle = 0;
      }

      if(!incircle && !tower.uav_station.gasdisabled) {
        tower_disable(tower.uav_station, "in_gas");
        tower.uav_station setscriptablepartstate("uav_tower", "unusable");
        tower.uav_station setscriptablepartstate("objective", "none");
        tower.uav_station setscriptablepartstate("uav_tower_laptop", "laptop_closed");
        tower.uav_station.gasdisabled = 1;
        level.var_7700f978cfc75454[level.var_7700f978cfc75454.size] = tower;
        continue;
      }

      if(incircle && tower.uav_station.gasdisabled) {
        tower.uav_station setscriptablepartstate("uav_tower", "usable");
        function_59ad13ac6dc2a221(tower.uav_station, "inactive");
        tower.uav_station.gasdisabled = 0;
        level.var_7700f978cfc75454 = arrayremove(level.var_7700f978cfc75454, tower);
      }
    }
  }
}

function dangermulticircletick() {
  if(isDefined(level.uavtowers)) {
    foreach(tower in level.uavtowers) {
      if(tower.uav_station.ignore_gas) {
        continue;
      }

      if(!br_circle_util::ispointinmulticircledanger(tower.uav_station.origin) && !tower.uav_station.gasdisabled) {
        tower_disable(tower.uav_station, "in_gas");
        tower.uav_station setscriptablepartstate("uav_tower", "unusable");
        tower.uav_station setscriptablepartstate("objective", "none");
        tower.uav_station setscriptablepartstate("uav_tower_laptop", "laptop_closed");
        tower.uav_station.gasdisabled = 1;
        level.var_7700f978cfc75454[level.var_7700f978cfc75454.size] = tower;
        continue;
      }

      if(br_circle_util::ispointinmulticircledanger(tower.uav_station.origin) && tower.uav_station.gasdisabled) {
        tower.uav_station setscriptablepartstate("uav_tower", "usable");
        function_59ad13ac6dc2a221(tower.uav_station, "inactive");
        tower.uav_station.gasdisabled = 0;
        level.var_7700f978cfc75454 = arrayremove(level.var_7700f978cfc75454, tower);
      }
    }
  }
}

function function_28eec0c7733904e8(allowgas) {
  if(isDefined(level.uavtowers)) {
    foreach(tower in level.uavtowers) {
      if(tower.uav_station.gasdisabled) {
        tower.uav_station setscriptablepartstate("uav_tower", "usable");
        function_59ad13ac6dc2a221(tower.uav_station, "inactive");

        if(allowgas) {
          tower.uav_station.gasdisabled = 0;
        }

        level.var_7700f978cfc75454 = arrayremove(level.var_7700f978cfc75454, tower);
      }
    }
  }
}

function function_863e65711ea8d553(team, var_32745f1dee3c9ef3) {
  if(var_32745f1dee3c9ef3) {
    radius = int(level.var_73b0db0ae4b5b606 * (level.var_2ab3ff8456131beb ?? 1));
  } else {
    radius = int(level.var_73b0db0ae4b5b606);
  }

  game_utility::questcircle_create("active_uav_tower_radius", self.origin, radius);
  game_utility::questcircle_showtoall();

  if(isDefined(team)) {
    foreach(player in teams::getteamdata(team, "players")) {
      game_utility::questcircle_hidefromplayer(player);
    }
  }
}

function function_943f24f57cef78b6() {
  self endon(#"death");
  self endon(#"tower_disable");
  level endon(#"game_ended");

  while(true) {
    game_utility::questcircle_move(self.origin);
    waitframe();

    if(!game_utility::function_985c90b550503e0d()) {
      break;
    }
  }
}

function function_d12441c6647bce40() {
  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_delete();
  }
}

function function_2550892140fff0c1(params) {
  player = self;
  oldteam = params.oldteam;
  newteam = params.newteam;

  if(level.var_89117951191889f3) {
    foreach(tower in level.activetowers) {
      if(isDefined(tower.activeteam)) {
        if(tower.activeteam == oldteam) {
          tower game_utility::questcircle_showtoplayer(player);
        }

        if(tower.activeteam == newteam) {
          tower game_utility::questcircle_hidefromplayer(player);
        }
      }
    }
  }
}

function function_710d24ec8ce5c43b(suffix) {
  level.var_617a87002d314c33 = suffix;
}

function private function_654f1085405bf1ea() {
  if(isDefined(level.var_617a87002d314c33)) {
    return ("_" + level.var_617a87002d314c33);
  }

  return "";
}

function function_59ad13ac6dc2a221(towerscriptable, state = "inactive", capturingplayer) {
  if(!isDefined(towerscriptable)) {
    return;
  }

  currentstate = towerscriptable.currentobjectivestate ?? "";

  if(level.var_1135b5091e4b8cc6) {
    if(!isDefined(towerscriptable.capturezone)) {
      function_93ae24b85961c554(towerscriptable);
    }

    if(state == "none") {
      towerscriptable notify(#"hash_ba120f8bd7b96ff3");
      towerscriptable.capturezone gameobjects::setvisibleteam("none");
      towerscriptable.capturezone gameobjects::allowuse("none");
    } else if(currentstate == "none") {
      towerscriptable thread function_f59ba559bfa074b6();
    }
  } else if(level.var_ed85cae984aadba9) {
    if(!isDefined(towerscriptable.gameobject)) {
      function_b959726e6647858e(towerscriptable);
    }

    if(state == "active" && isDefined(capturingplayer)) {
      towerscriptable.gameobject.ownerteam = capturingplayer.team;
      towerscriptable.gameobject.prevownerteam = capturingplayer.team;
      towerscriptable.gameobject gameobjects::setobjectivestatusicons(towerscriptable.gameobject.icons.icondefend, towerscriptable.gameobject.icons.iconcapture);
    } else if(state == "inactive") {
      towerscriptable.gameobject gameobjects::releaseid();
      function_b959726e6647858e(towerscriptable);
    } else if(state == "none") {
      towerscriptable.gameobject gameobjects::setvisibleteam("none");
    }
  } else {
    newstate = state + function_654f1085405bf1ea();
    towerscriptable setscriptablepartstate("objective", newstate);
  }

  towerscriptable.currentobjectivestate = state;
}

function private function_f59ba559bfa074b6() {
  self notify(#"hash_51a7ad7e554d2183");
  self endon(#"hash_51a7ad7e554d2183");
  self endon(#"death");
  level endon(#"game_ended");
  self endon(#"hash_ba120f8bd7b96ff3");
  self.capturezone gameobjects::setvisibleteam("any");
  waitframe();
  self.capturezone gameobjects::allowuse("any");
}

function function_ff10f32a6723540a(instance) {
  if(level.var_a5bbb57efb42b3dd > 0 && !instance.var_cba25aeb0b0992a9) {
    return int(level.var_a5bbb57efb42b3dd * function_2bac9c0eb0b820b7());
  }

  return 0;
}

function function_2bac9c0eb0b820b7() {
  var_b5dffc805f1b22df = 1;
  var_ba0867ab01379c01 = 1;

  if(isDefined(level.var_927092972401d98e[self.guid])) {
    foreach(source in level.var_927092972401d98e[self.guid]) {
      if(source["additive"]) {
        var_b5dffc805f1b22df += source["modifier"];
        continue;
      }

      var_ba0867ab01379c01 *= source["modifier"];
    }
  }

  return var_b5dffc805f1b22df * var_ba0867ab01379c01;
}

function function_9033276b6b21c1e8(source, modifier, additive, overwriteexisting) {
  if(!isDefined(level.var_927092972401d98e)) {
    level.var_927092972401d98e = [];
  }

  if(!isDefined(level.var_927092972401d98e[self.guid])) {
    level.var_927092972401d98e[self.guid] = [];
  }

  assert(overwriteexisting || !isDefined(level.var_927092972401d98e[self.guid][source]));
  level.var_927092972401d98e[self.guid][source] = [];
  level.var_927092972401d98e[self.guid][source]["additive"] = istrue(additive);
  level.var_927092972401d98e[self.guid][source]["modifier"] = modifier;
}

function function_fb0cabac970236c3(source) {
  if(isDefined(level.var_927092972401d98e[self.guid][source])) {
    level.var_927092972401d98e[self.guid][source] = undefined;
  }
}

function function_a4c65c539595c5d7() {
  if(isDefined(level.var_927092972401d98e[self.guid])) {
    level.var_927092972401d98e[self.guid] = undefined;
  }
}

function function_63d9871fe3d84749(var_eb20dcb7faf43d81) {
  var_b122ae1af751ab34 = self;
  playeractivated = var_b122ae1af751ab34.var_8c953eb201608663;

  if(!isDefined(playeractivated)) {
    playerxuid = "";
  } else {
    playerxuid = playeractivated getxuid();
  }

  if(isDefined(playeractivated) && isDefined(playeractivated.team)) {
    teamname = playeractivated.team;
  } else {
    teamname = "neutral";
  }

  if(teamname == "neutral") {
    cost = 0;
  } else {
    cost = playeractivated function_ff10f32a6723540a(var_b122ae1af751ab34);
  }

  lasttimeactivated = -1;

  if(isDefined(var_b122ae1af751ab34.lasttimeactivated)) {
    lasttimeactivated = int((gettime() - var_b122ae1af751ab34.lasttimeactivated) / 1000);
  }

  if(!isDefined(playeractivated)) {
    playeractivated = gamelogic_mp::gethostplayer();
  }

  if(isDefined(playeractivated)) {
    playeractivated dlog_recordplayerevent("dlog_event_br_uav_tower", ["player_activated_xuid", playerxuid, "team_activated", teamname, "cost_activated", cost, "tower_x", var_b122ae1af751ab34.origin[0], "tower_y", var_b122ae1af751ab34.origin[1], "tower_z", var_b122ae1af751ab34.origin[2], "last_time_activated", lasttimeactivated, "disable_reason", var_eb20dcb7faf43d81 ?? "none"]);
  }
}

function function_b8d3eba6464bdaff(data) {
  tower_disable(self, "EMP_" + data.reason);
  thread uavtowerdisablefortime(data);
}

function uavtowerdisablefortime(data) {
  self notify(#"uavtowerdisablefortime");
  self endon(#"uavtowerdisablefortime");
  self setscriptablepartstate("uav_tower", "unusable");
  empduration = level.var_7eb46e155e4238bb ?? data.time;

  if(!isDefined(self.temptrigger)) {
    self.temptrigger = spawn("trigger_radius", self.origin, 0, 1000, 62);
    trigger::makeenterexittrigger(self.temptrigger, &function_271d7897fefcc12, &playerexituavtowerdisabled);
    self.temptrigger.endtime = int(gettime() + utility::function_4b74c15943231980(empduration));

    if(isDefined(self.towerstruct) && isDefined(self.towerstruct.traincar)) {
      self.temptrigger enablelinkTo();
      self.temptrigger linkTo(self.towerstruct.traincar);
    }
  } else if(isDefined(self.temptrigger.triggerenterents)) {
    self.temptrigger.endtime = int(gettime() + utility::function_4b74c15943231980(empduration));

    foreach(player in self.temptrigger.triggerenterents) {
      if(isPlayer(player)) {
        player lower_message::setlowermessageomnvar("uav_offline", self.temptrigger.endtime);
      }
    }
  }

  wait empduration;
  function_59ad13ac6dc2a221(self, "inactive");
  self setscriptablepartstate("uav_tower", "usable");
  self.temptrigger delete();
}

function function_271d7897fefcc12(player, trigger) {
  self endon(#"playerexituavtowerdisabled");

  if(isPlayer(self)) {
    lower_message::setlowermessageomnvar("uav_offline", trigger.endtime);
  }

  timeleft = utility::function_6f5d2e1f1ff70482(trigger.endtime - gettime());

  while(isDefined(trigger) && timeleft > 0) {
    timeleft = utility::function_6f5d2e1f1ff70482(trigger.endtime - gettime());
    wait timeleft;
  }

  waitframe();
  thread playerexituavtowerdisabled(player, trigger);
}

function playerexituavtowerdisabled(player, trigger) {
  if(isPlayer(self)) {
    lower_message::setlowermessageomnvar("clear_lower_msg");
  }

  self notify(#"playerexituavtowerdisabled");
}

function private function_fd7407adf9c161f0(squadmates, team) {
  var_31184e7302b5359e = 0;

  foreach(tower in level.activetowers) {
    if(tower.activeteam == team) {
      var_31184e7302b5359e++;
    }
  }

  foreach(player in squadmates) {
    if(var_31184e7302b5359e >= 3) {
      challenges::function_37e945722d6497f3(player, "three_uav_towers_active", 1);
    }
  }
}

function uavtowers_debug() {
  thread function_31e0fb784781dcf8();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x11d>");
  devgui::function_eaac4ba4b3caf621("<dev string:x12e>", @ "hash_1583aa42d0c9d90a");
  devgui::function_eaac4ba4b3caf621("<dev string:x148>", @ "hash_1583aa42d0c9d90a");
  devgui::function_eaac4ba4b3caf621("<dev string:x164>", @ "hash_c658346ed64f29db");
  devgui::function_eaac4ba4b3caf621("<dev string:x170>", @ "hash_158fdc0be6244136");
  devgui::function_eaac4ba4b3caf621("<dev string:x18b>", @ "hash_ce4d8222d33e9051");
  devgui::function_eaac4ba4b3caf621("<dev string:x198>", @ "hash_710ff2c3b923a971");
  devgui::function_77df7fe7dd273e10();
  dev::devcommandwatcher(@ "uav_tower", &function_57a31363de18bb00);
}

function private function_57a31363de18bb00(command, argslist) {
  player = level.players[0];

  switch (command) {
    case #"hash_8ba969b748118b3f":
      foreach(index, _ in level.var_dfe8fdf9c0076a23) {
        level.var_dfe8fdf9c0076a23[index] = 0;
      }

      foreach(team in level.allteamnamelist) {
        foreach(tower in level.uavtowers) {
          tower.uav_station.teamscooldown[team] = 0;
        }
      }

      foreach(tower in level.uavtowers) {
        tower_disable(tower);
      }

      break;
    case #"hash_74438e9702ab94b3":
      friendly = !isDefined(argslist[0]);

      if(!friendly) {
        [player] = teams::getenemyplayers(player.team, 1);
      }

      foreach(tower in level.uavtowers) {
        tower_used(tower.uav_station, undefined, undefined, player);
      }

      break;
    case #"hash_2d358ed4ebf819cc":
      level.toweruptime = int(argslist[0]);
      break;
    default:
      break;
  }
}

function private function_31e0fb784781dcf8() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_1583aa42d0c9d90a", 0)) {
      setDvar(@ "hash_1583aa42d0c9d90a", 0);
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"uav_tower_used", level.players);

      if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
        [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("<dev string:x1d2>", level.players, 0);
      }
    }

    if(getdvarint(@ "hash_4d4dcdd9dd9dd058", 0)) {
      setDvar(@ "hash_4d4dcdd9dd9dd058", 0);
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_5865cbdce27b0063", level.players);

      if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
        [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("<dev string:x1ef>", level.players, 0);
      }
    }

    if(getdvarint(@ "hash_c658346ed64f29db", 0)) {
      setDvar(@ "hash_c658346ed64f29db", 0);

      foreach(player in level.players) {
        if(!(isDefined(player) && isDefined(player.origin))) {
          continue;
        }

        forward = anglesToForward(player getplayerangles());
        pos = player.origin + forward * 300;
        pos = utility::drop_to_ground(pos, 100);
        tower_struct = spawnStruct();
        tower_struct.origin = pos;
        tower_struct.angles = (0, 0, 0);
        function_848d717ef8204434(tower_struct, level.uavtowers.size);
      }
    }

    if(getdvarint(@ "hash_158fdc0be6244136", 0)) {
      setDvar(@ "hash_158fdc0be6244136", 0);

      foreach(player in level.players) {
        if(!(isDefined(player) && isDefined(player.origin))) {
          continue;
        }

        closest_tower = sortbydistance(level.uavtowers, player.origin)[0];

        if(isDefined(closest_tower)) {
          closest_tower function_f62c2471b7b672e(player);
        }
      }
    }

    var_3b485f116f066dbf = getdvarint(@ "hash_ce4d8222d33e9051", 0);

    if(var_3b485f116f066dbf) {
      setDvar(@ "hash_ce4d8222d33e9051", 0);

      foreach(player in level.players) {
        if(!(isDefined(player) && isDefined(player.origin))) {
          continue;
        }

        if(var_3b485f116f066dbf == 2 && player.team == level.players[0].team) {
          continue;
        }

        var_32745f1dee3c9ef3 = 0;

        if(isDefined(player.perks["<dev string:x20e>"])) {
          var_32745f1dee3c9ef3 = 1;
        }

        if(var_32745f1dee3c9ef3) {
          radius = int(level.var_73b0db0ae4b5b606 * (level.var_2ab3ff8456131beb ?? 1));
        } else {
          radius = int(level.var_73b0db0ae4b5b606);
        }

        triggerportableradarpingteam(player.origin, player.team, radius, level.var_91770bcd2cf3d204);
      }
    }

    if(getdvarint(@ "hash_710ff2c3b923a971", 0)) {
      setDvar(@ "hash_710ff2c3b923a971", 0);

      foreach(player in level.players) {
        if(!(isDefined(player) && isDefined(player.origin))) {
          continue;
        }

        player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"uav_tower_used");
      }
    }

    if(getdvarint(@ "hash_9705adb45ef93ac", 0)) {
      setDvar(@ "hash_9705adb45ef93ac", 0);
      function_28eec0c7733904e8(0);
    }

    waitframe();
  }
}

# /