/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67a10655a8a01b15.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\objidpoolmanager;

#namespace assassin;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_f31ce4140ed08fc2);
}

function function_f31ce4140ed08fc2(params) {
  bundle = level.perkbundles["specialty_assassin"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_assassin", &setassassin, &unsetassassin, ["specialty_vendetta"], &initassassin);
  }
}

function initassassin() {
  bundle = level.perkbundles["specialty_assassin"];
  level.var_6f47ece75eebb413 = spawnStruct();
  level_info = level.var_6f47ece75eebb413;
  assert(isstruct(level_info));
  level_info.assassins = [];
  level_info.assassintargets = [];
  level_info.bundle = bundle;
  level_info.var_7cf5f5c633c1bf5a = {
    #objids: []
  };
  callback::add(#"player_death", &assassinonkill);
}

function setassassin() {
  level_info = level.var_6f47ece75eebb413;

  if(!isDefined(level_info)) {
    return;
  }

  var_b64cad84f5b9226d = level_info.assassins.size == 0;
  level_info.assassins[self getentitynumber()] = self;

  if(var_b64cad84f5b9226d) {
    function_87941df9d391c5bf();
  }

  function_28654279ff13d2d7();
}

function unsetassassin() {
  level_info = level.var_6f47ece75eebb413;

  if(!isDefined(level_info)) {
    return;
  }

  level_info.assassins[self getentitynumber()] = undefined;
  function_abb054b2a5bbd34f();
}

function assassinonkill(deathdata) {
  level_info = level.var_6f47ece75eebb413;

  if(level_info.assassins.size == 0) {
    return;
  }

  attacker = deathdata.attacker;

  if(!isPlayer(attacker)) {
    return;
  }

  victim = deathdata.victim;

  if(!isPlayer(victim)) {
    return;
  }

  if(attacker == victim) {
    return;
  }

  if(attacker.killcountthislife >= level_info.bundle.var_941c09a372f0c22e) {
    function_704d402fd2e0b1d1(attacker);
  }

  var_4ce87cc797f1469d = victim getentitynumber();

  if(isDefined(level_info.assassintargets[var_4ce87cc797f1469d])) {
    if(isDefined(level_info.assassins[attacker getentitynumber()])) {
      bundle = level_info.bundle;
      model = attacker function_280dbc267d75edb4(bundle, victim.killcountthislife);

      if(isDefined(model)) {
        victim dropassassinbag(attacker, model);
      }

      if(isxhash(bundle.assassin_target_killed_bonus_score)) {
        var_dbd43a8b925f566f = level.sharedfuncs[#"player"][#"doscoreevent"];

        if(isDefined(var_dbd43a8b925f566f)) {
          attacker thread[[var_dbd43a8b925f566f]](bundle.assassin_target_killed_bonus_score);
        }
      }
    }

    function_5c2bcbf1d014e0c6(var_4ce87cc797f1469d);
  }
}

function function_28654279ff13d2d7() {
  level_info = level.var_6f47ece75eebb413;

  if(level_info.assassintargets.size == 0) {
    return;
  }

  var_5956efc838d66a3a = level.sharedfuncs[#"objective"][#"showtoplayer"];

  if(isDefined(var_5956efc838d66a3a)) {
    assassinteam = self.team;

    foreach(assassintarget in level_info.assassintargets) {
      if(!isPlayer(assassintarget)) {
        continue;
      }

      if(assassinteam == assassintarget.team) {
        continue;
      }

      iconobjid = level_info.var_7cf5f5c633c1bf5a.objids[assassintarget getentitynumber()];

      if(!isDefined(iconobjid)) {
        continue;
      }

      [[var_5956efc838d66a3a]](iconobjid, self);
    }
  }
}

function function_abb054b2a5bbd34f() {
  level_info = level.var_6f47ece75eebb413;

  if(level_info.assassintargets.size == 0) {
    return;
  }

  var_560f3d69cba3cac2 = level.sharedfuncs[#"objective"][#"hidefromplayer"];

  if(isDefined(var_560f3d69cba3cac2)) {
    foreach(assassintarget in level_info.assassintargets) {
      if(!isPlayer(assassintarget)) {
        continue;
      }

      iconobjid = level_info.var_7cf5f5c633c1bf5a.objids[assassintarget getentitynumber()];

      if(!isDefined(iconobjid)) {
        continue;
      }

      [[var_560f3d69cba3cac2]](iconobjid, self);
    }
  }
}

function function_87941df9d391c5bf() {
  level_info = level.var_6f47ece75eebb413;

  foreach(target in level_info.assassintargets) {
    if(isPlayer(target)) {
      function_704d402fd2e0b1d1(target);
    }
  }
}

function function_704d402fd2e0b1d1(target) {
  level_info = level.var_6f47ece75eebb413;
  targetentnum = target getentitynumber();

  if(!isDefined(level_info.assassintargets[targetentnum])) {
    level_info.assassintargets[targetentnum] = target;
  }

  if(level_info.assassins.size == 0) {
    return;
  }

  if(isDefined(level_info.var_7cf5f5c633c1bf5a.objids[targetentnum])) {
    return;
  }

  var_d099a4b088c802e5 = level.sharedfuncs[#"game"][#"createobjectivehidden"];

  if(isfunction(var_d099a4b088c802e5)) {
    iconobjid = target[[var_d099a4b088c802e5]](level_info.bundle.assassin_minimap_icon, 1, 1, "icon_regular");
    level_info.var_7cf5f5c633c1bf5a.objids[targetentnum] = iconobjid;
    var_6c42a8f7d5d26fea = level.sharedfuncs[#"objective"][#"setminimapalphafromentity"];

    if(isDefined(var_6c42a8f7d5d26fea)) {
      [[var_6c42a8f7d5d26fea]](iconobjid, 1);
    }
  }

  if(isDefined(iconobjid)) {
    objidpoolmanager::function_e4d6a71507372662(iconobjid, 0);
    targetteam = target.team;

    foreach(assassin in level_info.assassins) {
      if(!isPlayer(assassin)) {
        continue;
      }

      if(targetteam == assassin.team) {
        continue;
      }

      objidpoolmanager::objective_playermask_addshowplayer(iconobjid, assassin);
      target.var_1425551d5d50527a[assassin getentitynumber()] = 1;
    }
  }
}

function function_5c2bcbf1d014e0c6(targetentnum) {
  level_info = level.var_6f47ece75eebb413;
  iconobjid = level_info.var_7cf5f5c633c1bf5a.objids[targetentnum];

  if(isDefined(iconobjid)) {
    var_84d98283324fa83e = level.sharedfuncs[#"objective"][#"hidefromall"];

    if(isfunction(var_84d98283324fa83e)) {
      [[var_84d98283324fa83e]](iconobjid);
    }

    var_4bae1d302a2a086a = level.sharedfuncs[#"game"][#"returnobjectiveid"];

    if(isfunction(var_4bae1d302a2a086a)) {
      [[var_4bae1d302a2a086a]](iconobjid);
    }

    level_info.var_7cf5f5c633c1bf5a.objids[targetentnum] = undefined;
  }

  level_info.assassintargets[targetentnum] = undefined;
  target = getentbynum(targetentnum);

  if(target) {
    target.var_1425551d5d50527a = [];
  }
}

function dropassassinbag(attacker, model) {
  bag = spawn("script_model", self.origin);
  bag setModel(model);
  bag.angles = (0, 0, 0);
  bag.owner = self;
  bag thread function_24e6ba3bf0515c29(attacker, self);
}

function function_24e6ba3bf0515c29(attacker, victim) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f34190dc145ee9dd");
  level_info = level.var_6f47ece75eebb413;
  bundle = level_info.bundle;
  self.trigger = spawn("trigger_radius", self.origin, 0, 36, 36);
  self showonlytoplayer(attacker);
  thread assassinbag_timeout();
  var_ad74393df579cd03 = victim.killcountthislife;

  while(true) {
    self.trigger waittill(#"trigger", player);

    if(player == attacker) {
      self notify(#"hash_8cde7b82b9a62226");
      var_dbd43a8b925f566f = level.sharedfuncs[#"player"][#"doscoreevent"];

      if(isDefined(var_dbd43a8b925f566f)) {
        if(isxhash(bundle.var_527138a550e65fc1)) {
          attacker thread[[var_dbd43a8b925f566f]](bundle.var_527138a550e65fc1);
        }

        if(isxhash(bundle.var_26b3a363aad41e29)) {
          var_2b8e8a392ecc38ce = var_ad74393df579cd03 - bundle.var_941c09a372f0c22e;

          if(var_2b8e8a392ecc38ce > 0) {
            attacker thread function_e5676fdb09f91f17(var_2b8e8a392ecc38ce, bundle, var_dbd43a8b925f566f);
          }
        }
      }

      assassinbag_delete();
    }
  }
}

function private function_e5676fdb09f91f17(var_2b8e8a392ecc38ce, bundle, var_dbd43a8b925f566f) {
  if(var_2b8e8a392ecc38ce <= 0) {
    return;
  }

  self endon(#"disconnect");
  waitframe();

  for(i = 0; i < var_2b8e8a392ecc38ce; i++) {
    waitframe();

    if(!isDefined(self)) {
      return;
    }

    self thread[[var_dbd43a8b925f566f]](bundle.var_26b3a363aad41e29);
  }
}

function private function_280dbc267d75edb4(bundle, kills) {
  if(!isDefined(bundle.var_bae8957cbf51547a)) {
    return;
  }

  pickedpack = undefined;

  foreach(packinfo in bundle.var_bae8957cbf51547a) {
    if(isDefined(packinfo.var_4ee8bb58e5eab5c9)) {
      if(kills >= packinfo.kills) {
        if(!isDefined(pickedpack) || pickedpack.kills < packinfo.kills) {
          pickedpack = packinfo;
        }
      }
    }
  }

  if(isDefined(pickedpack.var_4ee8bb58e5eab5c9)) {
    return pickedpack.var_4ee8bb58e5eab5c9;
  }
}

function assassinbag_timeout() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_8cde7b82b9a62226");
  bag_lifetime = level.var_6f47ece75eebb413.bundle.assassin_bag_lifetime;

  if(!isDefined(bag_lifetime)) {
    return;
  }

  wait bag_lifetime;
  self notify(#"hash_f34190dc145ee9dd");
  assassinbag_delete();
}

function assassinbag_delete() {
  self.trigger delete();
  self delete();
}