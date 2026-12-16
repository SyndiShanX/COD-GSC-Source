/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\powerups.gsc
***************************************************/

#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_567218689409ed7a;

function init(var_f7fa4db43a2eba8e, var_a53a6962d153065f, var_187afb0cf7b837dd) {
  powerups::init_powerups("never", &function_4ea195b846a06620);
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_f7fa4db43a2eba8e = var_f7fa4db43a2eba8e;
  root.var_a53a6962d153065f = var_a53a6962d153065f;
  root.var_15d850493eb56845 = &function_41b8bcbfef791d2e;
  root.var_308566e25655dae1 = &function_b6d20332b27fa42e;
  root.var_d3bf519d8023999a = &function_8227edb6fbbe2d55;
  utility::registersharedfunc(#"powerups", #"showpoweruphud", &function_52318afc13635e7c);
  init_fx();

  if(!var_187afb0cf7b837dd) {
    powerups::function_4fe1a07e88475888("on_zombie_ai_killed");
  }
}

function private init_fx() {
  var_a2f1f4f1c134ea2a = powerups::function_7b1dd8e8c5ce76a0().var_cd250d3d5c7ecc ?? "vfx_jup_ob_gameplay_zm_powerup_spawn_in_green";
  var_7354455c58bff442 = powerups::function_7b1dd8e8c5ce76a0().idle_vfx_asset ?? "vfx_jup_ob_gameplay_zm_powerup_glow_green";
  var_189f3c3ebbc422f5 = powerups::function_7b1dd8e8c5ce76a0().var_4e09b5625adbbafb ?? "vfx_jup_ob_gameplay_zm_powerup_glow_green_grab";
  level._effect["powerup_intro"] = loadfxasset(var_a2f1f4f1c134ea2a);
  level._effect["powerup_on"] = loadfxasset(var_7354455c58bff442);
  level._effect["powerup_grabbed"] = loadfxasset(var_189f3c3ebbc422f5);
}

function private function_4ea195b846a06620() {
  callback::add(#"player_laststand", &on_enter_laststand);
  callback::add(#"player_laststand_exit", &function_e5ee909b4de261a7);
}

function private function_8227edb6fbbe2d55() {
  player = undefined;
  var_b22a572aa01dc757 = self;

  if(isPlayer(var_b22a572aa01dc757)) {
    player = var_b22a572aa01dc757;
  }

  if(var_b22a572aa01dc757 vehicle::is_vehicle()) {
    if(isPlayer(var_b22a572aa01dc757.owner)) {
      player = var_b22a572aa01dc757.owner;
    }
  }

  return player;
}

function private function_41b8bcbfef791d2e(hud_powerup, n_lifetime, var_1c4080bc473ba9c, var_fdc18e3ab4c9896b) {
  if(!isPlayer(self)) {
    return;
  }

  self endon("powerup_hud_show_" + hud_powerup.str_powerup);
  self endon("powerup_hud_hide_" + hud_powerup.str_powerup);
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!(isDefined(hud_powerup) && isDefined(n_lifetime))) {
    return;
  }

  ref = "hud_powerup_" + hud_powerup.str_powerup;

  if(self.var_33a08f6a2f94c379.active_refs[ref]) {
    self.var_33a08f6a2f94c379.active_refs[ref].var_ea39dccd6be02fad = gettime();
    self.var_33a08f6a2f94c379.active_refs[ref].lifetime = n_lifetime;
  }

  function_84f08c827e575c31(hud_powerup, n_lifetime);
  var_d8e646ce2e532a7d = var_1c4080bc473ba9c;
  var_4d8d2d394125e81e = clamp(var_fdc18e3ab4c9896b, 0, var_1c4080bc473ba9c);
  var_df9bc210fd86790 = max(0, n_lifetime - var_d8e646ce2e532a7d);
  var_11445ceba5b23860 = min(n_lifetime, var_d8e646ce2e532a7d - var_4d8d2d394125e81e);

  if(n_lifetime == -1) {
    var_11445ceba5b23860 = 0;
    var_4d8d2d394125e81e = 0;
    self waittill("powerup_hud_hide_" + hud_powerup.str_powerup);
  } else {
    wait var_df9bc210fd86790;
    n_lifetime -= var_df9bc210fd86790;
  }

  if(var_11445ceba5b23860 > 0) {
    powerups::function_658b388b426b5b21("hud_powerup_" + hud_powerup.str_powerup, "blink");
    wait var_11445ceba5b23860;
  }

  if(var_4d8d2d394125e81e > 0) {
    powerups::function_658b388b426b5b21("hud_powerup_" + hud_powerup.str_powerup, "blinkfast");
    wait var_4d8d2d394125e81e;
  }
}

function function_b6d20332b27fa42e(str_powerup) {
  if(!isPlayer(self)) {
    return;
  }

  waitframe();

  if(!isPlayer(self)) {
    return;
  }

  refname = "hud_powerup_" + str_powerup;

  if(powerups::function_3256f3fe5ec58fa7(refname)) {
    powerups::function_e9316ecd77ceb343(refname);
  }
}

function private function_84f08c827e575c31(hud_powerup, n_lifetime) {
  function_56202a9fe9767255(hud_powerup, n_lifetime, 1);
}

function function_52318afc13635e7c(var_5482fbfb44cd2983, n_lifetime, waitdur = 3, var_e49f55352ba8d413 = 10, var_c2cf7272309fb931 = 5) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  root = powerups::function_8ee77fc699f9d8c3();
  refname = "hud_powerup_" + var_5482fbfb44cd2983;

  if(powerups::function_3256f3fe5ec58fa7(refname)) {
    if(self.var_33a08f6a2f94c379.active_refs[refname].var_ea39dccd6be02fad) {
      var_dd9a26086a9975e0 = self.var_33a08f6a2f94c379.active_refs[refname].lifetime - (gettime() - self.var_33a08f6a2f94c379.active_refs[refname].var_ea39dccd6be02fad) * 0.001;
    }

    omnvar_data = level.var_33a08f6a2f94c379.omnvars[#"time"];
    prev_time = var_dd9a26086a9975e0 ?? self getclientomnvar(omnvar_data.name + "_" + self.var_33a08f6a2f94c379.active_refs[refname].index);

    if(prev_time > n_lifetime) {
      return;
    }
  }

  if(root.show_splash) {
    thread function_e73d8733cb149b39(var_5482fbfb44cd2983, n_lifetime);
  }

  if(n_lifetime > 0 || n_lifetime == -1) {
    hud_powerup = powerups::function_e695b30b6c998827(var_5482fbfb44cd2983);
    function_eab004ec502c98ba(hud_powerup, n_lifetime);

    if(root.show_splash) {
      waitdur = 3;
      msg = utility::waittill_notify_or_timeout_return("powerup_hud_show_" + var_5482fbfb44cd2983, waitdur);

      if(msg == "timeout") {
        if(n_lifetime == -1) {
          powerups::powerup_hud_show(var_5482fbfb44cd2983, n_lifetime, var_e49f55352ba8d413, var_c2cf7272309fb931);
        } else {
          powerups::powerup_hud_show(var_5482fbfb44cd2983, n_lifetime - waitdur, var_e49f55352ba8d413, var_c2cf7272309fb931);
        }
      }

      return;
    }

    if(n_lifetime >= var_e49f55352ba8d413) {
      wait waitdur;
      powerups::powerup_hud_show(var_5482fbfb44cd2983, n_lifetime - waitdur, var_e49f55352ba8d413, var_c2cf7272309fb931);
      return;
    }

    powerups::powerup_hud_show(var_5482fbfb44cd2983, n_lifetime, n_lifetime / 2, 0);
  }
}

function private function_e73d8733cb149b39(var_5482fbfb44cd2983, n_lifetime) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  root = powerups::function_8ee77fc699f9d8c3();
  var_9359c4f0fc179107 = root.var_5134fa8c12a565f4[var_5482fbfb44cd2983];

  foreach(var_be22c310ffc92e9c in root.var_5134fa8c12a565f4) {
    if(var_be22c310ffc92e9c == var_9359c4f0fc179107) {
      break;
    }

    waitframe();
  }

  self setclientomnvar("ui_powerup_splash", var_9359c4f0fc179107);
  self setclientomnvar("ui_powerup_splash_notify", gettime());
}

function private function_5ccb508248fabb68(str_powerup, var_4aa832914aea8085, var_7cf2abb323d02e4e) {
  assert(isPlayer(self));

  if(self.inlaststand && !var_7cf2abb323d02e4e) {
    return;
  }

  self endon(#"disconnect");
  level endon(#"game_ended");
  refname = "hud_powerup_" + str_powerup;
  player = self;
  isactive = player powerups::function_3256f3fe5ec58fa7(refname);

  if(!isactive) {
    return;
  }

  player powerups::function_658b388b426b5b21(refname, "hide");

  if(var_4aa832914aea8085 > 0) {
    wait var_4aa832914aea8085;
    player powerups::function_658b388b426b5b21(refname, "show");
  }
}

function private function_56202a9fe9767255(hud_powerup, n_lifetime, var_d48d62a7f69c6ec3, var_ce136c3600e76d97) {
  assert(isPlayer(self));
  self endon(#"disconnect");
  root = powerups::function_8ee77fc699f9d8c3();
  poweruplist = powerups::function_7b1dd8e8c5ce76a0();
  assert(isDefined(root.var_5134fa8c12a565f4[hud_powerup.str_powerup]), "<dev string:x24>" + hud_powerup.str_powerup + "<dev string:x36>");
  var_87b8bf682995ba90 = poweruplist.var_c3b00301afe5cb49;

  if(!isDefined(var_87b8bf682995ba90) || var_87b8bf682995ba90 == "") {
    return;
  }

  refname = "hud_powerup_" + hud_powerup.str_powerup;
  var_a08c459e4043404e = [];
  var_a08c459e4043404e["bundle_index"] = root.var_5134fa8c12a565f4[hud_powerup.str_powerup];
  var_a08c459e4043404e["time"] = n_lifetime;
  isactive = powerups::function_3256f3fe5ec58fa7(refname);

  if(!isactive) {
    function_eab004ec502c98ba(hud_powerup, n_lifetime, var_d48d62a7f69c6ec3, var_ce136c3600e76d97);
  } else {
    powerups::function_658b388b426b5b21(refname, "Static");
    waitframe();
    powerups::function_658b388b426b5b21(refname, "Show");
  }

  if(getdvarint(@ "hash_7818eb99f45ec4d0") == 1 && self.inlaststand) {
    powerups::function_658b388b426b5b21(refname, "Hide");
  }

  if(!var_ce136c3600e76d97) {
    powerups::function_69ed04128798825d(refname, n_lifetime);
  }
}

function private function_eab004ec502c98ba(hud_powerup, n_lifetime, var_d48d62a7f69c6ec3, var_ce136c3600e76d97) {
  assert(isPlayer(self));
  self endon(#"disconnect");
  root = powerups::function_8ee77fc699f9d8c3();
  poweruplist = powerups::function_7b1dd8e8c5ce76a0();
  assert(isDefined(root.var_5134fa8c12a565f4[hud_powerup.str_powerup]), "<dev string:x24>" + hud_powerup.str_powerup + "<dev string:x36>");
  var_87b8bf682995ba90 = poweruplist.var_c3b00301afe5cb49;

  if(!isDefined(var_87b8bf682995ba90) || var_87b8bf682995ba90 == "") {
    return;
  }

  player = self;
  refname = "hud_powerup_" + hud_powerup.str_powerup;
  state = "Hide";
  isactive = player powerups::function_3256f3fe5ec58fa7(refname);

  if(!isactive) {
    options = spawnStruct();
    options.under_hud = 1;
    player powerups::function_7b172522096ca688(refname, root.var_5134fa8c12a565f4[hud_powerup.str_powerup], n_lifetime);
    player powerups::function_658b388b426b5b21(refname, state);
  }

  if(!var_ce136c3600e76d97) {
    player powerups::function_69ed04128798825d(refname, n_lifetime);
  }
}

function private function_4259443d597f3046() {
  return istrue(self.inlaststand);
}

function private on_enter_laststand(params) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(getdvarint(@ "hash_7818eb99f45ec4d0") != 1) {
    return;
  }

  waitframe();

  if(isalive(self)) {
    root = powerups::function_8ee77fc699f9d8c3();

    foreach(ref, powerup in root.powerups) {
      thread function_5ccb508248fabb68(ref, 0, 1);
    }
  }
}

function private function_e5ee909b4de261a7(params) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  waitframe();

  if(isalive(self)) {
    root = powerups::function_8ee77fc699f9d8c3();

    foreach(ref, powerup in root.powerups) {
      powerups::function_658b388b426b5b21("hud_powerup_" + ref, "show");
    }
  }
}

function function_84bf81b6a17f43ab(params) {
  if(!level utility::flag("drop_powerups")) {
    return false;
  }

  if(!isPlayer(params.eattacker)) {
    return false;
  }

  if(getdvarint(@ "hash_f82c8db80df59e50", 0)) {
    return false;
  }

  root = powerups::function_8ee77fc699f9d8c3();

  if(root.no_powerups || isDefined(params.weapon) && params.weapon.var_b6bae06021a9c5e) {
    return false;
  }

  if(root.var_daa5409624d494e) {
    volumes = getEntArray("no_powerups", #targetname);

    foreach(volume in volumes) {
      if(ispointinvolume(params.origin, volume)) {
        return false;
      }
    }
  }

  if(!ispointonnavmesh(params.origin)) {
    return false;
  }

  return true;
}