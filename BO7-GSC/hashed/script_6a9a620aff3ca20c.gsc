/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a9a620aff3ca20c.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_1d45a74674d60ef2;

function precache(aitypescriptbundle) {}

function function_dac9152f7581d586() {
  callback::get_template(self.animsetname) callback::add("out_playable_space", &out_playable_space);
  callback::get_template(self.animsetname) callback::add("in_playable_space", &in_playable_space);
}

function init() {
  thread function_b2edde8c99b8fffc();

  if(!isDefined(self.var_577dec43cf1caedf)) {
    self.var_577dec43cf1caedf = 1;
  }

  self function_786bb6aa1b76c7ee("web_attack_max_target_count", self.var_577dec43cf1caedf);
  self function_786bb6aa1b76c7ee("loom_web_attack_max_dist", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_79efe74e7ce5c899);
  self function_786bb6aa1b76c7ee("loom_web_attack_max_yaw", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_30940c5b5fdc7565);
  self.web_projectile = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7ed662155298d4d0;
  weaponhash = getxhash(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b5550f1b7ade70a8);

  if(!isDefined(level.var_f01c6045bb80112f[weaponhash])) {
    level.var_f01c6045bb80112f[weaponhash] = makeweapon(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b5550f1b7ade70a8);
  }

  self.var_505a3bbc8ea63c8c = level.var_f01c6045bb80112f[weaponhash];
  thread function_1c9c7adb7e3e3f69();
}

function function_156d3dd545c921f6(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    self function_f2df0257c63f229("disable_web_attack");
    return;
  }

  self function_786bb6aa1b76c7ee("disable_web_attack", 1);
}

function function_4832c0546c82cc2b(taskid, params) {
  return istrue(self.enemy val::get("recently_webbed")) ? anim.success : anim.failure;
}

function private out_playable_space(params) {
  function_156d3dd545c921f6(0);
}

function private in_playable_space(params) {
  function_156d3dd545c921f6(1);
}

function function_e6ba265070477d9c(target_ent) {
  self.var_b706dedec3d78777 = target_ent;
  asm::function_7256f5ba459c840b("web_attack_in");
}

function private function_b2edde8c99b8fffc() {
  self endon(#"death");

  while(true) {
    self waittill(#"web_attack_requested");
    function_e6ba265070477d9c(self.enemy);
  }
}

function private function_1c9c7adb7e3e3f69() {
  self notify(#"hash_d618b86866ab54c6");
  self endon(#"hash_d618b86866ab54c6");
  self endon(#"death");

  while(true) {
    self waittill(#"web_attack_launched");
    fire_projectile("tag_spinneret", self.web_projectile);
  }
}

function private fire_projectile(var_2d27742912cc383c, var_d75eaefe66066143) {
  start_pos = self gettagorigin(var_2d27742912cc383c, 1) ?? (0, 0, 0);
  var_8e8fd07295c44b43 = coordtransformtranspose(start_pos, self.origin, self.angles);
  var_e1b150b361aa0993 = isent(self.var_b706dedec3d78777) ? self.var_b706dedec3d78777 : undefined;
  self.var_ec263f0a689ef1dd = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ead135c08a82370e;
  self._blackboard.var_6ac7c01b47866bee = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1208fa2d0d55f581;
  var_b72bd3384fc872f5 = self.var_505a3bbc8ea63c8c.var_4b34df4cbe697f89;
  var_267d01d2be2d145 = self function_d5e40e88a4ac1386(self.var_505a3bbc8ea63c8c, var_e1b150b361aa0993, 0, 0, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d0e6b87134905218, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8032a879fa3c2c9e, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fb8d2d93bea31140, var_8e8fd07295c44b43, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_84d7ac6248ff8e9, var_b72bd3384fc872f5);
  self.var_ec263f0a689ef1dd = self.var_d6894f01a36b4ff3.projectilespeedoverride;
  self._blackboard.var_6ac7c01b47866bee = self.var_d6894f01a36b4ff3.var_76fb5cbc92f9174e;

  if(!isDefined(start_pos) || !isDefined(var_267d01d2be2d145)) {
    return;
  }

  projectile = magicgrenademanual(self.var_505a3bbc8ea63c8c, start_pos, var_267d01d2be2d145, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_421a5f4e4090955e, self);
  projectile.angles = self gettagangles(var_2d27742912cc383c);
  projectile.owner = self;

  if(var_d75eaefe66066143) {
    projectile setModel(var_d75eaefe66066143);
  }

  projectile thread function_29494a18bd3990aa(self);
  projectile thread function_ca4a8f0725d5788e(self);
  projectile thread function_9015f6bc352ca61b(self);
  var_ad1efe5e8f84b51c = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_53441cf6eca3304d));
  self function_786bb6aa1b76c7ee("web_attack_time", gettime() + var_ad1efe5e8f84b51c);

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_884711fc94b10261();
    var_e1b150b361aa0993 function_a58e1bd7ca9f6222("web_attack");
    projectile thread function_b56b9dc4beab6efc(var_e1b150b361aa0993);
  }
}

function private function_29494a18bd3990aa(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self waittill(#"projectile_impact_player", hitent);

  if(isPlayer(hitent)) {
    if(isalive(ai)) {
      params = spawnStruct();
      params.player = hitent;
      ai callback::callback("on_web_projectile_impact_player", params);
    }
  }
}

function private function_9015f6bc352ca61b(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self waittill(#"hash_e50b8c40b03d37fc", hitent);

  if(isai(hitent)) {
    if(isalive(ai)) {
      params = spawnStruct();
      params.ai = hitent;
      ai callback::callback("on_web_projectile_impact_ai", params);
    }
  }
}

function private function_ca4a8f0725d5788e(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self endon(#"projectile_impact_player");
  self waittill(#"explode", position);

  if(isalive(ai)) {
    params = spawnStruct();
    params.position = position;
    ai callback::callback("on_web_projectile_impact_world", params);
  }
}

function private function_b56b9dc4beab6efc(player) {
  self waittill(#"death");

  if(isDefined(player)) {
    player function_88a6736ac53d2a25();
    player function_31d0b50675d9d6e("web_attack");
  }
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}