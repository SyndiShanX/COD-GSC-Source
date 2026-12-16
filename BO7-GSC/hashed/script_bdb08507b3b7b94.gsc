/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_bdb08507b3b7b94.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_255dce8c98970600;
#using script_437ee0f94301721b;
#using script_4ca4034d0b68a7d4;
#using script_590ec01abe3be472;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_bdf7104c266ba81d;

function precache(classname, aitypescriptbundle) {
  utility::registersharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de", &function_a322f4e0828bf117);
  utility::registersharedfunc(#"zombie_uranus", #"hash_5e9d38d65da2a1ec", &function_83ac02c07904cecb);
  utility::registersharedfunc(#"zombie_uranus", #"hash_cf5e8e8e6e14ef36", &function_30c419a777fc68f5);
  utility::registersharedfunc(#"zombie_uranus", #"hash_2daf129ccc22b321", &function_81b5409f43a42c6f);
  utility::registersharedfunc(#"zombie_uranus", #"hash_fddaede65cd5e4f5", &function_291680f12adeaade);
  utility::registersharedfunc(#"zombie_uranus", #"hash_886d275d9bbb29e3", &function_28d3f05a6fe4ac36);
  utility::registersharedfunc(#"zombie_uranus", #"hash_bb468dfe138a9a08", &function_448ceeb5b8c0c5a3);
  utility::registersharedfunc(#"zombie_uranus", #"hash_2bd94f81341013ca", &function_952e0c83c2a190cb);
  utility::registersharedfunc(#"zombie_uranus", #"hash_d5432c97d3e46ec7", &function_f74cf3e55b0c0218);
  level.var_9cb55ba04e53a943 = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);
  namespace_769ced9d80e09249::function_2b091127547f62bc(aitypescriptbundle);
  namespace_8d759bae7ed7f14b::function_2b091127547f62bc(aitypescriptbundle);
  namespace_4fea501e92e18bcd::function_2b091127547f62bc(aitypescriptbundle);

  devgui_init();
}

function function_13fe58fc3447964(var_e5cfb0667f6d0934, var_a5f79c9013001f17) {
  if(!isDefined(self.var_412218cca73a933)) {
    self.var_412218cca73a933 = [];
  }

  self.var_412218cca73a933[var_e5cfb0667f6d0934] = var_a5f79c9013001f17;
}

function function_420be0b5922e064b() {
  if(!is_in_combat()) {
    return false;
  }

  if(function_52eed48f382d06a7()) {
    return false;
  }

  if(self getaiblackboarddynamic("uranus_bb_interrupted")) {
    return false;
  }

  if(!self.enemy) {
    return false;
  }

  if(function_77fe61b379db2fef(#"hash_61ccd92bbf0ca313")) {
    return false;
  }

  if(!function_4bea178f9981072(self.enemy)) {
    return false;
  }

  if(function_d0b2481a31a3a841()) {
    return false;
  }

  return true;
}

function function_2163a922f92f6348() {
  skills = [];

  foreach(var_e5cfb0667f6d0934, canusefunc in self.var_412218cca73a933) {
    if(canusefunc && [[canusefunc]]()) {
      skills[skills.size] = var_e5cfb0667f6d0934;
    }
  }

  if(skills.size > 0) {
    return skills[randomint(skills.size)];
  }
}

function function_8b93ea0ccfb68fb6(var_469072f93ecbd83b) {
  if(!isDefined(self.var_d0b4e340f51d1325)) {
    self.var_d0b4e340f51d1325 = [];
  }

  self.var_d0b4e340f51d1325[var_469072f93ecbd83b] = 1;
}

function function_e340ac80ef36145a(var_469072f93ecbd83b) {
  if(!self.var_d0b4e340f51d1325) {
    return;
  }

  if(!var_469072f93ecbd83b) {
    self.var_d0b4e340f51d1325 = [];
    return;
  }

  self.var_d0b4e340f51d1325[var_469072f93ecbd83b] = undefined;
}

function function_d0b2481a31a3a841(var_469072f93ecbd83b) {
  if(!self.var_d0b4e340f51d1325) {
    return 0;
  }

  if(var_469072f93ecbd83b) {
    return self.var_d0b4e340f51d1325[var_469072f93ecbd83b];
  }

  return self.var_d0b4e340f51d1325.size > 0;
}

function function_52eed48f382d06a7() {
  return self getaiblackboarddynamic("in_pain");
}

function function_deeec13fa9a25427() {
  namespace_9cd089cdedbfd3bd::function_deeec13fa9a25427();
}

function function_7292c874e8f51c30() {
  namespace_9cd089cdedbfd3bd::function_7292c874e8f51c30();
}

function private function_36ce05ba4258918d(params) {
  var_b146963245217e2 = callback::get_template(self.animsetname);
  var_b146963245217e2 callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  var_b146963245217e2 callback::add("pre_killed_body_cloned", &function_73eff2eee7117423);
}

function private function_c119b6e4529ffac3(params) {
  self notify(#"hash_884a073605b83475");
  thread interrupted();
  function_e746cae7b301ec8f(#"hash_61ccd92bbf0ca313");
  utility::function_32b24db3127bff40("base", "damaged");
}

function private interrupted() {
  self notify(#"hash_ca811731205ad8e2");
  self endon(#"hash_ca811731205ad8e2");
  level endon(#"game_ended");
  self endon(#"death");
  self notify(#"hash_ef5024a5fbb12030");
  self.interrupted = 1;
  self function_786bb6aa1b76c7ee("uranus_bb_interrupted", 1);
  wait 1;
  self function_f2df0257c63f229("uranus_bb_interrupted");
  self.interrupted = 0;
  self.var_d0b4e340f51d1325 = [];
}

function private function_b50cedbec72a36e5(params) {}

function private function_73eff2eee7117423(params) {
  self.noragdoll = 1;
  self.iscorpsefalling = 0;

  if(self islinked()) {
    self unlink();
    self.mover delete();
    self.mover = undefined;
  }
}

function private function_7967b606bd03ebf0(params) {
  level endon(#"game_ended");

  if(params.body) {
    settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
    var_4ed05eb192965f68 = settings.var_705ec00deae0983d;

    var_4ed05eb192965f68 = getdvarfloat(@ "hash_1afa4a05c4f43daa", var_4ed05eb192965f68);

    if(var_4ed05eb192965f68 > 0) {
      wait var_4ed05eb192965f68;
    }

    if(params.body) {
      params.body delete();
    }
  }
}

function function_30c419a777fc68f5(origin) {
  if(isDefined(self.mover)) {
    self.mover.origin = origin;
    return;
  }

  self.origin = origin;
}

function function_63e25df7cfbb206f() {
  if(isDefined(self.mover)) {
    return self.mover.angles;
  }

  return self.angles;
}

function function_83ac02c07904cecb(angles) {
  if(isDefined(self.mover)) {
    self.mover.angles = angles;
    return;
  }

  self.angles = angles;
}

function function_56bba925f7e670ca() {
  return self.phase;
}

function function_28d3f05a6fe4ac36(phase) {
  if(self.phase == phase) {
    return;
  }

  self.phase = phase;
  self function_786bb6aa1b76c7ee("uranus_bb_phase", phase);
  namespace_9cd089cdedbfd3bd::function_28d3f05a6fe4ac36(phase);
  function_952e0c83c2a190cb();
  params = {
    #callback: &function_50f3083d42167c5a, #phase: phase, #ent: self
  };
  callback::callback(#"hash_7d96b0fd9c6eff63", params);
  function_e340ac80ef36145a();
}

function function_f74cf3e55b0c0218(var_f2b82329d3844800) {
  self.var_d80c95ed2d8f820d = var_f2b82329d3844800;
}

function function_50f3083d42167c5a(params) {}

function function_f215929ff0ddfae0() {
  return self.hittarget;
}

function function_a322f4e0828bf117() {
  return level.var_9cb55ba04e53a943;
}

function function_291680f12adeaade() {
  if(!self.lookatpos) {
    angles = function_63e25df7cfbb206f();
    forward = anglesToForward(angles);
    self.lookatpos = self.origin + forward * 8500;
  }

  return self.lookatpos;
}

function function_81b5409f43a42c6f(position) {
  thread function_4f207bbc7016596a({
    #origin: position
  }, 1);
}

function function_4f207bbc7016596a(target, var_4eb68ebd215ed4a4, var_2a5fa9b2868542da) {
  self notify(#"hash_92a0dc5fe63b8389");
  self endon(#"hash_92a0dc5fe63b8389");
  level endon(#"game_ended");

  if(isDefined(var_2a5fa9b2868542da)) {
    self endon(var_2a5fa9b2868542da);
  }

  dt = 0;
  lasttime = gettime();

  while(target) {
    forward = target.origin - self.origin;
    var_3b2733b015ef6abc = function_63e25df7cfbb206f();
    var_6a508f9b6495b3b9 = vectortoangles(forward);
    anglediff = angleclamp180(var_6a508f9b6495b3b9 - var_3b2733b015ef6abc);
    delta = anglediff * var_4eb68ebd215ed4a4 * dt;
    function_83ac02c07904cecb(var_3b2733b015ef6abc + delta);
    dt = utility::function_6f5d2e1f1ff70482(gettime() - lasttime);
    lasttime = gettime();
    self.lookatpos = target.origin;
    waitframe();
  }
}

function is_in_combat() {
  return self getaiblackboarddynamic("in_combat");
}

function function_448ceeb5b8c0c5a3() {
  self function_786bb6aa1b76c7ee("in_combat", 1);
}

function function_952e0c83c2a190cb() {
  self function_786bb6aa1b76c7ee("in_combat", 0);
}

function function_976534a40ba39879(radius, targetcount, var_ea985d4b9571034e = 0) {
  if(!isDefined(radius) || radius <= 0) {
    radius = 3000;
  }

  enemies = self function_f017e352a29a57a1(function_291680f12adeaade(), radius, 1);
  targets = [];
  potential_targets = [];

  foreach(enemy in enemies) {
    if(function_3aab6cb71f474cb3(enemy)) {
      targets[targets.size] = enemy;
      continue;
    }

    if(var_ea985d4b9571034e && isalive(enemy)) {
      potential_targets[potential_targets.size] = enemy;
    }
  }

  if(!isDefined(targetcount)) {
    targetcount = 1;
  }

  var_1e73da4ea0fee70c = min(targetcount, targets.size);
  ret = [];

  if(targets.size > 1) {
    targets = arrayrandomize(targets);
  }

  for(i = 0; i < var_1e73da4ea0fee70c; i++) {
    ret[ret.size] = targets[i];
  }

  if(var_1e73da4ea0fee70c < targetcount && potential_targets.size > 0) {
    var_a1fa85db212691f7 = targetcount - var_1e73da4ea0fee70c;

    if(potential_targets.size > 1) {
      potential_targets = arrayrandomize(potential_targets);
    }

    for(i = 0; i < var_a1fa85db212691f7 && i < potential_targets.size; i++) {
      ret[ret.size] = potential_targets[i];
    }
  }

  return ret;
}

function function_3aab6cb71f474cb3(target) {
  return isalive(target) && !target.inlaststand && !target.ignoreme;
}

function function_e5952e2d2336a529() {
  if(!isDefined(self.cooldowns)) {
    self.cooldowns = [];
  }

  if(!isDefined(self.var_c0f4be36ab9b2bb0)) {
    self.var_c0f4be36ab9b2bb0 = [];
  }

  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  function_f3455f197a2babfe(#"hash_61ccd92bbf0ca313", settings.commoncooldown);
  callback::callback(#"hash_c4941eb17fd35f58");
}

function function_f3455f197a2babfe(key, seconds) {
  self.var_c0f4be36ab9b2bb0[key] = seconds ?? 0;
}

function function_b85fde7cbf122619(key) {
  return self.var_c0f4be36ab9b2bb0[key];
}

function function_77fe61b379db2fef(key) {
  if(!isDefined(self.var_c0f4be36ab9b2bb0[key])) {
    return false;
  }

  if(self.var_c0f4be36ab9b2bb0[key] <= 0) {
    return false;
  }

  if(isDefined(self.cooldowns[key])) {
    seconds = function_b85fde7cbf122619(key);

    if(gettime() - self.cooldowns[key] < seconds * 1000) {
      return true;
    }
  }

  return false;
}

function function_e746cae7b301ec8f(key) {
  if(!isDefined(self.var_c0f4be36ab9b2bb0[key])) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(self.var_c0f4be36ab9b2bb0[key] > 0) {
    self.cooldowns[key] = gettime();
  }
}

function function_4bea178f9981072(target) {
  if(distancesquared(target.origin, function_291680f12adeaade()) > 9000000) {
    return false;
  }

  return true;
}

function function_554d03240b1eff2a(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_36ce05ba4258918d);
  callback::add(#"on_ai_killed", &function_b50cedbec72a36e5);
  callback::add(#"on_ai_damaged", &function_c119b6e4529ffac3);
  mover = spawn("script_model", self.origin);
  self linktoblendtotag(mover);
  self.mover = mover;
  self.hittarget = utility::spawn_model("tag_origin", self.origin);
  self.hittarget linkTo(mover);
  namespace_769ced9d80e09249::function_c07f28f550def456();
  namespace_8d759bae7ed7f14b::function_9e99a130d38645c3();
  namespace_4fea501e92e18bcd::function_681b09f6be6ffaf5();
  function_e5952e2d2336a529();
  function_952e0c83c2a190cb();
  callback::callback(#"hash_624845fc58779d48", {});
  thread function_680df6e0a4e644c();
  return anim.success;
}

function function_680df6e0a4e644c() {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();
  utility::function_32b24db3127bff40("ambient", "on");
}

function function_8bdeaa2726d70cd0(taskid) {
  self function_786bb6aa1b76c7ee("uranus_bb_selected_skill", "");
  skill = function_2163a922f92f6348();

  if(!skill) {
    return anim.failure;
  }

  self function_786bb6aa1b76c7ee("uranus_bb_selected_skill", skill);
  return anim.success;
}

function function_ba6a80d5555fe925(taskid, param) {
  skill = self getaiblackboarddynamic("uranus_bb_selected_skill");

  if(skill == param) {
    return anim.success;
  }

  return anim.failure;
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x48>" + "<dev string:x6c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x74>", "<dev string:x7c>", &function_a93db3aa2257cdfa);
  devgui::function_77df7fe7dd273e10();
}

function function_a93db3aa2257cdfa() {
  URANUS = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(URANUS) {}
}

# /