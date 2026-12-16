/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\hud_util.gsc
**************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace hud_util;

function setparent(element) {
  if(self.parent == element) {
    return;
  }

  if(isDefined(self.parent)) {
    self.parent removechild(self);
  }

  self.parent = element;
  self.parent addchild(self);

  if(isDefined(self.point)) {
    setpoint(self.point, self.relativepoint, self.xoffset, self.yoffset);
    return;
  }

  setpoint("TOPLEFT");
}

function getparent() {
  return self.parent;
}

function removedestroyedchildren() {
  if(self.childchecktime == gettime()) {
    return;
  }

  self.childchecktime = gettime();
  newchildren = [];

  foreach(child in self.children) {
    if(!isDefined(child)) {
      continue;
    }

    child.index = newchildren.size;
    newchildren[newchildren.size] = child;
  }

  self.children = newchildren;
}

function addchild(element) {
  element.index = self.children.size;
  self.children[self.children.size] = element;
  removedestroyedchildren();
}

function removechild(element) {
  element.parent = undefined;

  if(self.children[self.children.size - 1] != element) {
    self.children[element.index] = self.children[self.children.size - 1];
    self.children[element.index].index = element.index;
  }

  self.children[self.children.size - 1] = undefined;
  element.index = undefined;
}

function setpoint(point, relativepoint, xoffset, yoffset, movetime = 0) {
  element = getparent();

  if(movetime) {
    self moveovertime(movetime);
  }

  if(!isDefined(xoffset)) {
    xoffset = 0;
  }

  self.xoffset = xoffset;

  if(!isDefined(yoffset)) {
    yoffset = 0;
  }

  self.yoffset = yoffset;
  self.point = point;
  self.alignx = "center";
  self.aligny = "middle";

  if(issubstr(point, "TOP")) {
    self.aligny = "top";
  }

  if(issubstr(point, "BOTTOM")) {
    self.aligny = "bottom";
  }

  if(issubstr(point, "LEFT")) {
    self.alignx = "left";
  }

  if(issubstr(point, "RIGHT")) {
    self.alignx = "right";
  }

  if(!isDefined(relativepoint)) {
    relativepoint = point;
  }

  self.relativepoint = relativepoint;
  relativex = "center_adjustable";
  relativey = "middle";

  if(issubstr(relativepoint, "TOP")) {
    relativey = "top_adjustable";
  }

  if(issubstr(relativepoint, "BOTTOM")) {
    relativey = "bottom_adjustable";
  }

  if(issubstr(relativepoint, "LEFT")) {
    relativex = "left_adjustable";
  }

  if(issubstr(relativepoint, "RIGHT")) {
    relativex = "right_adjustable";
  }

  if(element == level.uiparent) {
    self.horzalign = relativex;
    self.vertalign = relativey;
  } else {
    self.horzalign = element.horzalign;
    self.vertalign = element.vertalign;
  }

  if(script::strip_suffix(relativex, "_adjustable") == element.alignx) {
    offsetx = 0;
    xfactor = 0;
  } else if(relativex == "center" || element.alignx == "center") {
    offsetx = int(element.width / 2);

    if(relativex == "left_adjustable" || element.alignx == "right") {
      xfactor = -1;
    } else {
      xfactor = 1;
    }
  } else {
    offsetx = element.width;

    if(relativex == "left_adjustable") {
      xfactor = -1;
    } else {
      xfactor = 1;
    }
  }

  self.x = element.x + offsetx * xfactor;

  if(script::strip_suffix(relativey, "_adjustable") == element.aligny) {
    offsety = 0;
    yfactor = 0;
  } else if(relativey == "middle" || element.aligny == "middle") {
    offsety = int(element.height / 2);

    if(relativey == "top_adjustable" || element.aligny == "bottom") {
      yfactor = -1;
    } else {
      yfactor = 1;
    }
  } else {
    offsety = element.height;

    if(relativey == "top_adjustable") {
      yfactor = -1;
    } else {
      yfactor = 1;
    }
  }

  self.y = element.y + offsety * yfactor;
  self.x += self.xoffset;
  self.y += self.yoffset;

  switch (self.elemtype) {
    case #"hash_2125856c1b2381fa":
      setpointbar(point, relativepoint, xoffset, yoffset);
      break;
  }

  updatechildren();
}

