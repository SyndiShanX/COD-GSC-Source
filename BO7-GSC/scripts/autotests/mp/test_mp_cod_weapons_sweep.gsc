/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_cod_weapons_sweep.gsc
**************************************************************/

#using script_13ed6c5090be436c;
#using script_410be767a7cf83aa;
#using script_49e4a4c208f44b76;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_assets;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace test_mp_cod_weapons_sweep;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", #"GP", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize, undefined, 0);
}

function private parameterize(var_51f2fb6bd8a20fdc) {
  return namespace_918d6135f39a8e07::function_dc598beaf588c3d0(var_51f2fb6bd8a20fdc, &namespace_918d6135f39a8e07::function_5b69f10049eb1449, 1);
}

function private setup() {
  if(self.datasets.size > 0) {
    dataset = self.datasets[0];
    var_52ac7ea8f1086e7 = dataset == "grab_operators";
    level.autotests.var_2d8db9854390eecd.var_52ac7ea8f1086e7 = var_52ac7ea8f1086e7;
    random_attachments = dataset == "grab_attachments";
    level.autotests.var_2d8db9854390eecd.random_attachments = random_attachments;
  }

  autotests::function_5c8c87763724c132();
  namespace_1cc82f307d75f2dd::function_5826175e5df28fd8();
  autotests::function_236bde2f214dc486(@ "hash_aa5c2e28a06af46", 0);
  player = autotests_utility_player::get_player();
  var_c50731bb02d7f496 = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  autotests_utility_player::function_30be7535f53dd7a1(var_c50731bb02d7f496, player);
  autotests::function_236bde2f214dc486(@ "r_mbenable", "off");
  autotests::function_236bde2f214dc486(@ "hash_db628cbef70002ae", 0);
  autotests::function_236bde2f214dc486(@ "hash_1c7ec136165116b7", 0);
  autotests::function_236bde2f214dc486(@ "cg_draw2d", 0);
  autotests::function_236bde2f214dc486(@ "hash_d69e5ce714e4ecd8", 1);
  autotests::function_236bde2f214dc486(@ "hash_1471cf85cde4d3e2", 1);
  autotests::function_236bde2f214dc486(@ "hash_d8f0a05f42bcd86b", 1);
  level.autotests.var_2d8db9854390eecd.playerangles = player getplayerangles();
  level.autotests.var_2d8db9854390eecd.playerorigin = player getorigin();
  player function_ffb0711adb6d8d0d();
  player namespace_1cc82f307d75f2dd::function_fa5160f0e09f8bf9(var_c50731bb02d7f496);
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 1);
  return true;
}

function private cleanup() {
  autotests::function_236bde2f214dc486(@ "hash_d69e5ce714e4ecd8", 0);
  autotests::function_236bde2f214dc486(@ "hash_1471cf85cde4d3e2", -1);
  autotests::function_236bde2f214dc486(@ "hash_d8f0a05f42bcd86b", 0);
  namespace_1cc82f307d75f2dd::function_2bddeed61c9c1561();
  namespace_7f6baf0172616aef::kick_all_bots();
  player = autotests_utility_player::get_player();
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 0);
  player playerexitautopilotmode();
}

function function_749fab9fb8e11de7() {
  setDvar(@ "hash_aa5c2e28a06af46", 1);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Has 1 parameter?", self.parameters.size, 1, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 89);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 92);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_23986f5ff3f49f24 = self.parameters[0];
  weaponinfo = namespace_918d6135f39a8e07::get_weapon_info(var_23986f5ff3f49f24);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Weapon info is defined?", weaponinfo, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 96);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  setDvar(@ "hash_aa5c2e28a06af46", 0);

  if(level.autotests.var_2d8db9854390eecd.var_52ac7ea8f1086e7) {
    var_9dccc5ba200ceea8 = getxhashasset(utility::array_random(namespace_bb09e1d06282beeb::function_afcf75b6412f73b9()));
    namespace_1cc82f307d75f2dd::function_bdc5139799504032(player, var_9dccc5ba200ceea8);
  }

  attachments = undefined;

  if(level.autotests.var_2d8db9854390eecd.random_attachments) {
    attachments = namespace_bb09e1d06282beeb::getrandomattachments(weaponinfo.assetname, 2);
  }

  player setplayerangles(level.autotests.var_2d8db9854390eecd.playerangles);
  player setOrigin(level.autotests.var_2d8db9854390eecd.playerorigin);
  function_c57f478e85e9598a(player, weaponinfo, attachments);
}

