/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30fcac5a4265cc8c.gsc
**********************************************/

#using scripts\mp\zm\zm_player.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_message;

#namespace namespace_d294cd38aa9d5113;

function private autoexec __init__system__() {
  system::register(#"hash_f4fc20fc4b998900", undefined, undefined, &init);
}

function init() {
  level callback::add(#"on_ai_killed", &function_700076fbcf0ce6de);
  level callback::add(#"hash_57a74c8771bf7e7", &function_e27a6b17b6e8e763);
  utility::registersharedfunc(#"hash_f4fc20fc4b998900", #"hash_5124b093c21cfb81", &function_596f84457d061cb8);
}

function function_596f84457d061cb8() {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"quit_afk");
  self.var_bfa8f8754293e4e4 = 0;
  thread function_523fce5ce5ad1d69();

  while(true) {
    wait 1;

    if(function_e27a6b17b6e8e763()) {
      continue;
    } else {
      self.var_bfa8f8754293e4e4++;
    }

    iprintlnbold(self.name + "<dev string:x24>" + self.var_bfa8f8754293e4e4 + "<dev string:x34>");

    var_b413c58f18506d6c = getdvarfloat(@ "hash_981c3a80d1b38618", 135);
    var_c4c151ea3191ab6e = getdvarfloat(@ "hash_9b021a914d34e114", 750);
    var_abdd0f7620bd9b46 = getdvarfloat(@ "hash_4eeeea0f0f54b8c7", 60);
    var_60085a92aaf76d1d = getdvarfloat(@ "hash_ecbfaa1eb7fc1336", 180);
    var_57101dc0e2ff9e26 = self.var_bfa8f8754293e4e4;

    if(self issplitscreenplayer()) {
      var_1f0d6d55fe7c62ec = self getothersplitscreenplayer();
      var_a2941534a1b2d61f = var_1f0d6d55fe7c62ec.var_bfa8f8754293e4e4 ?? 0;
      var_57101dc0e2ff9e26 = min(var_57101dc0e2ff9e26, var_a2941534a1b2d61f);
    }

    if(!self.var_e9aae5c3052b7ddc && var_57101dc0e2ff9e26 > var_b413c58f18506d6c) {
      self.var_e9aae5c3052b7ddc = 1;
      self setclientomnvar("ui_afk_warning", 1);
    }

    if(self.var_bfa8f8754293e4e4 > var_60085a92aaf76d1d) {
      var_3dbb192a7d6a1736 = 0;

      if(level.players.size > 1 && self.var_bfa8f8754293e4e4 < var_c4c151ea3191ab6e) {
        foreach(player in level.players) {
          if(!isDefined(player.var_bfa8f8754293e4e4) || player.var_bfa8f8754293e4e4 < var_60085a92aaf76d1d) {
            var_3dbb192a7d6a1736 = 1;
            break;
          }
        }
      }

      if(self issplitscreenplayer()) {
        var_1f0d6d55fe7c62ec = self getothersplitscreenplayer();
        var_ff84830c52ba7f9e = (var_1f0d6d55fe7c62ec.var_bfa8f8754293e4e4 ?? 0) > var_60085a92aaf76d1d;

        if(!var_ff84830c52ba7f9e) {
          var_3dbb192a7d6a1736 = 1;
        }
      }

      if(var_3dbb192a7d6a1736) {
        continue;
      }

      thread function_34130406909ae325();
      return;
    }

    if(self.var_bfa8f8754293e4e4 > var_abdd0f7620bd9b46) {
      self.timeplayed["total"]--;

      if(!self.var_4b1dab79c77526cc) {
        self.var_4b1dab79c77526cc = 1;
      }
    }
  }
}

function private function_34130406909ae325() {
  self endon(#"disconnect");
  self setclientdvar(@ "ui_opensummary", 1);
  self setclientomnvar("post_game_state", 5);
  thread hud_message::teamoutcomenotify(self.team, 0, game["end_reason"]["inactive"]);
  wait 5;

  if(isDefined(self)) {
    function_fdd9a71f819fd6d6(self);
    kick(self getentitynumber(), &"exe/playerkicked_inactive");
  }
}

function function_e27a6b17b6e8e763(params) {
  if(!isPlayer(self)) {
    return true;
  }

  if(!utility::flag("begin_round_logic") && level.gametypebundle.zmroundbased) {
    return true;
  }

  if(self isplayingxcam() || utility::ent_flag("scene_active")) {
    return true;
  }

  if(self.inlaststand) {
    if(level.var_3acde862d09b75da) {
      utility::callsharedfunc(#"player", #"playerhasmoved");
    }

    return true;
  }

  if(utility::isusingremote()) {
    if(level.var_32b698a4c113bd8) {
      utility::callsharedfunc(#"player", #"playerhasmoved");
    }

    return true;
  }

  if(val::get("ignore_afk")) {
    return true;
  }

  if(!isalive(self) || self.sessionstate == "spectator") {
    return true;
  }

  return false;
}

function function_700076fbcf0ce6de(params) {
  if(isPlayer(params.eattacker)) {
    if(!params.eattacker.var_c535e46596d008da) {
      params.eattacker.var_c535e46596d008da = 1;
      params.eattacker thread function_3831c5c0ccbe13be();
    }

    params.eattacker.var_952d105ca1c0d4fe = 0;
    params.eattacker notify(#"quit_afk");
  }
}

function function_3831c5c0ccbe13be() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");
  wait 60;
  self.var_c535e46596d008da = 0;
}

function function_523fce5ce5ad1d69() {
  self endon(#"disconnect");
  utility::waittill_any("death", "quit_afk");
  self.var_4b1dab79c77526cc = undefined;
  self.var_bfa8f8754293e4e4 = undefined;

  if(self.var_e9aae5c3052b7ddc) {
    self.var_e9aae5c3052b7ddc = 0;
    self setclientomnvar("ui_afk_warning", 0);
  }

  if(self issplitscreenplayer()) {
    var_1f0d6d55fe7c62ec = self getothersplitscreenplayer();

    if(var_1f0d6d55fe7c62ec.var_e9aae5c3052b7ddc) {
      var_1f0d6d55fe7c62ec.var_e9aae5c3052b7ddc = 0;
      var_1f0d6d55fe7c62ec setclientomnvar("ui_afk_warning", 0);
    }
  }
}

function private function_fdd9a71f819fd6d6(player) {
  if(getdvarint(@ "hash_ea3a7654c4104f28", 1) <= 0) {
    return;
  }

  namespace_af5a2e4a7277c1d::function_9ccfbe4c13cff176(player);
}