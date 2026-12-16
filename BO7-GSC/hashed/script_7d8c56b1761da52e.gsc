/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d8c56b1761da52e.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_a2016de4d550a293;

function private autoexec __init__system__() {
  system::register(#"hash_e4b6d58fc75c9f84", undefined, &pre_main, &post_main);
}

function function_cf3b80f045bee5e6(weapon) {
  if(!isDefined(weapon)) {
    return false;
  }

  if(weapon.basename != level.var_73c26202efe599a8) {
    return false;
  }

  if(isDefined(weapon.attachments) && arraycontains(weapon.attachments, "sat_bar_ww_mantis")) {
    return true;
  }

  return false;
}

function private pre_main() {
  init();

  function_af7b69aecdac6d2b();
}

function private post_main() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_fd70e8d09b590d87", &function_694e7049cde679d);
  level utility::registersharedfunc(#"ww_mantis", #"hash_b3e97e9465134b1b", &function_665a2e95405c2b96);

  if(getdvarint(@ "hash_954427c98e58ade", 0) == 1) {
    thread function_9f6b569b8114c09f();
  }
}

function private function_9f6b569b8114c09f() {
  level endon(#"game_ended");

  while(true) {
    if(!level.player) {
      waitframe();
      continue;
    }

    player = level.player;
    Blundergat = weapon::buildweapon("<dev string:x24>");
    Sundergat = Blundergat withattachment("<dev string:x35>");
    player inventory_utility::_giveweapon(Sundergat);
    player setweaponammoclip(Sundergat, weaponclipsize(Sundergat));
    player setweaponammostock(Sundergat, weaponmaxammo(Sundergat));
    player inventory_utility::_switchtoweaponimmediate(Sundergat);
    break;
  }
}

function private function_a8d27574578f1f31(var_10b2c932d88db4c0) {
  player = undefined;

  if(var_10b2c932d88db4c0 == "random") {
    player = utility::array_random(level.players);
  } else {
    if(var_10b2c932d88db4c0 == "me") {
      var_10b2c932d88db4c0 = getDvar(@ "hash_6680968c4b8d69c3");
    }

    foreach(var_5e2221840c5be55d in level.players) {
      if(issubstr(tolower(var_5e2221840c5be55d.name), tolower(var_10b2c932d88db4c0))) {
        return var_5e2221840c5be55d;
      }
    }
  }

  return player;
}

function function_9c301135b2aa5641(pap_level = 0) {
  drop_pos = (0, 0, 0);
  forward = anglesToForward(self getplayerangles());
  drop_pos = self.origin + forward * 100;
  drop_pos = utility::drop_to_ground(drop_pos, 100) + (0, 0, 8);
  item_bundle_name = "zm_sat_item_weapon_ww_mantis_upgraded";
  item_bundle = getscriptbundle(hashcat(%"itemspawnentry:", item_bundle_name));
  spawn_options = common_item::function_b5f9898fe07a29f9(self);
  spawn_options.var_545526f5ef64607 = pap_level;
  common_item::function_61c2c0251e742ffd(item_bundle, 1, spawn_options);
}

function private function_694e7049cde679d(params) {
  pap_level = undefined;
  player = undefined;

  if(isDefined(params)) {
    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
        continue;
      }

      if(isstartstr(param, "pap:")) {
        pap_level = int(var_937c2d4105a3bc27[1]);
      }
    }
  }

  if(!isDefined(player)) {
    foreach(player in level.players) {
      player function_9c301135b2aa5641(pap_level);
    }

    return;
  }

  player function_9c301135b2aa5641(pap_level);
}