function private function_c57f478e85e9598a(player, weaponinfo, attachments) {
  baseweapon = function_a263b4f8c6418f8a(weaponinfo.assetname, attachments, weaponinfo.variantid);
  assetname = namespace_918d6135f39a8e07::function_a4a0ea350bfad522(weaponinfo);

  if(attachments.size > 0) {
    assetname = getcompleteweaponname(baseweapon);
  }

  autotests::function_6e935ecca01c86b3(assetname);
  waitframe();
  player function_f5d7bda0fafef1c9(baseweapon);
  autotests::function_6e935ecca01c86b3("");
}

function private function_a263b4f8c6418f8a(weaponname, attachments, variantid) {
  rootname = weapon::getweaponrootname(weaponname);
  return weapon::buildweapon(rootname, attachments, undefined, undefined, variantid, undefined, undefined, undefined, istrue(level.nightmap));
}

function private test_wait(duration) {
  wait duration;
}

function private function_f5d7bda0fafef1c9(weapon) {
  previousweapon = self getcurrentweapon();
  var_41965f6cdd4230ba = self function_a4f068798d87b7ea(0);
  var_906ce4e7b26a1606 = self function_a4f068798d87b7ea(1);

  if(previousweapon != var_906ce4e7b26a1606) {
    self takeweapon(previousweapon);
  }

  self botsetflag("ignore_script_weapon", 0);
  self giveweapon(weapon);
  self switchtoweaponimmediate(weapon);
  test_wait(5);
  currentweapon = self getcurrentweapon();

  if(self function_fc08227330530fcb(currentweapon)) {
    autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "WeaponInspection");
    function_bfdf0f060cc65514();
    autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "WeaponInspection");
  }

  if(currentweapon.ismelee) {
    autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "Melee");
    function_241a42464a3864de();
    autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "Melee");
    return;
  }

  if(self function_5e6e55e17153d2d8(currentweapon)) {
    function_ca55025078a31055(currentweapon);
  }

  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "ADS");
  function_8fa2c51fac67b350(3);
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "ADS");
  reloaddisabled = function_16c7713d4a27e803(currentweapon);

  if(!reloaddisabled) {
    autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "EmptyReload");
    EmptyReload(currentweapon);
    autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "EmptyReload");
  }

  if(currentweapon.maxammo > 0) {
    autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "WeaponFiring");
    function_2cb35ea905382b9d(2);
    autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "WeaponFiring");
  }

  var_bd0dc20f7762da6b = 0;

  if(var_bd0dc20f7762da6b) {
    if(!reloaddisabled) {
      var_76a3b56d99c1ddee = weaponclipsize(currentweapon) == 1;

      if(!function_be41a80a6ba0b0a6(currentweapon) && !var_76a3b56d99c1ddee) {
        autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "PartialReload");
        PartialReload(currentweapon);
        autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "PartialReload");
        autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "CancelReload");
        function_8038d4e0f13e20d1(currentweapon, var_906ce4e7b26a1606);
        autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "CancelReload");
        autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "YYReload");
        function_d4871c8a7f1970f1(currentweapon, var_906ce4e7b26a1606);
        autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "YYReload");
      }

      autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "SprintReload");
      function_1e28cbbe5328077b(currentweapon);
      autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "SprintReload");
      autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "ProneReload");
      function_78fabe42c96827e9(currentweapon);
      autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "ProneReload");
      autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "SlidingReload");
      function_9056e7a977b5f2d1(currentweapon);
      autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "SlidingReload");
      autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "ADSReload");
      function_f779ada1616df0b5(currentweapon);
      autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "ADSReload");

      if(game_utility::getmapname() == "mp_saw_mechanics") {
        function_dba5967cb383906b(currentweapon);
      }
    }

    if(currentweapon.hasalternate) {
      autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "FireModeSelect");
      function_ac84687d967be89();
      autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "FireModeSelect");
    }
  }

  var_d9637324d3c6d36e = function_543a9774f0f10d1e(currentweapon);

  if(var_d9637324d3c6d36e) {
    function_d5835ee14365b1ef(currentweapon, var_d9637324d3c6d36e);
  }
}

function private function_d5835ee14365b1ef(currentweapon, var_d9637324d3c6d36e) {
  autotests::function_d84657f448aaeef6("_DualWield", 1, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 235);
  var_e74daecbaa319747 = weapon::buildweapon(weapon::getweaponrootname(currentweapon), [var_d9637324d3c6d36e], undefined, undefined, undefined, undefined, undefined, undefined, istrue(level.nightmap));

  if(var_e74daecbaa319747) {
    self takeweapon(currentweapon);
    self giveweapon(var_e74daecbaa319747);
    self switchtoweaponimmediate(var_e74daecbaa319747);
    wait 1;

    if(self function_fc08227330530fcb(currentweapon)) {
      autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "DualWieldInspect");
      function_bfdf0f060cc65514();
      autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "DualWieldInspect");
    }

    self takeweapon(var_e74daecbaa319747);
    self giveweapon(currentweapon);
    self switchtoweaponimmediate(currentweapon);
    wait 1;
  }
}