function setpointbar(point, relativepoint, xoffset, yoffset) {
  self.bar.horzalign = self.horzalign;
  self.bar.vertalign = self.vertalign;
  self.bar.alignx = "left";
  self.bar.aligny = self.aligny;
  self.bar.y = self.y;

  if(self.alignx == "left") {
    self.bar.x = self.x;
  } else if(self.alignx == "right") {
    self.bar.x = self.x - self.width;
  } else {
    self.bar.x = self.x - int(self.width / 2);
  }

  if(self.aligny == "top") {
    self.bar.y = self.y;
  } else if(self.aligny == "bottom") {
    self.bar.y = self.y;
  }

  updatebar(self.bar.frac);
}

function updatebar(barfrac, rateofchange) {
  if(self.elemtype == "bar") {
    updatebarscale(barfrac, rateofchange);
  }
}

function updatebarscale(barfrac, rateofchange) {
  barwidth = int(self.width * barfrac + 0.5);

  if(!barwidth) {
    barwidth = 1;
  }

  self.bar.frac = barfrac;
  self.bar setshader(self.bar.shader, barwidth, self.height);
  assert(barwidth <= self.width, "<dev string:x24>" + barwidth + "<dev string:x3d>" + self.width + "<dev string:x42>" + barfrac);

  if(isDefined(rateofchange) && barwidth < self.width) {
    if(rateofchange > 0) {
      assert((1 - barfrac) / rateofchange > 0, "<dev string:x52>" + barfrac + "<dev string:x5c>" + rateofchange);
      self.bar scaleovertime((1 - barfrac) / rateofchange, self.width, self.height);
    } else if(rateofchange < 0) {
      assert(barfrac / -1 * rateofchange > 0, "<dev string:x52>" + barfrac + "<dev string:x5c>" + rateofchange);
      self.bar scaleovertime(barfrac / -1 * rateofchange, 1, self.height);
    }
  }

  self.bar.rateofchange = rateofchange;
  self.bar.lastupdatetime = gettime();
}

function createhudelem(label, value, point, relativepoint, xoffset, yoffset, color, team, fontscale = 1.5, player, alpha = 0) {
  if(isDefined(team)) {
    fontelem = newteamhudelem(team);
  } else if(isDefined(player)) {
    fontelem = newclienthudelem(player);
  } else {
    fontelem = newhudelem();
  }

  fontelem.elemtype = "font";
  fontelem.font = "default";
  fontelem.fontscale = fontscale;
  fontelem.basefontscale = fontscale;
  fontelem.x = 0;
  fontelem.y = 0;
  fontelem.width = 0;
  fontelem.height = int(level.fontheight * fontscale);
  fontelem.xoffset = 0;
  fontelem.yoffset = 0;
  fontelem.children = [];
  fontelem setparent(level.uiparent);
  fontelem.hidden = 0;
  fontelem.alpha = alpha;
  fontelem setpoint(point, relativepoint, xoffset, yoffset);

  if(isDefined(label)) {
    fontelem.label = label;
  }

  if(isDefined(value)) {
    fontelem setvalue(value);
  }

  if(isDefined(color)) {
    fontelem.color = color;
  }

  return fontelem;
}

function createfontstring(font, fontscale) {
  fontelem = newclienthudelem(self);
  fontelem.elemtype = "font";
  fontelem.font = font;
  fontelem.fontscale = fontscale;
  fontelem.basefontscale = fontscale;
  fontelem.x = 0;
  fontelem.y = 0;
  fontelem.width = 0;
  fontelem.height = int(level.fontheight * fontscale);
  fontelem.xoffset = 0;
  fontelem.yoffset = 0;
  fontelem.children = [];
  fontelem setparent(level.uiparent);
  fontelem.hidden = 0;
  return fontelem;
}

