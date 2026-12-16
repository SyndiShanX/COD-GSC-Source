/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cab104f5bd3bf3d.gsc
*********************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace hud_editor;

function autoexec init() {
  if(level.gamemodebundle.var_27ee0419996a1958) {
    callback::add(#"player_connect", &function_629bfbb59076ff42);
  }
}

function function_629bfbb59076ff42(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(isbot(self) && getdvarint(@ "hash_3e265dca96cd2809") == 1) {
    randomint = randomintrange(1, 6);
    self.hudeditor = self.hudeditor ?? spawnStruct();
    self.hudeditor.var_1662c0d795755d7d = randomint;
    self.hudeditor.var_f675f7d826052eb4 = -1;
    return;
  }

  if(!isbot(self)) {
    postfix = function_5f0f63a62605da4d();
    utility::function_e16c621f95fe3acf(&function_ff378b35d3454e85, ["appliedhudthemeindex" + postfix, "themeHueShift" + postfix]);
    function_ff378b35d3454e85();

    if(self) {
      function_13731cb7aad1e2ed();
    }
  }
}

function function_5f0f63a62605da4d() {
  postfix = "_mp";

  if(getdvarint(@ "hash_e55d131d448270b6", 0) == 1) {
    if(isbrgamemode()) {
      postfix = "_wz";
    } else if(game_utility::getgametype() == "ob") {
      postfix = "_ob";
    } else if(game_utility::function_6131f69cfe56ed90()) {
      postfix = "_zm";
    }
  }

  return postfix;
}

function function_ff378b35d3454e85() {
  if(!self || !isPlayer(self) || isbot(self)) {
    return;
  }

  postfix = function_5f0f63a62605da4d();

  if(!isDefined(self.hudeditor)) {
    self.hudeditor = {};
  }

  var_1662c0d795755d7d = utility::requestgamerprofile("appliedhudthemeindex" + postfix) ?? 0;

  if(!self) {
    return;
  }

  var_f675f7d826052eb4 = utility::requestgamerprofile("themeHueShift" + postfix) ?? -1;

  if(!self) {
    return;
  }

  self.hudeditor.var_1662c0d795755d7d = var_1662c0d795755d7d;
  self.hudeditor.var_f675f7d826052eb4 = var_f675f7d826052eb4;
}

function function_8618046cf533c449(spectatedplayer) {
  if(!self || isbot(self)) {
    return;
  }

  if(isDefined(spectatedplayer.hudeditor)) {
    var_1662c0d795755d7d = function_5cdebdd9e61b58f4(spectatedplayer.hudeditor.var_1662c0d795755d7d, 1, o "ui_spectating_hud_theme_index");
    var_f675f7d826052eb4 = function_5cdebdd9e61b58f4(spectatedplayer.hudeditor.var_f675f7d826052eb4, -1, o "ui_spectating_theme_hue_shift");
    self setclientomnvar(o "ui_spectating_hud_theme_index", var_1662c0d795755d7d, 1);
    self setclientomnvar(o "ui_spectating_theme_hue_shift", var_f675f7d826052eb4, 1);
    return;
  }

  self setclientomnvar(o "ui_spectating_hud_theme_index", 1);
  self setclientomnvar(o "ui_spectating_theme_hue_shift", -1);
}

function private function_5cdebdd9e61b58f4(value, defaultvalue, omnvarname) {
  range = getomnvarrange(omnvarname);

  if(!range || !value) {
    return defaultvalue;
  }

  if(value < range[0] || value > range[1]) {
    return defaultvalue;
  }

  return value;
}

function function_13731cb7aad1e2ed() {
  self notify(#"hash_49287a789cc2a1c9");
  self endon(#"hash_49287a789cc2a1c9");
  self endon(#"disconnect");

  while(self) {
    utility::waittill_any("joined_spectators", "spectating_cycle");
    waittillframeend();
    spectatedplayer = self getspectatingplayer();

    if(isDefined(spectatedplayer)) {
      if(!isbot(spectatedplayer)) {
        spectatedplayer function_ff378b35d3454e85();
      }

      if(self) {
        function_8618046cf533c449(spectatedplayer);
      }
    }
  }
}