function private function_dba5967cb383906b(currentweapon) {
  namespace_1cc82f307d75f2dd::function_99bba9e240cd6feb((-694, 890, -454));
  self setplayerangles((0, 90, 0));
  wait 1;
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "MountedReload");
  self botpressbutton("ADS", 8);
  self botpressbutton("mount", 0.1);
  wait 1;
  var_82f7aa7f84fc7adb = self playermounttype();
  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Mounted before reload?", var_82f7aa7f84fc7adb, "mount_none", "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 269);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  PartialReload(currentweapon);
  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Mounted after reload?", var_82f7aa7f84fc7adb, "mount_none", "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 273);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  self botclearbutton("ADS");
  wait 2;
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "MountedReload");
  function_8b3810771b6e2e47(0.5);
  wait 1.5;
  self setplayerangles(level.autotests.var_2d8db9854390eecd.playerangles);
  namespace_1cc82f307d75f2dd::function_99bba9e240cd6feb(level.autotests.var_2d8db9854390eecd.playerorigin);
  wait 1;
  removeallfxmarks();
}

function private function_ca55025078a31055(currentweapon) {
  self setweaponammostock(currentweapon, 0);
  self setweaponammoclip(currentweapon, 0);
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "EmptyInspect");
  wait 0.5;
  function_bfdf0f060cc65514();
  wait 0.5;
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "EmptyInspect");
  self setweaponammoclip(currentweapon, weaponclipsize(currentweapon));
  self setweaponammostock(currentweapon, weaponmaxammo(currentweapon));
}

function private function_543a9774f0f10d1e(weapon) {
  var_187533216fad8d49 = function_e4a939f46849b299(weapon, "akimbo");

  foreach(var_1db81c79ebbc8ee0 in var_187533216fad8d49) {
    return var_1db81c79ebbc8ee0;
  }
}

function private function_8fa2c51fac67b350(duration) {
  self botpressbutton("ADS", duration);
  wait duration;
  wait 2;
}

function private function_bfdf0f060cc65514() {
  self forceweaponinspect();
  starttime = gettime();

  if(!self function_985124b0e1e74f2e()) {
    starttime = gettime();

    while(!self function_985124b0e1e74f2e()) {
      waitframe();

      if(gettime() - starttime > 1000) {
        autotests::function_d84657f448aaeef6("Weapon inspection did not start in 1 second.", 0, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 328);
        return;
      }
    }
  }

  starttime = gettime();

  while(!!self function_985124b0e1e74f2e()) {
    waitframe();

    if(gettime() - starttime > 25000) {
      autotests::function_d84657f448aaeef6("Weapon inspection did not finish in 25 seconds.", 0, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 331);
      return;
    }
  }
}

function private function_241a42464a3864de() {
  namespace_7f6baf0172616aef::function_aaa2288bee31d766("melee", 1, 0.5);
  wait 2;
}

function private function_2cb35ea905382b9d(duration) {
  weapon = self getcurrentweapon();
  clipsize = weaponclipsize(weapon);
  ammoclip = self getweaponammoclip(weapon);

  if(ammoclip < clipsize) {
    self setweaponammoclip(weapon, clipsize);
    starttime = gettime();

    while(!(self getweaponammoclip(weapon) == clipsize)) {
      waitframe();

      if(gettime() - starttime > 1000) {
        autotests::function_d84657f448aaeef6("Weapon did not get ammo for firing in 1 second.", 0, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 349);
        return;
      }
    }

    wait 2;
  }

  self setweaponammostock(weapon, 0);
  self startforcedfire();
  wait duration;
  self stopforcedfire();
  wait 0.5;
  ammoclip = self getweaponammoclip(weapon);
  var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("Shooting used clip ammo?", ammoclip, clipsize, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 361);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  removeallfxmarks();
  self setweaponammostock(weapon, weaponmaxammo(weapon));
}

