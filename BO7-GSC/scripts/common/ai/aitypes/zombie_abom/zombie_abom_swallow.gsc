/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_abom\zombie_abom_swallow.gsc
*************************************************************************/

#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_heads.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_2c5c73b3013cc64a;

function function_b228961ab5415573() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_37d0d0d3b8650155);
}

function function_c2a5c0d0a695ccb() {
  zombie_utils::function_dfae6a5bd222c586(&function_4e4f25f9b90a7832);
  self.var_13d235d8235bf4a = 0;
  self.var_c57b3d8b8e1f44b = [];

  if(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_83c64df61af95f2)) {
    foreach(weaponstruct in self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_83c64df61af95f2) {
      if(isDefined(weaponstruct.xhash)) {
        self.var_c57b3d8b8e1f44b[weaponstruct.xhash] = 1;
      }
    }
  }

  function_5716ff32cd7d9e81();
}

function function_c9a7c90debe6517a() {
  if(isDefined(self.var_13d235d8235bf4a)) {
    var_c108f606b27d68d6 = gettime() - self.var_13d235d8235bf4a;
    var_66f7fb8ee370dcc3 = 5000;

    if(var_c108f606b27d68d6 < var_66f7fb8ee370dcc3) {
      return true;
    }
  }

  return false;
}

function private function_37d0d0d3b8650155(dmg_struct) {
  function_fe82e2e00d6da28a(dmg_struct);
}

function private function_fe82e2e00d6da28a(dmg_struct) {
  meansofdeath = dmg_struct.smeansofdeath;

  if(meansofdeath != "MOD_IMPACT") {
    return;
  }

  weapon_obj = dmg_struct.sweapon;

  if(!isDefined(weapon_obj) || weapon_obj.classname != "grenade") {
    function_e7d8e46c68033155("<dev string:x24>");

    return;
  }

  var_7068c97ad157148 = getweaponrootstring(weapon_obj);

  if(isDefined(var_7068c97ad157148) && !self.var_c57b3d8b8e1f44b[getxhash(var_7068c97ad157148)]) {
    function_e7d8e46c68033155("<dev string:x32>");

    return;
  }

  var_850a457725b15e0f = dmg_struct.metabonename;

  if(!isDefined(var_850a457725b15e0f)) {
    function_e7d8e46c68033155("<dev string:x4c>");

    return;
  }

  var_e8b483d049d7276b = zombie_abom_metabones::function_316f556358b6282b(var_850a457725b15e0f);

  if(!isDefined(var_e8b483d049d7276b)) {
    function_e7d8e46c68033155("<dev string:x5c>" + var_850a457725b15e0f);

    return;
  }

  var_d5fe158ae1ee58f6 = namespace_4534ec50a27d4156::function_4d8041968fa55039(self, var_e8b483d049d7276b);

  if(var_d5fe158ae1ee58f6 != 2) {
    function_e7d8e46c68033155("<dev string:x74>" + var_d5fe158ae1ee58f6);

    return;
  }

  if(function_c9a7c90debe6517a()) {
    function_e7d8e46c68033155("<dev string:x8e>");

    return;
  }

  function_30587bef8efe241(dmg_struct, var_e8b483d049d7276b);
}

