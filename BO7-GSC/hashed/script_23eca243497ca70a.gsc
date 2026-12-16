/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23eca243497ca70a.gsc
**********************************************/

#using script_4a7080e904a6380e;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using script_4c9bd9a3bf3f8cf7;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using script_72af5a878a9d3397;
#using scripts\common\utility;
#using scripts\mp\bots\bots;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\laststand;
#using scripts\mp\meatshield;
#using scripts\mp\playerlogic;

#namespace namespace_59bf6e78257626f7;

function initialize() {
  profilestart();
  level.var_8678bd2c494e7c76 = getdvarint(@ "hash_2ea0ae6aac97cb62", 0);

  if(level.var_8678bd2c494e7c76) {
    level.var_9d90f0aef70465c8 = [];

    var_fc4893776bdf16ca = spawn("<dev string:x24>", function_dec4df972796c177());
    var_fc4893776bdf16ca setModel("<dev string:x31>");
  }

  profilestop();
}

function isenabled() {
  profilestart();
  profilestop();
  return level.var_8678bd2c494e7c76;
}

function function_8bdda6f455e12bfd() {
  profilestart();
  profilestop();
  return level.var_9d90f0aef70465c8;
}

function activate(botinfoarray, botcallback, var_84f55f032a811f8f) {
  if(!isenabled()) {
    assertmsg("<dev string:x45>");
    return;
  }

  readybots = [];

  foreach(botprofile in botinfoarray) {
    botentity = botprofile.botentity;

    if(!botentity) {
      super_bot::function_cb27523a07bf9c83(2, botprofile, "recycle_manager::activate", "Failed to get bot entity from UI bot profile", "");
      continue;
    }

    if(!bots_gametype_super_shared::isvalidplayer(botentity)) {
      super_bot::function_cb27523a07bf9c83(2, botentity, "recycle_manager::activate", "Unexpected DEAD bot for UI bot activation", "");
      continue;
    }

    activateinternal(botentity, botprofile, botcallback);
    readybots[readybots.size] = botentity;
    pendingbots = function_8bdda6f455e12bfd();
    pendingbots[pendingbots.size] = botentity;
  }

  if(isDefined(var_84f55f032a811f8f)) {
    level notify(var_84f55f032a811f8f);
  }

  return readybots;
}

function private activateinternal(bot, botprofile, botcallback) {
  bot function_34958e8fb9d58687(1);
  bot function_6ca60b30bfd8702f(1);
  ui_bot::spawnuibotlogic(bot, botprofile);

  if(isDefined(botcallback)) {
    bot[[botcallback]]();
  }

  if(isDefined(level.var_71ba41c0c502d09c)) {
    bot thread[[level.var_71ba41c0c502d09c]]();
  }

  function_cc9e7b048233b869(bot);
  bot bots::bot_player_spawned();
}

function recycle(statusto, statusfrom) {
  if(!isenabled()) {
    assertmsg("<dev string:x7f>");
    return false;
  }

  if(!recycleinternal()) {
    return false;
  }

  namespace_ddca46d216b096e2::function_4833f43f9011ad9f(statusto, statusfrom);
  self notify(#"recycled_to_uibot");
  return true;
}

function private recycleinternal() {
  if(!isalive(self)) {
    playerlogic::spawnplayer();

    if(!bots_gametype_super_shared::isvalidplayer(self)) {
      super_bot::function_cb27523a07bf9c83(2, self, "recycle_manager::recycleinternal", "Failed to recycle bot due to spawn failure", "");
      return false;
    }

    if(self.br_iseliminated) {
      br_utility::unmarkplayeraseliminated(self, "Respawn for recycle to UI bot");
    }
  }

  function_5e66221c75f4be4b();
  function_7d60fba70d78203f();
  function_6ca60b30bfd8702f(0);
  function_34958e8fb9d58687(0);
  function_1cd0c630dff60bea();
  return true;
}

function private function_5e66221c75f4be4b() {
  profilestart();

  if(player::isinlaststand(self)) {
    thread laststand::exit("last_stand_exit_bot_recycled", self);
  }

  if(self isonladder()) {
    self clearladderstate();
  }

  if(self ishanging()) {
    self clearhanging();
  }

  if(self isragdoll()) {
    self stopliveragdoll();
  }

  meatshield::function_db06fbfec0ffa2eb();
  self.var_ee4e521e94b41b6a = undefined;
  br_infils_util::endprematchskydiving();
  profilestop();
}

function private function_7d60fba70d78203f() {
  profilestart();
  self._blackboard.var_2f096baf7ddd5b30 = 0;
  profilestop();
}

function private function_6ca60b30bfd8702f(enabled) {
  profilestart();
  self botsetflag("disable_all_ai", !enabled);

  if(enabled) {
    bots::function_abd267784d89d474();
  } else {
    bots::function_2bc9768ae531395e();
  }

  profilestop();
}

function private function_34958e8fb9d58687(enabled) {
  self notify(#"hash_4c652185ce612d24");
  self endon(#"hash_4c652185ce612d24");
  profilestart();

  if(enabled) {
    self playershow();
  } else {
    childthread function_bd7f36c044a6bce7();
  }

  self setsolid(enabled);
  self.plotarmor = !enabled;
  self.plotarmortriggerhurt = !enabled;
  player::function_e4f77222086e66b(!enabled);
  profilestop();
}

function private function_bd7f36c044a6bce7() {
  self endon(#"death_or_disconnect");
  self playerhide();
  wait 2;
  self playerhide();
}

function private function_1cd0c630dff60bea() {
  profilestart();

  if(!bots_gametype_super_shared::isvalidplayer(self)) {
    profilestop();
    return;
  }

  var_e15ca741a0856d0e = function_dec4df972796c177();

  if(var_e15ca741a0856d0e) {
    self setOrigin(var_e15ca741a0856d0e);
  }

  profilestop();
}

function private function_dec4df972796c177() {
  profilestart();
  profilestop();
  return level.uibotmanager.var_7dc27bc9fa62c763;
}

function function_82a8830ca0d038c(bot) {
  profilestart();
  profilestop();
  return bot.var_f8cc0b5f224e4952;
}

function private function_cc9e7b048233b869(bot) {
  profilestart();
  bot.var_f8cc0b5f224e4952 = 1;
  bot thread function_ea3ddedf4e36be46();
  profilestop();
}

function private function_ea3ddedf4e36be46() {
  self notify(#"hash_341ff48f88debd2c");
  self endon(#"hash_341ff48f88debd2c");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::waittill_any("death", "recycled_to_uibot");
  self.var_f8cc0b5f224e4952 = undefined;
}