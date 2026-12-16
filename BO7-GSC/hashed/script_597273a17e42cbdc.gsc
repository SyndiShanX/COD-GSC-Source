/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_597273a17e42cbdc.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\weapon;

#namespace focus;

function init() {
  callback::add(#"player_spawned", &onplayerspawned);

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      player thread onplayerspawned();
    }
  }
}

function onplayerspawned(params) {
  self.var_4ca78b28997c5a78 = 0;
  self.var_c06462955efc0a91 = -99999;
  self.var_1395863480400423 = -99999;

  if(level.gamemodebundle.var_86a77e21b7811845 == #"disabled") {
    self setclientomnvar("ui_hide_focus_hide", 1);
    return;
  }

  if(level.gamemodebundle.var_86a77e21b7811845 == #"dynamic") {
    thread function_f516f14a40f561b8();
  }
}

function private event_handler[event_2805f0483f252c54] function_2805f0483f252c54() {
  if(self isholdingbreath()) {
    function_cc42a3e8c0416402();
    return;
  }

  function_64e28a4f24c7800a();
}

function function_cc42a3e8c0416402() {
  if(!self.var_4ca78b28997c5a78) {
    thread watchfordeath();
    thread watchforfire();
    var_43ca78b5a58bea42 = !level.wpinprogress;

    if(var_43ca78b5a58bea42) {
      focusvision();
    }

    self.var_4ca78b28997c5a78 = 1;
    self playlocalsound("plr_focusmode_in");
    self playlocalsound("plr_focusmode_hold");
  }
}

function function_64e28a4f24c7800a() {
  if(self.var_4ca78b28997c5a78) {
    self notify(#"hash_825847bbe62d8e34");
    self.var_c06462955efc0a91 = gettime();
    self.var_4ca78b28997c5a78 = 0;
    self playlocalsound("plr_focusmode_out");

    if(isDefined(level.gamemodebundle.var_75bde52f0b8e7d0e)) {
      pbgpostfxbundleend(self, level.gamemodebundle.var_75bde52f0b8e7d0e);
    }
  }
}

function watchforfire() {
  self notify(#"hash_af11f32f8f4cf5f3");
  self endon(#"hash_af11f32f8f4cf5f3");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"weapon_fired");
    currtime = gettime();

    if(function_5f61a257be5ed024(currtime)) {
      self.var_1395863480400423 = currtime;
      continue;
    }

    return;
  }
}

function function_5f61a257be5ed024(currtime) {
  return currtime - self.var_c06462955efc0a91 < 50;
}

function watchfordeath() {
  self notify(#"hash_1b19879ecf454284");
  self endon(#"hash_1b19879ecf454284");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_825847bbe62d8e34");
  self waittill(#"death");
  self.var_4ca78b28997c5a78 = 0;
}

function private function_5a20a9b7cae18ee9() {
  weapontype = weapon::getweaponclasstoken(self.currentweapon.basename);

  switch (weapontype) {
    case #"hash_fa0ed9f6bd4f4e9a":
    case #"hash_fa18d2f6bd57925a":
    case #"hash_fa21c4f6bd5e3815":
    case #"hash_fa27b9f6bd62a3f2":
    case #"hash_fa4dbdf6bd80bf52":
    case #"hash_fa50b4f6bd82efbe":
    case #"hash_fa50b6f6bd82f2e4":
    case #"hash_fa50b9f6bd82f79d":
      return 1;
    default:
      return 0;
  }
}

function private focusvision() {
  if(isDefined(level.gamemodebundle.var_75bde52f0b8e7d0e)) {
    pbgpostfxbundlestart(self, level.gamemodebundle.var_75bde52f0b8e7d0e);
  }
}

function private function_f516f14a40f561b8() {
  self notify(#"hash_6dd91500a77ee47");
  self endon(#"hash_6dd91500a77ee47");
  self endon(#"death_or_disconnect");
}