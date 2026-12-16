/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_d8c202a343c56c2.gsc
*********************************************/

#using script_734dce84c468439b;
#using scripts\common\vehicle;
#using scripts\mp\damage;

#namespace namespace_7738a74603bccaaa;

function is_enabled() {
  if(getdvarint(@ "hash_8a8ff6ed00ccc7a", 0)) {
    return 1;
  }

  if(getdvarint(@ "hash_16165c16dcda7cd8", 0)) {
    return 0;
  }

  if(level.gametypebundle.var_fbd61fbcd04b8a3) {
    return 0;
  }

  if(level.gametypebundle.var_a2244cac5674c4ca) {
    return 1;
  }

  return istrue(level.gamemodebundle.var_a208c7b1897b6aa5);
}

function function_c50b200b96c4c3a1() {
  return isDefined(level.gamemodebundle) && level.gamemodebundle.var_aaa2d3870f3368c7 || getdvarint(@ "hash_130735a65b7ffaba", 0);
}

function function_32fd7475ab012d6f() {
  return isDefined(level.gamemodebundle) && level.gamemodebundle.var_7970a7af9d1bfb3d || getdvarint(@ "hash_6ae9c8f99eb1e41e", 0);
}

function private function_8f9fd1a77ad48a0() {
  return getdvarint(@ "hash_abe7539d92be9616", 0) == 1;
}

function private function_a229d98c0fa1ae98(player, var_60e9c38b7ce34199, var_a709140543061007, idamage, vpoint, ielement, var_c7cb71218597dd71) {
  if(isDefined(player) && isDefined(var_60e9c38b7ce34199) && isDefined(var_a709140543061007) && isDefined(idamage) && isDefined(vpoint) && isDefined(ielement) && isDefined(var_c7cb71218597dd71)) {
    idamage = int(clamp(idamage, -1000000, 1000000));
    var_d7ed0bfe3036c28a = clamp(vpoint[0], -100000, 100000);
    var_d7ed0cfe3036c4bd = clamp(vpoint[1], -100000, 100000);
    dmg_num_z = clamp(vpoint[2], -100000, 100000);
    player setclientomnvar("ui_dmg_num_amount", idamage);
    player setclientomnvar("ui_dmg_num_x", int(var_d7ed0bfe3036c28a));
    player setclientomnvar("ui_dmg_num_y", int(var_d7ed0cfe3036c4bd));
    player setclientomnvar("ui_dmg_num_z", int(dmg_num_z));
    player setclientomnvar("ui_dmg_num_element", ielement);
    player setclientomnvar("ui_dmg_num_state", var_a709140543061007);
    player setclientomnvar("ui_dmg_num_type", var_c7cb71218597dd71);
    player setclientomnvar("ui_dmg_num_notify", gettime());
    player setclientomnvar("ui_dmg_num_target", var_60e9c38b7ce34199);
  }
}

