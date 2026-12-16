/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\hud_util.gsc
***************************************/

#namespace hud_util;

function create_client_overlay(shader_name, start_alpha, player) {
  if(isDefined(player)) {
    overlay = newclienthudelem(player);
  } else {
    overlay = newhudelem();
  }

  overlay.x = 0;
  overlay.y = 0;
  overlay setshader(shader_name, 640, 480);
  overlay.alignx = "left";
  overlay.aligny = "top";
  overlay.sort = 1;
  overlay.horzalign = "fullscreen";
  overlay.vertalign = "fullscreen";
  overlay.alpha = start_alpha;
  overlay.foreground = 1;

  if(player.var_ef54b223f43655d) {
    overlay.scramblerdisabled = 1;
  }

  return overlay;
}

function function_a7b5c7ac6074b623(custom_name, shader_name, tint_color) {
  assert(isPlayer(self), "<dev string:x24>");

  if(!isDefined(self.overlay)) {
    self.overlay = [];
  }

  if(!isDefined(self.overlay[custom_name])) {
    self.overlay[custom_name] = create_client_overlay(shader_name, 0, self);
    self.overlay[custom_name].sort = 0;
    self.overlay[custom_name].foreground = 1;
  }

  self.overlay[custom_name].color = tint_color;
}

function function_e71c430005379a39(custom_name) {
  assert(isPlayer(self), "<dev string:x5b>");

  if(self.overlay && self.overlay[custom_name]) {
    self.overlay[custom_name] destroy();
    self.overlay[custom_name] = undefined;
  }
}

function fade_in(time, shader, targetalpha = 0) {
  if(level.missionfailed) {
    return;
  }

  if(!isDefined(time)) {
    time = 0.3;
  }

  overlay = get_optional_overlay(shader);

  if(!overlay) {
    return;
  }

  if(time > 0) {
    overlay fadeovertime(time);
  }

  overlay.alpha = targetalpha;

  if(time > 0) {
    wait time;
  }
}

function get_optional_overlay(shader = "black") {
  return get_overlay(shader);
}

function fade_out(time = 0.3, shader, targetalpha = 1) {
  overlay = get_optional_overlay(shader);

  if(!overlay) {
    return;
  }

  if(time > 0) {
    overlay fadeovertime(time);
  }

  overlay.alpha = targetalpha;

  if(time > 0) {
    wait time;
  }
}

function get_overlay(shader) {
  if(isPlayer(self)) {
    guy = self;
  } else {
    guy = level.player;
  }

  if(!guy) {
    return;
  }

  if(!isDefined(guy.overlay)) {
    guy.overlay = [];
  }

  if(!isDefined(guy.overlay[shader])) {
    guy.overlay[shader] = create_client_overlay(shader, 0, guy);
  }

  guy.overlay[shader].sort = 0;
  guy.overlay[shader].foreground = 1;
  return guy.overlay[shader];
}

function function_be7e0db0a4ea532(disablescrambler) {
  if(isPlayer(self)) {
    guy = self;
  } else {
    guy = level.player;
  }

  if(!guy) {
    return;
  }

  guy.var_ef54b223f43655d = disablescrambler ?? 1;
}