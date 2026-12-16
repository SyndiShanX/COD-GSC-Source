/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\riotshield\riotshield.gsc
*****************************************************/

#using scripts\aitypes\bt_util;
#using scripts\anim\shared;
#using scripts\asm\soldier\death;
#using scripts\common\utility;

#namespace riotshield;

function function_73083095d3ae4436(taskid) {
  if(self.briotshieldinitialized) {
    return anim.success;
  }

  self.secondaryweapon = isnullweapon(self.secondaryweapon) ? makeweapon("rex_me_riotshield_breakable_mp") : self.secondaryweapon;
  assert(self.secondaryweapon.basename != "<dev string:x24>", "<dev string:x29>");

  if(self.secondaryweapon.basename != "none") {
    utility::initweapon(self.secondaryweapon);
    self.riotshieldmodel = function_f470dac2408978f1(self.secondaryweapon);
    self.riotshieldmodeltag = "tag_weapon_left";
    self.bhasriotshieldattached = 1;
    self.briotshieldinitialized = 1;
    self.deathfunction = &function_98c75316275021fd;
    self.isdeathfunctiondefined = 1;
    self.var_9db3fecbc2f5e5f = % "soldier_agent";
    function_aa2f49b2a589cc9b();
    function_7f6d67613f263579();
    return anim.success;
  }

  return anim.failure;
}

function function_73193695d3c05bc4(taskid) {
  if(self.briotshieldinitialized) {
    return anim.success;
  }

  weapon_name = "sat_me_riotshield_mp_ai";

  if(issubstr(self.classname, "cradle")) {
    weapon_name = "sat_me_riotshield_mp_ai_cradled";
    self.var_1eb1caa107700d0c = "hit_marker_riotshield_impact_cradled";
    self.var_8b1707c26477c02b = "eqp_marker_riotshield_destroy_cradled";
  } else {
    self.var_1eb1caa107700d0c = "hit_marker_riotshield_impact";
    self.var_8b1707c26477c02b = "eqp_marker_riotshield_destroy";
  }

  attachments = getweapondefaultattachments(weapon_name);
  self.secondaryweapon = makeweapon(weapon_name, attachments);
  assert(self.secondaryweapon.basename != "<dev string:x24>", "<dev string:x55>" + weapon_name + "<dev string:x6c>");

  if(self.secondaryweapon.basename != "none") {
    utility::initweapon(self.secondaryweapon);
    self.riotshieldmodel = function_f470dac2408978f1(self.secondaryweapon);
    self.riotshieldmodeltag = "tag_weapon_left";
    self.bhasriotshieldattached = 1;
    self.briotshieldinitialized = 1;
    self.deathfunction = &function_98c75316275021fd;
    self.isdeathfunctiondefined = 1;
    self.shoulddropriotshield = 1;
    self.var_9db3fecbc2f5e5f = "soldier_sat_ob";
    self.meleepoweroverride = 75;
    function_aa2f49b2a589cc9b();
    self enabletraversals(0);
    function_7f6d67613f263579();
    return anim.success;
  }

  return anim.failure;
}

function function_98c75316275021fd() {
  self aisetriotshieldweapon(nullweapon());

  if(self.bhasriotshieldattached) {
    if(function_4d4f5575c4166352()) {
      self detach(self.riotshieldmodel, self.riotshieldmodeltag);
    }

    if(death::shoulddropriotshield() && !isexplosivedamagemod(self.damagemod)) {
      death::dropriotshield();
    }

    self.bhasriotshieldattached = undefined;
  }

  foreach(var_2e2202daddab56d2 in self.var_e45e4b29480e5368) {
    if(isDefined(var_2e2202daddab56d2.var_57f1223343e5e9dd)) {
      var_2e2202daddab56d2[[var_2e2202daddab56d2.var_57f1223343e5e9dd]]();
    }
  }

  self.var_e45e4b29480e5368 = [];
  return false;
}

function private function_4d4f5575c4166352() {
  count = self getattachsize();

  for(i = 0; i < count; i++) {
    attachmentname = self getattachmodelname(i);

    if(attachmentname == self.riotshieldmodel) {
      return true;
    }
  }

  return false;
}

