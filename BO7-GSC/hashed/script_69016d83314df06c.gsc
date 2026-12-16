/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69016d83314df06c.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace scout;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_85564e6cae7d634b);
  level.var_956b47ce4fb68cc0 = getdvarint(@ "hash_3ca77329c50732d7", 0);
}

function function_85564e6cae7d634b(params) {
  bundle = level.perkbundles["specialty_scout"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_scout");
  }

  if(isDefined(params.var_5109b530c69d18a1)) {
    level[[params.var_5109b530c69d18a1]]("specialty_scout", &scoutonkillbuff);
  }
}

function scoutonkillbuff(params) {
  smeansofdeath = params.smeansofdeath ?? "";

  if(smeansofdeath == "MOD_MELEE") {
    return;
  }

  if(smeansofdeath == "MOD_MELEE_TAKEDOWN") {
    return;
  }

  if(smeansofdeath == "MOD_EXECUTION") {
    return;
  }

  if(self.var_4a067337b84d8676) {
    self.var_dfb4efc4c9e3d3ec = 1;
  } else {
    self.var_4a067337b84d8676 = 1;

    if(level.var_956b47ce4fb68cc0) {
      player::function_e4f77222086e66b(1);
    } else {
      self.forceghost[#"scout_perk"] = 1;
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"perk"][#"giveperk"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self[[var_32dbca3143d9c4a5]]("specialty_ghost");
      }

      player::function_99816a37e4f0c00a(1, #"hash_9b93b77fabea1ba1");
    }

    self function_e5ab5088cc09b666(1);
  }

  bundle = level.perkbundles["specialty_scout"];
  buffduration = bundle.var_e472c78f440d7681 ?? 5;
  self.var_da591267109e7023 = gettime() + buffduration * 1000;
  thread function_9b50188e8f3ce2b5(buffduration);
  var_2c124e2ccc1e8842 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];

  if(isDefined(var_2c124e2ccc1e8842)) {
    foreach(perkbuff in bundle.var_ee1c92198ad66b2f) {
      self[[var_2c124e2ccc1e8842]](bundle, perkbuff.var_fbd59bd982c1fe7c);
    }
  }
}

function private function_9b50188e8f3ce2b5(buffduration) {
  self notify(#"hash_c6f2d68629c4067c");
  self endon(#"hash_c6f2d68629c4067c");

  if(buffduration) {
    self endon(#"disconnect");
    utility::waittill_any_timeout(buffduration, "death");
  }

  self.var_4a067337b84d8676 = undefined;
  self.var_dfb4efc4c9e3d3ec = undefined;

  if(level.var_956b47ce4fb68cc0) {
    player::function_e4f77222086e66b(0);
  } else {
    self.forceghost[#"scout_perk"] = undefined;
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"perk"][#"removeperk"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]]("specialty_ghost");
    }

    player::function_99816a37e4f0c00a(0, #"hash_9b93b77fabea1ba1");
  }

  self function_e5ab5088cc09b666(0);
}