function createservertimer(font, fontscale, team) {
  if(isDefined(team)) {
    timerelem = newteamhudelem(team);
  } else {
    timerelem = newhudelem();
  }

  timerelem.elemtype = "timer";
  timerelem.font = font;
  timerelem.fontscale = fontscale;
  timerelem.basefontscale = fontscale;
  timerelem.x = 0;
  timerelem.y = 0;
  timerelem.width = 0;
  timerelem.height = int(level.fontheight * fontscale);
  timerelem.xoffset = 0;
  timerelem.yoffset = 0;
  timerelem.children = [];
  timerelem setparent(level.uiparent);
  timerelem.hidden = 0;
  return timerelem;
}

function createtimer(font, fontscale) {
  timerelem = newclienthudelem(self);
  timerelem.elemtype = "timer";
  timerelem.font = font;
  timerelem.fontscale = fontscale;
  timerelem.basefontscale = fontscale;
  timerelem.x = 0;
  timerelem.y = 0;
  timerelem.width = 0;
  timerelem.height = int(level.fontheight * fontscale);
  timerelem.xoffset = 0;
  timerelem.yoffset = 0;
  timerelem.children = [];
  timerelem setparent(level.uiparent);
  timerelem.hidden = 0;
  return timerelem;
}

function createicon(shader, width, height, team) {
  if(team) {
    iconelem = newteamhudelem(team);
  } else {
    iconelem = newclienthudelem(self);
  }

  iconelem.elemtype = "icon";
  iconelem.x = 0;
  iconelem.y = 0;
  iconelem.width = width;
  iconelem.height = height;
  iconelem.basewidth = iconelem.width;
  iconelem.baseheight = iconelem.height;
  iconelem.xoffset = 0;
  iconelem.yoffset = 0;
  iconelem.children = [];
  iconelem setparent(level.uiparent);
  iconelem.hidden = 0;

  if(isDefined(shader)) {
    iconelem setshader(shader, width, height);
    iconelem.shader = shader;
  }

  return iconelem;
}

function createbar(color, width, height, flashfrac, team) {
  if(isDefined(team)) {
    barelem = newteamhudelem(team);
    barelembg = newteamhudelem(team);
  } else if(isPlayer(self)) {
    barelem = newclienthudelem(self);
    barelembg = newclienthudelem(self);
  } else {
    barelem = newhudelem();
    barelembg = newhudelem();
  }

  barelem.x = 0;
  barelem.y = 0;
  barelem.frac = 0;
  barelem.color = color;
  barelem.sort = -2;
  barelem.shader = "progress_bar_fill";
  barelem setshader("progress_bar_fill", width, height);
  barelem.hidden = 0;
  barelem.archived = 0;

  if(isDefined(flashfrac)) {
    barelem.flashfrac = flashfrac;
  }

  barelembg.elemtype = "bar";
  barelembg.width = width;
  barelembg.height = height;
  barelembg.xoffset = 0;
  barelembg.yoffset = 0;
  barelembg.bar = barelem;
  barelembg.children = [];
  barelembg.sort = -3;
  barelembg.color = (0, 0, 0);
  barelembg.alpha = 0.5;
  barelembg setparent(level.uiparent);
  barelembg setshader("progress_bar_bg", width + 4, height + 4);
  barelembg.hidden = 0;
  barelembg.archived = 0;
  return barelembg;
}

function getcurrentfraction() {
  frac = self.bar.frac;

  if(isDefined(self.bar.rateofchange)) {
    frac += (gettime() - self.bar.lastupdatetime) * self.bar.rateofchange;

    if(frac > 1) {
      frac = 1;
    }

    if(frac < 0) {
      frac = 0;
    }
  }

  return frac;
}

function createprimaryprogressbar(xoffset, yoffset) {
  if(isagent(self)) {
    return;
  }

  if(!isDefined(xoffset)) {
    xoffset = 0;
  }

  if(!isDefined(yoffset)) {
    yoffset = -25;
  }

  if(self issplitscreenplayer()) {
    yoffset += 20;
  }

  bar = createbar((1, 1, 1), level.primaryprogressbarwidth, level.primaryprogressbarheight);
  bar setpoint("CENTER", undefined, level.primaryprogressbarx + xoffset, level.primaryprogressbary + yoffset);
  return bar;
}

