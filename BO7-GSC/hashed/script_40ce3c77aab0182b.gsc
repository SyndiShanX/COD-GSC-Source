/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40ce3c77aab0182b.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\weapon;
#using scripts\mp\damage;

#namespace specialty_killstreak_damage_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_killstreak_damage_resist", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
    damage::function_3232791951a34daf(&function_70690763f4549171);
  }
}

function function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;
  self.var_10a34e2a1775fd9d = [];

  foreach(struct in bundle.var_10a34e2a1775fd9d) {
    self.var_10a34e2a1775fd9d[struct.killstreakref] = 1 - struct.var_ba0443b5ece7e311 / 100;
  }
}

function function_eff5d9a49fdbc5cd() {
  self.var_10a34e2a1775fd9d = undefined;
}

function function_70690763f4549171(eattacker, einflictor, victim, idamage, objweapon, smeansofdeath, shitloc, idflags, var_cdd29ad5d1362c2, partname, unmodifieddamage) {
  if(victim.var_10a34e2a1775fd9d && weapon::iskillstreakweapon(objweapon)) {
    killstreakref = level.killstreakweaponmap[weapon::getweaponname(objweapon)];

    if(killstreakref && isDefined(victim.var_10a34e2a1775fd9d[killstreakref])) {
      eattacker.var_82381c5b677c4f5f = "hitkillstreakdamageresist";
      return (idamage * victim.var_10a34e2a1775fd9d[killstreakref]);
    }
  }

  return idamage;
}