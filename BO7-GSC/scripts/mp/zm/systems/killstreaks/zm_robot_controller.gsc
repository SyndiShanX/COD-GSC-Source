/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\killstreaks\zm_robot_controller.gsc
*********************************************************************/

#using script_16ea1b94f0f381b3;
#using script_35ea2ad71d73089b;
#using scripts\mp\currency.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_80492c4ac06f8c69;

function private autoexec __init__system__() {
  system::register(#"hash_e4ced76518fe2970", undefined, &pre_main, undefined);
}

function private pre_main() {
  if(level.mapname != "zm_sat_locust") {
    return;
  }

  level.robot_controller = [];
  level.robot_controller["zm_bernard_primary"] = {
    #spawneditems: [], #var_4f80058fe6be5b4f: []
  };
  level.robot_controller["zm_bernard_secondary"] = {
    #spawneditems: [], #var_4f80058fe6be5b4f: []
  };
  level callback::add(#"player_item_pickup", &function_d30d03976ee63ddf);
  level callback::add("on_item_cleanup", &function_989e860954bdcc5d);
  level callback::add("killstreak_equipped", &function_317950ebee39b5fa);
  level callback::add(#"hash_38b2572138ff7edc", &function_44427cc3d59a1e75);
  level callback::add(#"player_death", &function_1f1a358dd46c5feb);
  level callback::add(#"player_disconnect", &function_1f1a358dd46c5feb);
  common_item::function_c7bbbfcefe78f798("zm_bernard_primary", &function_b65bc3d97a641707);
  common_item::function_c7bbbfcefe78f798("zm_bernard_secondary", &function_b65bc3d97a641707);
  utility::registersharedfunc(#"hash_e4ced76518fe2970", #"craft_support", &function_3364e629a3389db2);
  utility::registersharedfunc(#"hash_e4ced76518fe2970", #"hash_98ea79b42eb7e642", &function_a06cc02c493cb1);
  function_e10ea0589d57b570(#"hash_e8feb321629197a2", #"hash_234ef59ddd4752ff", 60);
  function_e10ea0589d57b570(#"hash_f737622b095ae20e", #"wunderbarrage_multikill", 60);
  function_e29ea7d8f54c28b1();

  debug_init();
}

function private function_e29ea7d8f54c28b1() {
  level.var_e89e67461bc8b6bb = "robot_controller";
  val::group_register(level.var_e89e67461bc8b6bb, ["offhand_weapons", "melee", "execution_attack", "weapon_pickup"]);
}

function private function_d30d03976ee63ddf(params) {
  if(!(params.itembundle.ref == "zm_bernard_primary" || params.itembundle.ref == "zm_bernard_secondary")) {
    return;
  }

  assert(arraycontains(level.robot_controller[params.itembundle.ref].spawneditems, params.item), params.itembundle.ref + "<dev string:x24>" + params.item.origin);
  level.robot_controller[params.itembundle.ref].spawneditems = arrayremove(level.robot_controller[params.itembundle.ref].spawneditems, params.item);
  function_c3e4dd2140809a98(params.itembundle.ref);
}

function private function_989e860954bdcc5d(params) {
  if(!params.var_2e80bd8758e422d9) {
    return;
  }

  ref = function_1e27fb310f0acc47(params.item.type);

  if(!(ref == "zm_bernard_primary" || ref == "zm_bernard_secondary")) {
    return;
  }

  assert(arraycontains(level.robot_controller[ref].spawneditems, params.item), ref + "<dev string:x46>" + params.item.origin);
  level.robot_controller[ref].spawneditems = arrayremove(level.robot_controller[ref].spawneditems, params.item);
  function_c3e4dd2140809a98(ref);
}

function private function_317950ebee39b5fa(params) {
  function_6542200604ff8405();

  if(!(params.streakname == "zm_bernard_primary" || params.streakname == "zm_bernard_secondary")) {
    return;
  }

  level.robot_controller[params.streakname].var_4f80058fe6be5b4f[level.robot_controller[params.streakname].var_4f80058fe6be5b4f.size] = self;
}

function private function_44427cc3d59a1e75(params) {
  if(!(params.streakname == "zm_bernard_primary" || params.streakname == "zm_bernard_secondary")) {
    return;
  }

  assert(arraycontains(level.robot_controller[params.streakname].var_4f80058fe6be5b4f, self));
  level.robot_controller[params.streakname].var_4f80058fe6be5b4f = arrayremove(level.robot_controller[params.streakname].var_4f80058fe6be5b4f, self);
  function_6542200604ff8405();
}

function private function_b65bc3d97a641707(params) {
  level.robot_controller[params.itembundle.ref].spawneditems[level.robot_controller[params.itembundle.ref].spawneditems.size] = params.item;
  function_c3e4dd2140809a98(params.itembundle.ref);
}

function private function_1f1a358dd46c5feb(params) {
  if(level.robot_controller["zm_bernard_primary"].var_4f80058fe6be5b4f.size > 0 && arraycontains(level.robot_controller["zm_bernard_primary"].var_4f80058fe6be5b4f, self)) {
    level.robot_controller["zm_bernard_primary"].var_4f80058fe6be5b4f = arrayremove(level.robot_controller["zm_bernard_primary"].var_4f80058fe6be5b4f, self);
    function_c3e4dd2140809a98("zm_bernard_primary");
  }

  if(level.robot_controller["zm_bernard_secondary"].var_4f80058fe6be5b4f.size > 0 && arraycontains(level.robot_controller["zm_bernard_secondary"].var_4f80058fe6be5b4f, self)) {
    level.robot_controller["zm_bernard_secondary"].var_4f80058fe6be5b4f = arrayremove(level.robot_controller["zm_bernard_secondary"].var_4f80058fe6be5b4f, self);
    function_c3e4dd2140809a98("zm_bernard_secondary");
  }
}

function private function_de1668f2946386b0(type) {
  return level.robot_controller[type].spawneditems.size + level.robot_controller[type].var_4f80058fe6be5b4f.size;
}

function private function_6542200604ff8405() {
  if(level.robot_controller["zm_bernard_primary"].var_4f80058fe6be5b4f.size > 0) {
    level.robot_controller["zm_bernard_primary"].var_4f80058fe6be5b4f = function_46f9072493651dc9(level.robot_controller["zm_bernard_primary"].var_4f80058fe6be5b4f);
  }

  if(level.robot_controller["zm_bernard_secondary"].var_4f80058fe6be5b4f.size > 0) {
    level.robot_controller["zm_bernard_secondary"].var_4f80058fe6be5b4f = function_46f9072493651dc9(level.robot_controller["zm_bernard_secondary"].var_4f80058fe6be5b4f);
  }
}

function private function_c3e4dd2140809a98(type) {
  count = level.robot_controller[type].spawneditems.size + level.robot_controller[type].var_4f80058fe6be5b4f.size;
  omnvar = type == "zm_bernard_primary" ? o "ui_item_bernard_primary_count" : o "ui_item_bernard_secondary_count";
  setomnvar(omnvar, count, 1);
}

function private function_1e27fb310f0acc47(type) {
  switch (type) {
    case #"hash_84b3cfc3b0395261":
      return "zm_bernard_primary";
    case #"hash_dc26ecdff8c065d9":
      return "zm_bernard_secondary";
    default:
      return type;
  }
}

function private function_3364e629a3389db2(item, cost) {
  var_30e3c97dbff58cd1 = 1;
  killstreak_name = item.itemref;

  if(isDefined(level.killstreaksetups[killstreak_name])) {
    var_ff8ad536cc2f2ee8 = killstreaks::getkillstreakinslot(var_30e3c97dbff58cd1);

    if(isDefined(var_ff8ad536cc2f2ee8) && var_ff8ad536cc2f2ee8.available >= item.maxstack) {
      if(killstreak_name == var_ff8ad536cc2f2ee8.streakname) {
        return 5;
      }
    }

    item_bundle_name = common_item_database::function_a4f0a21951180013(item.itemref);

    if(isDefined(item_bundle_name)) {
      scriptable_name = getscriptbundlefieldvalue(item_bundle_name, #"scriptable");
      var_706753ca54ba727b = {
        #count: item.itemamount ?? 1, #type: scriptable_name
      };
      success = common_item::function_2b5e2ff57d5f392(var_706753ca54ba727b, 0, 1);

      if(success) {
        currency::function_b5fe1e05c892a7f3(item.currency, cost);
        params = spawnStruct();
        params.item = item;
        params.player = self;
        callback::callback(#"hash_6998a4a69df2653", params);
        return 1;
      }
    }
  }
}

function function_1dc60b956c7a6bf2(streakinfo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  assert(isDefined(streakinfo));

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(!isDefined(streakinfo.targetoverride)) {
    if(isDefined(level.var_e89e67461bc8b6bb)) {
      streakinfo.var_21f1b0b4d8d3ea8f = level.var_e89e67461bc8b6bb;
    }

    deployweaponobj = weapon_utility::function_d2c8356dc369d9ce(streakinfo.bundle.deployweaponname);
    deployresult = killstreakdeploy::streakdeploy_doweaponfireddeploy(streakinfo, deployweaponobj, "weapon_fired", &function_b3545f2c9e01712e, &function_663c2762b5434bf0, &function_9e2aab35450c7d6f);

    if(!deployresult) {
      return false;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + streakinfo.streakname, self);
  }

  utility::callsharedfunc(#"sound", #"playkillstreakdeploydialog", streakinfo.streakname);
  thread namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, streakinfo.streakname + "_use", #"use", 1, 2);
  utility::callsharedfunc(#"killstreak", #"logkillstreakevent", streakinfo.streakname, self.origin);
  function_9ab69d1fc7ef0c8f(streakinfo);
  return true;
}

function function_8f305741152309b9(streakitem, streakinfo, calledfrom) {
  self notify(#"hash_b2111037df716fcb");
}

function private function_9ab69d1fc7ef0c8f(streakinfo) {
  thread function_8928db9b248795b1(streakinfo);
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
}

function private function_8928db9b248795b1(streakinfo) {
  if(!isDefined(streakinfo.targetoverride)) {
    assert(streakinfo.tacpoint);
    position = streakinfo.tacpoint.groundpos;
  } else {
    position = streakinfo.targetoverride;
  }

  assert(position);
  params = {
    #var_c7cc8d9838136fcd: streakinfo.var_c7cc8d9838136fcd, #position: position, #player: self, #streakinfo: streakinfo
  };
  self thread[[streakinfo.bundle.callbacks["execute"]]](params);
  self notify(#"hash_928f4ed67481ba87");
}

function private function_1ae6a099f2c6772a(streakinfo) {
  trace = function_3bfac9f065d7fbe8(self, undefined, streakinfo.bundle.var_4c13d9f1308e4274.contents);

  if(!trace || trace["hittype"] == "hittype_none") {
    return;
  }

  pos = trace["position"];

  if(!isDefined(pos)) {
    return;
  }

  streakinfo.trace = trace;

  if(trace["entity"] && trace["entity"].var_c7cc8d9838136fcd) {
    var_da1c9e11ca3bb6ed = trace["entity"].var_c7cc8d9838136fcd;

    if(!isarray(var_da1c9e11ca3bb6ed.var_f98e8fb2c3470ba1) || isDefined(function_f02c63b99c9614c9(var_da1c9e11ca3bb6ed.var_f98e8fb2c3470ba1, streakinfo.bundle.version))) {
      if(isfunction(var_da1c9e11ca3bb6ed.var_a2b544087983e9ad)) {
        pos = self[[var_da1c9e11ca3bb6ed.var_a2b544087983e9ad]](streakinfo.trace);
      }

      streakinfo.targetoverride = pos;
      streakinfo.var_c7cc8d9838136fcd = trace["entity"].var_c7cc8d9838136fcd;
      return pos;
    }
  }

  var_9685d0c2925f3b3a = function_a4a0660084b84def(pos);

  if(!var_9685d0c2925f3b3a) {
    return;
  }

  if(!tacpointexposedtosky(var_9685d0c2925f3b3a, 1)) {
    return;
  }

  var_728f6b38f7c14108 = getentitylessscriptablearray(%"sat_ascender_zipline_icon_dynamic_zm");
  valid_point = undefined;
  tacpoints = function_ed94bdbde6961d29(pos, streakinfo.bundle.var_4c13d9f1308e4274.searchradius, var_9685d0c2925f3b3a.navzoneindex, 0);
  tacpoints = sortbydistance(tacpoints, pos);

  foreach(tacpoint in tacpoints) {
    if(tacpointexposedtosky(tacpoint, 1) && trace::capsule_trace_passed(tacpoint.origin, tacpoint.origin, streakinfo.bundle.var_4c13d9f1308e4274.radius, streakinfo.bundle.var_4c13d9f1308e4274.height, undefined, undefined, streakinfo.bundle.var_4c13d9f1308e4274.contents) && zone_manager::function_65305a611c6226d9(tacpoint.origin) && !function_b21056d585c710d(var_728f6b38f7c14108, tacpoint.origin, streakinfo.bundle.var_4c13d9f1308e4274.radius * 1.25)) {
      valid_point = tacpoint;
      break;
    }
  }

  return valid_point;
}

function private function_b3545f2c9e01712e(streakinfo) {
  return true;
}

function private function_663c2762b5434bf0(streakinfo, switchresult) {
  if(switchresult) {
    if(streakinfo.var_41f8a434fae6074f) {
      thread function_7ad8afd2c6541af2();
      return;
    }

    waitframe();
  }
}

function private function_9e2aab35450c7d6f(streakinfo, firedweaponobj, firedprojectile) {
  streakinfo.tacpoint = function_1ae6a099f2c6772a(streakinfo);

  if(!isDefined(streakinfo.tacpoint)) {
    hud_message::showerrormessage(%"killstreaks/invalid_point", undefined, 1);
    return "continue";
  }

  if(!self[[streakinfo.bundle.callbacks["verify"]]](streakinfo)) {
    return "continue";
  }

  if(utility::issharedfuncdefined(#"hash_e4ced76518fe2970", #"hash_92958a874adb388f", 0)) {
    var_ec3446255a7e3fb3 = utility::callsharedfunc(#"hash_e4ced76518fe2970", #"hash_92958a874adb388f", streakinfo);

    if(var_ec3446255a7e3fb3) {
      hud_message::showerrormessage(var_ec3446255a7e3fb3, undefined, 1);
      return "continue";
    }
  }

  return "success";
}

function private function_7ad8afd2c6541af2() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  val::set(#"hash_e4ced76518fe2970", "weapon_switch");
  wait 0.75;
  val::reset(#"hash_e4ced76518fe2970", "weapon_switch");
  self notify(#"cancel_all_killstreak_deployments");
}

function function_3bfac9f065d7fbe8(player, ignoreents, contentoverride, var_2073f210b8fb10a3 = 20000) {
  starttrace = player getcamerathirdperson() ? player getcamerathirdpersonorigin() : player getvieworigin();
  endtrace = starttrace + anglesToForward(player getplayerangles()) * var_2073f210b8fb10a3;
  return trace::ray_trace(starttrace, endtrace, ignoreents, contentoverride);
}

function function_7e275c5f2fc68b6a(type) {
  return level.robot_controller[type].spawneditems.size + level.robot_controller[type].var_4f80058fe6be5b4f.size;
}

function function_4bcfc4ba304d5959(type) {
  return level.robot_controller[type].var_4f80058fe6be5b4f.size;
}

function private function_e10ea0589d57b570(key, var_d9a98ad3b14f016a, cooldown) {
  data = {
    #var_2cda4fec82ac854c: 0, #cooldown: cooldown, #var_d9a98ad3b14f016a: var_d9a98ad3b14f016a, #key: key
  };

  if(!isDefined(level.robot_controller["banters"])) {
    level.robot_controller["banters"] = [];
  }

  assert(!level.robot_controller["<dev string:x69>"][key], "<dev string:x71>" + key);
  level.robot_controller["banters"][key] = data;
}

function function_a06cc02c493cb1(key, player) {
  if(!isxhash(key)) {
    key = getxhash(key);
  }

  data = level.robot_controller["banters"][key];
  assert(data, "<dev string:x8c>" + key);

  if(!player || !isalive(player)) {
    return;
  }

  if(!player zm_vo::function_c8eac744bb525580()) {
    return;
  }

  cooldown = data.cooldown;

  if(utility::flag("solo_game")) {
    cooldown *= 2;
  }

  if(!utility::time_has_passed(data.var_2cda4fec82ac854c, cooldown)) {
    return;
  }

  data.var_2cda4fec82ac854c = gettime();
  player thread zm_vo::function_8c1a12974bd11f01(data.var_d9a98ad3b14f016a);
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:xaa>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc3>", "<dev string:xdc>", &function_fccb1593da54ed7b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfb>", "<dev string:x116>", &function_158bb790dd4e01d7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x136>", "<dev string:x153>", &function_c366a0b65cb82673);
  devgui::function_77df7fe7dd273e10();
}

function private function_fccb1593da54ed7b() {
  level.players[0] thread function_70a9084b76bcbaa2();
}

function private function_70a9084b76bcbaa2() {
  self endon(#"death_or_disconnect", #"weapon_change", #"hash_dbf5e49c24d7fdc8", #"last_stand_enter", #"hash_928f4ed67481ba87");
  streakinfo = killstreak_utility::createstreakinfo("<dev string:x175>", self);
  streakinfo.bundle = level.streakglobals.streakbundles["<dev string:x175>"];

  for(;;) {
    tacpoint = function_1ae6a099f2c6772a(streakinfo);

    if(tacpoint) {
      trace = trace::capsule_trace(tacpoint.groundpos, tacpoint.groundpos, streakinfo.bundle.var_4c13d9f1308e4274.radius, streakinfo.bundle.var_4c13d9f1308e4274.height, undefined, undefined, streakinfo.bundle.var_4c13d9f1308e4274.contents, 1);
      trace::draw_trace(trace, (0, 0, 0), 1, 1);
      debug::line(tacpoint.groundpos, tacpoint.groundpos + (0, 0, 1024), (1, 1, 0), level.framedurationseconds);
    }

    waitframe();
  }
}

function private function_158bb790dd4e01d7() {
  level thread function_8d68883a1ed51e9a();
}

function private function_8d68883a1ed51e9a() {
  if(utility::flag("<dev string:x180>")) {
    utility::flag_clear("<dev string:x180>");
    return;
  } else {
    utility::flag_set("<dev string:x180>");
  }

  level endon(#"hash_b5ebc8d62407f8db");
  player = level.players[0];
  streakinfo = killstreak_utility::createstreakinfo("<dev string:x19b>", player);

  while(true) {
    trace = function_3bfac9f065d7fbe8(player, undefined, undefined, streakinfo.bundle.var_4c13d9f1308e4274.contents);

    if(trace) {
      trace::draw_trace(trace, (1, 1, 1), 1, 1);
    }

    waitframe();
  }
}

function private function_c366a0b65cb82673() {
  level thread function_86d9b7ae5aa3b1e6();
}

function private function_86d9b7ae5aa3b1e6() {
  if(utility::flag("<dev string:x1ae>")) {
    utility::flag_clear("<dev string:x1ae>");
    return;
  } else {
    utility::flag_set("<dev string:x1ae>");
  }

  level endon(#"hash_622d11585d80e11f");
  player = level.players[0];
  streakinfo = killstreak_utility::createstreakinfo("<dev string:x1cb>", player);

  while(true) {
    trace = function_3bfac9f065d7fbe8(player, undefined, undefined, streakinfo.bundle.var_4c13d9f1308e4274.contents);

    if(isDefined(trace)) {
      trace::draw_trace(trace, (1, 1, 1), 1, 1);
    }

    waitframe();
  }
}

# /