function function_fd8fe77747c87e17(xoffset, yoffset, color) {
  if(isagent(self)) {
    return;
  }

  if(!isDefined(xoffset)) {
    xoffset = 0;
  }

  if(!isDefined(yoffset)) {
    yoffset = -25;
  }

  if(self issplitscreenplayer()) {
    yoffset += 20;
  }

  bar = createbar(color, level.primaryprogressbarwidth, level.primaryprogressbarheight);
  bar setpoint("CENTER", undefined, level.primaryprogressbarx + xoffset, level.primaryprogressbary + yoffset);
  return bar;
}

function function_7e77a5e8c4e9e222(xoffset, yoffset, var_f6cda3299eddb2e6, var_d6feefb043cdffd9) {
  if(isagent(self)) {
    return;
  }

  if(!isDefined(xoffset)) {
    xoffset = 0;
  }

  if(!isDefined(yoffset)) {
    yoffset = -25;
  }

  if(self issplitscreenplayer()) {
    yoffset += 20;
  }

  bar = createbar((1, 1, 1), var_f6cda3299eddb2e6, var_d6feefb043cdffd9);
  bar setpoint("CENTER", undefined, level.primaryprogressbarx + xoffset, level.primaryprogressbary + yoffset);
  return bar;
}

function createprimaryprogressbartext(xoffset, yoffset, fontsize, usefont) {
  if(isagent(self)) {
    return;
  }

  if(!isDefined(xoffset)) {
    xoffset = 0;
  }

  if(!isDefined(yoffset)) {
    yoffset = -25;
  }

  if(self issplitscreenplayer()) {
    yoffset += 20;
  }

  font_size = level.primaryprogressbarfontsize;
  font = "default";

  if(isDefined(fontsize)) {
    font_size = fontsize;
  }

  if(isDefined(usefont)) {
    font = usefont;
  }

  text = createfontstring(font, font_size);
  text setpoint("CENTER", undefined, level.primaryprogressbartextx + xoffset, level.primaryprogressbartexty + yoffset);
  text.sort = -1;
  return text;
}

function setflashfrac(flashfrac) {
  self.bar.flashfrac = flashfrac;
}

function hideelem() {
  if(!isDefined(self.hidden)) {
    self.hidden = 0;
  }

  if(self.hidden) {
    return;
  }

  self.hidden = 1;

  if(self.alpha != 0) {
    self.alpha = 0;
  }

  if(isDefined(self.elemtype) && (self.elemtype == "bar" || self.elemtype == "bar_shader")) {
    self.bar.hidden = 1;

    if(self.bar.alpha != 0) {
      self.bar.alpha = 0;
    }
  }
}

function showelem() {
  if(!self.hidden) {
    return;
  }

  self.hidden = 0;

  if(isDefined(self.elemtype) && (self.elemtype == "bar" || self.elemtype == "bar_shader")) {
    if(self.alpha != 0.5) {
      self.alpha = 0.5;
    }

    self.bar.hidden = 0;

    if(self.bar.alpha != 1) {
      self.bar.alpha = 1;
    }

    return;
  }

  if(self.alpha != 1) {
    self.alpha = 1;
  }
}

function flashthread() {
  self endon(#"death");

  if(!self.hidden) {
    self.alpha = 1;
  }

  while(true) {
    if(self.frac >= self.flashfrac) {
      if(!self.hidden) {
        self fadeovertime(0.3);
        self.alpha = 0.2;
        wait 0.35;
        self fadeovertime(0.3);
        self.alpha = 1;
      }

      wait 0.7;
      continue;
    }

    if(!self.hidden && self.alpha != 1) {
      self.alpha = 1;
    }

    wait 0.05;
  }
}

function destroyelem() {
  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.children)) {
    tempchildren = [];

    for(index = 0; index < self.children.size; index++) {
      if(isDefined(self.children[index])) {
        tempchildren[tempchildren.size] = self.children[index];
      }
    }

    for(index = 0; index < tempchildren.size; index++) {
      tempchildren[index] setparent(getparent());
    }
  }

  if(self.elemtype === "bar" || self.elemtype === "bar_shader") {
    if(isDefined(self.bar)) {
      self.bar destroy();
    }
  }

  self destroy();
}

