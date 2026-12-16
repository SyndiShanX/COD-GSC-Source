/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27623f7ac600060c.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace interaction;

function init_interaction() {
  level.interacts = [];
  scriptable::scriptable_addusedcallback(&function_4ddfe29fd4ab9f1b);
  scriptable::scriptable_addautousecallback(&function_69474ee493f041c3);
  scriptable::function_9a667ada3074523a(&function_8d8ac2d64f7ebbc1);

  thread debug_interacts();
}

function function_2558ae94964fd952(scriptable, on_use_function, var_aa860069b9a5fc3c, var_eacc7d96bf73810e, var_cb59bd052b2a21cd, rumble = 0) {
  assert(!isent(scriptable) && scriptable isscriptableinstance(), "<dev string:x24>");
  assert(!arraycontains(level.interacts, scriptable));
  scriptable.var_d8e3b07237845727 = [];
  scriptable.var_ac8ffcf4a10f3e6d = [];
  scriptable.var_9718e0be9c5d54dd = [];
  scriptable.rumble = rumble;

  if(isDefined(on_use_function)) {
    scriptable function_9dc19595e406d839(on_use_function);
  }

  if(isDefined(var_aa860069b9a5fc3c)) {
    scriptable.var_ac8ffcf4a10f3e6d[scriptable.var_ac8ffcf4a10f3e6d.size] = var_aa860069b9a5fc3c;
  }

  if(isDefined(var_eacc7d96bf73810e)) {
    scriptable.var_9718e0be9c5d54dd[scriptable.var_9718e0be9c5d54dd.size] = var_eacc7d96bf73810e;
  }

  if(isDefined(var_cb59bd052b2a21cd)) {
    scriptable function_316e9b54139e4683(var_cb59bd052b2a21cd);
  }

  scriptable thread function_7c26a0a669792cbe();
  level.interacts[level.interacts.size] = scriptable;
  return scriptable;
}

function register_interact(org_or_ent, radius, use_callback, var_b2107da793be51f7, hint_string_arg, var_8371966544a3925c, var_6449a2acc5169b28, var_baf60cfe582e3a78, rumble = 0) {
  ent = undefined;

  if(isvector(org_or_ent)) {
    ent = spawn("script_origin", org_or_ent);
    ent.targetname = "register_interact";

    if(!isDefined(ent)) {
      print("<dev string:xa5>");
      return;
    }
  } else {
    ent = org_or_ent;
  }

  assert(isent(ent));
  assert(!isDefined(use_callback) || isfunction(use_callback));
  ent.rumble = rumble;
  ent makeusable();

  if(isvalidmissile(ent)) {
    ent enablemissilehint(1);
  }

  if(isDefined(var_b2107da793be51f7)) {
    if(!isfunction(var_b2107da793be51f7)) {
      ent setHintString(var_b2107da793be51f7);
    } else {
      ent function_316e9b54139e4683(var_b2107da793be51f7);
    }
  }

  ent sethintstringparams(hint_string_arg, var_8371966544a3925c);

  if(!isDefined(radius)) {
    radius = 64;
  }

  ent setuserange(radius);
  ent.var_cfb168905b4e59ca = radius;
  ent.b_rumble = var_6449a2acc5169b28 ? 0 : 1;
  ent function_9dc19595e406d839(use_callback);
  ent thread function_3149976002d296c8();
  ent thread function_7c26a0a669792cbe();
  ent setusefov(360);

  if(isDefined(var_baf60cfe582e3a78)) {
    ent setCursorHint(var_baf60cfe582e3a78);
  } else if(isDefined(level.gamemodebundle.var_da7da5cf9889933d) && getdvarint(@ "hash_dcbb04e69339acca", 0) != 1) {
    ent setCursorHint(level.gamemodebundle.var_da7da5cf9889933d);
  } else {
    ent setCursorHint("HINT_NOICON");
  }

  assert(isarray(level.interacts), "<dev string:xd1>");
  level.interacts[level.interacts.size] = ent;
  return ent;
}

function function_9dc19595e406d839(use_callback) {
  assert(isfunction(use_callback), "<dev string:x14b>");
  self.var_d8e3b07237845727 = [use_callback];
}

function function_f79442a47b0daabe(var_90883936fa001f66) {
  assert(isarray(var_90883936fa001f66), "<dev string:x16d>");

  foreach(use_callback in var_90883936fa001f66) {
    assert(isfunction(use_callback), "<dev string:x14b>");
  }

  self.var_d8e3b07237845727 = var_90883936fa001f66;
}

function function_91a222c02d62113e(use_callback) {
  assert(isfunction(use_callback), "<dev string:x14b>");
  assert(isDefined(self.var_d8e3b07237845727), "<dev string:x191>");
  self.var_d8e3b07237845727[self.var_d8e3b07237845727.size] = use_callback;
}

