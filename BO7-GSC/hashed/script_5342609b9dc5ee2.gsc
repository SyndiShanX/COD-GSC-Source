/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5342609b9dc5ee2.gsc
*********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;

#namespace tactician;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_d94f504691e3f6dd);
}

function function_d94f504691e3f6dd(params) {
  bundle = level.perkbundles["specialty_tactician"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_tactician", &function_14d7637c7bf8b2ee, &function_693bafb1d11c189, ["specialty_fastoffhand", "specialty_outline_killstreak_distance_limited"], &function_2c063a1b4d2606c0);
  }
}

function function_2c063a1b4d2606c0() {
  bundle = level.perkbundles["specialty_tactician"];
  assert(isDefined(bundle.var_ff033659662d8e15));
  var_ff033659662d8e15 = bundle.var_ff033659662d8e15 ?? 1;
  fastoffhandmultiplier = 1 / var_ff033659662d8e15;
  setDvar(@ "hash_7a7f2a2e15e3dfe0", fastoffhandmultiplier);
  level function_961fba9844490fd3();
  level callback::add(#"hash_d06b059fdd983fc3", &function_3e14b8c7f73dfa26);
}

function private function_14d7637c7bf8b2ee() {
  bundle = level.perkbundles["specialty_tactician"];
  dist = bundle.var_3789c49615bbd1c4 ?? 0;
  val::set("specialty_tactician", "entity_mark_equipment", dist);
  thread function_d2eeaf5b4d0f8ae6();
  thread function_f1cdb2a510c6334b();
}

function function_d2eeaf5b4d0f8ae6() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_cdb2ee9abcd6ce51");
  level endon(#"game_ended");
  bundle = level.perkbundles["specialty_tactician"];
  var_2c124e2ccc1e8842 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];
  iskillstreakweaponfunc = level.sharedfuncs[#"killstreak"][#"iskillstreakweapon"];

  while(isDefined(var_2c124e2ccc1e8842)) {
    self waittill(#"grenade_fire", grenade, objweapon);

    if(isDefined(objweapon) && isDefined(iskillstreakweaponfunc) && [[iskillstreakweaponfunc]](objweapon)) {
      continue;
    }

    self[[var_2c124e2ccc1e8842]](bundle, %"hash_d8be7b0061f29ec");
  }
}

function function_f1cdb2a510c6334b() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_cdb2ee9abcd6ce51");
  level endon(#"game_ended");
  bundle = level.perkbundles["specialty_tactician"];
  var_73f2be6e9a6bb5db = level.sharedfuncs[#"perk"][#"setperkbuffactive"];
  fov = 0.7071;

  while(isDefined(var_73f2be6e9a6bb5db)) {
    equipmentmarked = self function_8a4f55cad2293038(self.origin, self.angles, fov, #"equipment");

    if(equipmentmarked && !self.equipmentmarked) {
      self[[var_73f2be6e9a6bb5db]](bundle, %"hash_4e8dd24c2f9f03ea", 1);
      self.equipmentmarked = 1;
    } else if(!equipmentmarked && self.equipmentmarked) {
      self[[var_73f2be6e9a6bb5db]](bundle, %"hash_4e8dd24c2f9f03ea", 0);
      self.equipmentmarked = 0;
    }

    wait 0.1;
  }
}

function private function_693bafb1d11c189() {
  if(!isDefined(self.perks["specialty_engineer"])) {
    val::reset("specialty_tactician", "entity_mark_equipment");
  }

  bundle = level.perkbundles["specialty_tactician"];
  var_73f2be6e9a6bb5db = level.sharedfuncs[#"perk"][#"setperkbuffactive"];

  if(isDefined(var_73f2be6e9a6bb5db)) {
    self[[var_73f2be6e9a6bb5db]](bundle, %"hash_4e8dd24c2f9f03ea", 0);
  }

  self notify(#"hash_cdb2ee9abcd6ce51");
}

function function_3e14b8c7f73dfa26(params) {
  bonusevent = level.var_713a05c7848f2dc8[params.event];

  if(!isDefined(bonusevent)) {
    return;
  }

  if(!isDefined(self.perks["specialty_tactician"])) {
    return;
  }

  killstreakref = level.killstreakweaponmap[params.objweapon.basename];

  if(killstreakref && level.var_e1391c1f91f3f13e[getxhash(killstreakref)]) {
    var_c18f3a9461352f34 = params.victim.streakinfo;

    if(var_c18f3a9461352f34) {
      var_fdd3d7b3999e00d2 = level.var_e3d8dcd9cc7f7eb7[params.event];

      if(var_fdd3d7b3999e00d2) {
        thread function_6de045b20b490e8();
        var_a22a00e255299bc2 = self.var_944db34ecd21154e[var_c18f3a9461352f34.id] ?? 0;

        if(var_a22a00e255299bc2 >= var_fdd3d7b3999e00d2) {
          return;
        }

        var_a22a00e255299bc2++;
        self.var_944db34ecd21154e[var_c18f3a9461352f34.id] = var_a22a00e255299bc2;
      }
    } else if(params.victim.issuper && params.victim.superref) {
      if(params.victim.var_e463b0a79e72711f) {
        var_717655ca033263f1 = level.var_e3d8dcd9cc7f7eb7[params.event];

        if(var_717655ca033263f1) {
          thread function_6de045b20b490e8();
          var_a22a00e255299bc2 = self.var_5f11f92307696835[params.victim.var_e463b0a79e72711f] ?? 0;

          if(var_a22a00e255299bc2 >= var_717655ca033263f1) {
            return;
          }

          var_a22a00e255299bc2++;
          self.var_5f11f92307696835[params.victim.var_e463b0a79e72711f] = var_a22a00e255299bc2;
        }
      }
    }
  }

  var_dbd43a8b925f566f = level.sharedfuncs[#"player"][#"doscoreevent"];

  if(isDefined(var_dbd43a8b925f566f)) {
    self thread[[var_dbd43a8b925f566f]](bonusevent);
  }

  var_2c124e2ccc1e8842 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];

  if(isDefined(var_2c124e2ccc1e8842)) {
    bundle = level.perkbundles["specialty_tactician"];
    self[[var_2c124e2ccc1e8842]](bundle, %"hash_34f2dff3b625beef");
  }
}

function private function_6de045b20b490e8() {
  self notify("4ec4dd6425a3bb39");
  self endon("4ec4dd6425a3bb39");
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait 2;
  self.var_944db34ecd21154e = undefined;
  self.var_5f11f92307696835 = undefined;
}

function function_961fba9844490fd3() {
  if(isDefined(level.var_713a05c7848f2dc8)) {
    return;
  }

  bundle = level.perkbundles["specialty_tactician"];
  assert(isDefined(bundle));
  level.var_713a05c7848f2dc8 = [];
  level.var_a3b1bee5c437e5ee = [];
  var_5590c45c6536fe8d = bundle.var_5590c45c6536fe8d;

  foreach(var_a4fde6ff362f4b88 in var_5590c45c6536fe8d) {
    scoreevent = var_a4fde6ff362f4b88.scoreevent;

    if(!isDefined(scoreevent)) {
      continue;
    }

    bonusscoreevent = var_a4fde6ff362f4b88.bonusscoreevent;

    if(!isDefined(bonusscoreevent)) {
      continue;
    }

    level.var_713a05c7848f2dc8[scoreevent] = bonusscoreevent;
    var_31da078c1d497670 = var_a4fde6ff362f4b88.var_31da078c1d497670;

    if(var_31da078c1d497670) {
      level.var_e3d8dcd9cc7f7eb7[scoreevent] = var_31da078c1d497670;
    }
  }

  level.var_e1391c1f91f3f13e = [];

  foreach(var_41fea73f4b83495d in bundle.var_448a266dfb7bac57) {
    if(!var_41fea73f4b83495d.streakref) {
      continue;
    }

    level.var_e1391c1f91f3f13e[var_41fea73f4b83495d.streakref] = 1;
  }

  level.var_1a59cdb6e817fc2f = [];

  foreach(var_ae398b2f9e8afbce in bundle.var_b7bc5406cbffe54) {
    if(!var_ae398b2f9e8afbce.superref) {
      continue;
    }

    level.var_1a59cdb6e817fc2f[var_ae398b2f9e8afbce.superref] = 1;
  }
}