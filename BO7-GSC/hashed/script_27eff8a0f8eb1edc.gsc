/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27eff8a0f8eb1edc.gsc
**********************************************/

#using script_5fead3bc6567669a;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\equipment;

#namespace namespace_4f8d53c8388ec613;

function init() {
  level.var_ad9026a8009e6ed6 = getdvarint(@ "hash_6e83119daaf2da12", 1);

  if(level.var_ad9026a8009e6ed6) {
    level.var_b2fd9620014e6ca2 = throttle::throttle_initialize_gate("hmh_bot_teleport_prediction", 3);
  }
}

function onspawnplayer() {
  if(level.var_ad9026a8009e6ed6 && isbot(self)) {
    thread function_303035bfd287d16();

    thread function_e3888c45b1bfe557();
  }
}

function private function_303035bfd287d16() {
  self notify(#"hash_6ad741522eaa140e");
  self endon(#"hash_6ad741522eaa140e");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.var_4f327cb5e0bc352f = squared(getdvarfloat(@ "hash_5a273ab891ca72a5", 50));
  self.var_16e25ae8fafa9edd = 0;

  while(true) {
    wait 1;
    currenttime = gettime();

    if(currenttime < self.var_16e25ae8fafa9edd) {
      continue;
    }

    var_3bee1189f2defb9c = equipment_mp::getcurrentequipment("secondary");

    if((var_3bee1189f2defb9c == "equip_super_mega_jump" || var_3bee1189f2defb9c == "equip_super_teleport") && equipment_mp::getequipmentammo(var_3bee1189f2defb9c) > 0 && (self.scriptenemy || self.enemy)) {
      if(var_3bee1189f2defb9c == "equip_super_mega_jump" && !function_71ca709b574403e0()) {
        continue;
      }

      if(var_3bee1189f2defb9c == "equip_super_teleport" && !function_9c64415543cd6e17()) {
        continue;
      }

      if(var_3bee1189f2defb9c == "equip_super_mega_jump") {
        thread function_ae9a642462ec412b();
      }

      self botpressbutton("tactical");

      if(var_3bee1189f2defb9c == "equip_super_teleport") {
        mindelay = 2;
        maxdelay = 5;
      } else {
        mindelay = 5;
        maxdelay = 10;
      }

      self.var_16e25ae8fafa9edd = currenttime + utility::function_4b74c15943231980(randomfloatrange(mindelay, maxdelay));
    }
  }
}

function private function_71ca709b574403e0() {
  return lengthsquared(self getvelocity()) > self.var_4f327cb5e0bc352f;
}

function private function_ae9a642462ec412b() {
  self notify(#"hash_18c01281e9ec7e06");
  self endon(#"hash_18c01281e9ec7e06");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_ed8a4d10547d554a = getdvarfloat(@ "hash_b88533a1c528c3be", 6);
  var_6a5b27f1a19806c2 = self function_aaad5ae04c1e5224("enable_deploy_parachute");
  self botsetflag("enable_deploy_parachute", 0);
  utility::waittill_notify_or_timeout("superJump_end", var_ed8a4d10547d554a);
  self botsetflag("enable_deploy_parachute", var_6a5b27f1a19806c2);
}

function private function_9c64415543cd6e17() {
  originalangles = self.angles;

  for(attempt = 0; attempt < 6; attempt++) {
    throttle::function_793863e476bf1524(level.var_b2fd9620014e6ca2);
    var_6d9b51aeaa93b17f = function_1a09905b139b2eb6(originalangles);
    self setplayerangles(var_6d9b51aeaa93b17f);
    var_483bcacc1b629852 = teleport::function_bc9af6778b159eb();

    if(var_483bcacc1b629852 && function_93a45cfd694e565a(var_483bcacc1b629852)) {
      return true;
    }
  }

  self setplayerangles(originalangles);
  return false;
}

function private function_1a09905b139b2eb6(angles) {
  yawoffset = randomintrange(-60, 61);
  pitchoffset = randomintrange(-10, 11);
  var_55d24c5acb570422 = clamp(angles[0] + pitchoffset, -85, 85);
  var_9c3e5f01815e7a47 = angles[1] + yawoffset;

  if(var_9c3e5f01815e7a47 < 0) {
    var_9c3e5f01815e7a47 += 360;
  } else if(var_9c3e5f01815e7a47 >= 360) {
    var_9c3e5f01815e7a47 -= 360;
  }

  return (var_55d24c5acb570422, var_9c3e5f01815e7a47, angles[2]);
}

function private function_93a45cfd694e565a(var_483bcacc1b629852) {
  return utility::function_d9f2bbbeb0e054b8(var_483bcacc1b629852 + (0, 0, 50)) && !utility::ispointinwater(var_483bcacc1b629852 - (0, 0, 32)) && function_cc9f3e6c7d8006ea(var_483bcacc1b629852);
}

function private function_cc9f3e6c7d8006ea(var_483bcacc1b629852) {
  if(!isnavmeshloaded()) {
    return true;
  }

  closestnavmeshpoint = getclosestpointonnavmesh(var_483bcacc1b629852, self, 0, 0, 1, 1);

  if(!isDefined(closestnavmeshpoint)) {
    return false;
  }

  return distance2dsquared(closestnavmeshpoint, var_483bcacc1b629852) <= 1024 && abs(closestnavmeshpoint[2] - var_483bcacc1b629852[2]) <= 48;
}

function private function_e3888c45b1bfe557() {
  self notify(#"hash_a98a9e0d4606a3d2");
  self endon(#"hash_a98a9e0d4606a3d2");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    waitframe();
    var_3106dc31134fccc4 = getDvar(@ "hash_21ab254b34efe60a", "<dev string:x24>");

    if(var_3106dc31134fccc4 != "<dev string:x24>") {
      equipment_mp::giveequipment(var_3106dc31134fccc4, "<dev string:x25>");
      var_d1a0fa1d6b601ee1 = equipment_mp::getcurrentequipment("<dev string:x25>");
      var_f9720a7bbc3dc8a5 = equipment_mp::getequipmentmaxammo(var_d1a0fa1d6b601ee1);
      equipment_mp::setequipmentammo(var_d1a0fa1d6b601ee1, var_f9720a7bbc3dc8a5, var_f9720a7bbc3dc8a5);
      setDvar(@ "hash_21ab254b34efe60a", "<dev string:x24>");
    }
  }
}

# /