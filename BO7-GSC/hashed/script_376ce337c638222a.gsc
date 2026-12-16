/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_376ce337c638222a.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\armor;

#namespace perk_regen_aura;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_regen_aura"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_regen_aura", &perk_set, &perk_unset, []);
  }
}

function perk_set() {
  self.var_72be328d494d2003 = 1;
  function_22a52b9dd4b419c2();
  thread function_19757576f8ed53ea();
}

function perk_unset() {
  self notify(#"hash_5f7b19367aaf143e");
  self.var_72be328d494d2003 = undefined;
  function_2bd6419e62f788e6();

  foreach(member in self.var_557465af0cb44903) {
    member function_2bd6419e62f788e6();
  }

  self.var_557465af0cb44903 = undefined;
}

function function_19757576f8ed53ea() {
  self endon(#"hash_5f7b19367aaf143e");
  self endon(#"death_or_disconnect");
  self.var_557465af0cb44903 = [];

  for(;;) {
    var_fc34ba2af1bf33a4 = getplayersinradius(self.origin, 150, 150, 0, [self], self.team);

    foreach(number, member in self.var_557465af0cb44903) {
      if(!arraycontains(var_fc34ba2af1bf33a4, member)) {
        member function_2bd6419e62f788e6();
        self.var_557465af0cb44903[number] = undefined;
      }
    }

    foreach(player in var_fc34ba2af1bf33a4) {
      ent_num = player getentitynumber();

      if(!self.var_557465af0cb44903[ent_num]) {
        self.var_557465af0cb44903[ent_num] = player;
        player function_22a52b9dd4b419c2();
      }
    }

    if(getdvarint(@ "hash_999454baf3c5b831", 0)) {
      sphere(self.origin, 150, (0, 1, 0), 1, 20);

      foreach(member in self.var_557465af0cb44903) {
        line(self.origin + (0, 0, 20), member.origin + (0, 0, 20), (0, 1, 0), 1, 1, 20);
      }
    }

    wait 1;
  }
}

function function_22a52b9dd4b419c2(var_450a3b9b22fc92c0 = 1) {
  if(!self.var_83e75bc8afc5267f) {
    self.var_83e75bc8afc5267f = 1;
    thread function_c8b2458e72165dc0();

    if(var_450a3b9b22fc92c0) {
      self setscriptablepartstate("perk_regen_aura", "on", 0);
    }

    return;
  }

  self.var_83e75bc8afc5267f++;
}

function function_2bd6419e62f788e6() {
  if(self.var_83e75bc8afc5267f) {
    self.var_83e75bc8afc5267f--;

    if(self.var_83e75bc8afc5267f <= 0) {
      self.var_83e75bc8afc5267f = undefined;
      self notify(#"hash_7668238d27ba9b6d");
      self setscriptablepartstate("perk_regen_aura", "off", 0);
    }
  }
}

function private function_c8b2458e72165dc0() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_7668238d27ba9b6d");
  var_9614ae8891a21781 = getdvarfloat(@ "hash_435de911bdb99a29", 0.1);

  if(getdvarint(@ "hash_999454baf3c5b831", 0)) {
    thread function_716c2428ce55da55();
  }

  while(self.var_83e75bc8afc5267f) {
    if(!armor::function_58727dc0f7f004f2()) {
      armor::repair_armor(self.maxarmorhealth * var_9614ae8891a21781);
    }

    if(self.health < self.maxhealth) {
      self.health = minint(self.health + int(self.maxhealth * var_9614ae8891a21781), self.maxhealth);
    }

    wait 0.5;
  }
}

function function_716c2428ce55da55() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_7668238d27ba9b6d");

  for(;;) {
    print3d(self.origin + (0, 0, 70), "<dev string:x24>" + self.health, (1, 1, 1), 1, 0.25, 1, 1);
    print3d(self.origin + (0, 0, 65), "<dev string:x2d>" + self.armorhealth, (1, 1, 1), 1, 0.25, 1, 1);
    print3d(self.origin + (0, 0, 60), "<dev string:x35>" + self.var_83e75bc8afc5267f, (1, 1, 1), 1, 0.25, 1, 1);
    waitframe();
  }
}

# /