function private function_30587bef8efe241(dmg_struct, var_e8b483d049d7276b) {
  grenade = dmg_struct.einflictor;

  if(!isDefined(grenade)) {
    function_e7d8e46c68033155("<dev string:xad>");

    return;
  }

  assert(isDefined(var_e8b483d049d7276b));
  self.var_13d235d8235bf4a = gettime();
  var_89fef2f33903358f = "swallow_in";

  if(isDefined(grenade.equipmentref)) {
    if(grenade.equipmentref == "equip_monkey_bomb") {
      self setscriptablepartstate("audio_monkeybomb_swallow", "on");
    }
  }

  asm::asm_setstate(var_89fef2f33903358f);
  tag = "j_" + level.var_93e6be4b24339ce4[var_e8b483d049d7276b];
  grenade linkTo(self, tag, (0, 0, 0), (0, 0, 0));
  grenade utility::ent_flag_set("abom_swallowed");
  grenade.var_16d337cf65a90088 = var_e8b483d049d7276b;
  grenade notify(#"missile_stuck");
  grenade notify(#"swallowed");
  self.var_b662c3ab73c360ee = spawnStruct();
  self.var_b662c3ab73c360ee.var_e8b483d049d7276b = var_e8b483d049d7276b;
  self.var_b662c3ab73c360ee.eattacker = dmg_struct.eattacker;
  self.var_b662c3ab73c360ee.time = gettime();
  wait 2;

  if(isDefined(self) && isDefined(grenade)) {
    grenade notify(#"hash_e3701ace4b44fe80", self);
  }
}

function private function_4e4f25f9b90a7832(dmg_struct) {
  if(self.var_3a2ecc8b658f9fdc) {
    return -1;
  }

  metabone_name = undefined;

  if(isDefined(dmg_struct.einflictor)) {
    if(!isDefined(dmg_struct.einflictor.var_16d337cf65a90088) || !dmg_struct.einflictor utility::ent_flag("abom_swallowed")) {
      return -1;
    }

    function_e7d8e46c68033155("<dev string:xcf>");

    metabone_name = level.var_93e6be4b24339ce4[dmg_struct.einflictor.var_16d337cf65a90088];
  } else {
    if(!isDefined(self.var_b662c3ab73c360ee)) {
      return -1;
    }

    var_c108f606b27d68d6 = gettime() - self.var_b662c3ab73c360ee.time;

    if(var_c108f606b27d68d6 > 3500) {
      function_e7d8e46c68033155("<dev string:xf5>" + var_c108f606b27d68d6);

      self.var_b662c3ab73c360ee = undefined;
      return -1;
    }

    if(self.var_b662c3ab73c360ee.eattacker != dmg_struct.eattacker || dmg_struct.sweapon.classname != "grenade" || dmg_struct.smeansofdeath != "MOD_GRENADE_SPLASH" && dmg_struct.smeansofdeath != "MOD_EXPLOSIVE") {
      if(self.var_b662c3ab73c360ee.eattacker != dmg_struct.eattacker) {
        function_e7d8e46c68033155("<dev string:x10b>");
      } else {
        function_e7d8e46c68033155("<dev string:x136>" + dmg_struct.sweapon.classname + "<dev string:x154>" + dmg_struct.smeansofdeath);
      }

      return -1;
    }

    metabone_name = level.var_93e6be4b24339ce4[self.var_b662c3ab73c360ee.var_e8b483d049d7276b];
  }

  self.var_b662c3ab73c360ee = undefined;

  if(!isDefined(metabone_name)) {
    return -1;
  }

  var_5f482f9809a77dce = dmg_struct.idamage * self.swallowdamagemultiplier;
  head_health = metabone::function_906751e54d1bf5b3(metabone_name, "open");

  if(head_health <= 0) {
    return -1;
  }

  new_damage = max(var_5f482f9809a77dce, dmg_struct.idamage);
  new_damage = min(new_damage, head_health);
  dmg_struct.var_ff33243f5be1fe3b = max(dmg_struct.var_ff33243f5be1fe3b, 1);
  dmg_struct.biscritical = 1;
  metabone::damage_metabone_state(metabone_name, new_damage, "open", dmg_struct.eattacker, dmg_struct.einflictor);
  params = spawnStruct();
  params.incomingdamage = new_damage;
  callback::callback("abomination_swallow_grenade");
  dmg_struct.var_64c8bb12f016e6ac = 1;
  return new_damage;
}

function private function_5716ff32cd7d9e81() {
  devgui::function_9082edeb5db93280("<dev string:x15b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x178>", "<dev string:x186>", &function_92e0aa6aabaa1816);
  devgui::function_77df7fe7dd273e10();
}

function private function_92e0aa6aabaa1816() {
  devgui::function_3f8a26ec96988e80("<dev string:x186>", @ "abom_debug_swallow");
}

function private function_b1df43ba4b95bced() {
  return getdvarint(@ "abom_debug_swallow", 0) > 0;
}

function private function_e7d8e46c68033155(text, pos) {
  if(function_b1df43ba4b95bced()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x199>" + text, (1, 0, 0));
  }
}

# /