function function_316e9b54139e4683(hint_callback) {
  if(isDefined(hint_callback)) {
    assert(isfunction(hint_callback));
    self.interact_hint_callback = hint_callback;
    return;
  }

  self.interact_hint_callback = undefined;
}

function function_303bcca6287d3d71(var_3f6e1d654b8e3cb5) {
  if(isDefined(var_3f6e1d654b8e3cb5)) {
    assert(isfunction(var_3f6e1d654b8e3cb5));
    self.var_1e6940caec363c36 = var_3f6e1d654b8e3cb5;
    return;
  }

  self.var_1e6940caec363c36 = undefined;
}

function function_af52852574b123e1(hint_string, hint_string_arg, var_8371966544a3925c) {
  assert(self isusable());

  if(isDefined(hint_string)) {
    self setHintString(hint_string);
  }

  self sethintstringparams(hint_string_arg, var_8371966544a3925c);
}

function function_60b706fd77d9c933(radius) {
  assert(self isusable());

  if(isDefined(radius)) {
    self setuserange(radius);
    self.var_cfb168905b4e59ca = radius;
  }
}

function function_3d5329c553924b3() {
  self.var_bb46d5a7ea3aae62 = 1;
}

function function_e4a4753e6eac02d7() {
  self.var_69c82d94dce882a5 = 1;
}

function function_351e9c92dc1c6b4d() {
  self.var_84e0ce18864454a8 = 1;
}

function function_c20d98995f855f91() {
  self.var_ded8391a8299262 = 1;
}

function function_221183d25494e417(player) {
  if(!isPlayer(player)) {
    return true;
  }

  if(!self.var_69c82d94dce882a5 && player.interactions_disabled) {
    return false;
  }

  if(!self.var_bb46d5a7ea3aae62) {
    return true;
  }

  if(!self.var_84e0ce18864454a8 && player.insertingarmorplate || !self.var_ded8391a8299262 && player isswitchingweapon()) {
    return false;
  }

  currentweapon = player getcurrentweapon();

  if(weapon::iskillstreakweapon(currentweapon)) {
    return false;
  }

  return true;
}

function private function_5c54b42cc8a81a6e(player) {
  if(isPlayer(player)) {
    player playRumbleOnEntity("use_interact");
  }
}

function private function_3149976002d296c8() {
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"trigger", player);

    if(function_221183d25494e417(player)) {
      regiondifficulty = "none";
      poiname = "none";
      usetype = "none";

      if(isfunction(level.var_bb131187d6741752)) {
        regiondifficulty = [[level.var_bb131187d6741752]](self.origin);
      }

      if(utility::issharedfuncdefined(#"poi", #"hash_fe54bf4de36dcd3e")) {
        poiname = utility::callsharedfunc(#"poi", #"hash_fe54bf4de36dcd3e", self.origin);
      }

      if(isDefined(self.model)) {
        usetype = self.model;
      }

      if((!isDefined(usetype) || usetype == "" || usetype == "none") && isDefined(self.var_5a1a15178b1060b3)) {
        usetype = self.var_5a1a15178b1060b3;
      }

      if(isDefined(usetype) && isDefined(poiname) && isDefined(regiondifficulty) && isDefined(self) && isDefined(self.origin) && isDefined(player)) {
        player dlog_recordplayerevent("dlog_event_player_interaction", ["interaction_x", self.origin[0], "interaction_y", self.origin[1], "interaction_z", self.origin[2], "interaction_poi", poiname, "threat_level", regiondifficulty, "type", usetype]);
      }

      foreach(callback in self.var_d8e3b07237845727) {
        if(isfunction(callback)) {
          if(self.rumble) {
            function_5c54b42cc8a81a6e(player);
          }

          self thread[[callback]](player);
        }
      }
    }

    waitframe();
  }
}