function seticonshader(shader) {
  self setshader(shader, self.width, self.height);
  self.shader = shader;
}

function geticonshader(shader) {
  return self.shader;
}

function seticonsize(width, height) {
  assert(isDefined(self.shader));
  self setshader(self.shader, width, height);
}

function setwidth(width) {
  self.width = width;
}

function setheight(height) {
  self.height = height;
}

function setsize(width, height) {
  self.width = width;
  self.height = height;
}

function function_63de19fbe09512d7(scale) {
  self.fontscale = scale;
  self.basefontscale = scale;
  self.height = int(level.fontheight * scale);
}

function updatechildren() {
  for(index = 0; index < self.children.size; index++) {
    child = self.children[index];
    child setpoint(child.point, child.relativepoint, child.xoffset, child.yoffset);
  }
}

function transitionreset() {
  self.x = self.xoffset;
  self.y = self.yoffset;

  if(self.elemtype == "font") {
    self.fontscale = self.basefontscale;
    self.label = &"";
  } else if(self.elemtype == "icon") {
    self setshader(self.shader, self.width, self.height);
  }

  self.alpha = 0;
}

function transitionzoomin(duration) {
  switch (self.elemtype) {
    case #"hash_7d97db7c4e68ac02":
    case #"hash_fb98191526a6d8f0":
      self.fontscale = 6.3;
      self changefontscaleovertime(duration);
      self.fontscale = self.basefontscale;
      break;
    case #"hash_502e6f4e764c2750":
      self setshader(self.shader, self.width * 6, self.height * 6);
      self scaleovertime(duration, self.width, self.height);
      break;
  }
}

function transitionpulsefxin(intime, duration) {
  transtime = int(intime) * 1000;
  showtime = int(duration) * 1000;

  switch (self.elemtype) {
    case #"hash_7d97db7c4e68ac02":
    case #"hash_fb98191526a6d8f0":
      self setpulsefx(transtime + 250, showtime + transtime, transtime + 250);
      break;
    default:
      break;
  }
}

function transitionslidein(duration, direction = "left") {
  switch (direction) {
    case #"hash_c9b3133a17a3b2d0":
      self.x += 1000;
      break;
    case #"hash_96815ce4f2a3dbc5":
      self.x -= 1000;
      break;
    case #"hash_fa3db8f6bd73eb80":
      self.y -= 1000;
      break;
    case #"hash_f91b350a054b6175":
      self.y += 1000;
      break;
  }

  self moveovertime(duration);
  self.x = self.xoffset;
  self.y = self.yoffset;
}

function transitionslideout(duration, direction = "left") {
  gotox = self.xoffset;
  gotoy = self.yoffset;

  switch (direction) {
    case #"hash_c9b3133a17a3b2d0":
      gotox += 1000;
      break;
    case #"hash_96815ce4f2a3dbc5":
      gotox -= 1000;
      break;
    case #"hash_fa3db8f6bd73eb80":
      gotoy -= 1000;
      break;
    case #"hash_f91b350a054b6175":
      gotoy += 1000;
      break;
  }

  self.alpha = 1;
  self moveovertime(duration);
  self.x = gotox;
  self.y = gotoy;
}

function transitionzoomout(duration) {
  switch (self.elemtype) {
    case #"hash_7d97db7c4e68ac02":
    case #"hash_fb98191526a6d8f0":
      self changefontscaleovertime(duration);
      self.fontscale = 6.3;
    case #"hash_502e6f4e764c2750":
      self scaleovertime(duration, self.width * 6, self.height * 6);
      break;
  }
}

function transitionfadein(duration) {
  self fadeovertime(duration);

  if(isDefined(self.maxalpha)) {
    self.alpha = self.maxalpha;
    return;
  }

  self.alpha = 1;
}

function transitionfadeout(duration) {
  self fadeovertime(duration);
  self.alpha = 0;
}

