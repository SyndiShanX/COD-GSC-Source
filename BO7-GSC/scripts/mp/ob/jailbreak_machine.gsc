/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\jailbreak_machine.gsc
***********************************************/

#using script_148f412c569f3293;
#using scripts\mp\overlord.gsc;
#using script_1ade2fa7cae9593d;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_49e4a4c208f44b76;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\save;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace jailbreak_machine;

function private autoexec __init__system__() {
  system::register(#"hash_997eabd3b6389d3e", undefined, &function_417f1da4dcd51dda, undefined);
}

function init(var_ed8905a751897e2f, rarity, var_f86aff2e377524e, var_daa5d460d8f51374, var_d216574407cf834d) {
  assert(var_ed8905a751897e2f || rarity >= 1 && rarity <= 5, "<dev string:x24>");

  if(ob::nightmare() && !var_d216574407cf834d) {
    self setscriptablepartstate("body", "off");
    self setscriptablepartstate("jailbreak_icon", "off");
    self function_7653c765b6c7b815();
    return;
  }

  self.interact = interaction::function_2558ae94964fd952(self, &function_20f1677b1c96ff4e);
  self.interact interaction::function_316e9b54139e4683(&function_e0663760efa63485);
  self.interact.var_9c7d8a932434abba = [];

  if(level.var_bb86f77304f193c4.jailbreakpersist && isDefined(self.script_noteworthy)) {
    missiondata = save::function_1c77864e253647fc();
    var_e3ce483595d51c52 = missiondata.var_c7474a867aac7aeb[self.script_noteworthy];

    if(isarray(var_e3ce483595d51c52)) {
      self.interact.var_9c7d8a932434abba = arraycopy(var_e3ce483595d51c52);
    }
  }

  if(!var_ed8905a751897e2f) {
    self.rarity = rarity;
  } else {
    region = region_difficulty_manager::function_f9fbb630598afdc7(self.origin);

    if(isDefined(region)) {
      self.rarity = region.difficultyint;
    }
  }

  if(getdvarint(@ "hash_1358a7d0601a94b3", 0)) {
    self.rarity = 5;
  }

  function_9bef10b0b2479548(var_f86aff2e377524e, var_daa5d460d8f51374);
}

function function_455ec409a27f78d9(origin, var_daa5d460d8f51374, lifetimesec, var_c1c7c26aa973a28e = 1, var_d216574407cf834d = 0) {
  groundpos = getclosestpointonnavmesh(origin);
  groundpos = getgroundposition(groundpos, 12);
  yaw = 0;

  if(var_c1c7c26aa973a28e) {
    var_15b87925c6a486ab = 4;
    var_f17ae5e4614908c = 180 / var_15b87925c6a486ab;
    offset = 25;
    radius = 12;
    center = groundpos + (0, 0, 46);
    collisioncontents = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 0, 1);
    var_911356411b82de36 = 0;

    for(i = 0; i < var_15b87925c6a486ab; i++) {
      var_52370e667fc47d21 = i * var_f17ae5e4614908c;
      offsetvec = (cos(var_52370e667fc47d21) * offset, sin(var_52370e667fc47d21) * offset, 0);
      var_b9d8d1092177946c = 0;
      sign = -1;

      while(sign <= 1) {
        var_f1c1fc79b355943b = center + offsetvec * sign;
        clear = trace::sphere_trace_passed(var_f1c1fc79b355943b, var_f1c1fc79b355943b, radius, level.players, collisioncontents);

        if(clear) {
          var_b9d8d1092177946c++;
        }

        sign += 2;
      }

      if(var_b9d8d1092177946c > var_911356411b82de36) {
        yaw = var_52370e667fc47d21;
        var_911356411b82de36 = var_b9d8d1092177946c;

        if(var_b9d8d1092177946c == 2) {
          break;
        }
      }
    }
  }

  angles = (0, yaw, 0);
  var_4e26098e3f10d342 = spawn("script_model", groundpos);
  var_4e26098e3f10d342.angles = angles;
  var_4e26098e3f10d342 setModel(%"sat_electronics_exotic_upgrade_station");
  var_30ce7c93b34fba06 = var_4e26098e3f10d342 getlinkedscriptableinstance();
  var_4e26098e3f10d342.unresolved_collision_func = &function_bc5dc6d06c63ab42;
  var_30ce7c93b34fba06 init(0, 5, 0, var_daa5d460d8f51374, var_d216574407cf834d);
  var_30ce7c93b34fba06.var_a9f68714997a078a = var_30ce7c93b34fba06 getscriptableindex();
  thread function_9231034cccec89ba(var_4e26098e3f10d342, var_30ce7c93b34fba06, var_daa5d460d8f51374, lifetimesec);
  return var_4e26098e3f10d342;
}