function display(eattacker, etargethit, shitloc, smeansofdeath, sweapon, idamage, vpoint, isimmune, selement, biscritical, var_4f9d5587bf9a2b1e, var_cd5368faab079fc8 = undefined, var_453f10fe0cab5896 = 0, einflictor = undefined, stype = undefined) {
  if(!is_enabled()) {
    return;
  }

  if(etargethit.var_77e3d8b60993d1fa) {
    return;
  }

  if(isDefined(sweapon)) {
    hash_weapon_name = sweapon.var_1616e6fbba9a722d;
  }

  hidedamagenumber = 0;
  var_659e594a9dc208fd = 0;

  if(isDefined(hash_weapon_name) && isDefined(level.weaponmetadata)) {
    weaponmetadata = level.weaponmetadata[hash_weapon_name];

    if(isDefined(weaponmetadata)) {
      hidedamagenumber = weaponmetadata.hidedamagenumber;
      var_659e594a9dc208fd = weaponmetadata.var_34958430b3642cb9;

      if(weaponmetadata.var_aea604e17ece5fb2 && idamage < weaponmetadata.var_aea604e17ece5fb2) {
        hidedamagenumber = 1;
      }
    }
  }

  if(hidedamagenumber) {
    return;
  }

  isvehiclecrushdamage = einflictor && einflictor vehicle::is_vehicle() && smeansofdeath == "MOD_CRUSH";
  var_6d86e6026563c48e = etargethit.type == "zombie" && etargethit.aicategory && (etargethit.aicategory == "special" || etargethit.aicategory == "elite" || etargethit.aicategory == "boss");

  if(isvehiclecrushdamage && !var_6d86e6026563c48e) {
    return;
  }

  if(isDefined(sweapon)) {
    weapongroup = weapon::getweapongroup(sweapon);
  }

  var_a709140543061007 = 1;

  if(isDefined(var_cd5368faab079fc8)) {
    var_a709140543061007 = var_cd5368faab079fc8;
  } else if(isimmune) {
    var_a709140543061007 = 4;
  } else if(var_4f9d5587bf9a2b1e) {
    var_a709140543061007 = 3;
  } else {
    gunbutt = isDefined(sweapon) && !sweapon.ismelee && smeansofdeath === "MOD_MELEE";

    if(isDefined(selement) && !gunbutt && isarray(etargethit.elementalweakness) && etargethit.elementalweakness[selement]) {
      var_453f10fe0cab5896 = level.var_de79f65048631206[selement];
    }

    if(biscritical && weapongroup != "weapon_projectile") {
      var_a709140543061007 = 2;
    }
  }

  if(!vpoint && shitloc == "none" && smeansofdeath != "MOD_MELEE") {
    usedoffset = etargethit.var_b196c5e6da89bfe8 ?? (0, 0, 12);

    if(isent(etargethit) && isalive(etargethit)) {
      usedtag = etargethit.var_d62ad5bfd64ba592 ?? "j_head";
      var_6139077a41be7a43 = etargethit gettagorigin(usedtag, 1);
      vpoint = (var_6139077a41be7a43 ?? etargethit.origin) + usedoffset;
    } else {
      if(!etargethit) {
        return;
      }

      if(!etargethit.origin) {
        assertmsg("<dev string:x24>" + etargethit.classname + "<dev string:x5d>" + etargethit.model);
        return;
      }

      vpoint = etargethit.origin + usedoffset;
    }
  }

  if(shitloc == "torso_upper" && var_659e594a9dc208fd) {
    if(isent(etargethit) && isalive(etargethit)) {
      if(etargethit.var_6232d6ee94f13e0f) {
        usedtag = "j_head";
        var_6139077a41be7a43 = etargethit gettagorigin(usedtag);

        if(var_6139077a41be7a43) {
          vpoint = var_6139077a41be7a43;
        }
      }
    }
  }

  damagetype = damage::function_6bebdb697b69b555(stype);
  var_60e9c38b7ce34199 = function_8f9fd1a77ad48a0() ? etargethit getentitynumber() : -1;

  if(level.gamemodebundle.var_a3dab2af5ce465c3) {
    damagetime = gettime();

    if(!isDefined(eattacker.var_6cbefd23c1b3a72d)) {
      eattacker.var_6cbefd23c1b3a72d = [];
    }

    dmgstruct = spawnStruct();
    dmgstruct.var_a709140543061007 = var_a709140543061007;
    dmgstruct.idamage = idamage;
    dmgstruct.vpoint = vpoint;
    dmgstruct.var_453f10fe0cab5896 = var_453f10fe0cab5896;
    dmgstruct.damagetime = damagetime;
    dmgstruct.sweapon = sweapon;
    dmgstruct.var_c7cb71218597dd71 = damagetype;
    dmgstruct.var_60e9c38b7ce34199 = var_60e9c38b7ce34199;
    dmgstruct.isvehiclecrushdamage = isvehiclecrushdamage;
    eattacker.var_6cbefd23c1b3a72d[eattacker.var_6cbefd23c1b3a72d.size] = dmgstruct;
    assert(eattacker.var_6cbefd23c1b3a72d.size < 1000, "<dev string:x65>");

    if(!eattacker.var_9d75436b168f4f54) {
      eattacker thread function_47cb2202e7a4726b();
    }

    return;
  }

  thread function_ad2dd36610c8639c(eattacker, var_60e9c38b7ce34199, var_a709140543061007, idamage, vpoint, var_453f10fe0cab5896, damagetype);
}

function function_99de06cdb97ecd8(player, var_a709140543061007, idamage, vpoint, ielement, var_c7cb71218597dd71, var_bbc055a93d3b130b) {
  function_ad2dd36610c8639c(player, -1, var_a709140543061007, idamage, vpoint, ielement, var_c7cb71218597dd71, var_bbc055a93d3b130b);
}

