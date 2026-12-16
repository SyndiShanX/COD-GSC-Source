/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2171dafc57184eb7.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace operative;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_170395bfa77c95f0);
}

function function_170395bfa77c95f0(params) {
  bundle = level.perkbundles["specialty_operative"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_operative", &setoperative, &unsetoperative, ["specialty_sixth_sense", "specialty_nodeathicon", "specialty_silentkill"]);
  }
}

function setoperative() {
  self.var_e3b3191ad394eb0d = &function_4ad95061f1e97681;

  if(!self.spawninginprogress) {
    return;
  }

  bundle = self.var_9842326056fd7207 ?? level.perkbundles["specialty_operative"];

  if(bundle.var_21d58f249be8cb70) {
    return;
  }

  if(!isDefined(self.var_67976ffe7c8ef90b)) {
    self.var_67976ffe7c8ef90b = 0;
    return;
  }

  if(self.var_67976ffe7c8ef90b) {
    return;
  }

  thread function_fb7a67dca23944ef();
  self notify(#"hash_a95723d07c3da916");

  if(self.gettingloadout) {
    self endon(#"hash_a95723d07c3da916");
    self endon(#"death_or_disconnect");
    self waittill(#"giveloadout");
  }

  setoperativeoutlines();
  var_2c124e2ccc1e8842 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];

  if(isDefined(var_2c124e2ccc1e8842)) {
    self[[var_2c124e2ccc1e8842]](bundle, %"hash_229e9f030260552d");
  }

  buffduration = bundle.var_ceaad80aac12f9e3 ?? 0;
  function_b0064754af8ab8e7(buffduration);
}

function private function_fb7a67dca23944ef() {
  self notify(#"hash_f1c4aee6498ae6d2");
  self endon(#"hash_f1c4aee6498ae6d2");
  self endon(#"disconnect");
  self waittill(#"death");
  self.var_67976ffe7c8ef90b = 0;
}

function setoperativeoutlines() {
  self.var_67976ffe7c8ef90b = 1;

  if(!isDefined(self.operativeoutlineids)) {
    self.operativeoutlineids = [];
  }

  var_6865fca5966be685 = level.sharedfuncs[#"player"][#"isenemy"];

  if(!isDefined(var_6865fca5966be685)) {
    return;
  }

  var_3e58eb1d414b2ec3 = level.sharedfuncs[#"outline"][#"outlineenableforplayer"];

  if(!isDefined(var_3e58eb1d414b2ec3)) {
    return;
  }

  self function_cae29f205142cbb();

  foreach(enemy in level.players) {
    if(!isPlayer(enemy)) {
      continue;
    }

    if(!self[[var_6865fca5966be685]](enemy)) {
      continue;
    }

    self.operativeoutlineids[enemy getentitynumber()] = [[var_3e58eb1d414b2ec3]](enemy, self, "operative_perk", "level_script");
  }
}

function function_b0064754af8ab8e7(delaytime) {
  if(!isarray(self.operativeoutlineids)) {
    return;
  }

  if(delaytime) {
    self endon(#"hash_a95723d07c3da916");
    self endon(#"death_or_disconnect");
    wait delaytime;
  }

  var_6865fca5966be685 = level.sharedfuncs[#"player"][#"isenemy"];

  if(!isDefined(var_6865fca5966be685)) {
    return;
  }

  var_9ad5823aef10d35a = level.sharedfuncs[#"outline"][#"outlinedisable"];

  if(!isDefined(var_9ad5823aef10d35a)) {
    return;
  }

  foreach(enemy in level.players) {
    if(!isPlayer(enemy)) {
      continue;
    }

    if(!self[[var_6865fca5966be685]](enemy)) {
      continue;
    }

    enemyentnum = enemy getentitynumber();

    if(!isDefined(self.operativeoutlineids[enemyentnum])) {
      continue;
    }

    [[var_9ad5823aef10d35a]](self.operativeoutlineids[enemyentnum], enemy);
  }
}

function unsetoperative() {
  function_b0064754af8ab8e7(0);
  var_73f2be6e9a6bb5db = level.sharedfuncs[#"perk"][#"setperkbuffactive"];

  if(isDefined(var_73f2be6e9a6bb5db)) {
    bundle = level.perkbundles["specialty_operative"];
    self[[var_73f2be6e9a6bb5db]](bundle, %"hash_31735a8f602d9c32", 0);
  }

  self.var_e3b3191ad394eb0d = undefined;
}

function private function_4ad95061f1e97681() {
  var_7e23a6ccf4cd709 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];

  if(isDefined(var_7e23a6ccf4cd709)) {
    bundle = level.perkbundles["specialty_operative"];
    self[[var_7e23a6ccf4cd709]](bundle, %"hash_3a2eafa27caa2162");
  }
}