/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_publicevent_heavyarmor.gsc
**************************************************************/

#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;

#namespace br_publicevent_heavyarmor;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"heavyarmor", &init);
}

function init(eventinfo) {
  if(!getdvarint(@ "hash_44792e9d3f0215c4", 1)) {
    return;
  }

  eventinfo.waitfunc = &event_wait;
  eventinfo.activatefunc = &event_activate;
  eventinfo.postinitfunc = &function_7c9778b535f2fb94;
  eventinfo.deactivatefunc = &event_deactivate;
  initdialog();

  level thread debug_init();
}

function initdialog() {
  game["dialog"]["activateHeavyArmor"] = "pblc_wzan_harb";
  game["dialog"]["heavyArmorNag"] = "pblc_wzan_harn";
}

function function_7c9778b535f2fb94() {
  level.pe_heavyarmor = spawnStruct();
  level.pe_heavyarmor.var_5f197bad0a9aa7d2 = getdvarint(@ "hash_ffe403fdc0fe3ff9", 1);
  level.pe_heavyarmor.var_ac765b716054b321 = getdvarint(@ "hash_862b1fbe176484b0", 1);
  level.pe_heavyarmor.var_993dc14fed0f7d23 = getdvarint(@ "hash_9635c3c8b4f7d5bb", 0);
  level.pe_heavyarmor.activationdelay = getdvarint(@ "hash_a64f6d835ad204f1", 3);
  level.pe_heavyarmor.var_5c1fdfccdec4dbc7 = getdvarint(@ "hash_e7ce66ed5400ebae", 45);
}

function event_wait() {}

function event_activate() {
  level.pe_heavyarmor.timestarted = gettime();
  br_publicevents::showsplashtoall("br_pe_heavyarmor_start", "splash_list_br_pe_heavyarmor");

  if(level.pe_heavyarmor.activationdelay > 0) {
    wait level.pe_heavyarmor.activationdelay;
  }

  setomnvar("ui_publicevent_heavyarmor_active", 1);
  level.pe_heavyarmor_active = 1;

  if(!utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
    level.br_pickups.maxcounts["brloot_armor_plate"] = level.br_pickups.maxcounts["brloot_armor_plate"] + 1;
  }

  foreach(player in level.players) {
    br_public::brleaderdialogplayer("activateHeavyArmor", player, 1, 0, 0, undefined, "dx_br_brdm_");
    var_f0ede39b3ac80bde = player.armorhealth + (level.pe_heavyarmor.var_5f197bad0a9aa7d2 ? player armor::function_cb22658f54166b6b() : 0);
    player armor::function_85b961ff28d1ef2(var_f0ede39b3ac80bde);
    player thread function_2cc0b78475a9193e();
    player thread function_e8443db002c143b0();
    player armor::function_d844468b44333411();
  }

  function_63d64c19f56369();
}

function event_deactivate() {
  if(level.pe_heavyarmor.var_993dc14fed0f7d23) {
    setomnvar("ui_publicevent_heavyarmor_active", 0);
    level.pe_heavyarmor_active = 0;

    if(!utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
      level.br_pickups.maxcounts["brloot_armor_plate"] = level.br_pickups.maxcounts["brloot_armor_plate"] - 1;
    }

    foreach(player in level.players) {
      player armor::function_85b961ff28d1ef2();
    }
  }
}

function function_2cc0b78475a9193e() {
  player = self;
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  var_2b0c4a3052da4b1c = player armor::function_22290101992e4874();
  var_5f436e22fb01ee74 = player armor::function_33fbba4f082f4aec();
  var_5f94b8ea4ad4be98 = var_5f436e22fb01ee74;

  while(var_5f436e22fb01ee74 > 0) {
    if(var_2b0c4a3052da4b1c < var_5f436e22fb01ee74) {
      return;
    }

    player waittill(#"hash_8f8206a1b5bfc45c");
    var_2b0c4a3052da4b1c = player armor::function_22290101992e4874();
    var_5f436e22fb01ee74 = player armor::function_33fbba4f082f4aec();
  }

  player function_d75b955de26ebc3b(var_5f94b8ea4ad4be98);
}

function function_e8443db002c143b0() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_754650bf81fcccf");

  for(var_5f436e22fb01ee74 = armor::function_33fbba4f082f4aec(); var_5f436e22fb01ee74 > 0; var_5f436e22fb01ee74 = armor::function_33fbba4f082f4aec()) {
    if(armor::function_22290101992e4874() > 0) {
      function_20116a329d9e801d();
    }

    wait 1;
  }
}

function function_20116a329d9e801d() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_8f8206a1b5bfc45c");
  wait level.pe_heavyarmor.var_5c1fdfccdec4dbc7;

  if(armor::function_33fbba4f082f4aec() == 0) {
    return;
  }

  if(armor::function_22290101992e4874() == 0) {
    return;
  }

  br_public::brleaderdialogplayer("heavyArmorNag", self, 1, 0, 0, undefined, "dx_br_brdm_");
  self notify(#"hash_754650bf81fcccf");
}

function function_63d64c19f56369() {
  currentcircleindex = level.br_circle.circleindex ?? 0;
  dlog_recordevent("dlog_event_heavyarmor_match_event", ["circle_index", currentcircleindex]);
}

function function_d75b955de26ebc3b(var_5f94b8ea4ad4be98) {
  currentcircleindex = level.br_circle.circleindex ?? 0;
  currenttime = gettime();
  var_492a8db482462917 = currenttime - level.pe_heavyarmor.timestarted;
  dlog_recordevent("dlog_event_heavyarmor_fully_plated", ["circle_index", currentcircleindex, "time_since_heavyarmor", var_492a8db482462917, "initial_empty_plate_slot_count", var_5f94b8ea4ad4be98, "fill_new_slot_enabled", level.pe_heavyarmor.var_5f197bad0a9aa7d2]);
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x36>", "<dev string:x42>", &function_8bbf4588d01d582d);
  devgui::function_77df7fe7dd273e10();
}

function function_8bbf4588d01d582d() {
  if(!isDefined(level.pe_heavyarmor)) {
    function_7c9778b535f2fb94();
  }

  level thread br_publicevents::function_3cacd19bcd0bc75b(%"heavyarmor");
}

# /