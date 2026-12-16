/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_metabones.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_summon.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_1f09b8ce1a35ed60;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_hermes";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function function_e2f429afad625319() {
  self.var_4eaa94d89ba8b4a8 = ["head_back_le", "head_back_ri", "head_front_le", "head_front_ri"];
  self.var_c5b35bf55018a14c = ["leg_back_le", "leg_back_ri", "leg_front_le", "leg_front_ri", "leg_middle_le", "leg_middle_ri"];
  self.var_108bb6a17259e52d = arraycombine(self.var_4eaa94d89ba8b4a8, ["head_middle_le", "head_middle_ri"]);
  self.var_7609c33ae89938da = [];

  foreach(head in self.var_4eaa94d89ba8b4a8) {
    self.var_7609c33ae89938da[head] = "attached";
  }

  metabone::function_b68bd9932f284448(&function_62d8817f59f7b592);
  metabone::function_23dfe92664fb40fd(&function_d214ccd3061c44c9);
}

function function_8b6130e8ff68a1a5(var_cdca89bc3ffd7e2c) {
  foreach(var_569abe758faff7ac in self.var_c5b35bf55018a14c) {
    metabone::function_169ab69956ed127(var_569abe758faff7ac, 1);
  }
}

function function_343158931a6545a6(metabone_name) {
  var_48fec4c3728ccce9 = arraycontains(self.var_4eaa94d89ba8b4a8, metabone_name);

  if(var_48fec4c3728ccce9) {
    return (self.var_7609c33ae89938da[metabone_name] == "exposed");
  }

  return false;
}

function function_579ea20e41126f88(metabone_name) {
  var_48fec4c3728ccce9 = arraycontains(self.var_4eaa94d89ba8b4a8, metabone_name);

  if(var_48fec4c3728ccce9) {
    return (self.var_7609c33ae89938da[metabone_name] == "attached");
  }

  return false;
}

function function_66c215ed142159(metabone_name) {
  var_66c215ed142159 = metabone_name && arraycontains(self.var_108bb6a17259e52d, metabone_name) && !arraycontains(self.var_4eaa94d89ba8b4a8, metabone_name);

  if(var_66c215ed142159) {
    return true;
  }

  return false;
}

function function_a2c92859bf1bf97(var_cdca89bc3ffd7e2c) {
  var_33050bef0ed420ea = [];

  foreach(head in var_cdca89bc3ffd7e2c.var_4eaa94d89ba8b4a8) {
    if(var_cdca89bc3ffd7e2c.var_7609c33ae89938da[head] == "attached") {
      var_33050bef0ed420ea[var_33050bef0ed420ea.size] = head;
    }
  }

  return var_33050bef0ed420ea;
}

function function_988400f6cf785828(var_cdca89bc3ffd7e2c) {
  var_33050bef0ed420ea = [];

  foreach(head in var_cdca89bc3ffd7e2c.var_4eaa94d89ba8b4a8) {
    if(var_cdca89bc3ffd7e2c.var_7609c33ae89938da[head] == "attached" || var_cdca89bc3ffd7e2c.var_7609c33ae89938da[head] == "exposed") {
      var_33050bef0ed420ea[var_33050bef0ed420ea.size] = head;
    }
  }

  return var_33050bef0ed420ea;
}

function function_eaf580d6c9be8fa2(var_cdca89bc3ffd7e2c, var_bfd513c716912b02 = 0) {
  if(var_bfd513c716912b02) {
    return var_cdca89bc3ffd7e2c.var_108bb6a17259e52d;
  }

  return var_cdca89bc3ffd7e2c.var_4eaa94d89ba8b4a8;
}

function function_fd9c57b4e99c1b3e(head) {
  return "j_" + head;
}

