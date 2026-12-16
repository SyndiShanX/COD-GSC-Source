/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14003b3684e50190.gsc
**********************************************/

#namespace ai_category;

function function_e6e323e14b12152e(enemy) {
  killtype = function_ea92743bd5b0d5ec(enemy);

  if(killtype != #"unknown") {
    return killtype;
  }

  var_7e3be3ba7e8b1a43 = enemy.kiastring;
  return function_8fa8f5e4f2f44342(var_7e3be3ba7e8b1a43);
}

function function_4c80eeabb07939c1(var_7e3be3ba7e8b1a43) {
  var_341278e375769ff6 = function_8fa8f5e4f2f44342(var_7e3be3ba7e8b1a43);
  return var_341278e375769ff6 == #"elite" || var_341278e375769ff6 == #"hvt" || var_341278e375769ff6 == #"boss";
}

function function_76252ef8d8fa6517(var_7e3be3ba7e8b1a43) {
  var_341278e375769ff6 = function_8fa8f5e4f2f44342(var_7e3be3ba7e8b1a43);
  return var_341278e375769ff6 == #"special";
}

function private function_8fa8f5e4f2f44342(var_7e3be3ba7e8b1a43) {
  if(!isDefined(var_7e3be3ba7e8b1a43)) {
    return #"unknown";
  }

  if(!isxhash(var_7e3be3ba7e8b1a43)) {
    assert(0, var_7e3be3ba7e8b1a43);
    var_7e3be3ba7e8b1a43 = getxhash(var_7e3be3ba7e8b1a43);
  }

  if(function_5dbf4f8faf650d96(var_7e3be3ba7e8b1a43)) {
    return #"normal";
  }

  if(function_91b5a2a1252a6d3b(var_7e3be3ba7e8b1a43)) {
    return #"advanced";
  }

  if(function_19ecec66a92b2c6(var_7e3be3ba7e8b1a43)) {
    return #"special";
  }

  if(function_786f64fc312e11a6(var_7e3be3ba7e8b1a43)) {
    return #"elite";
  }

  if(function_8118ddc033efe230(var_7e3be3ba7e8b1a43)) {
    return #"boss";
  }

  return #"unknown";
}

function private function_ea92743bd5b0d5ec(enemy) {
  if(!isDefined(enemy.aicategory)) {
    return #"unknown";
  }

  if(isxhash(enemy.aicategory)) {
    return enemy.aicategory;
  }

  return getxhash(enemy.aicategory);
}

function private function_5dbf4f8faf650d96(kiastring) {
  switch (kiastring) {
    case #"hash_12321caf6868c4":
    case #"vermin_kia":
    case #"rusher_kia":
    case #"armoredzombie_kia":
    case #"sniper_kia":
    case #"mannequin_kia":
    case #"guildbot_kia":
    case #"zombie_kia":
    case #"shielded_kia":
    case #"grenadier_kia":
    case #"parasite_kia":
    case #"soldier_kia":
      return 1;
    default:
      return 0;
  }
}

function private function_91b5a2a1252a6d3b(kiastring) {
  return false;
}

function private function_19ecec66a92b2c6(kiastring) {
  switch (kiastring) {
    case #"hash_e1bee4c99e310fb":
    case #"jugg_kia":
    case #"zombie_kia_special":
    case #"mangler_kia":
    case #"mimic_kia":
    case #"hellhound_kia":
    case #"hash_93feb7481aabde43":
    case #"ghoul_kia":
    case #"shocktroop_kia":
    case #"disciple_kia":
      return 1;
    default:
      return 0;
  }
}

function private function_786f64fc312e11a6(kiastring) {
  switch (kiastring) {
    case #"sniper_hvt_kia":
    case #"zombie_kia_elite":
    case #"hash_dc33f009d8da637a":
    case #"hash_f723bebcd7a6dbc7":
      return 1;
    default:
      return 0;
  }
}

function private function_8118ddc033efe230(kiastring) {
  switch (kiastring) {
    case #"zombie_kia_boss":
    case #"zombie_kia_boss_kala_arm":
      return 1;
    default:
      return 0;
  }
}