function function_d69ae82e9a4716aa(player, var_e7a126b60b754684, var_f527f3ec01a3df6c, var_e20ad3346f3833bd, var_10eac31328d17260) {
  assert(isPlayer(player) && isDefined(self) && isDefined(var_e7a126b60b754684) && isDefined(var_f527f3ec01a3df6c) && isDefined(var_e20ad3346f3833bd));
  result = "";
  var_cfc6a81dd55e119d = 0;

  if(var_e7a126b60b754684) {
    self.alpha = 0;
    transitionfadein(var_e7a126b60b754684);
    result = player utility::waittill_any_timeout(var_e7a126b60b754684, "death_or_disconnect");
    var_cfc6a81dd55e119d = result != "timeout";
  }

  if(var_f527f3ec01a3df6c && !var_cfc6a81dd55e119d) {
    result = player utility::waittill_any_timeout(var_f527f3ec01a3df6c, "death_or_disconnect");
    var_cfc6a81dd55e119d = result != "timeout";
  }

  if(var_e20ad3346f3833bd && !var_cfc6a81dd55e119d) {
    transitionfadeout(var_e20ad3346f3833bd);
    self.alpha = 0;
    result = player utility::waittill_any_timeout(var_e20ad3346f3833bd, "death_or_disconnect");
    var_cfc6a81dd55e119d = result != "timeout";
  }

  if(var_10eac31328d17260) {
    destroyelem();
  }

  return !var_cfc6a81dd55e119d;
}

function function_cd054751d2d5b5c5(shader = "white") {
  var_3711ae4f6887d358 = newclienthudelem(self);
  var_3711ae4f6887d358.x = 0;
  var_3711ae4f6887d358.y = 0;
  var_3711ae4f6887d358.alignx = "left";
  var_3711ae4f6887d358.aligny = "top";
  var_3711ae4f6887d358.sort = 1;
  var_3711ae4f6887d358.horzalign = "fullscreen";
  var_3711ae4f6887d358.vertalign = "fullscreen";
  var_3711ae4f6887d358.foreground = 1;
  var_3711ae4f6887d358 setshader(shader, 640, 480);
  return var_3711ae4f6887d358;
}

function function_fc45922cb446818a(msg) {
  self iprintln(msg);
}

function teamplayercardsplash(splash, owner, team, optionalnumber, var_13fc249ff229eeb) {
  if(!canshowsplash(splash)) {
    return;
  }

  var_13fc249ff229eeb = istrue(var_13fc249ff229eeb);

  if(game_utility::islargebrmap()) {
    friendlyplayers = teams::function_d032b36d01bbbab3(owner.team, owner.sessionsquadid);

    if(isDefined(friendlyplayers)) {
      foreach(player in friendlyplayers) {
        if(!isDefined(player) || !player::isreallyalive(player) || namespace_9d8e359c3b1041e5::isplayeringulagsharedfunc()) {
          continue;
        }

        if(var_13fc249ff229eeb && isPlayer(owner) && player == owner) {
          continue;
        }

        player thread hud_message::showsplash(splash, optionalnumber, owner);
      }
    }

    return;
  }

  var_fab64ccfab4ae403 = game_utility_mp::function_4b15b7eb1dc364e7(owner.team);

  foreach(player in var_fab64ccfab4ae403) {
    if(player iscodcaster()) {
      spectatingplayer = player getspectatingplayer();

      if(isDefined(spectatingplayer) && isDefined(team) && spectatingplayer.team != team) {
        continue;
      }
    } else {
      if(!isPlayer(player)) {
        continue;
      }

      if(isDefined(team) && player.team != team) {
        continue;
      }

      if(var_13fc249ff229eeb && isPlayer(owner) && player == owner) {
        continue;
      }
    }

    player thread hud_message::showsplash(splash, optionalnumber, owner);
  }
}

function function_ddf9cb7f151d8d96(owner, ownersplash, friendlysplash, enemysplash, var_13fc249ff229eeb, var_f89e3dd128718f39, var_db7bc0c2a6467656, var_db88dec2a654ccd5) {
  if(canshowsplash(ownersplash) && !var_13fc249ff229eeb) {
    owner thread hud_message::showsplash(ownersplash, var_f89e3dd128718f39, owner);
  }

  level thread hud_message::notifyteam(friendlysplash, enemysplash, owner.team, [owner], var_db7bc0c2a6467656, var_db88dec2a654ccd5, owner);
}