function private function_7c26a0a669792cbe() {
  self waittill(#"death");
  level.interacts = arrayremove(level.interacts, self);
}

function private function_4ddfe29fd4ab9f1b(instance, part, state, player, bautouse, usestring) {
  e_container = undefined;

  if(isDefined(instance) && arraycontains(level.interacts, instance)) {
    e_container = instance;
  } else if(isDefined(instance) && isDefined(instance.entity) && arraycontains(level.interacts, instance.entity)) {
    e_container = instance.entity;
  }

  if(!isDefined(e_container)) {
    return;
  }

  if(e_container function_221183d25494e417(player)) {
    regiondifficulty = "none";
    poiname = "none";

    if(!isDefined(usestring)) {
      usestring = "none";
    }

    if(usestring == "none" && isstring(e_container.var_746b2f5b32febd08)) {
      usestring = e_container.var_746b2f5b32febd08;
    }

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](e_container.origin);
    }

    if(utility::issharedfuncdefined(#"poi", #"hash_fe54bf4de36dcd3e")) {
      poiname = utility::callsharedfunc(#"poi", #"hash_fe54bf4de36dcd3e", e_container.origin);
    }

    player dlog_recordplayerevent("dlog_event_player_interaction", ["interaction_x", e_container.origin[0], "interaction_y", e_container.origin[1], "interaction_z", e_container.origin[2], "interaction_poi", poiname, "threat_level", regiondifficulty, "type", usestring]);

    foreach(callback in e_container.var_d8e3b07237845727) {
      if(isfunction(callback)) {
        if(e_container.rumble) {
          function_5c54b42cc8a81a6e(player);
        }

        e_container thread[[callback]](player);
      }
    }
  }
}

function private function_69474ee493f041c3(instance, part, state, player, bautouse, usestring) {
  e_container = undefined;

  if(isDefined(instance) && arraycontains(level.interacts, instance)) {
    e_container = instance;
  } else if(isDefined(instance) && isDefined(instance.entity) && arraycontains(level.interacts, instance.entity)) {
    e_container = instance.entity;
  }

  if(!isDefined(e_container)) {
    return;
  }

  foreach(callback in e_container.var_ac8ffcf4a10f3e6d) {
    if(isfunction(callback)) {
      if(e_container.rumble) {
        function_5c54b42cc8a81a6e(player);
      }

      e_container[[callback]](player);
    }
  }
}

function private function_8d8ac2d64f7ebbc1(instance, part, state, player, useduration) {
  e_container = undefined;

  if(isDefined(instance) && arraycontains(level.interacts, instance)) {
    e_container = instance;
  } else if(isDefined(instance) && isDefined(instance.entity) && arraycontains(level.interacts, instance.entity)) {
    e_container = instance.entity;
  }

  if(!(isDefined(e_container) && isDefined(e_container.var_9718e0be9c5d54dd))) {
    return;
  }

  foreach(callback in e_container.var_9718e0be9c5d54dd) {
    if(isfunction(callback)) {
      e_container[[callback]](player);
    }
  }
}

function private debug_interacts() {
  devgui::function_9082edeb5db93280("<dev string:x1b8>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c9>", "<dev string:x1db>", &function_4ee872f05b396315, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ed>", "<dev string:x20a>", &function_3e5dbd1d13df8717);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x227>", "<dev string:x244>", &function_ce8472659925091e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x260>", "<dev string:x27e>", &function_4aad845c21acb2e0);
  devgui::function_77df7fe7dd273e10();
}

function private function_4ee872f05b396315() {
  pos = devgui::function_97024c0a6d1256a6();
  interact = register_interact(pos);
  interact function_af52852574b123e1(&"cp_zmb_interactions/purchase_area", &"cp_zmb_interactions/enter_this_area", 100);
}

function private function_3e5dbd1d13df8717() {
  pos = devgui::function_97024c0a6d1256a6();
  item = spawnscriptable("<dev string:x28f>", pos, (0, 0, 0));
  function_2558ae94964fd952(item, &function_6186857a9e3a6cc8, &function_fcf66c3c1dc29370, &function_7ec974a0ad7ae83a);
}

function private function_6186857a9e3a6cc8(player) {
  self freescriptable();
}

function private function_fcf66c3c1dc29370(player) {
  recordline(self.origin, self.origin + (0, 0, 72));
  record3dtext("<dev string:x29d>", self.origin + (0, 0, 72));
}

function private function_7ec974a0ad7ae83a(player) {
  recordline(self.origin, self.origin + (0, 0, 72));
  record3dtext("<dev string:x2ab>", self.origin + (0, 0, 72));
}

function private function_ce8472659925091e() {
  pos = devgui::function_97024c0a6d1256a6();
  interact = register_interact(pos);
  interact function_316e9b54139e4683(&function_8dfee84c254e7fe0);
}

function private function_8dfee84c254e7fe0(usable, player) {
  current_weapon = player getcurrentweapon();

  if(current_weapon.ismelee) {
    return {
      #string: &"cp_zmb_interactions/upgrade_weapon_fail", #type: "<dev string:x2bc>"};
  }

  return {
    #params: [0, 100], #string: &"cp_zmb_interactions/upgrade_weapon_generic", #type: "<dev string:x2ca>"};
}

function private function_4aad845c21acb2e0() {
  level endon(#"game_ended");

  while(true) {
    waitframe();

    if(!isDefined(level.interacts)) {
      continue;
    }

    foreach(interact_ent in level.interacts) {
      if(!isDefined(interact_ent)) {
        continue;
      }

      if(isDefined(interact_ent.var_cfb168905b4e59ca)) {
        utility::draw_circle(interact_ent.origin, interact_ent.var_cfb168905b4e59ca, (1, 0, 0), 1, 1, 1);
      }

      record3dtext("<dev string:x2d6>", interact_ent.origin + (0, 0, 32));
    }
  }
}

# /