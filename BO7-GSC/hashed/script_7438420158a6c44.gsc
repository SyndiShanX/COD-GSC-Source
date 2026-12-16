/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7438420158a6c44.gsc
*********************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scripted_widgets;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\weapons;

#namespace europa_remote_control;

function autoexec function_10205b1754d2678e() {
  utility::flag_wait("equipment_initialized");
  weapons::function_2cd25260a11d5e40("europa_remote_control", &function_8274f78221c9f47f);
  weapons::registerusedcallback("europa_remote_control", &function_6b0ec82345009bca);
  callback::add(#"hash_8e420a8ff3313166", &function_36d7c55c5da90ebd);
  callback::add(#"hash_ee2f644b37cbbb22", &function_361a430fe6f72ad);
  equipment_mp::function_2e4e9b7492b36578("equip_europa_remote_control");
  utility::registersharedfunc(#"crafting_table", #"hash_a55f67deb6de0476", &function_e093d4b4011b4deb);
  utility::registersharedfunc(#"europa", #"hash_c7ca27e86991f1a7", &function_9cfb2570d3ffbe03);
  utility::registersharedfunc(#"europa", #"hash_461d60a67b99be95", &function_3e92469a1fe78459);

  devgui_init();
}

function private function_36d7c55c5da90ebd(params) {
  owner = params.owner;

  if(isDefined(owner)) {
    owner function_9cfb2570d3ffbe03();
  }
}

function private function_361a430fe6f72ad(params) {
  owner = params.owner;

  if(isDefined(owner)) {
    owner function_3e92469a1fe78459();
  }
}

function private function_3e049f836185a4b7(itembundle, item, autouse, allowswap) {
  if(equipment_mp::hasequipment("equip_europa_remote_control")) {
    return 0;
  }

  if(level.var_3b3377d2d3978a1f) {
    return self[[level.var_3b3377d2d3978a1f]](itembundle, item, autouse, allowswap);
  }

  return 1;
}

function private function_1f1c593e5efd20a2(itembundle, item, autouse, allowswap) {
  if(equipment_mp::hasequipment("equip_europa_remote_control") && !itembundle.togroup == 0) {
    return 0;
  }

  if(level.var_3bcda43567ac2536) {
    return self[[level.var_3bcda43567ac2536]](itembundle, item, autouse, allowswap);
  }

  return 1;
}

function private function_9cfb2570d3ffbe03() {
  if(isDefined(self.var_54a35883a8a17d8c) || self.var_7c12ff1f16e900ce.europa.var_7dc6e957825d7b4f) {
    return;
  }

  level.var_3b3377d2d3978a1f = undefined;
  level.var_3bcda43567ac2536 = undefined;
  var_a94e36b8cd9ac8b8 = common_item::function_c6f3ef3dcb4c55c0("tactical", #"hash_9e49dfaa7c147654");
  var_4c2d4eb23a31322b = common_item::function_c6f3ef3dcb4c55c0("tactical", #"hash_81f5492dbb4688f");

  if(var_a94e36b8cd9ac8b8 && var_a94e36b8cd9ac8b8 != &function_3e049f836185a4b7) {
    level.var_3b3377d2d3978a1f = var_a94e36b8cd9ac8b8;
  }

  if(var_4c2d4eb23a31322b && var_4c2d4eb23a31322b != &function_1f1c593e5efd20a2) {
    level.var_3bcda43567ac2536 = var_4c2d4eb23a31322b;
  }

  common_item::function_84174b793b5fe9a7("tactical", #"hash_9e49dfaa7c147654", &function_3e049f836185a4b7);
  common_item::function_84174b793b5fe9a7("tactical", #"hash_81f5492dbb4688f", &function_1f1c593e5efd20a2);
  ref = equipment_mp::getcurrentequipment("secondary");
  currammo = equipment_mp::getequipmentammo(ref);
  self.var_54a35883a8a17d8c = spawnStruct();
  self.var_54a35883a8a17d8c.ref = ref;
  self.var_54a35883a8a17d8c.ammo = currammo;
  equipment_mp::takeequipment("secondary");
  equipment_mp::giveequipment("equip_europa_remote_control", "secondary");
  equipment_mp::setequipmentammo("equip_europa_remote_control", equipment_mp::getequipmentmaxammo("equip_europa_remote_control"));
  self setclientomnvar("ui_equipment_is_using_europa_remote_control", 1);

  if(!self.pers["europa_remote_tutorial_message"]) {
    thread show_hud_tutorial_message(&"shared_hintstrings/europa_remote", 3);
    self.pers["europa_remote_tutorial_message"] = 1;
  }
}

function show_hud_tutorial_message(tutorial_message_text, message_duration) {
  self notify(#"hash_9c33a27655c480b");
  self endon(#"hash_9c33a27655c480b");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!scripted_widgets::is_active("europa_remote_tutorial_message")) {
    scripted_widgets::create("europa_remote_tutorial_message", "scripted_widget_ww_tutorial_message_zm");
  }

  scripted_widgets::set_position("europa_remote_tutorial_message", 0, 0, 0, 0);
  scripted_widgets::function_f15c5dfb6c0f57c7("europa_remote_tutorial_message", "locstring_index", getlocstringindex(tutorial_message_text) ?? 0);
  scripted_widgets::set_state("europa_remote_tutorial_message", "Show");
  wait message_duration;

  if(!self) {
    return;
  }

  scripted_widgets::set_state("europa_remote_tutorial_message", "Hide");
  wait 1;

  if(self && scripted_widgets::is_active("europa_remote_tutorial_message")) {
    scripted_widgets::destroy("europa_remote_tutorial_message");
  }
}

function private function_3e92469a1fe78459() {
  if(!isDefined(self.var_54a35883a8a17d8c)) {
    return;
  }

  equipment_mp::takeequipment("secondary");
  common_item::function_84174b793b5fe9a7("tactical", #"hash_9e49dfaa7c147654", level.var_3b3377d2d3978a1f);
  common_item::function_84174b793b5fe9a7("tactical", #"hash_81f5492dbb4688f", level.var_3bcda43567ac2536);
  self setclientomnvar("ui_equipment_is_using_europa_remote_control", 0);

  if(self.var_54a35883a8a17d8c.ref) {
    equipment_mp::giveequipment(self.var_54a35883a8a17d8c.ref, "secondary");
    equipment_mp::setequipmentammo(self.var_54a35883a8a17d8c.ref, self.var_54a35883a8a17d8c.ammo);
  }

  level.var_3b3377d2d3978a1f = undefined;
  level.var_3bcda43567ac2536 = undefined;
  self.var_54a35883a8a17d8c = undefined;
  self notify(#"remote_control_taken");
}

function private function_e093d4b4011b4deb(ref) {
  return equipment_mp::hasequipment("equip_europa_remote_control");
}

function function_8274f78221c9f47f(params) {
  self notify(#"remote_control_pull_back");
  thread function_9ff28589749a708a(params.weaponobject);
  thread function_684b478ef4e49028();
}

function function_6b0ec82345009bca(grenade, objweapon) {
  if(isDefined(grenade)) {
    grenade delete();
  }

  goalpos = self.var_ed00a67f30ab2554;

  if(isDefined(goalpos) && function_98bf2d1e11b13b17()) {
    params = spawnStruct();
    params.owner = self;
    params.pos = goalpos;
    self.var_7c12ff1f16e900ce utility::callsharedfunc(#"europa", #"hash_5b8a88a5b8ddb5a8", params);
    self notify(#"remote_control_deployed");
    thread function_c6dcb2d75f710dbc(goalpos);
  }
}

function function_f30e7c9a5045db72() {
  if(isDefined(self.var_7c12ff1f16e900ce)) {
    var_719428848ab139e9 = anglesToForward(self getplayerangles());
    trace_start = self getcamerathirdperson() ? self getcamerathirdpersonorigin() : self getEye();
    traceresult = trace::ray_trace(trace_start, trace_start + var_719428848ab139e9 * 10000);

    if(isDefined(traceresult["position"]) && traceresult["fraction"] < 1) {
      pos = traceresult["position"];
      normal = traceresult["normal"];
      dot = vectordot(normal, (0, 0, 1));

      debug_draw = getdvarint(@ "hash_ed1de8aa54c606cb");

      if(debug_draw) {
        sphere(pos, 5, (1, 0, 0), 0, 1);
        line(pos, pos + traceresult["<dev string:x24>"] * 100, (1, 0, 0), 1, 0, 1);
      }

      if(function_98bf2d1e11b13b17() && function_803a09268502cd2b(pos) && dot > 0) {
        if(!self.var_7c12ff1f16e900ce utility::callsharedfunc(#"europa", #"hash_aee90f7f15948896", pos)) {
          return;
        }

        closestpos = getclosestpointonnavmesh(pos);

        if(distancesquared(pos, closestpos) < 10000) {
          pos = closestpos;

          if(debug_draw) {
            sphere(pos, 5, (0, 1, 0), 0, 1);
          }

          goalpos = drop_to_ground(pos);
          return goalpos;
        }
      }
    }
  }
}

function drop_to_ground(pos) {
  height_offset = (0, 0, 1);
  return utility::drop_to_ground(pos, 24, -300) + height_offset;
}

function function_803a09268502cd2b(goalpos) {
  return utility::callsharedfunc(#"europa", #"hash_100c40785c43cd05", goalpos);
}

function function_98bf2d1e11b13b17() {
  europa = self.var_7c12ff1f16e900ce;

  if(!europa) {
    return false;
  }

  if(utility::issharedfuncdefined(#"europa", #"hash_65ff4ac50413534")) {
    if(!europa utility::callsharedfunc(#"europa", #"hash_65ff4ac50413534")) {
      return false;
    }
  }

  return true;
}

function function_684b478ef4e49028() {
  self notify(#"hash_2f9c316522ecf78");
  self endon(#"hash_2f9c316522ecf78");
  level endon(#"game_ended");
  self endon(#"death");

  while(!self weaponswitchbuttonPressed()) {
    waitframe();
  }

  self notify(#"remote_control_not_in_hand");
}

function function_9ff28589749a708a(objweapon) {
  self notify(#"hash_bbab425db38eb93");
  self endon(#"hash_bbab425db38eb93");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"remote_control_deployed");
  self endon(#"remote_control_pull_back");
  self endon(#"remote_control_not_in_hand");
  var_c16e8946d253c0ce = undefined;
  self.var_ed00a67f30ab2554 = undefined;

  while(self isthrowinggrenade()) {
    goalpos = function_f30e7c9a5045db72();

    if(isDefined(goalpos)) {
      if(!isDefined(var_c16e8946d253c0ce)) {
        var_c16e8946d253c0ce = spawn("script_model", goalpos);
        var_c16e8946d253c0ce setModel("c_sat_gear_europa_remote_control");
        var_c16e8946d253c0ce setscriptablepartstate("play_fx", "green");
        thread function_a4861d4aa483d5bd(var_c16e8946d253c0ce);
      } else {
        var_c16e8946d253c0ce.origin = goalpos;
      }

      self.var_ed00a67f30ab2554 = goalpos;
    }

    waitframe();
  }

  self notify(#"remote_control_pull_back_canceled");
}

function function_a4861d4aa483d5bd(var_c16e8946d253c0ce) {
  var_c16e8946d253c0ce endon(#"death");
  utility::waittill_any_return("death_or_disconnect", "remote_control_taken", "remote_control_pull_back", "remote_control_deployed", "remote_control_pull_back_canceled", "remote_control_not_in_hand");

  if(var_c16e8946d253c0ce) {
    var_c16e8946d253c0ce delete();
  }
}

function function_c6dcb2d75f710dbc(goalpos) {
  var_7ab2089a696db6d2 = self.var_7c12ff1f16e900ce.europa.var_319ced939b95483d;
  var_a23c5ca5656f192c = spawn("script_model", goalpos);
  var_a23c5ca5656f192c setModel("c_sat_gear_europa_remote_control");
  var_a23c5ca5656f192c setscriptablepartstate("play_fx", "blue");
  notifications = ["death_or_disconnect", "remote_control_taken", "europa_remove_defend_mark_" + var_7ab2089a696db6d2];
  utility::waittill_any_in_array(notifications);
  var_a23c5ca5656f192c delete();
}

function function_12d5dcd0f2016a8e() {
  if(isDefined(level.player)) {
    return level.player;
  }

  foreach(player in level.players) {
    if(isalive(player)) {
      return player;
    }
  }

  return;
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x2b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x5d>", &function_15732d467b7b6ace);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x76>", "<dev string:x99>", &function_57f23679a8494261);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb4>", "<dev string:xd0>", &function_bdf752c3da2b0a07, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_15732d467b7b6ace() {
  if(isDefined(level.europa)) {
    player = function_12d5dcd0f2016a8e();
    player function_9cfb2570d3ffbe03();
  }
}

function function_57f23679a8494261() {
  if(isDefined(level.europa)) {
    player = function_12d5dcd0f2016a8e();
    player function_3e92469a1fe78459();
  }
}

function function_bdf752c3da2b0a07() {
  devgui::function_3f8a26ec96988e80("<dev string:xf0>", @ "hash_ed1de8aa54c606cb");
}

# /