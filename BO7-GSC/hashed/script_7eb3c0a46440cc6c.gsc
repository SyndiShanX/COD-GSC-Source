/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7eb3c0a46440cc6c.gsc
**********************************************/

#using scripts\mp\hud_util;

#namespace ob_story_mission_dev;

function autoexec init() {
  setdvarifuninitialized(@ "hash_98e62272ddc4c0", 1);
}

function private event_handler[event_4ee01738f93edab1] function_1b8cb0cca6f600d8(info) {
  if(level.var_b82767ad46340a9f) {
    level function_1e23e1e24afa9161(info);
  }
}

function private function_817c24c6721f2313(font, fontscale, var_68d8f323dc3568fc) {
  if(!isDefined(font)) {
    font = "<dev string:x24>";
  }

  if(!isDefined(fontscale)) {
    fontscale = 1;
  }

  if(!isDefined(var_68d8f323dc3568fc)) {
    var_68d8f323dc3568fc = undefined;
  }

  hudelem = undefined;

  if(isPlayer(var_68d8f323dc3568fc)) {
    hudelem = newclienthudelem(var_68d8f323dc3568fc);
  } else {
    hudelem = newhudelem();
  }

  hudelem.elemtype = "<dev string:x2c>";
  hudelem.font = font;
  hudelem.fontscale = fontscale;
  hudelem.basefontscale = fontscale;
  hudelem.x = 0;
  hudelem.y = 0;
  hudelem.width = 0;
  hudelem.height = int(level.fontheight * fontscale);
  hudelem.xoffset = 0;
  hudelem.yoffset = 0;
  hudelem.children = [];
  hudelem hud_util::setparent(level.uiparent);
  hudelem.hidden = 0;
  return hudelem;
}

function function_4e8cfeac80565812() {
  self notify(#"hash_7fa7eeb2cc741984");
  self endon(#"hash_7fa7eeb2cc741984");
  level.var_b82767ad46340a9f = {};
  level.var_b82767ad46340a9f.failures = [];

  while(true) {
    waitframe();
    removetime = gettime() - 30000;
    level.var_b82767ad46340a9f.count = getaicount();

    foreach(time, failure in level.var_b82767ad46340a9f.failures) {
      if(time < removetime) {
        level.var_b82767ad46340a9f.failures[time] = undefined;
      }
    }

    foreach(player in level.players) {
      player function_76e6ec5c75f85de7();
    }
  }
}

function private function_1e23e1e24afa9161(info) {
  level.var_b82767ad46340a9f.failures[gettime()] = info;
}

function private function_76e6ec5c75f85de7() {
  assert(isPlayer(self));

  if(!isDefined(self.var_b82767ad46340a9f)) {
    self.var_b82767ad46340a9f = function_817c24c6721f2313(undefined, undefined, self);
  }

  if(!isDefined(self.var_b82767ad46340a9f)) {
    return;
  }

  self.var_b82767ad46340a9f.y = 120;
  self.var_42940755ff7eb4ad = int(max(level.var_b82767ad46340a9f.count, self.var_42940755ff7eb4ad ?? 0));
  visible = getdvarint(@ "hash_98e62272ddc4c0", 0) != 0 && getdvarint(@ "hash_2f6380dc3031a0fc", 0) == 0;

  if(!visible) {
    self.var_b82767ad46340a9f setdevtext("<dev string:x31>");
    self.var_42940755ff7eb4ad = undefined;
    self.var_deef50808debfa10 = undefined;
    return;
  }

  if(visible && gettime() > (self.var_deef50808debfa10 ?? 0)) {
    limit = getmaxagents();
    text = "<dev string:x31>";
    color = (1, 1, 1);
    text = text + "<dev string:x32>" + self.var_42940755ff7eb4ad + "<dev string:x3e>" + limit + "<dev string:x42>";

    if(level.var_b82767ad46340a9f.count >= limit) {
      color = (1, 1, 0);
    }

    if(level.var_b82767ad46340a9f.failures.size > 0) {
      text = text + "<dev string:x44>" + level.var_b82767ad46340a9f.failures.size;
      color = (1, 0, 0);
    }

    self.var_b82767ad46340a9f.color = color;
    self.var_b82767ad46340a9f setdevtext(text);
    self.var_42940755ff7eb4ad = undefined;
    self.var_deef50808debfa10 = gettime() + 1000;
  }
}

# /