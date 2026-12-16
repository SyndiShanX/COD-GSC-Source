/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\createfx.gsc
**************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\createfx;
#using scripts\common\fx;
#using scripts\common\utility;

#namespace createfx;

function createfx() {
  level.func_position_player = &utility::empty_init_func;
  level.func_position_player_get = &func_position_player_get;
  level.func_loopfxthread = &fx::loopfxthread;
  level.func_oneshotfxthread = &fx::oneshotfxthread;
  level.func_create_loopsound = &fx::create_loopsound;
  level.func_updatefx = &restart_fx_looper;
  level.func_process_fx_rotater = &process_fx_rotater;
  level.func_player_speed = &func_player_speed;
  level.mp_createfx = 1;
  level.callbackstartgametype = &utility::empty_init_func;
  level.callbackplayeractive = &utility::empty_init_func;
  level.callbackplayerconnect = &utility::empty_init_func;
  level.callbackplayerdisconnect = &utility::empty_init_func;
  level.callbackplayerdamage = &utility::empty_init_func;
  level.callbackplayerkilled = &utility::empty_init_func;
  level.callbackplayerlaststand = &utility::empty_init_func;
  level.callbackplayerconnect = &callback_playerconnect;
  level.callbackplayermigrated = &utility::empty_init_func;
  level.var_4524771918fe585f = &utility::empty_init_func;
  level.var_880cfcfec57ca836 = &utility::empty_init_func;
  level.var_16eab40d8f2ae445 = &utility::empty_init_func;
  thread reflectionprobe_hide_hp();
  thread reflectionprobe_hide_front();
  thread func_get_level_fx();
  createfx_common();
  level waittill(#"eternity");
}

function func_position_player_get(lastplayerorigin) {
  return level.player.origin;
}

function callback_playerconnect() {
  self waittill(#"begin");

  if(!isDefined(level.player)) {
    spawnpoints = getEntArray("mp_global_intermission", #classname);
    self spawn(spawnpoints[0].origin, spawnpoints[0].angles);
    player::updatesessionstate("playing", "");
    self.maxhealth = 10000000;
    self.health = 10000000;
    level.player = self;
    thread createfxlogic();
    return;
  }

  kick(self getentitynumber());
}

function func_player_speed() {
  scale = level._createfx.player_speed / 190;
  level.player setmovespeedscale(scale);
  setDvar(@ "g_speed", level._createfx.player_speed);
}

function reflectionprobe_hide_hp() {
  neutralpoint = getEntArray("<dev string:x24>", #targetname);
  enemypoint = getEntArray("<dev string:x3a>", #targetname);
  friendpoint = getEntArray("<dev string:x56>", #targetname);
  contestpoint = getEntArray("<dev string:x73>", #targetname);

  foreach(zone in neutralpoint) {
    zone hide();
  }

  foreach(zone in enemypoint) {
    zone hide();
  }

  foreach(zone in friendpoint) {
    zone hide();
  }

  foreach(zone in contestpoint) {
    zone hide();
  }
}

function reflectionprobe_hide_front() {
  var_310aa830d16e0b8d = getEnt("<dev string:x91>", #targetname);

  if(isDefined(var_310aa830d16e0b8d)) {
    var_310aa830d16e0b8d hide();
  }

  var_310aa530d16e04f4 = getEnt("<dev string:xb1>", #targetname);

  if(isDefined(var_310aa530d16e04f4)) {
    var_310aa530d16e04f4 hide();
  }

  var_310aa330d16e008e = getEnt("<dev string:xd0>", #targetname);

  if(isDefined(var_310aa330d16e008e)) {
    var_310aa330d16e008e hide();
  }

  var_316f8630d1dca218 = getEnt("<dev string:xf1>", #targetname);

  if(isDefined(var_316f8630d1dca218)) {
    var_316f8630d1dca218 hide();
  }

  var_316f8930d1dca8b1 = getEnt("<dev string:x10f>", #targetname);

  if(isDefined(var_316f8930d1dca8b1)) {
    var_316f8930d1dca8b1 hide();
  }

  var_316f8b30d1dcad17 = getEnt("<dev string:x12c>", #targetname);

  if(isDefined(var_316f8b30d1dcad17)) {
    var_316f8b30d1dcad17 hide();
  }
}