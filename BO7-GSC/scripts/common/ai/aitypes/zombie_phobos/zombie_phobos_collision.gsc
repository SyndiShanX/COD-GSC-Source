/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_collision.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_jumpout.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_leap.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_b0c007e629005afd;

function function_e0fd57a28c8b99cb(var_4b4d72d84afd1ebd) {}

function function_7eeb3762f93011e() {
  scriptable::scriptable_adddamagedcallback(&function_cb3cf96706e0a80);
  utility::registersharedfunc(#"zombie_phobos", #"hash_c0c01cf02a9b8f54", &function_3b8d51841b7173d3);
  utility::registersharedfunc(#"zombie_phobos", #"hash_b1059ccb2f0cdb27", &function_46bfa3471894c398);

  function_80568fe95f5e5f30();
}

function function_2dc32514650981e8() {
  thread function_4139635ef8338a23();
}

function private function_4139635ef8338a23() {
  self endon(#"death");
  self.var_772ac58ba54c0701 = getdvarint(@ "hash_2a98457dd0563cf1", 4);
  self.var_77d0126cc851fda8 = [];

  if(self.var_772ac58ba54c0701 > 0) {
    for(var_c2ad6de33364b53e = 0; var_c2ad6de33364b53e < self.var_772ac58ba54c0701; var_c2ad6de33364b53e++) {
      self.var_77d0126cc851fda8[var_c2ad6de33364b53e] = utility::spawn_tag_origin(self.origin, self.angles);
      waitframe();
      self.var_77d0126cc851fda8[var_c2ad6de33364b53e] linkTo(self, "j_spine" + var_c2ad6de33364b53e + 1, (0, getdvarfloat(@ "hash_91b330b2394e4fa2", 30), 0), (0, 0, -90));
      thread utility::delete_on_death(self.var_77d0126cc851fda8[var_c2ad6de33364b53e]);
      self.var_77d0126cc851fda8[var_c2ad6de33364b53e].var_66bba814987ce4ee = 1;
      self.var_77d0126cc851fda8[var_c2ad6de33364b53e].var_b4c0baf71b301cd9 = self;
    }

    self.var_5bb702870a3dbe4d = utility::spawn_script_origin(self.var_77d0126cc851fda8[0].origin, (0, 0, 0));
    self.var_5bb702870a3dbe4d.var_b4c0baf71b301cd9 = self;
    self.var_5bb702870a3dbe4d linkTo(self, "j_spine1", (0, 70, 0), (0, 0, -90));
    thread utility::delete_on_death(self.var_5bb702870a3dbe4d);
    thread function_69d1b389fc1ccd17(self.var_5bb702870a3dbe4d);
  }

  var_2f2ad8a65a048b30 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.legscriptable;
  self.legs = [];
  self.legs[0] = spawnscriptable(var_2f2ad8a65a048b30, (0, 0, 0), (0, 0, 0));
  self.legs[1] = spawnscriptable(var_2f2ad8a65a048b30, (0, 0, 0), (0, 0, 0));

  if(utility::issharedfuncdefined(#"zombie_phobos", #"hash_6d1221e0dbecfa82")) {
    utility::callsharedfunc(#"zombie_phobos", #"hash_6d1221e0dbecfa82");
  } else {
    thread function_ae6f94a5dde2ad6f();
  }

  self.var_b331e173161548c3 = [];
  thread utility::thread_on_notify_no_endon_death("death", &function_ce05ecd4fb90717, self, self);
  phobos_back = getEnt("phobos_back", "targetname");

  if(isDefined(phobos_back)) {
    if(!phobos_back utility::ent_flag("attached_on_back")) {
      self.phobos_back = phobos_back;
      phobos_back.original_origin = phobos_back.origin;
      function_bf1ac32aa8a5238b(phobos_back);
      thread utility::thread_on_notify_no_endon_death("death", &function_7210629f713a7546, phobos_back, phobos_back);
    }
  }
}

function private function_bf1ac32aa8a5238b(var_2c755623e38e862a) {
  var_2c755623e38e862a utility::ent_flag_set("attached_on_back");
  var_2c755623e38e862a linkTo(self, "j_spine4", (-50, 0, -20), (90, 0, -90));
}

function private function_ae6f94a5dde2ad6f() {
  var_2f2ad8a65a048b30 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.legscriptable;
  legs = self.legs;

  while(isalive(self) && isDefined(legs[0]) && isDefined(legs[1])) {
    if(!self.var_c3c26fd223625df0) {
      if(self.phobos_back && !self.phobos_back utility::ent_flag("attached_on_back")) {
        function_bf1ac32aa8a5238b(self.phobos_back);
      }

      for(var_74216992420e2332 = 0; var_74216992420e2332 < 2; var_74216992420e2332++) {
        tag = "j_ball_" + (var_74216992420e2332 == 0 ? "le" : "ri");
        target_origin = self gettagorigin(tag) - (0, 0, 10);
        target_origin = self.origin + anglestoright(self.angles) * 60 * (var_74216992420e2332 - 0.5) * 2;

        if(distance(target_origin, legs[var_74216992420e2332].origin) > 10) {
          legs[var_74216992420e2332] freescriptable();
          legs[var_74216992420e2332] = spawnscriptable(var_2f2ad8a65a048b30, target_origin, self.angles);
          legs[var_74216992420e2332].owner = self;
        }
      }
    } else {
      if(self.phobos_back utility::ent_flag("attached_on_back")) {
        function_7210629f713a7546(self.phobos_back);
      }

      for(var_74216992420e2332 = 0; var_74216992420e2332 < 2; var_74216992420e2332++) {
        if(legs[var_74216992420e2332].origin != (0, 0, 0)) {
          legs[var_74216992420e2332] freescriptable();
          legs[var_74216992420e2332] = spawnscriptable(var_2f2ad8a65a048b30, (0, 0, 0), (0, 0, 0));
        }
      }
    }

    waitframe();
  }

  if(isDefined(legs[0])) {
    legs[0] freescriptable();
  }

  if(isDefined(legs[1])) {
    legs[1] freescriptable();
  }
}

function private function_cb3cf96706e0a80(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!issubstr(instance.type, "phobos_leg")) {
    return;
  }

  if(smeansofdeath != "MOD_MELEE" && smeansofdeath != "MOD_CRUSH") {
    return;
  }

  instance.owner dodamage(idamage, instance.owner.origin + (0, 0, 36), eattacker, einflictor, smeansofdeath, objweapon);
}

function private function_38a0b53e2e4921a3(phobos, player) {
  if(function_3b8d51841b7173d3(player)) {
    function_46bfa3471894c398(phobos, player);
    return;
  }

  var_77f3ec339001856d = undefined;

  for(var_c2ad6de33364b53e = phobos.var_772ac58ba54c0701 - 1; var_c2ad6de33364b53e >= 0; var_c2ad6de33364b53e--) {
    children = phobos.var_77d0126cc851fda8[var_c2ad6de33364b53e] getlinkedchildren(0);

    if(!isDefined(children) || children.size <= 0) {
      var_77f3ec339001856d = phobos.var_77d0126cc851fda8[var_c2ad6de33364b53e];
      break;
    }
  }

  if(!isDefined(var_77f3ec339001856d)) {
    return;
  }

  player.var_1246efafdc4d25ea = gettime();
  player setstance("crouch", 1, 1);
  player thread function_78a1c82686917f8f(phobos);

  if(isDefined(player.var_cc1262e66dbb1c79)) {
    player switchtoweaponimmediate(player.var_cc1262e66dbb1c79);
  } else {
    player val::set("phobos_on_back", "weapon", 0);
  }

  player callback::add(#"player_laststand", &function_cdcb4590421e60c2, {
    #phobos: phobos
  });
  player playerlinkTo(var_77f3ec339001856d, "tag_origin", 1, 180, 180, 90, 90, 0);

  if(isDefined(phobos.phobos_back)) {
    phobos.phobos_back hide();
  }

  player utility::ent_flag_set("attached_to_back");
  player val::set("phobos_on_back", "killstreaks", 0);
  player val::set("phobos_on_back", "weapon_switch", 0);
  player notifyonplayercommand("phobos_melee_on_back", "+attack");
  phobos thread function_18102dd579feeaeb(phobos, player);
  phobos.var_b331e173161548c3[phobos.var_b331e173161548c3.size] = player;
  level callback::callback(#"hash_3f722221fa539420", {
    #var_348c69fddae40dc6: #"hash_d34e1eadd49e5a21", #player: player
  });
  var_9552a95d96dcbd5e = getdvarint(@ "hash_8365ccfad97aa60d", 60);
  player thread utility::delaythreadendon(var_9552a95d96dcbd5e, "removed_from_phobos_back", &function_46bfa3471894c398, phobos, player);
}

function function_3b8d51841b7173d3(player) {
  if(isDefined(player)) {
    var_37bf28e977662d28 = player getlinkedparent();
    return (var_37bf28e977662d28.var_66bba814987ce4ee || player utility::ent_flag("attached_to_back"));
  }

  return false;
}

function private function_cdcb4590421e60c2(params, additional_params) {
  phobos = additional_params.phobos;
  function_46bfa3471894c398(phobos, self);
}

function function_ce05ecd4fb90717(phobos, params) {
  foreach(player in phobos.var_b331e173161548c3) {
    function_46bfa3471894c398(phobos, player);
  }
}

function private function_46bfa3471894c398(phobos, player) {
  if(player) {
    if(!function_3b8d51841b7173d3(player)) {
      return;
    }

    player unlink(1);

    if(phobos) {
      player knockback(anglestoright(phobos.angles), 200, 1);
    }

    player.var_db1bfb1d736629c6 = gettime();
    player utility::ent_flag_clear("attached_to_back");

    if(phobos && phobos.var_b331e173161548c3) {
      phobos.var_b331e173161548c3 = arrayremove(phobos.var_b331e173161548c3, player);

      if(phobos.var_b331e173161548c3.size <= 0) {
        if(isDefined(phobos.phobos_back)) {
          phobos.phobos_back show();
        }

        phobos.var_72db27666d830ea3 = gettime();
      }
    }

    player val::reset_all("phobos_on_back");
    player callback::remove(#"player_laststand", &function_cdcb4590421e60c2);
    player notifyonplayercommandremove("phobos_melee_on_back", "+attack");
    player notify(#"removed_from_phobos_back");
  }
}

function private function_78a1c82686917f8f(phobos) {
  self endon(#"removed_from_phobos_back");
  self endon(#"death");
  phobos endon(#"death");

  while(true) {
    self setstance("crouch", 1, 1);
    waitframe();
  }
}

function private function_18102dd579feeaeb(phobos, player) {
  phobos endon(#"death");
  player endon(#"death");
  player endon(#"removed_from_phobos_back");
  player.var_e85ed5b71f428683 = 0;
  var_234c25b58673e9b6 = getdvarint(@ "hash_f8ea6bcb8e715db1", 500);

  while(true) {
    player waittill(#"phobos_melee_on_back");
    player_angles = player getplayerangles();

    if(player_angles[0] > 45) {
      phobos dodamage(var_234c25b58673e9b6, player.origin, player, player, "MOD_MELEE", player getcurrentweapon());
      var_2788ca27d9161df3 = 1;
    }
  }
}

function function_c1f2696a8edc6e5c(phobos, player) {
  if(gettime() - (phobos.var_9cd09373e3dad13 ?? 0) < 300) {
    return;
  }

  phobos.var_9cd09373e3dad13 = gettime();
  var_849f0d2c4197530c = getdvarfloat(@ "hash_f9a2c99130312cad", 7);
  player.var_e85ed5b71f428683++;

  if(player.var_e85ed5b71f428683 > var_849f0d2c4197530c) {
    function_46bfa3471894c398(phobos, player);
    return;
  }

  if(getdvarint(@ "hash_ed4e3df98fb780f2", 1)) {
    if(phobos.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_62b1a2c60986cf52) {
      function_8f9c848ecb6ccdd3(phobos);
      return;
    }

    if(!namespace_ceebfa1b9f69f3a9::function_74280fa8629c081a(phobos, 500)) {
      namespace_ceebfa1b9f69f3a9::function_74280fa8629c081a(phobos, 200);
    }
  }
}

function private function_8f9c848ecb6ccdd3(phobos) {
  if(phobos namespace_f0563419ebc8af00::function_ca93a70756d80278()) {
    return;
  }

  if(gettime() - (phobos._blackboard.var_576df40752e47aac ?? 0) <= 0) {
    return;
  }

  var_5784f375fa565ff0 = namespace_ceebfa1b9f69f3a9::function_74280fa8629c081a(phobos, 500);

  if(!var_5784f375fa565ff0) {
    var_5784f375fa565ff0 = namespace_ceebfa1b9f69f3a9::function_74280fa8629c081a(phobos, 200);
  }

  if(var_5784f375fa565ff0) {
    phobos._blackboard.var_576df40752e47aac = gettime() + phobos._blackboard.var_61e56d196f8dacad;
  }
}

function private function_69d1b389fc1ccd17(trigger_origin) {
  trigger_origin makeusable();
  trigger_origin.range = getdvarfloat(@ "hash_24049a432ddd99c5", 128);
  trigger_origin setuserange(trigger_origin.range);
  trigger_origin setusableenabled(1);
  trigger_origin sethintonobstruction("show");
  trigger_origin sethintdisplayfov(360);
  trigger_origin sethintdisplayrange(500);
  trigger_origin setusefov(360);
  trigger_origin thread function_89a74bcaf1fe367a();

  trigger_origin thread function_42f67c10a8ad7edf();
}

function private function_89a74bcaf1fe367a() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(utility::time_has_passed(player.var_1246efafdc4d25ea ?? 0, 1) && utility::time_has_passed(player.var_db1bfb1d736629c6 ?? 0, 2) && !self.var_b4c0baf71b301cd9 namespace_6c4d6141d1639ba9::is_outside_arena() && !player.interactions_disabled) {
      if(utility::issharedfuncdefined(#"zombie_phobos", #"hash_7c6ed9822fa04c81")) {
        if(utility::callsharedfunc(#"zombie_phobos", #"hash_7c6ed9822fa04c81", player)) {
          continue;
        }
      }

      function_38a0b53e2e4921a3(self.var_b4c0baf71b301cd9, player);
    }
  }
}

function private function_7210629f713a7546(back) {
  back unlink();
  back.origin = back.original_origin;
  back utility::ent_flag_clear("attached_on_back");
}

function private function_80568fe95f5e5f30() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x48>", &function_e1170986458bd376);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a>", "<dev string:x6a>", &function_9930700cdac5b931);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x81>", "<dev string:x95>", &function_527ca7cc828e9bd8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xab>", "<dev string:xcf>", &function_8f99a90422093986);
  devgui::function_77df7fe7dd273e10();
}

function private function_e1170986458bd376(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xe9>");

  if(isDefined(phobos)) {
    foreach(player in level.players) {
      if(player != level.players[0]) {
        function_38a0b53e2e4921a3(phobos, player);
      }
    }
  }
}

function private function_9930700cdac5b931(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xf7>", @ "hash_c1fad4f094466a82");
}

function private function_36be5aff34dbcf62() {
  return getdvarint(@ "hash_c1fad4f094466a82", 0) > 0;
}

function private function_42f67c10a8ad7edf() {
  self endon(#"death");

  while(true) {
    if(function_36be5aff34dbcf62()) {
      sphere(self.origin, self.range, (1, 0, 0));
    }

    waitframe();
  }
}

function private function_527ca7cc828e9bd8() {
  player = level.players[0];

  if(!isDefined(player.var_e85ed5b71f428683)) {
    player.var_e85ed5b71f428683 = 0;
  }

  phobos = zombie_utils::function_ea00cf9d531b61bd(player.origin, undefined, "<dev string:xe9>");

  if(!phobos) {
    return;
  }

  function_c1f2696a8edc6e5c(phobos, player);
}

function private function_8f99a90422093986() {
  player = level.players[0];
  player.var_e85ed5b71f428683 = 0;
}

# /