function function_5ae8f1abadd9aea6(var_cdca89bc3ffd7e2c, disabled) {
  if(disabled) {
    var_6915af1933c2e5df = function_988400f6cf785828(var_cdca89bc3ffd7e2c);
    var_cdca89bc3ffd7e2c.var_403a66d89164c5bd = var_6915af1933c2e5df;

    foreach(head in var_6915af1933c2e5df) {
      var_cdca89bc3ffd7e2c metabone::function_169ab69956ed127(head, 0);

      if(var_cdca89bc3ffd7e2c function_343158931a6545a6(head)) {
        var_cdca89bc3ffd7e2c utility::function_7c10ea82c1e305b8(head, "exposed_none");
      }
    }

    return;
  }

  if(var_cdca89bc3ffd7e2c.var_403a66d89164c5bd) {
    foreach(head in var_cdca89bc3ffd7e2c.var_403a66d89164c5bd) {
      var_cdca89bc3ffd7e2c metabone::function_169ab69956ed127(head, 1);

      if(var_cdca89bc3ffd7e2c function_343158931a6545a6(head)) {
        var_cdca89bc3ffd7e2c utility::function_7c10ea82c1e305b8(head, "exposed");
      }
    }

    var_cdca89bc3ffd7e2c.var_403a66d89164c5bd = undefined;
  }
}

function function_3bcda9006a018fdc(var_cdca89bc3ffd7e2c) {
  var_33050bef0ed420ea = function_988400f6cf785828(var_cdca89bc3ffd7e2c);
  var_33050bef0ed420ea = arrayrandomize(var_33050bef0ed420ea);

  foreach(head in var_33050bef0ed420ea) {
    var_cdca89bc3ffd7e2c metabone::destroy_metabone(head);
    var_cdca89bc3ffd7e2c utility::function_7c10ea82c1e305b8(head, "destroyed");
    wait randomfloatrange(0.2, 0.3);
  }
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;
  var_48fec4c3728ccce9 = arraycontains(self.var_4eaa94d89ba8b4a8, metabone_name);
  var_a526d2f8518f282d = arraycontains(self.var_c5b35bf55018a14c, metabone_name);
  var_52839237459c1395 = metabone::function_81906360882441d4(metabone_name);
  new_state = "destroyed";

  if(var_48fec4c3728ccce9 && var_52839237459c1395 == "attached" && !utility::ent_flag("marked_for_death")) {
    new_state = "exposed";
  }

  if(var_48fec4c3728ccce9) {
    self.var_8e5c74439fd70703 = params.eattacker;
    utility::ent_flag_set("head_state_recently_changed");
    thread utility::ent_flag_clear_delayed("head_state_recently_changed", 4);
  }

  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, new_state);

    if(var_48fec4c3728ccce9) {
      if(new_state == "exposed") {
        metabone::set_metabone_state(metabone_name, new_state);
        metabone::function_169ab69956ed127(metabone_name, 1);
        function_d1031e3042e173a5(self);
      }

      self.var_7609c33ae89938da[metabone_name] = new_state;
    }
  }
}

function function_d1031e3042e173a5(var_cdca89bc3ffd7e2c, var_c652e1dbebef1dfa = function_d9a7ce5c5d826083(self)) {
  var_d6eefe3eb241f319 = 0;

  if(var_c652e1dbebef1dfa.size == 3) {
    var_d6eefe3eb241f319 = 0.05;
  } else if(var_c652e1dbebef1dfa.size == 2) {
    var_d6eefe3eb241f319 = 0.1;
  } else if(var_c652e1dbebef1dfa.size == 1) {
    var_d6eefe3eb241f319 = 1;
  }

  foreach(var_cc62445e986357e6 in var_c652e1dbebef1dfa) {
    var_cdca89bc3ffd7e2c metabone::function_13685edc76d22c67(var_cc62445e986357e6, var_cdca89bc3ffd7e2c.health * var_d6eefe3eb241f319, "attached");
  }
}

function function_d9a7ce5c5d826083(var_cdca89bc3ffd7e2c) {
  var_99b67bfcb1e732d2 = [];

  foreach(var_cc62445e986357e6 in var_cdca89bc3ffd7e2c.var_4eaa94d89ba8b4a8) {
    var_7b745c3515c381ff = var_cdca89bc3ffd7e2c metabone::function_81906360882441d4(var_cc62445e986357e6) == "attached";

    if(var_7b745c3515c381ff) {
      var_99b67bfcb1e732d2[var_99b67bfcb1e732d2.size] = var_cc62445e986357e6;
    }
  }

  return var_99b67bfcb1e732d2;
}

