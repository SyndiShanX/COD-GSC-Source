/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\combataxe.gsc
*****************************************************/

#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\weapons;

#namespace combataxe;

function autoexec combataxe_init() {
  utility::flag_wait("equipment_initialized");
  bundledata = level.equipment.table["equip_combataxe"].bundle;
  level.var_b6ceb547ca5547a1 = bundledata.var_c9b264cb7d78ea86 ?? getdvarint(@ "hash_a8688fbb87e97cc", 12);
  level.var_cffb9deb8c1637a8 = bundledata.var_175358e4f9426027 ?? getdvarint(@ "hash_34e3329944567447", 12);
  level.var_329768d4f5bb3bc1 = bundledata.combataxe_timeout ?? getdvarfloat(@ "hash_12dae8a7bec5e630", 64);
  callback::add(#"player_laststand", &onplayerlaststand);
  callback::add(#"hash_244314ef9125e636", &ondeath);
  weapons::registerusedcallback("combataxe", &combataxe_used);
}

function private onplayerlaststand(deathdata) {
  if(deathdata.inflictor.bounced && isPlayer(deathdata.victim) && isPlayer(deathdata.attacker)) {
    if(!isDefined(deathdata.callbackeventdata)) {
      deathdata.callbackeventdata = [];
    }

    deathdata.callbackeventdata["combat_axe"] = 1;
    deathdata.attacker.var_4b8d810f484a22cb = 1;
  }
}

function private ondeath(deathdata) {
  if(deathdata.victim.inlaststand) {
    laststanddowneddata = deathdata.victim.laststanddowneddata;

    if(laststanddowneddata.callbackeventdata["combat_axe"]) {
      laststanddowneddata.attacker thread points::doscoreevent(#"bankshot_axe");
    }

    return;
  }

  if(deathdata.inflictor.bounced && isPlayer(deathdata.victim) && isPlayer(deathdata.attacker)) {
    deathdata.attacker thread points::doscoreevent(#"bankshot_axe");
    deathdata.attacker.var_4b8d810f484a22cb = 1;
  }
}

function combataxe_used(grenade) {
  grenade endon(#"death");
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  grenade.tableinfo = weapon::getequipmenttableinfo(ref);
  grenade.var_57f1223343e5e9dd = &function_9d8f65a089e1b61;
  grenade callback::callback("on_combat_axe_used");

  if(!isDefined(grenade.tableinfo.bundle)) {
    assertmsg("<dev string:x24>");
  }

  grenade makeunusable();
  grenade_owner_name = self.name;
  grenade setscriptablepartstate("onThrow", "active", 0);
  grenade.owner = self;
  grenade thread watchplayerdeath();
  grenade.bounced = 0;
  grenade thread function_322afe9aaaeac448();
  grenade thread function_859f48a905e4b139();
  grenade thread function_567552a008545d0f(0.05);
  grenade waittill(#"missile_stuck", stuckto, stuckpart);
  grenade.var_be6e8f5c5d18acc = 1;

  if(isPlayer(stuckto)) {
    stuckto playsoundtoplayer(grenade.tableinfo.bundle.var_56cc79162f31357e ?? #"hash_b80d93d77a00bd38", stuckto, grenade);

    foreach(player in getplayersinradius(grenade.origin, grenade.tableinfo.bundle.var_b9842fbb652728fb ?? 750)) {
      if(player != stuckto) {
        player playsoundtoplayer(grenade.tableinfo.bundle.var_56c46d162f292f6c ?? #"hash_f7fde9b938e576ab", player, grenade);
      }
    }
  }

  level notify(#"hash_f8acd64098a6f03f", grenade, "combataxe_mp", grenade_owner_name);
  grenade setscriptablepartstate("onThrow", "neutral", 0);

  if(grenade.owner) {
    grenade makepickup();
    return;
  }

  grenade function_9d8f65a089e1b61();
}

function private function_567552a008545d0f(delaytime) {
  if(self isscriptable()) {
    wait delaytime;

    if(isDefined(self)) {
      self setscriptablepartstate("visibility", "show", 0);
    }
  }
}

function private function_322afe9aaaeac448() {
  self endon(#"death");
  self waittill(#"missile_bounced");
  self.bounced = 1;
}

function private function_859f48a905e4b139() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_e50b8c40b03d37fc", ai);

    if(!isDefined(ai)) {
      continue;
    }

    if(isDefined(self.owner)) {
      self.owner playsoundtoplayer(self.tableinfo.bundle.var_56cc79162f31357e ?? #"hash_b80d93d77a00bd38", self.owner, self);

      if(!isDefined(self.owner.var_ebbf54a154def53a)) {
        self.owner.var_ebbf54a154def53a = int(0);
      }

      self.owner.var_ebbf54a154def53a++;
      self.var_7acc81111049b1ee = 1;
    }

    foreach(player in getplayersinradius(self.origin, self.tableinfo.bundle.var_b9842fbb652728fb ?? 750)) {
      if(player != self.owner) {
        player playsoundtoplayer(self.tableinfo.bundle.var_56c46d162f292f6c ?? #"hash_f7fde9b938e576ab", player, self);
      }
    }
  }
}

function private makepickup() {
  self makeunusable();
  pickuptriggerradius = self.tableinfo.bundle.var_48ca49145a2bd957 ?? 64;

  if(isDefined(self.owner.var_e771ace57fbed908)) {
    pickuptriggerradius = self.owner.var_e771ace57fbed908;
  }

  trigger = spawn("trigger_radius", self.origin, 0, pickuptriggerradius, pickuptriggerradius);
  trigger.targetname = "dropped_combataxe";
  trigger enablelinkTo();
  trigger linkTo(self);
  self.combataxe_trigger = trigger;

  if(!isDefined(level.var_b0a44d3b1eabae93)) {
    level.var_b0a44d3b1eabae93 = [];
  }

  temparr = [self];
  var_b9adfb2b89ed47ec = 0;

  foreach(combataxe in level.var_b0a44d3b1eabae93) {
    if(isDefined(combataxe)) {
      if(combataxe.owner == self.owner) {
        var_b9adfb2b89ed47ec++;
      }

      if(temparr.size >= level.var_b6ceb547ca5547a1 || var_b9adfb2b89ed47ec >= level.var_cffb9deb8c1637a8) {
        combataxe function_9d8f65a089e1b61();
        continue;
      }

      temparr[temparr.size] = combataxe;
    }
  }

  level.var_b0a44d3b1eabae93 = temparr;

  if(self.bundle.var_e822791f5e55ac6e) {
    self hudoutlineenableforclient(self.owner, self.bundle.combataxe_hudoutline ?? "defaulthudoutline");
  }

  thread watchpickup();
  thread function_ed4a74b58a9de900();
  thread function_d4a4249c1f74d15d();
  utility::function_969f9f5596dba07a(self, &function_e4cd87a090982c1d);

  if(!self.var_7acc81111049b1ee) {
    self.owner.var_ebbf54a154def53a = 0;
  }

  self.var_7acc81111049b1ee = 0;
}

function private watchplayerdeath() {
  self endon(#"death");
  self.owner waittill(#"death");
  self.owner waittill(#"spawned");
  function_9d8f65a089e1b61();
}

function private watchpickup() {
  self endon(#"death");

  while(true) {
    self.combataxe_trigger waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(!player player::isreallyalive()) {
      continue;
    }

    if(player != self.owner) {
      continue;
    }

    if(!player hasweapon(self.weapon_object)) {
      continue;
    }

    trace = trace::ray_trace(player getEye(), self.origin + (0, 0, 10), self, undefined, 1);

    if(trace["hittype"] != "hittype_entity") {
      if(trace["hittype"] != "hittype_none") {
        continue;
      }
    }

    if(player function_32f8765cbd65a026(self.equipmentref)) {
      if(!level.damagefeedbacknosound) {
        self setscriptablepartstate("onPickup", "active", 0);
      }

      if(self.bundle.var_44cd3fe8142fb788) {
        itembundlename = common_item_database::function_a4f0a21951180013(self.equipmentref);
        itembundle = common_item::function_90c3e0c1fd55d6b6(itembundlename);
        itemcount = 1;
        player thread common_item::function_29cda7adf128f6fb(itembundle, itemcount);
      }

      waitframe();
      function_9d8f65a089e1b61();
    }
  }
}

function private function_ed4a74b58a9de900() {
  self endon(#"death");
  wait level.var_329768d4f5bb3bc1;
  function_9d8f65a089e1b61();
}

function private function_d4a4249c1f74d15d() {
  self endon(#"death");

  while(true) {
    self.owner waittill(#"hash_c4b3f6231bd9326d", ref, slot);

    if(slot == "primary") {
      if(ref != self.equipmentref) {
        break;
      }
    }
  }

  function_9d8f65a089e1b61();
}

function function_9d8f65a089e1b61() {
  if(self.combataxe_trigger) {
    self.combataxe_trigger delete();
  }

  if(self) {
    self delete();
  }
}

function private function_32f8765cbd65a026(equipmentref) {
  if(equipment_mp::hasequipment(equipmentref) && equipment_mp::getequipmentammo(equipmentref) < equipment_mp::getequipmentmaxammo(equipmentref)) {
    thread function_cec60ff7c3125975();
    equipment_mp::incrementequipmentammo(equipmentref);
    callbackparams = {
      #equipmentref: equipmentref, #player: self
    };
    callback::callback(#"hash_95aacbfbb07f11b2", callbackparams);
    return true;
  }

  return false;
}

function private function_cec60ff7c3125975() {
  self endon(#"disconnect");
  damagefeedback::hudicontype("combataxe");
  waitframe();
  self setclientomnvar("damage_feedback_other", "standard");
}

function private function_e4cd87a090982c1d() {
  self delete();
}