function private function_ad2dd36610c8639c(player, var_60e9c38b7ce34199, var_a709140543061007, idamage, vpoint, ielement, var_c7cb71218597dd71, var_bbc055a93d3b130b) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");

  if(!var_bbc055a93d3b130b) {
    player endon(#"hash_d4ca18e348001d56");
  }

  if(!isDefined(player.var_313f179273456000)) {
    player.var_313f179273456000 = 0;
  }

  if(!isDefined(ielement)) {
    ielement = 0;
  }

  if(!isDefined(var_c7cb71218597dd71)) {
    var_c7cb71218597dd71 = 0;
  }

  player.var_313f179273456000++;
  wait 0.05 * player.var_313f179273456000;
  function_a229d98c0fa1ae98(player, var_60e9c38b7ce34199, var_a709140543061007, idamage, vpoint, ielement, var_c7cb71218597dd71);
  player.var_313f179273456000 = maxint(0, player.var_313f179273456000 - 1);
}

function private function_47cb2202e7a4726b() {
  self notify(#"hash_69ab8c7895809d7f");
  self endon(#"hash_69ab8c7895809d7f");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_9d75436b168f4f54 = 1;

  while(isPlayer(self)) {
    if(self.var_6cbefd23c1b3a72d.size > 0) {
      function_92a3e5ee0e3d173b();
    }

    waitframe();
  }
}

function private function_92a3e5ee0e3d173b() {
  var_ed4da8e95518134b = [];
  var_93fb854f6313ad2c = undefined;
  currenttime = gettime();
  var_54cf849136979081 = [];

  for(var_9a8da437f732f9bf = self.var_6cbefd23c1b3a72d.size - 1; var_9a8da437f732f9bf >= 0; var_9a8da437f732f9bf--) {
    var_817ec4f1dd2382fa = self.var_6cbefd23c1b3a72d[var_9a8da437f732f9bf];
    time = currenttime - var_817ec4f1dd2382fa.damagetime;

    if(time >= 1000) {
      continue;
    }

    if(!isDefined(var_817ec4f1dd2382fa.isprimaryweapon)) {
      var_817ec4f1dd2382fa.isprimaryweapon = isDefined(var_817ec4f1dd2382fa.sweapon) && weapon::isprimaryweapon(var_817ec4f1dd2382fa.sweapon);
    }

    if(var_817ec4f1dd2382fa.isprimaryweapon || (var_817ec4f1dd2382fa.isvehiclecrushdamage ?? 0) > 0) {
      if(isDefined(var_93fb854f6313ad2c)) {
        var_ed4da8e95518134b[var_ed4da8e95518134b.size] = var_817ec4f1dd2382fa;
      }

      if(!isDefined(var_93fb854f6313ad2c)) {
        var_93fb854f6313ad2c = var_817ec4f1dd2382fa;
      }

      continue;
    }

    var_54cf849136979081[var_54cf849136979081.size] = var_817ec4f1dd2382fa;
  }

  foreach(var_817ec4f1dd2382fa in var_54cf849136979081) {
    if(isDefined(var_93fb854f6313ad2c)) {
      var_ed4da8e95518134b[var_ed4da8e95518134b.size] = var_817ec4f1dd2382fa;
    }

    if(!isDefined(var_93fb854f6313ad2c)) {
      var_93fb854f6313ad2c = var_817ec4f1dd2382fa;
    }
  }

  self.var_6cbefd23c1b3a72d = var_ed4da8e95518134b;

  if(isDefined(var_93fb854f6313ad2c)) {
    if(!isDefined(var_93fb854f6313ad2c.var_453f10fe0cab5896)) {
      var_93fb854f6313ad2c.var_453f10fe0cab5896 = 0;
    }

    function_a229d98c0fa1ae98(self, var_93fb854f6313ad2c.var_60e9c38b7ce34199, var_93fb854f6313ad2c.var_a709140543061007, var_93fb854f6313ad2c.idamage, var_93fb854f6313ad2c.vpoint, var_93fb854f6313ad2c.var_453f10fe0cab5896, var_93fb854f6313ad2c.var_c7cb71218597dd71);
  }
}