function function_778957e7241af296(dmg_struct, var_23951e347d9ae3d6, var_226b73c98cfbac52, var_136ced1af39b67bc, var_c1174d0d728bf9f0) {
  if(lengthsquared(var_226b73c98cfbac52 * var_136ced1af39b67bc) <= 0) {
    return;
  }

  var_f7c30ca6cc790d8b = [];

  foreach(head in self.var_4eaa94d89ba8b4a8) {
    var_f06c3d8143b76949 = self gettagorigin("j_" + head);
    var_251cde9f018edba3 = function_714341c51423832d(var_23951e347d9ae3d6, var_23951e347d9ae3d6 + var_226b73c98cfbac52 * var_136ced1af39b67bc, var_f06c3d8143b76949);

    if(var_251cde9f018edba3 < squared(var_c1174d0d728bf9f0)) {
      var_1547269c5ad1b500 = {
        #origin: var_f06c3d8143b76949, #name: head
      };
      var_f7c30ca6cc790d8b[var_f7c30ca6cc790d8b.size] = var_1547269c5ad1b500;

      if(debug_metabones()) {
        line(var_23951e347d9ae3d6, var_f06c3d8143b76949, (0.4, 0.2, 0.6));
        sphere(var_f06c3d8143b76949, 15, (0.4, 0.2, 0.6));
        print3d(var_f06c3d8143b76949, "<dev string:x24>" + sqrt(var_251cde9f018edba3) + "<dev string:x3b>" + head, (0.4, 0.2, 0.6));
      }
    }
  }

  if(debug_metabones()) {
    line(var_23951e347d9ae3d6, var_23951e347d9ae3d6 + var_226b73c98cfbac52 * var_136ced1af39b67bc, (0, 0.2, 0.6));
    sphere(var_23951e347d9ae3d6 + var_226b73c98cfbac52 * var_136ced1af39b67bc * 0.5, var_c1174d0d728bf9f0, (0, 0.2, 0.6));
  }

  if(var_f7c30ca6cc790d8b.size > 0) {
    var_3aa34c885e650c08 = utility::get_array_of_closest(var_23951e347d9ae3d6, var_f7c30ca6cc790d8b);
    return var_3aa34c885e650c08[0].name;
  }
}

function function_934d2362690f401e(var_cdca89bc3ffd7e2c, var_23951e347d9ae3d6, var_226b73c98cfbac52) {
  var_49929d537aeff5a5 = [];

  foreach(head in var_cdca89bc3ffd7e2c.var_108bb6a17259e52d) {
    var_f06c3d8143b76949 = self gettagorigin("j_" + head);
    var_1547269c5ad1b500 = {
      #origin: var_f06c3d8143b76949, #name: head
    };
    var_49929d537aeff5a5[var_49929d537aeff5a5.size] = var_1547269c5ad1b500;
  }

  if(var_49929d537aeff5a5.size > 0) {
    var_5a2dcae7983a7281 = sortbydistance(var_49929d537aeff5a5, var_23951e347d9ae3d6);
    var_d772c32d1a74d1a6 = [];
    var_33050bef0ed420ea = [];
    var_ee02cda5f981483b = [];
    var_46c67d04d2dd7e04 = 0;

    while(var_46c67d04d2dd7e04 < 2 && var_46c67d04d2dd7e04 < var_5a2dcae7983a7281.size) {
      head = var_5a2dcae7983a7281[var_46c67d04d2dd7e04];

      if(function_343158931a6545a6(head.name)) {
        var_d772c32d1a74d1a6[var_d772c32d1a74d1a6.size] = head;
      } else if(function_579ea20e41126f88(head.name)) {
        var_33050bef0ed420ea[var_33050bef0ed420ea.size] = head;
      } else if(function_66c215ed142159(head.name)) {
        var_ee02cda5f981483b[var_ee02cda5f981483b.size] = head;
      }

      var_46c67d04d2dd7e04 += 1;
    }

    var_84714495fa89cf6e = var_d772c32d1a74d1a6.size > 0 ? var_d772c32d1a74d1a6 : undefined;

    if(!isDefined(var_84714495fa89cf6e)) {
      var_84714495fa89cf6e = var_33050bef0ed420ea.size > 0 ? var_33050bef0ed420ea : undefined;
    }

    if(!isDefined(var_84714495fa89cf6e)) {
      var_84714495fa89cf6e = var_ee02cda5f981483b;
    }

    if(var_84714495fa89cf6e.size <= 0) {
      return;
    }

    assert(var_84714495fa89cf6e.size > 0);
    var_4c8cae0d3ab0dd6b = utility::get_array_of_closest(var_23951e347d9ae3d6, var_84714495fa89cf6e)[0];

    if(debug_metabones()) {
      print3d(var_4c8cae0d3ab0dd6b.origin, "<dev string:x3f>", (0.2, 1, 0.5));
    }

    return var_4c8cae0d3ab0dd6b.name;
  }
}