function iskillstreakcalloutsplash(splash) {
  calloutsplash = 0;

  if(issubstr(splash, "used_")) {
    strtokarray = strtok(splash, "_");
    killstreakref = undefined;

    foreach(tok in strtokarray) {
      if(tok == "used") {
        continue;
      }

      if(!isDefined(killstreakref)) {
        killstreakref = tok;
        continue;
      }

      killstreakref = killstreakref + "_" + tok;
    }

    if(isDefined(killstreakref) && isDefined(level.streakglobals.streakbundles[killstreakref])) {
      calloutsplash = 1;
    }
  }

  return calloutsplash;
}

function iseventcalloutsplash(splash) {
  return !isxhash(splash) && issubstr(splash, "callout_");
}

function getbaseeventcalloutsplash(splash) {
  basesplash = undefined;
  var_49d7e8c46da559f8 = strtok(splash, "_");

  foreach(tok in var_49d7e8c46da559f8) {
    if(tok == "callout") {
      continue;
    }

    if(!isDefined(basesplash)) {
      basesplash = tok;
      continue;
    }

    basesplash = basesplash + "_" + tok;
  }

  return basesplash;
}

function canshowsplash(splash) {
  if(level.var_90854497526d85e2 || game_utility::function_d3f8957534dc62af()) {
    return 0;
  }

  if(!isDefined(splash) || splash == "") {
    return 0;
  }

  var_bd69e68bc78877c5 = 1;

  if(isbrgamemode()) {
    if(iseventcalloutsplash(splash)) {
      basesplash = getbaseeventcalloutsplash(splash);

      if(isDefined(basesplash)) {
        switch (basesplash) {
          case #"hash_37c71ce8ac0e2195":
          case #"hash_44f3835e85deb518":
          case #"hash_55016d1c29bc8e41":
          case #"hash_734f5ecda7227872":
          case #"hash_7e105520842ac343":
          case #"hash_912fa2cd3f4a5914":
          case #"hash_cf771f343d6b37bb":
          case #"hash_dfba1b37885d879e":
            var_bd69e68bc78877c5 = 0;
            break;
        }
      }
    }
  } else {
    switch (game_utility::getgametype()) {
      case #"hash_ca6516c10db2c95":
      case #"hash_7f9c384a34cc392f":
      case #"hash_8f01ce022684fbc8":
        if(iskillstreakcalloutsplash(splash)) {
          var_bd69e68bc78877c5 = 0;
        } else if(iseventcalloutsplash(splash)) {
          basesplash = getbaseeventcalloutsplash(splash);

          switch (basesplash) {
            case #"hash_37c71ce8ac0e2195":
            case #"hash_44f3835e85deb518":
            case #"hash_55016d1c29bc8e41":
            case #"hash_734f5ecda7227872":
            case #"hash_7e105520842ac343":
            case #"hash_912fa2cd3f4a5914":
            case #"hash_cf771f343d6b37bb":
            case #"hash_dfba1b37885d879e":
              var_bd69e68bc78877c5 = 0;
              break;
          }
        }

        break;
    }
  }

  return var_bd69e68bc78877c5;
}

function showsplashtoall(splashname, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride) {
  foreach(player in level.players) {
    player hud_message::showsplash(splashname, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride);
  }
}

function function_587cacc589583dd8(splashname, origin, distance, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride) {
  playersinrange = getplayersinradius(origin, distance);

  foreach(player in playersinrange) {
    player hud_message::showsplash(splashname, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride);
  }
}

function showsplashtoteam(team, splashname, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride) {
  foreach(player in level.teamdata[team]["players"]) {
    player hud_message::showsplash(splashname, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride);
  }
}

function showsplashtoallexceptteam(team, splashname, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride) {
  foreach(player in level.players) {
    if(isDefined(player) && player.team != team) {
      player hud_message::showsplash(splashname, optionalnumber, playerforplayercard, altdisplayindex, var_4dd30bf63f0b5e8b, splashlistoverride);
    }
  }
}