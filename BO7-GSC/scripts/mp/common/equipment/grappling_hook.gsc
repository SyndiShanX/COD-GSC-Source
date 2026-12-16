/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\grappling_hook.gsc
**********************************************************/

#using scripts\mp\player\grapple.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\weapons;

#namespace grappling_hook;

function private autoexec __init__system__() {
  system::register(#"grappling_hook", undefined, undefined, &post_main);
}

function function_51f847aef825ec26(player, var_38f466878a864e6c = 0) {
  player enableoffhandweapons();
  var_42a54b8aa93d2410 = isDefined(equipment_mp::function_c90a9aa89b223dd7("equip_super_grappling_hook"));

  if(!var_42a54b8aa93d2410 || var_38f466878a864e6c) {
    player equipment_mp::giveequipment("equip_grappling_hook", "secondary");
    return;
  }

  player equipment_mp::giveequipment("equip_super_grappling_hook", "secondary");
}

function private post_main() {
  level thread init();
}

function private init() {
  level endon(#"game_ended");
  utility::flag_wait("equipment_initialized");
  function_4d9edfb729a16450();
  initdvars();
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_e7d8089975495767: 1, #equipref: "equip_grappling_hook"});
}

function private initdvars() {
  grapple::initdvars();
  setdvarifuninitialized(@ "hash_c8993df24f5490ce", 0);
  setdvarifuninitialized(@ "hash_8d156bc52d0f088d", 0);

  setdvarifuninitialized(@ "hash_acaa593f7d0b2a55", 0);
  setdvarifuninitialized(@ "hash_96a8c0d3ea934dad", 0);
  setdvarifuninitialized(@ "hash_2cce55fbf8cd7329", -1);
  setdvarifuninitialized(@ "hash_f4591caca6bccf4a", -1);

  thread function_a84d545359bbfe6a();
}

function private function_4d9edfb729a16450() {
  weapons::registerusedcallback("grappling_hook", &ongrenadeused);
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook", "onFired", &function_a92bfec42428dd70);
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook", "onGive", &function_7a5b1311066d3641);
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook", "onTake", &function_df33581394706eaf);
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook", "onDestroyedByTrophy", &function_7188af2d1400239a);
  weapons::function_2cd25260a11d5e40(#"grappling_hook", &onpullback);
}

function private ongrenadeused(grenade) {}

function function_7a5b1311066d3641(equipmentref, equipmentslot, variantid, attachments) {
  function_4357d25251e6a973(equipmentref, equipmentslot);
  grapple::function_a0d6ef86f55e7cfd(self);
  thread function_cd0a45c4e563fa58(equipmentref);
  var_c53db1378fd55a3b = function_6c01510e681b2a28(self.suit);

  if(var_c53db1378fd55a3b.var_e7bed54fa32a7253 && !getdvarint(@ "hash_371bc8480233f85a", 0)) {
    thread function_6b078206f618be9();
  }
}

function private function_4357d25251e6a973(equipmentref, equipmentslot) {
  bundle = equipment_mp::function_c90a9aa89b223dd7(equipmentref);

  if(bundle.issuper) {
    return;
  }

  if(equipmentslot != "secondary") {
    return;
  }

  if(!bundle.var_ff969a74ed1aaeba || level.var_83d8ad2846573fbf) {
    return;
  }

  if(self.pers["rechargeEquipment"][equipmentslot].ref == equipmentref) {
    return;
  }

  equipment_mp::function_8d73970836673a75(bundle.var_af22ec8b7c14505e, 0.5, equipmentref);
}

function function_df33581394706eaf(equipmentref, equipmentslot) {
  self notify(#"hash_b1f7b82eb6338ecf");

  if(getdvarint(@ "hash_a67140b00fbc002f", 1)) {
    grapple::function_a94e14b573700765(self);
  }

  grapple::function_555d55bf2fb00f5f(self);
}

function function_a92bfec42428dd70(ref, slot, objweapon) {
  bundle = equipment_mp::function_c90a9aa89b223dd7(ref);

  if(!bundle.issuper) {
    grapple::function_17da84fdf0008ba6(self, &function_e17dc08128380813, &function_44acf016f264110c, &function_f5003f9cde4967d5);
  }
}

function function_7188af2d1400239a() {
  trophytarget = self;

  if(isDefined(trophytarget.owner)) {
    trophytarget.owner cancelgrapple();
  }

  trophytarget delete();
}

function private function_e17dc08128380813() {
  ref = equipment_mp::getcurrentequipment("secondary");
  equipment_mp::incrementequipmentammo(ref);
}

function private function_44acf016f264110c() {
  callback::callback("on_grapple_pulling_start");
}

function private function_f5003f9cde4967d5() {
  callback::callback("on_grapple_pulling_end");
}

function private function_6b078206f618be9() {
  self notify(#"hash_848cf758ab1f4a7b");
  self endon(#"hash_848cf758ab1f4a7b");
  self endon(#"disconnect");
  self endon(#"hash_b1f7b82eb6338ecf");
  self endon(#"grapple_cleanup");

  while(true) {
    self waittill(#"grapple_retrieve", var_3f7afde4091f440, var_2854b8eb37b8a008, hit_position, var_6f4ddbbdcff3de01);
    params = {
      #speed: var_6f4ddbbdcff3de01, #position: hit_position, #scriptable: var_2854b8eb37b8a008, #entity: var_3f7afde4091f440
    };
    callback::callback(#"hash_db23ebf23acc8885", params);
  }
}

function private function_cd0a45c4e563fa58(equipmentref) {
  self endon(#"hash_b1f7b82eb6338ecf");

  while(true) {
    if(!isPlayer(self)) {
      return;
    }

    equipment = equipment_mp::getcurrentequipment("secondary");
    var_fca8aeec87057825 = equipment == equipmentref;

    if(!var_fca8aeec87057825 || !isPlayer(self) || !isalive(self)) {
      grapple::function_555d55bf2fb00f5f(self);
      return;
    }

    wait 0.5;
  }
}

function private function_a84d545359bbfe6a() {
  level endon(#"game_ended");

  childthread function_c5f40ed2583b1289();
  childthread function_e9fc16eeb3f30499();
  childthread function_de44f37e4cae3af6();
  childthread function_9a8016c63ca5b33d();

  while(true) {
    var_6368312c93c2f79f = getdvarint(@ "hash_c8993df24f5490ce", 0);
    var_110771562af297d9 = getdvarint(@ "hash_8d156bc52d0f088d", 0);

    if(var_6368312c93c2f79f || var_110771562af297d9) {
      while(!isPlayer(level.players[0])) {
        waitframe();
      }

      foreach(player in level.players) {
        function_51f847aef825ec26(player, var_110771562af297d9);
      }

      setDvar(@ "hash_c8993df24f5490ce", 0);
      setDvar(@ "hash_8d156bc52d0f088d", 0);
    }

    waitframe();
  }
}

function private onpullback(params) {
  var_627fb43f841ec021 = utility::callsharedfunc(#"map", #"hash_b4fafa9d5f310a7e", self);

  if(var_627fb43f841ec021) {
    weapons::denyusage();
  }
}

function private function_161d80db408ba7c4(delay, str) {
  wait delay;
  iprintln(str);
}

function private function_aaef5a9455c183da(var_ede8c944c503bac7, value, var_f3d5affa317e42b6) {
  var_3b56b031499356fc = 0;

  foreach(cmd in var_ede8c944c503bac7) {
    _cmd = cmd + "<dev string:x24>" + value + "<dev string:x26>";
    adddebugcommand(_cmd);

    if(var_f3d5affa317e42b6) {
      thread function_161d80db408ba7c4(var_3b56b031499356fc, _cmd);
      var_3b56b031499356fc += 0.4;
    }
  }
}

function private function_c5f40ed2583b1289() {
  while(true) {
    var_d136f8938704395d = getdvarint(@ "hash_acaa593f7d0b2a55", 0);

    if(var_d136f8938704395d) {
      setDvar(@ "hash_acaa593f7d0b2a55", 0);
      function_aaef5a9455c183da(["<dev string:x28>", "<dev string:x2c>"], "<dev string:x35>", 1);
      function_aaef5a9455c183da(["<dev string:x36>", "<dev string:x4e>"], "<dev string:x65>", 1);

      if(var_d136f8938704395d < 2) {
        function_aaef5a9455c183da(["<dev string:x67>"], "<dev string:x65>", 1);
      }
    }

    waitframe();
  }
}

function private function_9a8016c63ca5b33d() {
  prevvalue = -1;

  while(true) {
    newvalue = getdvarfloat(@ "hash_f4591caca6bccf4a", -1);

    if(prevvalue != newvalue && newvalue > 0) {
      function_aaef5a9455c183da(["<dev string:x79>"], "<dev string:x65>", 1);
      function_aaef5a9455c183da(["<dev string:xb0>"], string(newvalue), 1);
    }

    prevvalue = newvalue;
    waitframe();
  }
}

function private function_de44f37e4cae3af6() {
  prevvalue = -1;

  while(true) {
    newvalue = getdvarfloat(@ "hash_2cce55fbf8cd7329", -1);

    if(prevvalue == newvalue) {
      waitframe();
      continue;
    }

    if(newvalue < 0) {
      function_aaef5a9455c183da(["<dev string:xe6>", "<dev string:x10c>"], "<dev string:x12a>", 0);
    } else {
      function_aaef5a9455c183da(["<dev string:xe6>", "<dev string:x10c>"], "<dev string:x65>", 1);
      function_aaef5a9455c183da(["<dev string:x12c>", "<dev string:x14e>"], string(newvalue), 1);
    }

    prevvalue = newvalue;
    waitframe();
  }
}

function private function_e9fc16eeb3f30499() {
  while(true) {
    while(!isPlayer(level.players[0])) {
      waitframe();
    }

    while(!getdvarint(@ "hash_96a8c0d3ea934dad", 0)) {
      waitframe();
    }

    var_6bfabd34bf453cec = ["<dev string:x67>", "<dev string:x170>", "<dev string:x19d>", "<dev string:x1c6>", "<dev string:x1f6>"];
    var_14bce4187c7dde1f = ["<dev string:x222>", "<dev string:x24e>", "<dev string:x27d>", "<dev string:x2ac>", "<dev string:x2db>", "<dev string:x30d>", "<dev string:x336>", "<dev string:x368>", "<dev string:x394>", "<dev string:x3c6>", "<dev string:x3f0>", "<dev string:x41d>", "<dev string:x447>", "<dev string:x47a>", "<dev string:x4a9>", "<dev string:x4d7>", "<dev string:x508>", "<dev string:x534>", "<dev string:x562>", "<dev string:x58e>", "<dev string:x5be>", "<dev string:x5e8>", "<dev string:x616>", "<dev string:x646>"];
    function_aaef5a9455c183da(var_6bfabd34bf453cec, "<dev string:x65>", 1);
    function_aaef5a9455c183da(var_14bce4187c7dde1f, "<dev string:x12a>", 0);
    function_aaef5a9455c183da(["<dev string:x67d>"], "<dev string:x69d>", 1);

    while(getdvarint(@ "hash_96a8c0d3ea934dad", 0)) {
      waitframe();
    }

    function_aaef5a9455c183da(["<dev string:x67d>"], "<dev string:x12a>", 1);
    waitframe();
  }
}

# /