function private init() {
  if(!isDefined(level.var_73c26202efe599a8)) {
    level.var_73c26202efe599a8 = utility::function_d0cb6b33aff40a94(#"blundergat");
  }

  level callback::add(#"player_weapon_change", &on_weapon_change);
  level zombie_utils::function_dfae6a5bd222c586(&function_8d7e02690d31e565);
  level callback::add(#"on_ai_killed", &on_ai_killed);
  level callback::add(#"player_connect", &on_player_connect);
}

function private on_player_connect(params) {
  callback::add(#"player_used_item", &function_10afce319bd162a8);
}

function private function_10afce319bd162a8(params) {
  key = "ww_mantis2_tutorial_message_has_displayed";

  if(function_cf3b80f045bee5e6(params.item.weaponobj)) {
    if(!utility::ent_flag(key)) {
      utility::ent_flag_set(key);
      thread ww_shared::show_hud_tutorial_message(&"zm_sat_mantis/zm_ww_mantis2_tutorial_message");
    }
  }
}

function private function_b63980f0807dbada() {
  current_weapon = self getcurrentweapon();

  if(!isDefined(current_weapon)) {
    return;
  }

  if(!function_cf3b80f045bee5e6(current_weapon) && current_weapon.basename == level.var_73c26202efe599a8) {
    Blundergat = current_weapon;
    var_951c89546ec50477 = pack_a_punch::get_pap_level(current_weapon);

    if(var_951c89546ec50477 > 0) {
      var_84ae2cf1b2b284a9 = weapon::buildweapon("sat_ww_mantis_zm");
      Blundergat = var_84ae2cf1b2b284a9;
    }

    Sundergat = Blundergat withattachment("sat_bar_ww_mantis");

    if(Sundergat) {
      Sundergat = Sundergat withoutattachment("sat_rec_ww_mantis");
      Sundergat = Sundergat withattachment("sat_rec_ww_mantis2");
      inventory_utility::_takeweapon(current_weapon);

      if(var_951c89546ec50477 < 1) {
        self setweaponammoclip(Sundergat, weaponclipsize(Sundergat));
        self setweaponammostock(Sundergat, weaponstartammo(Sundergat));
        inventory_utility::_giveweapon(Sundergat);
        inventory_utility::_switchtoweaponimmediate(Sundergat);
      } else {
        Sundergat = pack_a_punch::pap_weapon(Sundergat, var_951c89546ec50477 - 1, undefined, 1, undefined, 1);
      }

      item_weapon::function_40e1cbd0e1f47d1a(Sundergat, 6);
    }
  }
}

function private function_8d7e02690d31e565(params) {
  if(params.eattacker && function_cf3b80f045bee5e6(params.objweapon) && params.smeansofdeath != "MOD_MELEE") {
    self.var_1dee334bf7b8a2d9 = 1;
    utility::function_32b24db3127bff40("ww_mantis2_soul_impact", "on");

    if(params.idamage >= self.health) {
      utility::ent_flag_set("dissolve");
    }
  }

  return params.idamage;
}

function private on_ai_killed(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  if(function_cf3b80f045bee5e6(params.sweapon)) {
    function_a0f64a4997a73c38(params.eattacker, params.vdir);
  }
}

function private function_6cc53ecc02220835() {
  if(self tagexists("j_spine4")) {
    return self gettagorigin("j_spine4");
  }

  return self getcentroid();
}

function private function_665a2e95405c2b96(player, var_167a2ed13c770b58) {
  data = player function_2f3694ac783d905f();
  data.var_665a2e95405c2b96 = var_167a2ed13c770b58;
}

function private function_a0f64a4997a73c38(attacker, vdir) {
  data = attacker function_2f3694ac783d905f();

  if(data.var_665a2e95405c2b96) {
    return;
  }

  if(!vdir) {
    return;
  }

  angles = vectortoangles(-1 * anglesToForward(vectortoangles(vdir))) * (0, 1, 0);
  var_5b27aa51bfd0d197 = spawnscriptable(%"scriptable_ww_mantis_zmb_soul", self.origin, angles);
  var_5b27aa51bfd0d197 utility::function_32b24db3127bff40(self.defaultasm, "on");
  var_5b27aa51bfd0d197 utility::delaycallendon(5, "death", &freescriptable);
}

function private function_2f3694ac783d905f() {
  assert(isPlayer(self), "<dev string:x47>");

  if(!self.var_1b7f89559c6ce210) {
    self.var_1b7f89559c6ce210 = spawnStruct();
  }

  return self.var_1b7f89559c6ce210;
}

function private function_b6759d5040e13258(str) {
  return function_2f3694ac783d905f().var_100d3ff729063068 ? str + "_pap" : str;
}

function private on_weapon_change(params) {
  if(!self getscriptablehaspart("ww_mantis_charge")) {
    return;
  }

  if(params.weapon.basename == level.var_73c26202efe599a8) {
    data = function_2f3694ac783d905f();
    data.var_100d3ff729063068 = utility::callsharedfunc(#"zombie", #"get_pap_level", params.weapon) > 0;
  }

  if(function_cf3b80f045bee5e6(params.weapon)) {
    thread function_9cf132f2dea63843(params.weapon);
    thread function_432ce68e20af0d5f(params.weapon);
    return;
  }

  self notify(#"hash_a16cbba90ff8fe9d");
  self notify(#"hash_b7981fd8c0482209");
  val::reset_all("ww_mantis2_charge");
  self.var_e433852bf6fe86cb = undefined;
  utility::function_7c10ea82c1e305b8("ww_mantis_charge", "off");
}

function private function_432ce68e20af0d5f(weapon) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b7981fd8c0482209");

  while(true) {
    self waittill(#"weapon_fired");

    if(self getcurrentweapon() != weapon) {
      continue;
    }

    if(isDefined(self.var_e433852bf6fe86cb)) {
      var_a11213139a5dba94 = utility::function_6f5d2e1f1ff70482(gettime() - self.var_e433852bf6fe86cb);

      if(var_a11213139a5dba94 >= weapon.weaponcustomsettings.var_dac7d4e9f10d0a64) {
        thread function_543f5cfc5a706db5(weapon);
      }
    }
  }
}

function private function_9cf132f2dea63843(weapon) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b7981fd8c0482209");
  self.var_91bd5d2dff60a896 = 0;

  while(true) {
    self waittill(#"hash_69562b0de38a064f", var_91288cf063b806d4);

    switch (var_91288cf063b806d4) {
      case 0:
      case 1:
        function_bf1f27ffe11a2c13(weapon);
        break;
      case 2:
        function_d1757bc1143bf9be();
        break;
      default:
        break;
    }
  }
}

function private function_bf1f27ffe11a2c13(weapon) {
  if(getdvarint(@ "hash_3e8e9e1e62b0aff7", 0) == 1) {
    thread function_572e461e90147262(weapon);
  }

  if(self isshooting()) {
    return;
  }

  thread function_e3b0b0229a1f4c63(weapon);
  val::set("ww_mantis2_charge", "mantle", 0);
  val::set("ww_mantis2_charge", "sprint", 0);
  val::set("ww_mantis2_charge", "offhand_weapons", 0);
  val::set("ww_mantis2_charge", "gesture", 0);
  val::set("ww_mantis2_charge", "allow_haywire", 0);
  val::set("ww_mantis2_charge", "melee", 0);
  self.var_e433852bf6fe86cb = gettime();
  utility::function_32b24db3127bff40("ww_mantis_charge", function_b6759d5040e13258("start"));
}

function private function_d1757bc1143bf9be() {
  self notify(#"hash_a16cbba90ff8fe9d");
  val::reset_all("ww_mantis2_charge");
  self.var_e433852bf6fe86cb = undefined;
  self.var_91bd5d2dff60a896 = 0;
  utility::function_32b24db3127bff40("ww_mantis_heartbeat", "off");
  utility::function_32b24db3127bff40("ww_mantis_charge", "end");
}

function private function_e3b0b0229a1f4c63(weapon) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a16cbba90ff8fe9d");
  wait weapon.weaponcustomsettings.var_dac7d4e9f10d0a64;
  self.var_c6dc679b7c670e65 = 1;

  while(true) {
    self.var_91bd5d2dff60a896 = 1;
    utility::function_32b24db3127bff40("ww_mantis_heartbeat", function_b6759d5040e13258("beat"));
    wait weapon.weaponcustomsettings.var_a85fc25f84768c93;
    self.var_91bd5d2dff60a896 = 0;
    utility::function_32b24db3127bff40("ww_mantis_heartbeat", "base");
    wait clamp(weapon.weaponcustomsettings.var_8c1f2461f8908c29 - weapon.weaponcustomsettings.var_a85fc25f84768c93, 0, weapon.weaponcustomsettings.var_8c1f2461f8908c29);
  }
}

function private function_b27163a093c96a84(var_8528bdc90b99852f, var_5daf71431dd688bf, offset_up) {
  target_position = rotatevector((var_8528bdc90b99852f, var_5daf71431dd688bf, offset_up), self getplayerangles());
  return self getvieworigin() + target_position;
}

function private function_55be2b10c050c4f7() {
  if(!isalive(self)) {
    return;
  }

  if(self getcamerathirdperson()) {
    start = self gettagorigin("tag_flash", 1);
  } else {
    start = function_b27163a093c96a84(50, -2, -3);
  }

  return start;
}

function private function_553c16d20065e9f0() {
  if(!isalive(self)) {
    return;
  }

  start = function_55be2b10c050c4f7();

  if(!isDefined(start)) {
    return;
  }

  angles = self getplayerangles();
  fire = spawnscriptable(%"scriptable_ww_mantis_fire", start, angles);
  return fire;
}

function private function_66afa769e82dfb6f() {
  if(!isalive(self)) {
    return;
  }

  angles = self getplayerangles() * (0, 1, 0);
  var_e0658aa6965d3e85 = spawnscriptable(%"scriptable_ww_mantis_purge_ground", self.origin, angles);
  return var_e0658aa6965d3e85;
}

function private function_543f5cfc5a706db5(weapon) {
  self endon(#"death_or_disconnect");
  ammo_stock = self getweaponammostock(weapon);
  var_216559195d3b612f = 0;
  var_79deac58fdd57813 = 0;
  var_d66d12fbd54c4428 = function_553c16d20065e9f0();
  var_d74ee1e550f87587 = function_66afa769e82dfb6f();

  if(self.var_c6dc679b7c670e65 && ammo_stock >= weapon.weaponcustomsettings.var_6dfc09708b183ca1) {
    var_216559195d3b612f = function_5b74a24cee98b5c3(weapon, var_d66d12fbd54c4428, var_d74ee1e550f87587);
    self.var_c6dc679b7c670e65 = 0;
  }

  if(self.var_91bd5d2dff60a896 && ammo_stock >= weapon.weaponcustomsettings.var_4be06a5314447f1d) {
    var_79deac58fdd57813 = function_8a74d789a090f86b(weapon, var_d66d12fbd54c4428);
  }

  if(var_216559195d3b612f) {
    var_e4bd0a95cb64df53 = weapon.weaponcustomsettings.var_6dfc09708b183ca1;

    if(var_79deac58fdd57813) {
      var_e4bd0a95cb64df53 = max(weapon.weaponcustomsettings.var_6dfc09708b183ca1, weapon.weaponcustomsettings.var_4be06a5314447f1d);
    }

    self setweaponammostock(weapon, int(ammo_stock - var_e4bd0a95cb64df53));
  }

  if(var_d66d12fbd54c4428) {
    var_d66d12fbd54c4428 utility::delaycallendon(5, "death", &freescriptable);
  }

  if(var_d74ee1e550f87587) {
    var_d74ee1e550f87587 utility::delaycallendon(5, "death", &freescriptable);
  }
}

function private function_5b74a24cee98b5c3(weapon, var_d66d12fbd54c4428, var_d74ee1e550f87587) {
  fov = weapon.weaponcustomsettings.var_4110fccbb78592a9;
  var_7287f109f9e0c5a8 = weapon.weaponcustomsettings.var_9620b81b8523e3ab;

  if(getdvarint(@ "hash_eeeed9c499ada29a", 0) == 1) {
    level thread utility::draw_circle(self getcentroid(), var_7287f109f9e0c5a8, (1, 0, 0), 1, 1, 200);
  }

  if(isDefined(var_d66d12fbd54c4428)) {
    if(self getcamerathirdperson()) {
      var_d66d12fbd54c4428 utility::function_32b24db3127bff40("purge", function_b6759d5040e13258("on_3p"));
    } else {
      var_d66d12fbd54c4428 utility::function_32b24db3127bff40("purge", function_b6759d5040e13258("on_1p"));
    }
  }

  if(isDefined(var_d74ee1e550f87587)) {
    var_d74ee1e550f87587 utility::function_32b24db3127bff40("purge", function_b6759d5040e13258("on"));
  }

  targets = self function_906f4c75be23ff6c(var_7287f109f9e0c5a8, fov, 65536, 0);
  var_9a1ca4dd9d8ef2b8 = [];

  for(i = 0; i < targets.size; i++) {
    target = targets[i];

    if(function_9b9b74187f8b6fd6(target)) {
      function_a259fc5c790612b(target);
      var_9a1ca4dd9d8ef2b8[var_9a1ca4dd9d8ef2b8.size] = target;
    }
  }

  thread function_e5600a7fe9046ec9(weapon, var_9a1ca4dd9d8ef2b8, self.origin);
  return true;
}

function private function_e5600a7fe9046ec9(weapon, targets, origin) {
  level endon(#"game_ended");

  if(!isDefined(targets) || !targets.size) {
    return;
  }

  var_2f4d700a80258cfe = 6;
  i = 0;

  while(i < targets.size) {
    for(var_29704b723399e435 = 0; var_29704b723399e435 < var_2f4d700a80258cfe && i < targets.size; var_29704b723399e435++) {
      ai = targets[i];
      i++;

      if(!function_9b9b74187f8b6fd6(ai)) {
        continue;
      }

      ai dodamage(weapon.weaponcustomsettings.var_852182de51000fb, origin, self, self, "MOD_IMPACT", weapon);
    }

    if(i < targets.size) {
      waitframe();
    }
  }
}

function private function_a259fc5c790612b(ai) {
  if(isagent(ai) && isalive(ai)) {
    if(ai.aicategory == "normal" && !ai zombie_knockdown::function_19d6107cb6bdff5c()) {
      ai zombie_knockdown::function_6fc167d4a3590991(ai.origin);
    }
  }
}

function private function_9f6fc7b39a31f247(var_d66d12fbd54c4428) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a16cbba90ff8fe9d");

  if(self getcamerathirdperson()) {
    var_d66d12fbd54c4428 utility::function_32b24db3127bff40("exile", function_b6759d5040e13258("on_3p"));
  } else {
    var_d66d12fbd54c4428 utility::function_32b24db3127bff40("exile", function_b6759d5040e13258("on_1p"));
  }

  var_d66d12fbd54c4428 utility::function_32b24db3127bff40("exile", function_b6759d5040e13258("on"));
  wait 1;

  if(var_d66d12fbd54c4428) {
    var_d66d12fbd54c4428 utility::function_32b24db3127bff40("exile", "off");
  }
}

function private function_8a74d789a090f86b(weapon, var_d66d12fbd54c4428) {
  thread function_9f6fc7b39a31f247(var_d66d12fbd54c4428);
  forward = anglesToForward(self getplayerangles());
  player_eye_pos = self getEye();
  var_e9c3c1dfaddba7a6 = player_eye_pos + forward * weapon.weaponcustomsettings.var_9620b81b8523e3ab;
  beam_end = player_eye_pos + forward * weapon.weaponcustomsettings.var_674c22631c614116;
  contents = trace::create_contents(0, 1, 0, 1, 1, 1);
  var_b433aefe60fbfa28 = trace::ray_trace(player_eye_pos, beam_end, self, contents);
  var_669ef6a0d100ba4e = var_b433aefe60fbfa28["fraction"];
  var_f47f3bd381298401 = player_eye_pos + forward * weapon.weaponcustomsettings.var_674c22631c614116 * var_669ef6a0d100ba4e;
  trace = trace::sphere_trace_get_all_results(var_e9c3c1dfaddba7a6, var_f47f3bd381298401, weapon.weaponcustomsettings.var_86041e0d14064bf7, self, trace::create_contents(1));

  if(getdvarint(@ "hash_9b1fcc0042973746", 0) == 1) {
    trace::draw_trace(trace, (1, 0.5, 0), undefined, 200);
  }

  foreach(trace_result in trace) {
    entity = trace_result["entity"];

    if(function_9b9b74187f8b6fd6(entity)) {
      var_ec1a978aca4d77e7 = function_94fa9088914ff47b(entity);

      if(var_ec1a978aca4d77e7) {
        if(entity.aicategory == "normal" && !entity zombie_knockdown::function_19d6107cb6bdff5c()) {
          entity zombie_knockdown::function_6fc167d4a3590991(player_eye_pos);
        }

        entity dodamage(weapon.weaponcustomsettings.var_13f191baf3cbb067, var_ec1a978aca4d77e7, self, self, "MOD_IMPACT", weapon);
      }
    }
  }

  return true;
}

function private function_94fa9088914ff47b(target) {
  assert(isalive(target));

  if(target.model && modelexists(target.model)) {
    point = target gettagorigin("j_spineupper", 1) ?? target gettagorigin("j_spine4", 1);
  }

  return point ?? target getcentroid();
}

function private function_9b9b74187f8b6fd6(entity) {
  return entity && isai(entity) && entity.aicategory && entity.team != self.team && isalive(entity) && entity val::get("damage");
}

function function_af7b69aecdac6d2b() {
  devgui::function_9082edeb5db93280("<dev string:x7b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x95>", "<dev string:xaa>", &function_5ee2f0c4aa4e30e6);
  devgui::function_77df7fe7dd273e10();
}

function function_5ee2f0c4aa4e30e6() {
  level.player function_b63980f0807dbada();
}

function private function_572e461e90147262(weapon) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_a16cbba90ff8fe9d");

  while(true) {
    iprintlnbold("<dev string:xc9>" + self.var_91bd5d2dff60a896);
    waitframe();
  }
}

# /