function private function_8038d4e0f13e20d1(currentweapon, previousweapon) {
  self function_349ee393ea6dba7e("sprint_reload_cancel", 1);
  var_3d881865cb61d8c4 = int(weaponclipsize(currentweapon) / 2);
  self setweaponammoclip(currentweapon, var_3d881865cb61d8c4);
  time = 3;
  function_a53e6baa289edf87(time);
  wait 0.2;
  self forcereloading();
  function_e3fcda5c72e10e49();
  wait 0.1;
  self botpressbutton("sprint");
  wait time - 1;
  var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("Interrupted reload - less than full ammo?", self getweaponammoclip(currentweapon), weaponclipsize(currentweapon), "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 382);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 0.5;
  self function_349ee393ea6dba7e("sprint_reload_cancel", 0);
  removeallfxmarks();
}

function private function_d4871c8a7f1970f1(currentweapon, previousweapon) {
  self setweaponammoclip(currentweapon, 1);
  self forcereloading();
  function_e3fcda5c72e10e49();
  wait 0.1;
  self switchtoweapon(previousweapon);
  wait 0.1;
  self switchtoweapon(currentweapon);
  var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("YY interrupted reload - no reload?", self getweaponammoclip(currentweapon), weaponclipsize(currentweapon), "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 398);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_a53e6baa289edf87(time) {
  self botsetscriptmove(self getplayerangles()[1], time, 1);
}

function private function_8b3810771b6e2e47(time) {
  self botsetscriptmove(self getplayerangles()[1] * -1, time, 1);
}

function private function_1e28cbbe5328077b(currentweapon) {
  angles = self getplayerangles();
  origin = self getorigin();
  time = 3;
  function_a53e6baa289edf87(time);
  self botpressbutton("sprint", time);
  wait 0.5;
  PartialReload(currentweapon);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Sprint Reload?", self getweaponammoclip(currentweapon), weaponclipsize(currentweapon), "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 422);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  test_wait(1);
  self setplayerangles(angles);
  self setOrigin(origin);
  removeallfxmarks();
}

function private function_8eb3fb76c74fbcad(stance) {
  self botsetstance(stance);
  starttime = gettime();

  for(currentstance = self getstance(); currentstance != stance; currentstance = self getstance()) {
    waitframe();

    if(gettime() - starttime > 5000) {
      autotests::function_d84657f448aaeef6("Failed to set stance to " + stance + " in 5 seconds.", 0, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 441);
      return;
    }
  }
}

function private function_78fabe42c96827e9(currentweapon) {
  var_df5f168a691597b7 = self getstance();
  function_8eb3fb76c74fbcad("prone");
  wait 1;
  PartialReload(currentweapon);
  function_8eb3fb76c74fbcad(var_df5f168a691597b7);
  wait 1;
}

function private function_9056e7a977b5f2d1(currentweapon) {
  time = 10;
  function_a53e6baa289edf87(time);
  self botpressbutton("sprint");
  wait 1;
  self botpressbutton("slide", 5);
  wait 0.2;
  PartialReload(currentweapon);
  wait 1;
  self botclearbutton("slide");
  self botsetscriptmove(0, 0, 1);
  removeallfxmarks();
}

function private function_ac84687d967be89() {
  wait 1;
  self botpressbutton("alt_weapon_toggle");
  wait 2;
  self botpressbutton("alt_weapon_toggle");
  wait 2;
}

function private function_f779ada1616df0b5(currentweapon) {
  self botpressbutton("ADS", 2);
  wait 0.5;
  PartialReload(currentweapon);
  wait 2;
}

function private function_e3fcda5c72e10e49() {
  starttime = gettime();

  if(!self isreloading()) {
    starttime = gettime();

    while(!self isreloading()) {
      waitframe();

      if(gettime() - starttime > 1000) {
        autotests::function_d84657f448aaeef6("Reload did not start in 1 second.", 0, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 495);
        return;
      }
    }
  }
}

function private function_a38d0bee53fd61f4() {
  starttime = gettime();

  while(!!self isreloading()) {
    waitframe();

    if(gettime() - starttime > 22000) {
      autotests::function_d84657f448aaeef6("Reload did not finish in 22 seconds.", 0, "scripts/autotests/mp/test_mp_cod_weapons_sweep.gsc", 501);
      return;
    }
  }
}

function private function_f3543b07ae3c16cb() {
  function_e3fcda5c72e10e49();
  function_a38d0bee53fd61f4();
}

function private EmptyReload(currentweapon) {
  self givemaxammo(currentweapon);
  self setweaponammoclip(currentweapon, 0);

  if(function_cc2b66d6ab909910(currentweapon) || self function_9727a187e8b273c4(currentweapon)) {
    self forcereloading();
  }

  function_f3543b07ae3c16cb();
}

function private PartialReload(currentweapon) {
  self givemaxammo(currentweapon);
  var_3d881865cb61d8c4 = int(weaponclipsize(currentweapon) / 2);
  self setweaponammoclip(currentweapon, var_3d881865cb61d8c4);
  self forcereloading();
  function_f3543b07ae3c16cb();
}

function private function_2da7d4694fda2fdd() {
  projectname = tolower(getprojectname());

  if(projectname == "wz2") {
    projectname = "t10";
  } else if(projectname == "saw") {
    projectname = "sat";
  }

  return projectname;
}