function function_72c13095d35f81c6(taskid) {
  if(self.briotshieldinitialized) {
    return anim.success;
  }

  assert(self.secondaryweapon.basename != "<dev string:x24>", "<dev string:x78>");
  self setcanusecover(0, "entity");
  self.script_goalheight = 80;

  if(self.secondaryweapon.basename != "none") {
    utility::initweapon(self.secondaryweapon);
    self.riotshieldmodel = getweaponmodel(self.secondaryweapon);
    self.riotshieldmodeltag = "tag_weapon_left";
    self attach(self.riotshieldmodel, self.riotshieldmodeltag);
    function_3c74a6db3a1770f0(self.riotshieldmodel);
    self.bhasriotshieldattached = 1;
    self.briotshieldinitialized = 1;
    self.deathfunction = &function_3662e8b753e42227;
    self.isdeathfunctiondefined = 1;

    if(level.riotshielddamagefeedback || self.riotshielddamagefeedback) {
      childthread utility::function_182a53e9f537187f();
    }

    function_aa2f49b2a589cc9b();
    utility::delaythread(0.05, &function_7f6d67613f263579);
    return anim.success;
  }

  return anim.failure;
}

function function_5c79c17bd1796142() {
  self endon(#"death");
  wait 0.5;

  if(!self.stealth_enabled) {
    return;
  }

  if(utility::issp()) {
    function_3656eba8a037b7b2();
  } else {
    function_363ce7a8a01b85dc();
  }

  while(true) {
    msg = utility::waittill_any_return("stealth_combat", "stealth_combat_exited");

    if(msg == "stealth_combat_exited" && self.var_eb37d4fa6f8dbf3b) {
      continue;
    }

    if(msg == "stealth_combat" && !self.var_eb37d4fa6f8dbf3b) {
      continue;
    }

    if(utility::issp()) {
      function_3656eba8a037b7b2();
    } else {
      function_363ce7a8a01b85dc();
    }

    waitframe();
  }
}

function function_3656eba8a037b7b2() {
  detachtag = self.var_eb37d4fa6f8dbf3b ? "tag_stowed_back" : "tag_weapon_left";
  self.var_eb37d4fa6f8dbf3b = !self.var_eb37d4fa6f8dbf3b;
  attachtag = self.var_eb37d4fa6f8dbf3b ? "tag_stowed_back" : "tag_weapon_left";
  self detach(self.riotshieldmodel, detachtag);
  self attach(self.riotshieldmodel, attachtag);
  function_3c74a6db3a1770f0(self.riotshieldmodel);
  self.riotshieldmodeltag = attachtag;
  waitframe();
  self aisetriotshieldweapon(self.secondaryweapon, self.var_eb37d4fa6f8dbf3b);
}

function function_363ce7a8a01b85dc() {
  detachtag = self.var_eb37d4fa6f8dbf3b ? "tag_stowed_back" : "tag_weapon_left";
  self.var_eb37d4fa6f8dbf3b = !self.var_eb37d4fa6f8dbf3b;
  attachtag = self.var_eb37d4fa6f8dbf3b ? "tag_stowed_back" : "tag_weapon_left";
  self.riotshieldmodeltag = attachtag;
  self aisetriotshieldweapon(self.secondaryweapon, self.var_eb37d4fa6f8dbf3b);
}

function function_3c74a6db3a1770f0(model) {
  if(!getdvarint(@ "hash_5fa7d6d6ec9dcdee")) {
    parts = ["tag_lgt_dmg", "tag_lgt_dmg_mid", "tag_lgt_dmg_bottom", "tag_med_dmg", "tag_med_dmg_mid", "tag_med_dmg_bottom", "tag_hvy_dmg", "tag_hvy_dmg_mid", "tag_hvy_dmg_bottom"];

    foreach(partname in parts) {
      if(modelhastag(model, partname)) {
        self hidepart(partname, model);
      }
    }
  }
}

function function_7f6d67613f263579() {
  self aisetriotshieldweapon(self.secondaryweapon);
}

function function_46457626376d14f8() {
  self aisetriotshieldweapon(nullweapon());
}

function function_3662e8b753e42227() {
  if(!self.dropweapon || self.bdroppingshield || self.script_noloot || self.script_nodrop) {
    return false;
  }

  droppedweapon = function_e526b1995b2fb46e();

  if(isDefined(droppedweapon) && isDefined(droppedweapon.model)) {
    droppedweapon function_3c74a6db3a1770f0(droppedweapon.model);
  }

  return false;
}

function private function_e526b1995b2fb46e() {
  tagorigin = self gettagorigin(self.riotshieldmodeltag);

  if(!self.var_6357802f7e466fae) {
    shieldweapon = self.secondaryweapon;

    if(isnullweapon(shieldweapon)) {
      shieldweapon = self.primaryweapon;
    }

    weap_name = "weapon_" + getcompleteweaponname(shieldweapon);
    droppedweapon = spawn(weap_name, tagorigin);
  } else {
    droppedweapon = spawn("script_model", tagorigin);
    droppedweapon setModel(self.riotshieldmodel);
  }

  droppedweapon.angles = self gettagangles(self.riotshieldmodeltag);
  var_9e726b6baabc2349 = self.var_260179037954d261 ?? (0, 0, 15);
  forward = vectornormalize2(droppedweapon.origin - self.origin);
  force = (forward[0] * var_9e726b6baabc2349[0], forward[1] * var_9e726b6baabc2349[1], var_9e726b6baabc2349[2]);

  if(!self.var_6357802f7e466fae) {
    droppedweapon physicslaunchserveritem(droppedweapon.origin, force);
    thread utility::callsharedfunc(#"loot", #"dropweaponpost", droppedweapon);
  } else {
    droppedweapon physicslaunchserver(tagorigin, force);
  }

  return droppedweapon;
}

function function_aa2f49b2a589cc9b() {
  self allowedstances("stand");
  self.minpaindamage = 0;
  self.var_2ffc71aa3aa17005 = 0;
  self.aggressivemode = 1;
  self.disablereload = 1;
  self.meleechargedistvsplayer = 120;
  self.meleechargedist = 120;
  self.meleestopattackdistsq = 14400;
  self.meleemaxzdiff = 500;
  self.var_11b2a6e302382a4b = 2500;
  self.meleetryhard = 0;
  self.meleeignorefinalzdiff = 0;
  self.meleeignoreplayerstance = 1;
  self.dontsyncmelee = 1;
  self.dontmeleeme = 1;
  self.disablebulletwhizbyreaction = 1;
  self setcanusecover(0, "entity");
  self.disablerunngun = 1;
  self.disabledodge = 1;
  self.pathenemyfightdist = 0;
  self.maxfaceenemydist = 1200;
  self.var_b09276edf0475d09 = 0;
  self.allowlongdeath = 0;
  self setlongdeathblocked(1, "entity");
  self.ignoresuppression = 0;
  self.var_5f72f15650225b82 = 0.03;
  self.suppressiondecrement = 0.005;
  self.suppressionthreshold = 0.5;
  self.var_eb37d4fa6f8dbf3b = 0;
  self.var_c21cefdb0d231840 = 3000;
  self.var_1db1f2ef9c7f9036 = 512;
  self.var_aaf12cbad4692c1b = 360;
  self.var_47627bac27bc94ff = 360;
  self.var_e5d5b423587e876 = 128;
  self.var_d4b1e70a1931ada9 = 25;
  self.goalheight = 80;
  self.var_6b23d3ee096a27b4 = 0;
  self.cautiousnavigation = 0;
  self.var_1f8b3b00067dec6c = 40;
  self.var_c6f797c2ad63b8d6 = 1000;
  self.var_c71a89c2ad89e1c4 = 2000;
  self.var_26a62248c00aefec = 1000;
  self.var_26823048bfe293fe = 2000;
  self.var_aac9c74cd0f5eba8 = 1;
  self enabletraversals(1);
}

function function_6e32436b6aca936a() {
  self allowedstances("stand", "crouch", "prone");
  self.minpaindamage = 0;
  self.aggressivemode = 0;
  self.ignoresuppression = 0;
  self.disablereload = 0;
  self.meleedamageoverride = undefined;
  self.meleemaxzdiff = 36;
  self.meleeignoreplayerstance = 0;
  self.dontsyncmelee = undefined;
  self.dontmeleeme = 0;
  self.disablebulletwhizbyreaction = 0;
  self.combatmode = "cover";
  self.disablerunngun = 0;
  self.disabledodge = 0;
  self.pathenemyfightdist = 0;
  self enabletraversals(1);
}

function function_9d77cafed83b2301() {
  self.bhasthermitestucktoshield = 0;
  self.thermitestucktoshield = undefined;
  self.thermitestuckpains = undefined;
}

function function_3ebb653d71583255() {
  if(self.bhasriotshieldattached) {
    if(utility::issp()) {
      self detach(self.riotshieldmodel, self.riotshieldmodeltag);
    }

    self.riotshieldmodel = undefined;
    self.riotshieldmodeltag = undefined;
    self.bhasriotshieldattached = undefined;
  }
}

function function_7cee7016601aefb9(taskid) {
  if(!self.bdroppingshield) {
    thread function_b9ef8f914edf945a();
  }

  return anim.success;
}

function function_5b5148f237a69ae(taskid) {
  if(self.bdroppingshield) {
    assert(isDefined(self.weapon) && weaponclass(self.weapon) != "<dev string:xc8>");
    self._blackboard.weaponrequest = "mg";
    self setbtgoalpos(4, self.origin);
    return anim.running;
  }

  return anim.failure;
}

function function_b9ef8f914edf945a(var_54dac5ebdab3983, newarchetype = "soldier") {
  self endon(#"death");
  self.bdroppingshield = 1;

  if(!var_54dac5ebdab3983) {
    waitframe();
    ctimeout = 10000;
    var_4e2fb3bbaa92cf43 = gettime();

    while(!self asmeventfired(self.asmname, "drop_shield") && var_4e2fb3bbaa92cf43 + ctimeout > gettime()) {
      waitframe();
    }

    var_bab0872a332490f1 = var_4e2fb3bbaa92cf43 + ctimeout <= gettime();

    if(var_bab0872a332490f1) {
      function_9d77cafed83b2301();
      self._blackboard.weaponrequest = "none";
      self.bdroppingshield = 0;
      self clearbtgoal(4);
      return;
    }
  }

  if(issubstr(self.animsetname, "core")) {
    self setbasearchetype("soldier/core_soldier");

    if(newarchetype == "soldier") {
      self setoverridearchetype("default", "soldier/core_soldier");
    } else {
      self setoverridearchetype("default", newarchetype);
    }
  } else if(getprojectname() == "SAT") {
    self setbasearchetype("sat_soldier");
    self setoverridearchetype("default", "sat_soldier");
  } else {
    self setbasearchetype("soldier");
    self setoverridearchetype("default", newarchetype);
  }

  if(!level.var_76b3c0b7aff5a045) {
    droppedweapon = function_e526b1995b2fb46e();

    if(!self.var_177e9abb267ab0b9) {
      droppedweapon thread deleteaftertime(10);
    }
  }

  if(isDefined(self.thermitestucktoshield)) {
    foreach(thermite in self.thermitestucktoshield) {
      if(isDefined(thermite)) {
        thermite delete();
      }
    }
  }

  self.allowlongdeath = 1;
  self notify(#"hash_d4686d579fbbc6fd");
  function_46457626376d14f8();
  function_3ebb653d71583255();
  function_9d77cafed83b2301();
  self.bdroppingshield = 0;
  self clearbtgoal(4);
  function_6e32436b6aca936a();
  self._blackboard.weaponrequest = "none";

  if(isDefined(self.var_9db3fecbc2f5e5f)) {
    bt_util::bt_terminateandreplace(self.var_9db3fecbc2f5e5f);
  }

  weapclass = weaponclass(self.weapon);
  shared::updateweaponarchetype(weapclass);
}

function deleteaftertime(t) {
  self endon(#"death");
  wait t;
  self delete();
}