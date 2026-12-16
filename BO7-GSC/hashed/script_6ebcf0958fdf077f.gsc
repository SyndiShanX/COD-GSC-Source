/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ebcf0958fdf077f.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\perks\perks;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\weapon;

#namespace specialty_blastshield;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_blastshield", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, [], &function_1a9175568eeb35cc);
  }
}

function function_1a9175568eeb35cc() {
  utility::registersharedfunc(#"specialty_blastshield", #"hash_71edcaef278f7655", &function_d6ee3eabd83366c2);
  utility::registersharedfunc(#"specialty_blastshield", #"hash_792f3fd5f432ec37", &modify_blast_shield_damage);
  utility::registersharedfunc(#"specialty_blastshield", #"hash_4caa4d716053e6b8", &damage_should_ignore_blast_shield);
}

function function_6ce37c33262c0eae() {
  perks::function_70e4256c5fb41ada("specialty_blastshield");

  if(!isDefined(self.var_11734fe9e9882f0c)) {
    self.var_11734fe9e9882f0c = self.var_9842326056fd7207.var_11734fe9e9882f0c ?? 0;
  }

  if(!isDefined(self.var_94867890f56871bb)) {
    self.var_94867890f56871bb = self.var_9842326056fd7207.var_94867890f56871bb ?? 0;
  }

  if(!isDefined(self.var_4ba3184b566e5bc0)) {
    self.var_4ba3184b566e5bc0 = self.var_9842326056fd7207.var_4ba3184b566e5bc0 ?? 0.65;
  }

  if(!isDefined(self.var_d3a03808fc24ed83)) {
    self.var_d3a03808fc24ed83 = self.var_9842326056fd7207.var_d3a03808fc24ed83 ?? 0.8;
  }

  if(!isDefined(self.var_6b2d2d42e2a81cd5)) {
    self.var_6b2d2d42e2a81cd5 = self.var_9842326056fd7207.var_6b2d2d42e2a81cd5 ?? 0;
  }
}

function function_eff5d9a49fdbc5cd() {
  self.var_11734fe9e9882f0c = undefined;
}

function modify_blast_shield_damage(damage, attacker, victim, var_86bf4af62ca75ed7) {
  maxhealth = victim.maxhealth ?? getmatchrulesdata("commonOption", "maxHealth");
  maxarmorhealth = 0;

  if(getdvarint(@ "hash_d8236cfce8b896b2", 1)) {
    maxarmorhealth = victim.maxarmorhealth ?? 0;
  }

  blastdamagemod = victim.var_4ba3184b566e5bc0;
  var_815afc8398b6ad53 = victim.var_d3a03808fc24ed83 * int(maxhealth + maxarmorhealth);
  var_ed30eb0c259df2de = int(damage * blastdamagemod);

  if(attacker != victim) {
    var_ed30eb0c259df2de = clamp(var_ed30eb0c259df2de, 0, var_815afc8398b6ad53);
  }

  return var_ed30eb0c259df2de;
}

function function_d6ee3eabd83366c2() {
  if(isDefined(self.var_773b81cf576594e5["specialty_blastshield"])) {
    if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
      perks::function_ef056eae4d523635(self.var_773b81cf576594e5["specialty_blastshield"], 1);
      perks::function_142df1226093bce0(self.var_773b81cf576594e5["specialty_blastshield"]);
      return;
    }

    if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"center") {
      perks::activateperk(self.var_773b81cf576594e5["specialty_blastshield"]);
    }
  }
}

function damage_should_ignore_blast_shield(attacker, victim, objweapon, smeansofdeath, inflictor, hitloc) {
  if(smeansofdeath == "MOD_GRENADE" && !victim.var_94867890f56871bb) {
    return true;
  }

  if(smeansofdeath == "MOD_PROJECTILE") {
    return true;
  }

  if((smeansofdeath == "MOD_FIRE" || isexplosivedamagemod(smeansofdeath)) == 0) {
    return true;
  }

  if(smeansofdeath == "MOD_EXPLOSIVE_BULLET" && hitloc != "none") {
    return true;
  }

  if(attacker == victim && !victim.var_11734fe9e9882f0c) {
    return true;
  }

  if(victim damage_utility::isstuckdamage(inflictor, smeansofdeath) && !inflictor.bundle.var_223e0db0df10c803 && !self.var_6b2d2d42e2a81cd5) {
    return true;
  }

  if(weapon::weaponignoresblastshield(objweapon, hitloc)) {
    return true;
  }

  if(isDefined(victim) && isDefined(inflictor) && isbrgamemode() && victim.isjuggernaut && inflictor vehicle::is_vehicle()) {
    return true;
  }

  equipbundle = utility::callsharedfunc(#"equipment", #"getequipmentbundlefromweaponname", objweapon.basename);

  if(equipbundle && equipbundle.equipmenttype == "tactical") {
    return true;
  }

  return false;
}