function private function_62d8817f59f7b592(dmg_struct) {
  if(dmg_struct.smeansofdeath == "MOD_CRUSH" && dmg_struct.eattacker.vehicletype) {
    vehicle = dmg_struct.eattacker;
    var_226b73c98cfbac52 = vectorNormalize(vehicle vehicle_getvelocity());
    var_23951e347d9ae3d6 = vehicle getcentroid();
    var_136ced1af39b67bc = 500;
    var_c1174d0d728bf9f0 = 200;
    head = function_778957e7241af296(dmg_struct, var_23951e347d9ae3d6, var_226b73c98cfbac52, var_136ced1af39b67bc, var_c1174d0d728bf9f0);

    if(head) {
      return head;
    }
  }

  if(issubstr(dmg_struct.sweapon.basename, "firefly_liquid")) {
    return;
  }

  return metabone::get_metabone_name(dmg_struct.shitloc, dmg_struct.partname, dmg_struct.vpoint, dmg_struct.vdir);
}

function private function_d214ccd3061c44c9(dmg_struct) {
  if(dmg_struct.metabonename && function_343158931a6545a6(dmg_struct.metabonename) || dmg_struct.metabonename == "belly") {
    if(issubstr(dmg_struct.sweapon.basename, "firefly")) {
      return 1;
    }
  }
}

function function_a5583f43b9b86ee(dmg_struct) {
  meansofdeath = dmg_struct.smeansofdeath;

  if(meansofdeath != "MOD_IMPACT") {
    return;
  }

  weapon_obj = dmg_struct.sweapon;

  if(!isDefined(weapon_obj) || weapon_obj.classname != "grenade") {
    return;
  }

  var_850a457725b15e0f = dmg_struct.metabonename;

  if(!isDefined(var_850a457725b15e0f)) {
    return;
  }

  if(!namespace_546589ffe99e2ae7::function_3e9d171d015f586a(self, var_850a457725b15e0f)) {
    return;
  }

  grenade = dmg_struct.einflictor;

  if(!grenade) {
    return;
  }

  namespace_546589ffe99e2ae7::function_4862cc542f273305(self, var_850a457725b15e0f, 1);
  self function_695b8e1b655c2796("head", var_850a457725b15e0f);
  asm::asm_setstate("nade_eat_in");
  tag = function_fd9c57b4e99c1b3e(var_850a457725b15e0f);
  grenade linkTo(self, tag, (0, 0, 0), (0, 0, 0));
  grenade utility::ent_flag_set("hermes_swallowed");
  grenade.var_f55e18451cc47f9b = var_850a457725b15e0f;
  grenade notify(#"missile_stuck");
  grenade notify(#"swallowed");
  self.var_b662c3ab73c360ee = spawnStruct();
  self.var_b662c3ab73c360ee.head = var_850a457725b15e0f;
  self.var_b662c3ab73c360ee.eattacker = dmg_struct.eattacker;
  self.var_b662c3ab73c360ee.time = gettime();
  utility::waittill_notify_or_timeout("nade_eat_terminate", 2);

  if(isDefined(self) && isDefined(grenade)) {
    grenade notify(#"detonateExplosive", self);
  }

  if(isalive(self)) {
    namespace_546589ffe99e2ae7::function_4862cc542f273305(self, var_850a457725b15e0f, 0);
  }
}

function private debug_metabones() {
  return getdvarint(@ "hash_8853f41e5c7a72cb", 0) > 0;
}

function private function_6d22a1509f3ae6b9() {
  devgui::function_9082edeb5db93280("<dev string:x59>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x71>", "<dev string:x81>", &function_3a4b57ae26f996a5, 1);
  devgui::function_77df7fe7dd273e10();

  if(debug_metabones()) {
    level thread function_f686591fbd781674();
  }
}

function private function_3a4b57ae26f996a5(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x98>", @ "hash_8853f41e5c7a72cb");

  if(debug_metabones()) {
    level thread function_f686591fbd781674();
    return;
  }

  level notify(#"hash_880140283abe662b");
}

function private function_f686591fbd781674() {
  level endon(#"hash_880140283abe662b");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xaf>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    waitframe();
  }
}

# /