function private function_9231034cccec89ba(var_4e26098e3f10d342, var_a9b0455fb65fdc37, var_daa5d460d8f51374, lifetimesec) {
  level endon(#"game_ended");
  var_a9b0455fb65fdc37 function_9bef10b0b2479548(1, var_daa5d460d8f51374);

  foreach(player in var_daa5d460d8f51374) {
    if(isDefined(player)) {
      var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(var_a9b0455fb65fdc37.var_a9f68714997a078a);
      player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
      player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
    }
  }

  if((lifetimesec ?? 0) <= 0) {
    return;
  }

  wait lifetimesec;

  if(var_4e26098e3f10d342) {
    var_4e26098e3f10d342 calloutmarkerping::function_608710c894185549();
    var_4e26098e3f10d342 setscriptablepartstate("body", "on_to_off_exotic");
    var_4e26098e3f10d342 function_7653c765b6c7b815();
  }

  if(var_a9b0455fb65fdc37) {
    var_a9b0455fb65fdc37.var_f1a75838ea8dbde3 = 1;
  }

  wait 4.5;

  if(var_4e26098e3f10d342) {
    var_4e26098e3f10d342 delete();
  }
}

function private function_20f1677b1c96ff4e(player) {
  if(self.interact.var_f86aff2e377524e == 0 || self.interact.var_9c7d8a932434abba[player.guid] || self.interact.var_1987e444154a0fbb && !arraycontains(self.interact.var_1987e444154a0fbb, player.guid)) {
    return;
  }

  weapon_obj = player getcurrentweapon();

  if(!function_8d7fec91b2a97bf0(weapon_obj)) {
    return;
  }

  if(function_b27b4b472fafc7a5(player, weapon_obj)) {
    return;
  }

  var_812e89c01f3a0131 = getdvarint(@ "hash_eb23aa83565a73bc", 1);

  if(var_812e89c01f3a0131) {
    self disablescriptableplayeruse(player);
  }

  weapondata = player item_weapon::function_92b8514cdacab7f9(weapon_obj);

  if(!isDefined(weapondata.itembundlename)) {
    logstring("[OB Jailbreak] No item bundle name found for weapon [" + (weapon_obj.basename ?? " ") + "] in player weapon data.");
  }

  interactiontype = function_5b24e7ebe902f131(player);

  if(!isDefined(self.var_f0e7237612bab9b5)) {
    self.var_f0e7237612bab9b5 = [];
  }

  self.var_f0e7237612bab9b5[player getguid()] = interactiontype;

  switch (interactiontype) {
    case 0:
      if(self.rarity == 5) {
        function_6d262e28d48033fd(player);
      } else {
        function_aec11c2d2f52b170(player);
      }

      break;
    case 1:
      function_395fbfe09aa064d0(player);
      break;
    case 2:
      function_a47171aaeeb7ecec(player);
      break;
    case 3:
      function_1fa8effb48bd714e(player);
      break;
    default:
      break;
  }

  if(var_812e89c01f3a0131) {
    self enablescriptableplayeruse(player);
  }
}

function private function_fa8f229869d89687(player, oldweaponobj, newweaponobj, var_4bf296ec45cb4519) {
  self notify(#"jbm_used");
  player notify(#"jbm_used");
  function_85d952527be976f9(player, oldweaponobj, newweaponobj);

  if(!self.var_f1a75838ea8dbde3) {
    switch (self.rarity) {
      case 1:
        self setscriptablepartstate("body", "active_scan_uncommon");
        break;
      case 2:
        self setscriptablepartstate("body", "active_scan_rare");
        break;
      case 3:
        self setscriptablepartstate("body", "active_scan_epic");
        break;
      case 4:
        self setscriptablepartstate("body", "active_scan_legendary");
        break;
      case 5:
        self setscriptablepartstate("body", "active_scan_exotic");
        break;
    }
  }

  if(self.rarity == 5) {
    player thread hud_message::showsplash("exotic_weapon_upgraded");
  }

  if(!var_4bf296ec45cb4519) {
    self.interact.var_9c7d8a932434abba[player.guid] = 1;

    if(isDefined(self.var_39636b9d4100c142[player.guid])) {
      self.var_39636b9d4100c142[player.guid] = undefined;
    }

    if(isDefined(self.var_3cda5ab65bc808cd[player.guid])) {
      self.var_3cda5ab65bc808cd[player.guid] = undefined;
    }

    if(isDefined(self.var_dc63dfd6702cb252[player.guid])) {
      self.var_dc63dfd6702cb252[player.guid] = undefined;
    }
  } else {
    if(!isDefined(self.var_83c202dd3cbfafbd)) {
      self.var_83c202dd3cbfafbd = [];
    }

    self.var_83c202dd3cbfafbd[player.guid] = newweaponobj.baseweaponlootid;
  }

  if(level.var_bb86f77304f193c4.jailbreakpersist && isDefined(self.script_noteworthy)) {
    missiondata = save::function_1c77864e253647fc();

    if(missiondata) {
      missiondata.var_c7474a867aac7aeb[self.script_noteworthy][player.guid] = 1;
    }
  }

  level thread overlord::playevent("tacb_wcjailbreaksuccess", [player]);
  player playsoundtoplayer("uin_jailbreak_upgrade_wpn_plr", player);
  level callback::callback(#"hash_91f2a0e70afebfe1", {
    #var_59686df32ed7b2f6: self, #var_348c69fddae40dc6: #"hash_51e40c907cc5dbce", #player: player
  });
}

function private function_85d952527be976f9(player, oldweaponobj, newweaponobj) {
  var_d841bda67fcec715 = weaponclipsize(newweaponobj);
  var_606e326e67df2a95 = utility::get_max_stock_ammo(newweaponobj, 0);
  oldammomod = player utility::callsharedfunc(#"ammo_mod", #"hash_cf1012c4d313de70", oldweaponobj);
  player takeweapon(oldweaponobj);
  player giveweapon(newweaponobj);
  player switchtoweapon(newweaponobj);
  player setweaponammoclip(newweaponobj, var_d841bda67fcec715);
  player setweaponammostock(newweaponobj, var_606e326e67df2a95);
  player utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", newweaponobj, oldammomod);

  if(player weapon::function_6b74ecd475e99b4(newweaponobj)) {
    player weapon::function_b4c9549dee5d0fc5(newweaponobj);
  }
}

function private function_aec11c2d2f52b170(player) {
  weaponobj = player getcurrentweapon();
  var_ea205d6c9da74974 = player item_weapon::function_fb81bd2fe070faa6(weaponobj);

  if(var_ea205d6c9da74974 >= self.rarity) {
    return;
  }

  player item_weapon::function_40e1cbd0e1f47d1a(weaponobj, self.rarity);
  function_fa8f229869d89687(player, weaponobj, weaponobj, 0);
}

function private function_6d262e28d48033fd(player) {
  weaponobj = player getcurrentweapon();
  var_ea205d6c9da74974 = player item_weapon::function_fb81bd2fe070faa6(weaponobj);

  if(var_ea205d6c9da74974 >= self.rarity) {
    return;
  }

  itembundlename = item_weapon::function_3da93a43aae4473d(weaponobj.basename, self.rarity);
  itembundle = isDefined(itembundlename) ? common_item::function_90c3e0c1fd55d6b6(itembundlename) : undefined;

  if(itembundle.rarity != self.rarity) {
    logstring("<dev string:x77>" + weaponobj.basename + "<dev string:x9a>" + self.rarity);
  } else {
    choice = function_b6e3bbf5deb7e0a4(player, weaponobj, itembundlename, undefined);

    if(choice != 0) {
      return;
    }
  }

  player item_weapon::function_40e1cbd0e1f47d1a(weaponobj, self.rarity);
  function_fa8f229869d89687(player, weaponobj, weaponobj, 0);
}

function private function_a7fa55e9770deddb(player) {
  weaponobj = player getcurrentweapon();
  var_984f6ed6dce715e6 = player utility::callsharedfunc(#"zombie", #"get_ammo_mod_name", weaponobj);

  if(!isDefined(self.var_3cda5ab65bc808cd)) {
    self.var_3cda5ab65bc808cd = [];
  }

  if(!isDefined(self.var_3cda5ab65bc808cd[player.guid])) {
    var_8a16e0b58bb9076a = getarraykeys(level.var_b7d9d7926154819d.var_10a4d370d1a7eda1);
    randomidx = randomint(var_8a16e0b58bb9076a.size);
    mod = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1[var_8a16e0b58bb9076a[randomidx]];
    var_a44c6e92e34525d7 = mod;

    if(var_8a16e0b58bb9076a.size > 1) {
      var_8a16e0b58bb9076a[randomidx] = var_8a16e0b58bb9076a[var_8a16e0b58bb9076a.size - 1];
      randomidx = randomint(var_8a16e0b58bb9076a.size - 1);
      var_a44c6e92e34525d7 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1[var_8a16e0b58bb9076a[randomidx]];
    }

    self.var_3cda5ab65bc808cd[player.guid] = {
      #var_a44c6e92e34525d7: var_a44c6e92e34525d7.ammomodname, #mod: mod.ammomodname
    };
  }

  if(var_984f6ed6dce715e6 == self.var_3cda5ab65bc808cd[player.guid].mod) {
    var_3b92061d4f7b8516 = self.var_3cda5ab65bc808cd[player.guid].var_a44c6e92e34525d7;
  } else {
    var_3b92061d4f7b8516 = self.var_3cda5ab65bc808cd[player.guid].mod;
  }

  var_c85b040bac1cd110 = player utility::callsharedfunc(#"ammo_mod", #"hash_ddbe3f904027bd04", var_3b92061d4f7b8516);
  var_5e345b7563120cc5 = {
    #new: {
      #id: var_c85b040bac1cd110, #name: var_3b92061d4f7b8516
    }
  };

  if(var_984f6ed6dce715e6 != "") {
    var_ab962fddd22e7b20 = player utility::callsharedfunc(#"ammo_mod", #"hash_ddbe3f904027bd04", var_984f6ed6dce715e6);
    var_5e345b7563120cc5.current = {
      #id: var_ab962fddd22e7b20, #name: var_984f6ed6dce715e6
    };
  }

  return var_5e345b7563120cc5;
}

function private function_a8a18ea346b8948f(player) {
  weaponobj = player getcurrentweapon();
  weapondata = player item_weapon::function_92b8514cdacab7f9(weaponobj);
  attachments = function_af10899d33befafb(weapondata.itembundlename);
  assert(attachments.size > 0, "<dev string:xa8>" + (weaponobj.basename ?? "<dev string:x10e>") + "<dev string:x110>");
  var_5bfcd810a4dc6d12 = function_41ae4a2d22dd1d2a(weaponobj);
  possibleattachments = attachments;

  if(isDefined(var_5bfcd810a4dc6d12)) {
    possibleattachments = [];

    foreach(attachment in attachments) {
      if(attachment != var_5bfcd810a4dc6d12) {
        possibleattachments[possibleattachments.size] = attachment;
      }
    }
  }

  var_5f429aeecb6159c4 = weaponobj.baseweaponlootid;

  if(!isDefined(self.var_39636b9d4100c142)) {
    self.var_39636b9d4100c142 = [];
  }

  if(!isDefined(self.var_39636b9d4100c142[player.guid])) {
    self.var_39636b9d4100c142[player.guid] = [];
  }

  if(!isDefined(self.var_39636b9d4100c142[player.guid][var_5f429aeecb6159c4]) || !arraycontains(possibleattachments, self.var_39636b9d4100c142[player.guid][var_5f429aeecb6159c4])) {
    self.var_39636b9d4100c142[player.guid][var_5f429aeecb6159c4] = possibleattachments[randomint(possibleattachments.size)];
  }

  var_cf38284f152c4402 = self.var_39636b9d4100c142[player.guid][var_5f429aeecb6159c4];
  var_5e345b7563120cc5 = {
    #new: {
      #lootid: loot::getlootidfromref(var_cf38284f152c4402), #name: var_cf38284f152c4402
    }
  };

  if(isDefined(var_5bfcd810a4dc6d12)) {
    var_5e345b7563120cc5.current = {
      #lootid: loot::getlootidfromref(var_5bfcd810a4dc6d12), #name: var_5bfcd810a4dc6d12
    };
  }

  return var_5e345b7563120cc5;
}

function private function_ace198ee358447(player, weaponobj, var_e7c1bdbd7379deb3) {
  var_e96aeb2cd1740bd2 = player utility::callsharedfunc(#"ammo_mod", #"hash_cf1012c4d313de70", weaponobj);
  player utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", weaponobj, var_e7c1bdbd7379deb3);
  var_4bf296ec45cb4519 = var_e96aeb2cd1740bd2 && var_e96aeb2cd1740bd2 != "";

  if(var_4bf296ec45cb4519) {
    if(!isDefined(self.var_dc63dfd6702cb252)) {
      self.var_dc63dfd6702cb252 = [];
    }

    if(!isDefined(self.var_dc63dfd6702cb252[player.guid])) {
      self.var_dc63dfd6702cb252[player.guid] = [];
    }

    self.var_dc63dfd6702cb252[player.guid][weaponobj.baseweaponlootid] = 2;

    if(!isDefined(self.var_3cda5ab65bc808cd)) {
      self.var_3cda5ab65bc808cd = [];
    }

    self.var_3cda5ab65bc808cd[player.guid] = {
      #var_a44c6e92e34525d7: var_e96aeb2cd1740bd2, #mod: var_e96aeb2cd1740bd2
    };
  }

  function_fa8f229869d89687(player, weaponobj, weaponobj, var_4bf296ec45cb4519);
}

function private function_c123d55d1e3ccea2(player, weaponobj, var_d3cd957048c5102, var_13ad4accca7d3399) {
  newweaponobj = weaponobj;
  var_4bf296ec45cb4519 = 0;

  if(var_13ad4accca7d3399) {
    newweaponobj = newweaponobj withoutattachment(var_13ad4accca7d3399);
    var_4bf296ec45cb4519 = 1;

    if(!isDefined(self.var_dc63dfd6702cb252)) {
      self.var_dc63dfd6702cb252 = [];
    }

    if(!isDefined(self.var_dc63dfd6702cb252[player.guid])) {
      self.var_dc63dfd6702cb252[player.guid] = [];
    }

    self.var_dc63dfd6702cb252[player.guid][weaponobj.baseweaponlootid] = 1;

    if(!isDefined(self.var_39636b9d4100c142)) {
      self.var_39636b9d4100c142 = [];
    }

    if(!isDefined(self.var_39636b9d4100c142[player.guid])) {
      self.var_39636b9d4100c142[player.guid] = [];
    }

    self.var_39636b9d4100c142[player.guid][weaponobj.baseweaponlootid] = var_13ad4accca7d3399;
  }

  newweaponobj = newweaponobj withattachment(var_d3cd957048c5102);
  function_fa8f229869d89687(player, weaponobj, newweaponobj, var_4bf296ec45cb4519);
}

function function_a47171aaeeb7ecec(player) {
  weaponobj = player getcurrentweapon();
  weapondata = player item_weapon::function_92b8514cdacab7f9(weaponobj);
  var_57eab0f6ffe4d113 = function_a7fa55e9770deddb(player);
  var_84af004635b0744f = undefined;

  if(isDefined(var_57eab0f6ffe4d113.new.id)) {
    player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_1", var_57eab0f6ffe4d113.new.id);
    player setclientomnvar("ui_ob_selectable_reward_is_weapon_trait_1", 1);
  }

  if(isDefined(var_57eab0f6ffe4d113.current.id)) {
    var_84af004635b0744f = weapondata.itembundlename;
    player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 1);
    player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_2", var_57eab0f6ffe4d113.current.id);
    player setclientomnvar("ui_ob_selectable_reward_is_weapon_trait_2", 1);
    player setclientomnvar("ui_ob_selectable_reward_is_new_1", 1);
  }

  player setclientomnvar("ui_ob_selectable_reward_conversion_id_1", 0);
  player setclientomnvar("ui_ob_selectable_reward_conversion_id_2", 0);
  choice = function_b6e3bbf5deb7e0a4(player, weaponobj, weapondata.itembundlename, var_84af004635b0744f);

  if(choice == 0) {
    function_ace198ee358447(player, weaponobj, var_57eab0f6ffe4d113.new.name);
  }
}

function function_395fbfe09aa064d0(player) {
  weaponobj = player getcurrentweapon();
  weapondata = player item_weapon::function_92b8514cdacab7f9(weaponobj);
  var_ee551c788a064ff0 = function_a8a18ea346b8948f(player);
  var_84af004635b0744f = undefined;

  if(isDefined(var_ee551c788a064ff0.current.lootid)) {
    var_84af004635b0744f = weapondata.itembundlename;
    player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 1);
    player setclientomnvar("ui_ob_selectable_reward_conversion_id_2", var_ee551c788a064ff0.current.lootid);
    player setclientomnvar("ui_ob_selectable_reward_is_weapon_trait_2", 1);
    player setclientomnvar("ui_ob_selectable_reward_is_new_1", 1);
  }

  if(isDefined(var_ee551c788a064ff0.new.lootid)) {
    player setclientomnvar("ui_ob_selectable_reward_conversion_id_1", var_ee551c788a064ff0.new.lootid);
    player setclientomnvar("ui_ob_selectable_reward_is_weapon_trait_1", 1);
  }

  player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_1", -1);
  player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_2", -1);
  choice = function_b6e3bbf5deb7e0a4(player, weaponobj, weapondata.itembundlename, var_84af004635b0744f);

  if(choice == 0) {
    function_c123d55d1e3ccea2(player, weaponobj, var_ee551c788a064ff0.new.name, var_ee551c788a064ff0.current.name);
  }
}

function function_1fa8effb48bd714e(player) {
  weaponobj = player getcurrentweapon();
  weapondata = player item_weapon::function_92b8514cdacab7f9(weaponobj);
  var_ee551c788a064ff0 = function_a8a18ea346b8948f(player);
  var_57eab0f6ffe4d113 = function_a7fa55e9770deddb(player);

  if(isDefined(var_57eab0f6ffe4d113.current.id)) {
    player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_1", var_57eab0f6ffe4d113.current.id);
    player setclientomnvar("ui_ob_selectable_reward_is_weapon_trait_1", 1);
  }

  player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_2", -1);

  if(isDefined(var_ee551c788a064ff0.current.lootid)) {
    player setclientomnvar("ui_ob_selectable_reward_conversion_id_2", var_ee551c788a064ff0.current.lootid);
    player setclientomnvar("ui_ob_selectable_reward_is_weapon_trait_2", 1);
  }

  player setclientomnvar("ui_ob_selectable_reward_conversion_id_1", 0);
  choice = function_b6e3bbf5deb7e0a4(player, weaponobj, weapondata.itembundlename, weapondata.itembundlename);

  if(choice == 0) {
    if(!isDefined(self.var_dc63dfd6702cb252)) {
      self.var_dc63dfd6702cb252 = [];
    }

    if(!isDefined(self.var_dc63dfd6702cb252[player.guid])) {
      self.var_dc63dfd6702cb252[player.guid] = [];
    }

    self.var_dc63dfd6702cb252[player.guid][weaponobj.baseweaponlootid] = 2;
    function_a47171aaeeb7ecec(player);
    return;
  }

  if(choice == 1) {
    if(!isDefined(self.var_dc63dfd6702cb252)) {
      self.var_dc63dfd6702cb252 = [];
    }

    if(!isDefined(self.var_dc63dfd6702cb252[player.guid])) {
      self.var_dc63dfd6702cb252[player.guid] = [];
    }

    self.var_dc63dfd6702cb252[player.guid][weaponobj.baseweaponlootid] = 1;
    function_395fbfe09aa064d0(player);
  }
}

function private function_e0663760efa63485(usable, player) {
  weapon_obj = player getcurrentweapon();
  var_ea205d6c9da74974 = player item_weapon::function_fb81bd2fe070faa6(weapon_obj);

  switch (usable.rarity) {
    case 1:
      player setclientomnvar("ui_interact_jailbreak_rarity", 1);
      break;
    case 2:
      player setclientomnvar("ui_interact_jailbreak_rarity", 2);
      break;
    case 3:
      player setclientomnvar("ui_interact_jailbreak_rarity", 3);
      break;
    case 4:
      player setclientomnvar("ui_interact_jailbreak_rarity", 4);
      break;
    case 5:
      player setclientomnvar("ui_interact_jailbreak_rarity", 7);
      break;
  }

  hintstring_obj = {
    #icon: undefined, #description: &"sat_ob/jailbreak_description", #title: &"sat_ob/jailbreak_title", #type: "HINT_GAMETYPE_SPECIFIC"};
  isexotic = usable.rarity == 5;

  if(isexotic) {
    hintstring_obj.title = &"sat_ob/jailbreak_exotic_title";
    interactiontype = usable function_5b24e7ebe902f131(player);

    switch (interactiontype) {
      case 0:
        hintstring_obj.description = &"sat_ob/jailbreak_exotic_description";
        break;
      case 1:
        hintstring_obj.description = &"sat_ob/jailbreak_exotic_add_attachment_description";
        break;
      case 2:
        hintstring_obj.description = &"sat_ob/jailbreak_exotic_add_mod_description";
        break;
      case 3:
        hintstring_obj.description = &"sat_ob/jailbreak_exotic_reroll_description";
        break;
      default:
        hintstring_obj.description = &"sat_ob/jailbreak_exotic_description";
        break;
    }
  }

  if(usable.interact.var_f86aff2e377524e == 0 || usable.interact.var_1987e444154a0fbb && !arraycontains(usable.interact.var_1987e444154a0fbb, player.guid)) {
    player setclientomnvar("ui_interact_jailbreak_is_locked", 1);

    if(usable.isexpired) {
      hintstring_obj.description = &"sat_ob/jailbreak_expired";
    } else {
      hintstring_obj.description = &"sat_ob/jailbreak_complete_to_use";
    }
  } else if(usable.interact.var_9c7d8a932434abba[player.guid]) {
    player setclientomnvar("ui_interact_jailbreak_is_locked", 1);
    hintstring_obj.description = &"sat_ob/jailbreak_already_used";
  } else if(!function_8d7fec91b2a97bf0(weapon_obj)) {
    player setclientomnvar("ui_interact_jailbreak_is_locked", 1);
    hintstring_obj.description = &"sat_ob/jailbreak_cannot_upgrade_weapon";
  } else if(var_ea205d6c9da74974 > usable.rarity && !isexotic) {
    player setclientomnvar("ui_interact_jailbreak_is_locked", 1);
    hintstring_obj.description = &"shared_hintstrings/current_weapon_rarity_better";
  } else if(usable function_b27b4b472fafc7a5(player, weapon_obj)) {
    player setclientomnvar("ui_interact_jailbreak_is_locked", 1);
    hintstring_obj.description = &"sat_ob/jailbreak_exotic_other_weapon_rerolled";
  } else if((!isexotic || interactiontype == 0) && var_ea205d6c9da74974 == usable.rarity) {
    player setclientomnvar("ui_interact_jailbreak_is_locked", 1);
    hintstring_obj.description = &"shared_hintstrings/current_weapon_rarity_same";
  } else {
    player setclientomnvar("ui_interact_jailbreak_is_locked", 0);
  }

  return hintstring_obj;
}

function function_9bef10b0b2479548(var_72b41427ddd671e, players) {
  self.interact.var_f86aff2e377524e = var_72b41427ddd671e;

  if(players) {
    self.interact.var_1987e444154a0fbb = [];

    foreach(player in players) {
      self.interact.var_1987e444154a0fbb[self.interact.var_1987e444154a0fbb.size] = player.guid;
    }
  } else {
    self.interact.var_1987e444154a0fbb = undefined;
  }

  if(var_72b41427ddd671e) {
    switch (self.rarity ?? 1) {
      case 1:
        self setscriptablepartstate("body", "off_to_on_uncommon");
        self setscriptablepartstate("jailbreak_icon", "on_uncommon");
        break;
      case 2:
        self setscriptablepartstate("body", "off_to_on_rare");
        self setscriptablepartstate("jailbreak_icon", "on_rare");
        break;
      case 3:
        self setscriptablepartstate("body", "off_to_on_epic");
        self setscriptablepartstate("jailbreak_icon", "on_epic");
        break;
      case 4:
        self setscriptablepartstate("body", "off_to_on_legendary");
        self setscriptablepartstate("jailbreak_icon", "on_legendary");
        break;
      case 5:
        self setscriptablepartstate("body", "off_to_on_exotic");
        self setscriptablepartstate("jailbreak_icon", "on_exotic");
        break;
    }

    return;
  }

  switch (self.rarity ?? 1) {
    case 1:
      self setscriptablepartstate("body", "off_uncommon");
      break;
    case 2:
      self setscriptablepartstate("body", "off_rare");
      break;
    case 3:
      self setscriptablepartstate("body", "off_epic");
      break;
    case 4:
      self setscriptablepartstate("body", "off_legendary");
      break;
    case 5:
      self setscriptablepartstate("body", "off_exotic");
      break;
  }
}

function private function_5b24e7ebe902f131(player) {
  if(self.rarity != 5) {
    return 0;
  }

  weaponobj = player getcurrentweapon();
  weapondata = player item_weapon::function_92b8514cdacab7f9(weaponobj);
  var_ea205d6c9da74974 = weapondata.rarity ?? 0;

  if(self.rarity > var_ea205d6c9da74974) {
    return 0;
  }

  attachments = function_af10899d33befafb(weapondata.itembundlename);
  var_5fda1e1df5ebb63d = function_7619a0c096e8bf15(weaponobj, attachments);
  var_a2e85163e0d0c352 = function_50964d2b5aee6dc9(player, weaponobj);
  var_85317e91c41cd874 = self.var_dc63dfd6702cb252[player.guid][weaponobj.baseweaponlootid];

  if(!var_5fda1e1df5ebb63d && !var_a2e85163e0d0c352) {
    return 0;
  }

  if(var_5fda1e1df5ebb63d && (!isDefined(function_41ae4a2d22dd1d2a(weaponobj)) || !var_a2e85163e0d0c352 || var_85317e91c41cd874 == 1)) {
    return 1;
  }

  if(var_a2e85163e0d0c352 && (!player utility::callsharedfunc(#"zombie", #"has_ammo_mod", weaponobj) || !var_5fda1e1df5ebb63d || var_85317e91c41cd874 == 2)) {
    return 2;
  }

  return 3;
}

function private function_8d7fec91b2a97bf0(weaponobj) {
  var_3f9b4d6dbd70e000 = weapon::isfistweaponobject(weaponobj) || weapon::iskillstreakweapon(weaponobj) || weapon::issuperweapon(weaponobj);
  return !var_3f9b4d6dbd70e000;
}

function private function_af10899d33befafb(itembundlename) {
  if(!isDefined(itembundlename)) {
    return [];
  }

  if(!isDefined(level.var_a594deb7300556fc)) {
    level.var_a594deb7300556fc = [];
  }

  if(isDefined(level.var_a594deb7300556fc[itembundlename])) {
    return level.var_a594deb7300556fc[itembundlename];
  }

  level.var_a594deb7300556fc[itembundlename] = [];
  attachmentslots = getscriptbundlefieldvalue(itembundlename, #"attachmentslots");

  foreach(entry in attachmentslots) {
    if(entry.slot == "conversionkit") {
      if(!entry.includeall) {
        foreach(attachment in entry.includelist) {
          level.var_a594deb7300556fc[itembundlename][level.var_a594deb7300556fc[itembundlename].size] = attachment.attachment;
        }
      }

      break;
    }
  }

  return level.var_a594deb7300556fc[itembundlename];
}

function private function_41ae4a2d22dd1d2a(weaponobj) {
  return weaponobj.conversionkit;
}

function private function_50964d2b5aee6dc9(player, weaponobj) {
  if(!player utility::callsharedfunc(#"ammo_mod", #"can_get_ammo_mod", weaponobj)) {
    return false;
  }

  var_e13265c6a256eeec = player utility::callsharedfunc(#"zombie", #"has_ammo_mod", weaponobj) ? 1 : 0;
  return level.var_b7d9d7926154819d.var_10a4d370d1a7eda1.size > var_e13265c6a256eeec;
}

function private function_7619a0c096e8bf15(weaponobj, var_dc5bfc0be879cb95) {
  return var_dc5bfc0be879cb95.size > 1 || var_dc5bfc0be879cb95.size == 1 && !weaponobj hasattachment(var_dc5bfc0be879cb95[0]);
}

function private function_b27b4b472fafc7a5(player, weaponobj) {
  return isDefined(self.var_83c202dd3cbfafbd[player.guid]) && self.var_83c202dd3cbfafbd[player.guid] != weaponobj.baseweaponlootid;
}

function private function_b6e3bbf5deb7e0a4(player, weaponobj, var_3325d0eb2231cf18, var_3325d3eb2231d5b1) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  machine = self;
  attachmentcount = 0;
  defaultattachments = getweapondefaultattachments(weaponobj);

  foreach(attachment in weaponobj.attachments) {
    if("conversionkit" == getattachmentslot(weaponobj, attachment)) {
      continue;
    }

    if(arraycontains(defaultattachments, attachment)) {
      continue;
    }

    if(!utility::callsharedfunc(#"weapons", #"attachmentisselectable", weaponobj, attachment)) {
      continue;
    }

    attachmentcount += 1;
  }

  player setclientomnvar("ui_ob_selectable_reward_num_attachments_1", minint(8, attachmentcount));
  player setclientomnvar("ui_ob_selectable_reward_num_attachments_2", minint(8, attachmentcount));
  player setclientomnvar("ui_ob_selectable_reward_is_jailbreak", 1);
  player thread function_2b2e5a0d4dff0567();
  choice = player namespace_1df2b87c9ee61204::function_55bae6c0c5e50953(self, var_3325d0eb2231cf18, var_3325d3eb2231d5b1);

  if(isDefined(player)) {
    player notify(#"hash_830996590df6bc4");
    player setclientomnvar("ui_ob_selectable_reward_is_jailbreak", 0);

    for(i = 0; i < 2; i++) {
      j = i + 1;
      player setclientomnvar("ui_ob_selectable_reward_id_" + j, 0);
      player setclientomnvar("ui_ob_selectable_reward_conversion_id_" + j, 0);
      player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_" + j, 0);
      player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_" + j, 0);
      player setclientomnvar("ui_ob_selectable_reward_num_attachments_" + j, 0);
      player setclientomnvar("ui_ob_selectable_reward_is_equipped_" + j, 0);
      player setclientomnvar("ui_ob_selectable_reward_is_new_" + j, 0);
      player setclientomnvar("ui_ob_selectable_reward_is_weapon_trait_" + j, 0);
    }
  }

  if(!isDefined(player) || !isDefined(machine) || weaponobj != player getcurrentweapon()) {
    return;
  }

  return choice;
}

function private function_2b2e5a0d4dff0567() {
  player = self;
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_830996590df6bc4");
  player waittill(#"weapon_change");

  if(isDefined(player)) {
    player notify(#"deactivate_ob_reward_select");
  }
}

function function_417f1da4dcd51dda() {
  var_2007867e0cbe557a = game_utility::getgametype() != "ob";

  if(var_2007867e0cbe557a) {
    devgui::function_9082edeb5db93280("OB/Exotic Machine/");
    devgui::add_devgui_command("Spawn Exotic Machine", "setsv cheat_ob_spawn_exotic_machine 1");
    devgui::function_77df7fe7dd273e10();
  }
}

function private function_bc5dc6d06c63ab42(hitent, penetration) {
  if(isPlayer(hitent) && isalive(hitent)) {
    position = hitent.origin;
    ground_pos = getgroundposition(position, 12);
    hitent setOrigin(ground_pos, 0);
  }
}

function function_65beb4d48e86186c(player, var_db82bf22d6e9396a) {
  weaponobj = player getcurrentweapon();

  if(!function_8d7fec91b2a97bf0(weaponobj)) {
    return;
  }

  weapondata = player item_weapon::function_92b8514cdacab7f9(weaponobj);
  attachments = function_af10899d33befafb(var_db82bf22d6e9396a ?? weapondata.itembundlename);
  var_5fda1e1df5ebb63d = function_7619a0c096e8bf15(weaponobj, attachments);

  if(!var_5fda1e1df5ebb63d) {
    return;
  }

  var_ce5b60579efa91fe = 0;
  newweaponobj = weaponobj;
  var_5bfcd810a4dc6d12 = function_41ae4a2d22dd1d2a(weaponobj);

  if(isDefined(var_5bfcd810a4dc6d12)) {
    foreach(idx, attachment in attachments) {
      if(attachment == var_5bfcd810a4dc6d12) {
        var_ce5b60579efa91fe = (idx + 1) % attachments.size;
        break;
      }
    }

    newweaponobj = weaponobj withoutattachment(var_5bfcd810a4dc6d12);
  }

  newattachment = attachments[var_ce5b60579efa91fe];
  newweaponobj = newweaponobj withattachment(newattachment);
  function_85d952527be976f9(player, weaponobj, newweaponobj);
  return newweaponobj;
}