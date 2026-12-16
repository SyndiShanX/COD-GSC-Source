/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ac28d65e8605696.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_2734ab7e314a0bd3;
#using script_2a4a5417336c1c58;
#using script_2f93113e468a4db7;
#using script_33e3590e7eb028f3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_e92a9717969a5cd;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace europa;

function private autoexec __init__system__() {
  system::register(#"europa", undefined, undefined, &post_main);
}

function precache(classname, aitypescriptbundle) {
  var_f63b158fca2805dd = function_a8fcb2d28d67fc6b(aitypescriptbundle);

  if(var_f63b158fca2805dd) {
    utility::add_fx("vfx_europa_spark", var_f63b158fca2805dd.sparkvfx);
    utility::add_fx("vfx_europa_teleport_out", var_f63b158fca2805dd.var_35f6b1bb16d64d51);
    utility::add_fx("vfx_europa_teleport_in", var_f63b158fca2805dd.var_bdf6e23943406d2);
  }

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_3b809c2ae5bc99a9", &function_e958301156bf64be);
}

function function_a8fcb2d28d67fc6b(aitypescriptbundle) {
  if(level.var_68f10358a5758500) {
    return level.var_68f10358a5758500;
  }

  if(!aitypescriptbundle) {
    return;
  }

  settingsbundle = getscriptbundle("aisettingsbundle:" + aitypescriptbundle.aisettingsbundle);

  if(settingsbundle.var_c6121f079c3fa62) {
    var_f63b158fca2805dd = getscriptbundle(settingsbundle.var_c6121f079c3fa62);
    level.var_68f10358a5758500 = var_f63b158fca2805dd;
  }

  return level.var_68f10358a5758500;
}

function private post_main() {
  devgui_init();
}

function init() {
  level.europa = self;
  europa = spawnStruct();
  europa.var_2ecca0355f9eabc9 = [];
  europa.targets = [];
  europa.commands = [];
  europa.var_3e458a5f5af046ac = [];
  europa.var_319ced939b95483d = 0;
  self.europa = europa;
  self.ignoreme = 1;
  self.var_6298584c895e2be0 = 1;
  self.dontsyncmelee = 1;
  self.disablearrivals = 1;
  self.cornercheckenabled = 0;
  self.cannotmelee = 1;
  self.var_33d9fb83f023e633 = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.gundiscipline = 0;
  self.var_27b2b7f3e5ca4eb6 = 0;
  self.newenemyreaction = 0;
  self.forcenewenemyreaction = 0;
  self.var_eb92c31552620100 = 1;
  self.bsoldier = 1;
  self.skipdeathanim = 1;
  val::set(#"europa", "pain", 0);
  val::set(#"europa", "damage", 0);
  val::set(#"europa", "ammomod_immune", 1);
  val::set(#"europa", "disallow_stun", 1);
  val::set(#"europa", "disallow_slow", 1);
  val::set(#"europa", "disallow_knockdown", 1);
  self pushplayer(1);
  self setcanusecover(0);
  self function_66dc8b6ae969f66d(1);
  self allowedstances("stand");
  self function_630eac6fd6900a61("europa_default", 1);
  self function_786bb6aa1b76c7ee("europa_activated", 0);
  callback::callback(#"hash_beea74f72e2a35fe");
  function_d29396b8dc8d6d36();
  function_de3beb6cee9b3c04();
  function_1b28561314ee2623();
  deactivate();
  thread function_865462da85f3349();

  function_44ab82a5d28e235b();
}

function function_1b28561314ee2623() {
  self.europa.var_21218af87f1bb86e = [{
    #chance: 0.5, #CD: 10, #type: "arrival"}, {
    #chance: 0.5, #CD: 10, #type: "departure"}, {
    #chance: 0.5, #CD: 60, #type: "combat_chat"}, {
    #chance: 1, #CD: 60, #type: "direction"}, {
    #chance: 0.5, #CD: 30, #type: "kazimir"}, {
    #chance: 0.5, #CD: 30, #type: "ground_pound"}, {
    #chance: 0.5, #CD: 30, #type: "follow_vehicle"}, {
    #chance: 1, #CD: 10, #type: "revive_teammate"}];

  foreach(vo in self.europa.var_21218af87f1bb86e) {
    function_f3455f197a2babfe(vo.type, vo.CD);
  }
}

function function_d3e04a20180cdd49(type) {
  foreach(vo in self.europa.var_21218af87f1bb86e) {
    if(vo.type == type) {
      return vo;
    }
  }
}

function private function_865462da85f3349() {
  self notify(#"hash_58925b1540b13ee");
  self endon(#"hash_58925b1540b13ee");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(is_activated() && self.bulletsinclip == 0) {
      objweapon = self getcurrentweapon();
      clipsize = weaponclipsize(objweapon);
      self.bulletsinclip = clipsize;
    }

    wait 1;
  }
}

function private function_3953751a50269d5a(target) {
  self.europa.var_3e458a5f5af046ac[self.europa.var_3e458a5f5af046ac.size] = target;
  self.favoriteenemy = target;
  zombie_utils::function_943c4490a2b966c8(target, "europa_threat_group_ping", 100);
}

function private function_275c1fdf83748df1(target) {
  zombie_utils::function_943c4490a2b966c8(target, "europa_threat_group_ping", 0);

  if(self.favoriteenemy == target) {
    self.favoriteenemy = undefined;
  }

  self.europa.var_3e458a5f5af046ac = arrayremove(self.europa.var_3e458a5f5af046ac, target);
}

function function_de3beb6cee9b3c04() {
  utility::registersharedfunc(#"europa", #"hash_cc6a196accc3d6bf", &function_95620b3cb03d0ed9);
  utility::registersharedfunc(#"europa", #"hash_128edca9c946949c", &function_e84a17cebb4017ce);
  utility::registersharedfunc(#"europa", #"hash_5c619c99b9d2e4bb", &function_ffa82f4c776a8a25);
  utility::registersharedfunc(#"europa", #"hash_5b8a88a5b8ddb5a8", &function_523a117bbae53962);
  utility::registersharedfunc(#"europa", #"hash_a81108c3938eece5", &function_14c31762168cbf23);
  utility::registersharedfunc(#"europa", #"hash_c3e2334e7794ce1a", &function_97e8587efc1ab7a6);
  utility::registersharedfunc(#"europa", #"hash_f611d6f3acf4e752", &function_172075788b6d77b2);
  utility::registersharedfunc(#"europa", #"hash_f5532cc95bd8a217", &function_84919f8f8db67077);
  utility::registersharedfunc(#"europa", #"hash_52318df3b22daaa2", &function_c6256690f0f6f63d);
  utility::registersharedfunc(#"europa", #"hash_aee90f7f15948896", &function_14052c16a2a5aeb);
  utility::registersharedfunc(#"europa", #"hash_5a10c74557470ade", &return_to_chair);
  utility::registersharedfunc(#"europa", #"hash_100c40785c43cd05", &function_16fe8be4ed7ef494);
  utility::registersharedfunc(#"europa", #"hash_65ff4ac50413534", &function_23cd7b201182ed4f);
  callback::add(function_a4859357bdc15f92("follow"), &function_e1a9cc50addd5eb5);
  callback::add(function_a4859357bdc15f92("shoot"), &function_dc7e174d7036978d);
  callback::add("callback_on_saw_blade_trap_hit", &function_55355e9c72387828);
  callback::add("on_first_ai_init", &function_df044c5a3657555);
  callback::add(#"hash_8e420a8ff3313166", &function_bf6341a86c399f62);
}

function function_a4859357bdc15f92(var_469072f93ecbd83b) {
  return "europa_bt_action_start_" + var_469072f93ecbd83b;
}

function function_8d0b7818fc98dbab(var_469072f93ecbd83b) {
  return "europa_bt_action_end_" + var_469072f93ecbd83b;
}

function activate(owner) {
  function_cdec0e301075f132();
  function_b62d231d4743875a();
  set_target("owner", owner);
  self.europa.owner = owner;
  self.team = owner.team;
  owner.var_7c12ff1f16e900ce = self;
  self.europa.activated = 1;
  self.pushable = 0;
  self.health = self.maxhealth;
  self.europa.var_7dc6e957825d7b4f = 0;
  self.europa.var_657216c178fa8715 = 0;
  val::set(#"europa", "show_healthbar", 1);
  self function_786bb6aa1b76c7ee("europa_activated", 1);
  self function_786bb6aa1b76c7ee("return_to_chair", 0);
  thread function_1799fcdfd63d83a9(owner);
  utility::function_7c10ea82c1e305b8("activate", "activated");
  function_6b94112594b72bf4(0);

  if(!level callback::exists(#"on_ping", &function_9440c2ef9b648e3f)) {
    level callback::add(#"on_ping", &function_9440c2ef9b648e3f);
  }

  if(!level callback::exists(#"hash_d189d329a3acefce", &function_469402018352ab3a)) {
    level callback::add(#"hash_d189d329a3acefce", &function_469402018352ab3a);
  }

  activeduration = function_e1f08bead161eea6();

  if(namespace_a68527531b15d998::is_playing()) {
    thread function_4e8ed159aee215b9();
  } else {
    function_97e8587efc1ab7a6(1);
    callback::callback(#"hash_8e420a8ff3313166", {
      #europa: self, #owner: owner
    });
  }

  if(activeduration > 0 && !self.europa.var_d0a4379fa7cfb169) {
    thread function_a4eb423ee513f254(activeduration);
  }

  callback::callback(#"europa_activated", {
    #europa: self, #owner: owner
  });
  thread function_4b9ad574a7417def();
  thread function_ddcaccca5db56f1b();
  thread function_2228a59d109097fa();
}

function function_e1f08bead161eea6() {
  return getdvarfloat(@ "hash_4b4228e7ac4014b3", self.aisettings.var_b76e214e68c0b349.activeduration ?? 180);
}

function function_c6256690f0f6f63d(origin, angles) {
  self.europa.chair = {
    #angles: angles, #origin: origin
  };
}

function private function_4b9ad574a7417def() {
  self notify(#"hash_76343332bf773e97");
  self endon(#"hash_76343332bf773e97");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_ee2f644b37cbbb22");
  owner = function_9184cca58937bd7a();
  owner endon(#"disconnect");
  var_ae32e7f69262149 = self.aisettings.var_b76e214e68c0b349.var_ae32e7f69262149;
  var_ac0207f68ffbac7 = self.aisettings.var_b76e214e68c0b349.var_ac0207f68ffbac7;
  var_9f29d16b7af1aeab = self.aisettings.var_b76e214e68c0b349.var_9f29d16b7af1aeab;
  var_2ce78c887ccb18c2 = squared(self.aisettings.var_b76e214e68c0b349.teleportdistance);

  while(owner && is_activated()) {
    if(function_530565df45250d79() || !function_23cd7b201182ed4f() || namespace_daf15362c2bc6ee0::function_7aa0af620f357f22() || owner.fasttravel_jumppad) {
      wait 0.5;
      continue;
    }

    if(!owner) {
      return;
    }

    if(distancesquared(self.origin, owner.origin) > var_2ce78c887ccb18c2 || !function_14052c16a2a5aeb(self.origin)) {
      forward = anglesToForward(owner.angles);
      radius = randomfloatrange(var_ae32e7f69262149, var_ac0207f68ffbac7);
      targetpos = getrandomnavpoint(owner.origin - forward * var_9f29d16b7af1aeab, radius);

      if(targetpos && function_14052c16a2a5aeb(targetpos)) {
        function_84919f8f8db67077(targetpos);
      }
    }

    wait 1;
  }
}

function function_84919f8f8db67077(targetpos, var_b3073e8594ec0521) {
  self notify(#"hash_7cb2193d62fa0274");
  self endon(#"hash_7cb2193d62fa0274");
  level endon(#"game_ended");
  self endon(#"death");
  function_3f8e1b20262dddee();
  function_cdec0e301075f132();
  playFX(utility::getfx("vfx_europa_teleport_out"), self.origin);
  self hide();
  self.isteleporting = 1;
  wait 1;
  self forceteleport(targetpos);
  self.isteleporting = 0;

  if(var_b3073e8594ec0521) {
    wait var_b3073e8594ec0521;
  }

  playFX(utility::getfx("vfx_europa_teleport_in"), targetpos);
  self show();

  if(is_activated()) {
    namespace_80b5d0906f9b8d55::function_71a68ebe6054d93f();
    set_goal_pos(targetpos);
  }
}

function private function_4e8ed159aee215b9() {
  self notify(#"hash_77fc01eb4a61522c");
  self endon(#"hash_77fc01eb4a61522c");
  self endon(#"death");
  self endon(#"hash_ee2f644b37cbbb22");
  self waittill(#"cap_exit_completed");
  function_97e8587efc1ab7a6(1);
  owner = function_9184cca58937bd7a();

  if(isDefined(owner)) {
    callback::callback(#"hash_8e420a8ff3313166", {
      #europa: self, #owner: owner
    });
  }
}

function function_1799fcdfd63d83a9(target) {
  var_ae32e7f69262149 = self.aisettings.var_b76e214e68c0b349.var_ae32e7f69262149 ?? 0;
  var_ac0207f68ffbac7 = self.aisettings.var_b76e214e68c0b349.var_ac0207f68ffbac7 ?? 500;
  set_target("landing_pos", undefined);
  var_639794d3fec083a5 = function_2e6b9adc1abf7589(target.origin, var_ae32e7f69262149, var_ac0207f68ffbac7);

  if(getdvarint(@ "hash_10a462803db22ea9")) {
    player = function_12d5dcd0f2016a8e();
    var_639794d3fec083a5 = player.origin + anglesToForward(player.angles) * 100;
  }

  var_9de226460c337bfe = spawnStruct();
  var_9de226460c337bfe.origin = var_639794d3fec083a5;
  var_9de226460c337bfe.angles = target.angles;
  set_target("landing_pos", var_9de226460c337bfe);
  return var_9de226460c337bfe;
}

function private function_2e6b9adc1abf7589(location, radiusmin, radiusmax) {
  var_c0b0f0726bf31817 = 60;
  var_d3eab54ea897b9b9 = 50;
  var_ed3cd82c477b6026 = 30;
  var_639794d3fec083a5 = undefined;
  trycount = 0;
  angle = randomfloat(360);

  while(trycount < var_c0b0f0726bf31817) {
    var_639794d3fec083a5 = function_81bb9d06d0c4a338(location, radiusmin, radiusmax, angle);

    if(function_14052c16a2a5aeb(var_639794d3fec083a5) && !function_6f53dbd8c6a86e93(var_639794d3fec083a5)) {
      break;
    }

    angle += var_ed3cd82c477b6026;
    angle = angleclamp(angle);
    radiusmin += var_d3eab54ea897b9b9;
    radiusmax += var_d3eab54ea897b9b9;
    trycount++;
    waitframe();
  }

  return var_639794d3fec083a5;
}

function private function_6f53dbd8c6a86e93(location) {
  overridecontents = trace::create_contents(0, 1, 1, 1);
  startpos = location + (0, 0, 100);
  endpos = location + (0, 0, 2000);
  var_919ac9ffb4147a4e = trace::ray_trace(startpos, endpos, self, overridecontents);

  if(var_919ac9ffb4147a4e["fraction"] > 0.95) {
    return false;
  }

  return true;
}

function private function_a4eb423ee513f254(activeduration) {
  self notify(#"hash_5888061cb0bdbe8");
  self endon(#"hash_5888061cb0bdbe8");
  self notify(#"hash_7b5d4d180caf9f72");
  self endon(#"hash_7b5d4d180caf9f72");
  self endon(#"hash_37755561c52ab458");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_5e70a2128e6f74bc");
  function_47761cd429bc0244();
  self.europa.activatedtime = gettime();
  self.europa.var_57afd0dd5aae0336 = activeduration;

  if(activeduration > 0) {
    thread function_36bf1c0f6db55031(activeduration);
    wait activeduration;
  }

  while(function_336bcea234c7f77e()) {
    wait 0.5;
  }

  function_6195dc641a32aef();
}

function private function_36bf1c0f6db55031(activeduration) {
  self notify(#"hash_2fa143ed3395c6a8");
  self endon(#"hash_2fa143ed3395c6a8");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_ee2f644b37cbbb22");
  self endon(#"hash_5e70a2128e6f74bc");
  self notify(#"hash_7a713dc847c3d4dc");
  self.health = self.maxhealth;
  var_e97e67cde4736e5f = utility::function_4b74c15943231980(activeduration);
  var_fd8412dd09764fd = gettime() + var_e97e67cde4736e5f;
  var_ae7460ba18914ec4 = utility::function_4b74c15943231980(function_e1f08bead161eea6());

  while(true) {
    ratio = (var_fd8412dd09764fd - gettime()) / var_ae7460ba18914ec4;

    if(ratio > 0) {
      self.health = int(max(1, self.maxhealth * ratio));
    }

    wait 0.2;
  }
}

function function_336bcea234c7f77e() {
  if(!function_23cd7b201182ed4f()) {
    return true;
  }

  if(function_530565df45250d79()) {
    return true;
  }

  if(namespace_daf15362c2bc6ee0::function_7aa0af620f357f22()) {
    return true;
  }

  if(namespace_af8a5d1dfabe9ad9::function_61a20782ca547e8d() && function_c397446cff09b606(function_9184cca58937bd7a())) {
    return true;
  }

  return false;
}

function function_530565df45250d79() {
  return ai::function_4dfef669cb588e3f(self) || self.var_15c6e27c1acff47e != "not_set" || namespace_a68527531b15d998::is_playing() || namespace_a68527531b15d998::function_530565df45250d79() || asm_bb::bb_isanimScripted() || self isinscriptedstate() || self.europa.var_d4412a6789c5f934 || self.isteleporting || self.europa.mover || self islinked();
}

function function_47761cd429bc0244() {
  while(function_530565df45250d79()) {
    wait 0.1;
  }
}

function deactivate() {
  logstring("[EUROPA] deactivate");
  owner = function_9184cca58937bd7a();

  if(isDefined(owner)) {
    if(owner callback::exists(#"on_ping", &function_9440c2ef9b648e3f)) {
      owner callback::remove(#"on_ping", &function_9440c2ef9b648e3f);
    }

    callback::callback(#"hash_ee2f644b37cbbb22", {
      #europa: self, #owner: owner
    });
    owner.var_7c12ff1f16e900ce = undefined;
  }

  val::set(#"europa", "show_healthbar", 0);
  self.europa.activated = 0;
  self.europa.var_fa2f23c9ef92d618 = 0;
  self function_786bb6aa1b76c7ee("europa_activated", 0);
  function_97e8587efc1ab7a6(0);
  self notify(#"hash_ee2f644b37cbbb22");
}

function function_6b94112594b72bf4(var_a694e41fd76433f8) {
  self.europa.var_a694e41fd76433f8 = var_a694e41fd76433f8;
}

function is_activated() {
  return self.europa.activated;
}

function function_1c7c1c3fe6acdfd1(entity) {
  if(isai(entity) && entity.subclass == "soldier_europa") {
    return true;
  }

  return false;
}

function function_f4e85919fe4c86b5() {
  return function_77fe61b379db2fef("recharge");
}

function function_ca25de86aea75a8c() {
  return self.europa.var_a694e41fd76433f8;
}

function function_d7892682b3834ba1(pos1, pos2, range) {
  distancesq = distancesquared(pos1, pos2);
  return distancesq < range * range;
}

function function_c397446cff09b606(target) {
  return isalive(target) && target.inlaststand;
}

function function_598d98a9145213a8(point, facingangle) {
  todirection = vectornormalize2(point - self.origin);
  return vectordot(anglesToForward(self.angles), todirection) >= cos(facingangle);
}

function function_14052c16a2a5aeb(pos) {
  if(!pos) {
    return false;
  }

  if(callback::response(1, #"hash_706274acea59a6d6", {
      #origin: pos
    })) {
    return false;
  }

  if(!getclosestpointonnavmesh(pos, self)) {
    return false;
  }

  return true;
}

function function_13f80ec83079cfa7(origin, radius_min, radius_max) {
  var_ef2cb45a7e8414ee = getclosestpointonnavmesh(origin, self);

  if(var_ef2cb45a7e8414ee && !function_14052c16a2a5aeb(var_ef2cb45a7e8414ee)) {
    var_c0b0f0726bf31817 = 10;
    var_d3eab54ea897b9b9 = 50;
    var_ed3cd82c477b6026 = 36;

    if(!isDefined(radius_min)) {
      radius_min = 0;
    }

    if(!isDefined(radius_max)) {
      radius_max = 0;
    }

    trycount = 0;
    angle = randomfloat(360);
    rmin = radius_min;
    rmax = radius_max;
    contents = trace::create_contents(0, 1, 1, 1, 0, 1);

    while(trycount < var_c0b0f0726bf31817) {
      var_639794d3fec083a5 = function_81bb9d06d0c4a338(origin, rmin, rmax, angle);

      if(function_14052c16a2a5aeb(var_639794d3fec083a5)) {
        result = trace::ray_trace(origin, var_639794d3fec083a5, self, contents, undefined, undefined, 1);

        if(result["fraction"] > 0.95) {
          var_ef2cb45a7e8414ee = var_639794d3fec083a5;
          break;
        }
      }

      angle += var_ed3cd82c477b6026;
      angle = angleclamp(angle);
      rmin += var_d3eab54ea897b9b9;
      rmin = min(rmin, radius_max);
      trycount++;
    }
  }

  return var_ef2cb45a7e8414ee;
}

function function_9184cca58937bd7a() {
  return self.europa.owner;
}

function function_ce154cdc1f1c40c5() {
  return function_b8c0ff578e3412("defend_pos") ?? function_b8c0ff578e3412("defend_ent");
}

function function_642f248ad11398eb(var_2b1c678c45f5cfe7, param) {
  var_ebed75987be3606d = function_cd070b365e94c96c(var_2b1c678c45f5cfe7);

  if(var_ebed75987be3606d) {
    function_2c8ab80dde2812e0(var_ebed75987be3606d);
  }

  self.europa.var_319ced939b95483d++;
  command = spawnStruct();
  command.type = var_2b1c678c45f5cfe7;
  command.id = self.europa.var_319ced939b95483d;
  command.param = param;
  self.europa.commands[self.europa.commands.size] = command;
  return command;
}

function function_cdec0e301075f132() {
  foreach(cmd in self.europa.commands) {
    cmd.var_586f37255c540409 = 1;
    function_75f4049efd3516c5(cmd);
  }

  self.europa.commands = [];
  self.europa.currenttarget = undefined;
  function_b17744a7c7824265();
}

function function_75f4049efd3516c5(command) {
  switch (command.type) {
    case #"hash_5b8a88a5b8ddb5a8":
    case #"hash_e6ac86ecd140e0f2":
      self.europa.moving = 0;
      function_9184cca58937bd7a() notify("europa_remove_defend_mark_" + command.id);
      function_f0a280197910cdf5(command);
      break;
    case #"hash_a81108c3938eece5":
      self.europa.moving = 0;
      function_f0a280197910cdf5(command);
      break;
    default:
      break;
  }

  command notify(#"hash_ec7f75448a29f5cb");
}

function function_f0a280197910cdf5(command) {
  pos = command.param.pos;
  result = distancesquared(pos, self.origin) < 10000;
  callback::callback(#"hash_79d24ca84454391d", {
    #result: result, #targetpos: pos, #europa: self
  });
  self notify(#"europa_on_move_command_end", command);
}

function function_2c8ab80dde2812e0(var_7ab2089a696db6d2) {
  if(isstruct(var_7ab2089a696db6d2)) {
    var_7ab2089a696db6d2 = var_7ab2089a696db6d2.id;
  }

  for(i = 0; i < self.europa.commands.size; i++) {
    if(self.europa.commands[i].id == var_7ab2089a696db6d2) {
      function_75f4049efd3516c5(self.europa.commands[i]);
      self.europa.commands[i] = undefined;
      break;
    }
  }

  self.europa.commands = function_5713d46873b29625(self.europa.commands);
}

function function_e9ffefeaa3c0f880(type) {
  if(!isDefined(type)) {
    return (self.europa.commands.size > 0);
  }

  return isDefined(function_cd070b365e94c96c(type));
}

function function_cd070b365e94c96c(type) {
  for(i = 0; i < self.europa.commands.size; i++) {
    if(self.europa.commands[i].type == type) {
      return self.europa.commands[i];
    }
  }
}

function function_d7c804c78806fbc0(var_7ab2089a696db6d2) {
  foreach(cmd in self.europa.commands) {
    if(cmd.id == var_7ab2089a696db6d2) {
      return cmd;
    }
  }
}

function function_b17744a7c7824265() {
  set_target("defend_pos", undefined);
  set_target("defend_ent", undefined);

  for(i = 0; i < self.europa.commands.size; i++) {
    cmd = self.europa.commands[i];

    switch (cmd.type) {
      case #"hash_5b8a88a5b8ddb5a8":
      case #"hash_a81108c3938eece5":
      case #"hash_e6ac86ecd140e0f2":
        function_75f4049efd3516c5(cmd);
        self.europa.commands[i] = undefined;
        break;
      default:
        break;
    }
  }

  self.europa.commands = function_5713d46873b29625(self.europa.commands);
  self.europa.var_961e51ff2f0ae2c9 = 0;
  self.europa.var_4842eb3b481374f9 = 0;
}

function function_3fc5b2fcd8b7fae1() {
  return self.europa.goalpos;
}

function function_3f8e1b20262dddee() {
  self setbtgoalpos(3, self.origin);
  self clearpath();
  self.europa.goalpos = undefined;
  self notify(#"hash_9cb9a15e7fbbae44");
}

function set_goal_pos(pos, goalradius = 0) {
  if(goalradius > 0) {
    radiusmin = min(goalradius, 100);
    goalpos = function_81bb9d06d0c4a338(pos, radiusmin, goalradius);
  } else {
    goalpos = pos;
  }

  if(isDefined(goalpos)) {
    self setbtgoalpos(3, goalpos);
    now = gettime();
    self.europa.goalpos = goalpos;
    self.europa.var_df3ad55a831058c0 = now;
    self.europa.stucktime = now;
    self.europa.lastpos = self.origin;
  } else {
    self.europa.var_df3ad55a831058c0 = undefined;
  }

  return goalpos;
}

function function_965adb362e3ddb52(timeout) {
  self endon(#"death");
  time_passed = 0;

  while(!self getpath()) {
    wait 0.1;

    if(isDefined(timeout)) {
      time_passed += 0.1;

      if(time_passed > timeout) {
        return false;
      }
    }
  }

  return true;
}

function move_to(goalpos, radius, params) {
  thread movement_thread(goalpos, radius, params);
}

function private movement_thread(goalpos, radius, params) {
  self notify(#"hash_1d19b3c73b36d32f");
  self endon(#"hash_1d19b3c73b36d32f");
  self endon(#"death");
  self endon(#"europa_on_move_command_end");
  self.europa.moving = 1;
  self.var_1814c21e4ca79288 = undefined;
  var_28885ce1396c1cd4 = params.var_28885ce1396c1cd4 ?? 0;

  if(!isDefined(radius)) {
    radius = 0;
  }

  function_47761cd429bc0244();

  if(params.var_9ca9ef6a308355d1 || !var_28885ce1396c1cd4 && function_6619dc1ddecded7d(goalpos, params.command)) {
    var_8dfc18921e8677ec = 1;
  } else {
    var_8dfc18921e8677ec = 0;
    set_goal_pos(goalpos, radius);

    if(!function_965adb362e3ddb52(1)) {
      goalpos = getclosestpointonnavmesh(goalpos, self);
      set_goal_pos(goalpos, radius);

      if(!function_965adb362e3ddb52(1)) {
        r = max(50, radius);
        result = distancesquared(self.origin, goalpos) < r * r;
        self.europa.moving = 0;
        self.var_1814c21e4ca79288 = result;
        self notify(#"europa_move_to_end", result);
        return;
      }
    }
  }

  if(var_8dfc18921e8677ec) {
    if(radius > 0) {
      radiusmin = min(radius, 100);
      goalpos = function_81bb9d06d0c4a338(goalpos, radiusmin, radius);
    }

    namespace_80b5d0906f9b8d55::function_a29bc8195eac2631(goalpos, params.command);
    self waittill(#"hash_163ed70cfa27146b");
  } else {
    function_1ccb26b34f3ea018(30);
  }

  if(params.var_8ef7781f0cbd54b9) {
    function_47761cd429bc0244();
    warpduration = 0.5;
    self motionwarp(params.pos, params.angles, warpduration);
    wait warpduration;
  }

  self.europa.moving = 0;
  self notify(#"europa_move_to_end", 1);
}

function function_1ccb26b34f3ea018(timeout) {
  self endon(#"death");
  self endon(#"hash_9cb9a15e7fbbae44");
  var_2683cca1c608c446 = 10000;
  starttime = gettime();

  if(!function_51e8ad4cc6e30f80(timeout)) {
    return false;
  }

  while(true) {
    if(!self.europa.goalpos) {
      return false;
    }

    if(distancesquared(self.origin, self.europa.goalpos) < var_2683cca1c608c446) {
      break;
    }

    timepassed = utility::function_6f5d2e1f1ff70482(gettime() - starttime);

    if(timepassed >= timeout) {
      return false;
    }

    wait 0.5;

    if(!self.europa.goalpos) {
      return false;
    }

    self setbtgoalpos(3, self.europa.goalpos);

    if(!function_51e8ad4cc6e30f80(timeout - timepassed)) {
      return false;
    }
  }

  return true;
}

function private function_51e8ad4cc6e30f80(timeout) {
  now = gettime();
  var_176ffefb0e85a92b = min(timeout, 5);

  if(!function_965adb362e3ddb52(var_176ffefb0e85a92b)) {
    return false;
  }

  used = gettime() - now;
  timeout -= utility::function_6f5d2e1f1ff70482(used);
  timepassed = 0;
  stucktime = 0;
  lastpos = self.origin;

  while(self pathdisttogoal() > 0) {
    wait 0.1;

    if(distance2dsquared(lastpos, self.origin) < 100) {
      stucktime += 0.1;
    } else {
      stucktime = 0;
      lastpos = self.origin;
    }

    if(stucktime > 5) {
      return false;
    }

    if(timeout > 0) {
      timepassed += 0.1;

      if(timepassed > timeout) {
        return false;
      }
    }
  }

  while(self.arriving) {
    wait 0.1;
  }

  wait 0.1;
  return true;
}

function private function_ddcaccca5db56f1b() {
  self notify(#"hash_fda5c7a16cfb874c");
  self endon(#"hash_fda5c7a16cfb874c");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_ee2f644b37cbbb22");
  var_879f1d2b39621c66 = 1024;

  while(true) {
    foreach(player in level.players) {
      if(!isalive(player) || player.inlaststand || player islinked()) {
        if(player.var_7a1bd4597f8d3ce9) {
          player function_bae87d0e556a395();
        }

        continue;
      }

      if(self.europa.moving && distancesquared(self.origin, player.origin) < var_879f1d2b39621c66) {
        force = player.origin - self.origin;
        player thread function_313e66d43ca5607f(force);
      }
    }

    waitframe();
  }
}

function private function_2228a59d109097fa() {
  self notify(#"hash_9bee05d368c26e32");
  self endon(#"hash_9bee05d368c26e32");
  level endon(#"game_ended");
  self endon(#"death");
  overridecontents = trace::create_contents(0, 1, 1, 1);
  var_6a9dc2c1f6ebf873 = 0.6;

  while(true) {
    self waittill(#"touch", hitent);

    if(isDefined(hitent.vehicletype)) {
      if(isdvardefined(@ "hash_10af1efd4d0b0db3")) {
        var_6a9dc2c1f6ebf873 = getdvarfloat(@ "hash_10af1efd4d0b0db3");
      }

      sphere(hitent.origin, 5, (1, 0, 0), 0, 1);

      dir = vectornormalize2(self.origin - hitent.origin);
      force = max(hitent.veh_speed, 1) * var_6a9dc2c1f6ebf873;
      targetpos = self.origin + dir * force;

      if(self.europa.var_ee454ee4706f333d) {
        self.europa.var_ee454ee4706f333d.origin = targetpos;
      } else {
        start = self.origin + (0, 0, self.height * 0.5);
        result = trace::ray_trace(start, start + dir * force, [self, hitent], overridecontents);

        if(result["fraction"] < 1) {
          pos = self.origin - dir * 500;
          targetpos = getclosestpointonnavmesh(pos, self);
          thread function_84919f8f8db67077(targetpos);
          wait 1;
          continue;
        }

        self forceteleport(targetpos);
        self setbtgoalpos(3, targetpos);
        self clearpath();
      }
    }

    waitframe();
  }
}

function function_313e66d43ca5607f(force) {
  self notify(#"hash_b53ee12453aba6a4");
  self endon(#"hash_b53ee12453aba6a4");
  level endon(#"game_ended");
  self endon(#"hash_4ee0714808237ac5");
  self.var_7a1bd4597f8d3ce9 = 1;
  self pushplayervector(force, 1);
  wait 0.1;

  if(self) {
    function_bae87d0e556a395();
  }
}

function private function_bae87d0e556a395() {
  self pushplayervector((0, 0, 0), 1);
  self.var_7a1bd4597f8d3ce9 = 0;
  self notify(#"hash_4ee0714808237ac5");
}

function function_b62d231d4743875a() {
  self.europa.targets = [];
}

function set_target(type, target) {
  self.europa.targets[type] = target;
}

function function_957083fb057ca11(target) {
  self.europa.currenttarget = target;
}

function function_b8c0ff578e3412(type) {
  return self.europa.targets[type];
}

function function_bde59859a3c2c9e5() {
  return self.europa.currenttarget;
}

function function_c825c0c35cb6637b(position) {
  distance = self.aisettings.var_b76e214e68c0b349.teleportdistance;

  if(distance > 0) {
    distancesq = distancesquared(position, self.origin);
    return (distancesq > squared(distance));
  }

  return false;
}

function function_6619dc1ddecded7d(position, command, var_584c616877a36941) {
  if(!var_584c616877a36941 && getdvarint(@ "hash_fdbafab53253ce46", 0)) {
    return true;
  }

  var_7b725ccd4e551057 = isDefined(command) || self.europa.var_6481e81eb38197de == "revive_teammate";
  var_e4d40487210b0160 = var_7b725ccd4e551057 ? self.aisettings.var_b76e214e68c0b349.var_d94956c2102db249 : self.aisettings.var_b76e214e68c0b349.var_c02c5701d1bde86c;
  var_c02c5701d1bde86c = getdvarfloat(@ "hash_2221ab1986435793", var_e4d40487210b0160);

  if(var_c02c5701d1bde86c > 0) {
    distancesq = distancesquared(position, self.origin);

    if(distancesq > squared(var_c02c5701d1bde86c)) {
      return true;
    }
  }

  path = self findpath(self.origin, position);

  if(path) {
    var_4d732d34a583a357 = self.aisettings.var_b76e214e68c0b349.var_4e36c02336ffc2d8;
    length = 0;

    for(i = 1; i < path.size; i++) {
      length += distance(path[i - 1], path[i]);
    }

    if(length > var_4d732d34a583a357) {
      return true;
    }
  }

  return false;
}

function return_to_chair(returntype) {
  if(namespace_a68527531b15d998::is_playing() && namespace_a68527531b15d998::function_972cfe27021b9096() == "europa_activate" && self getaiblackboarddynamic("return_to_chair")) {
    return;
  }

  if(!isDefined(returntype)) {
    returntype = "fly";
  }

  thread function_78cf39e071fae517(returntype);
}

function function_78cf39e071fae517(returntype) {
  self notify(#"hash_37755561c52ab458");
  self endon(#"hash_37755561c52ab458");
  self endon(#"death");
  function_47761cd429bc0244();
  target = self.europa.chair;
  callback::callback(#"hash_37755561c52ab458", {
    #europa: self
  });
  set_target("target", target);
  self function_786bb6aa1b76c7ee("return_to_chair", 1);

  if(returntype == "walk") {
    self function_786bb6aa1b76c7ee("move_to_type", "walk");
    set_goal_pos(target.origin, 0);

    if(!function_1ccb26b34f3ea018(30)) {
      assertmsg("<dev string:x24>");
    }
  } else {
    set_target("landing_pos", target);
    self function_786bb6aa1b76c7ee("move_to_type", returntype);
  }

  namespace_a68527531b15d998::function_2bc66fee84f67ab3("europa_activate", "cap_europa_activate");
  self waittill(#"hash_46be2957b8bf5782");

  if(self.europa.chair) {
    var_64d843f9cac0614b = (-1.52051, 1.43945, 0.740479);
    targetpos = self.europa.chair.origin + var_64d843f9cac0614b;
    self forceteleport(targetpos, self.europa.chair.angles, 100000);
  }

  function_e746cae7b301ec8f("recharge");
  thread utility::delay_notify(self.europa.var_c0f4be36ab9b2bb0["recharge"], "europa_recharge_finished");
  self.europa.var_7dc6e957825d7b4f = 0;
}

function function_c9a9bb7dc98bb01f(owner, pos, angles, radiusmin, radiusmax) {
  tgt = spawnStruct();
  tgt.origin = pos;
  tgt.angles = angles;
  thread function_1799fcdfd63d83a9(tgt);
  self function_786bb6aa1b76c7ee("return_to_chair", 0);
  function_11308ac9cf87dd0c(pos);

  if(is_activated()) {
    namespace_a68527531b15d998::function_2bc66fee84f67ab3("europa_activate", "cap_europa_activate");
    return;
  }

  activate(owner);
}

function private function_11308ac9cf87dd0c(pos) {
  var_b62d290bca467227 = pos ? self.origin[2] - pos[2] > 1000 : 0;
  self function_786bb6aa1b76c7ee("move_to_type", var_b62d290bca467227 ? "land" : "fly");
}

function function_81bb9d06d0c4a338(center, minradius, maxradius, var_f915fa734f458bf7) {
  min = min(minradius, maxradius);

  if(min < 0) {
    min = 0;
  }

  max = max(minradius, maxradius);

  if(max <= 0) {
    return getclosestpointonnavmesh(center);
  }

  distance = max * sqrt(randomfloatrange(min / max, 1));
  angle = var_f915fa734f458bf7 ?? randomfloat(360);
  xoffset = distance * cos(angle);
  yoffset = distance * sin(angle);
  var_639794d3fec083a5 = (center[0] + xoffset, center[1] + yoffset, center[2]);
  return getclosestpointonnavmesh(var_639794d3fec083a5);
}

function function_97e8587efc1ab7a6(enable) {
  self.europa.var_23cd7b201182ed4f = enable;
  val::set(#"europa", "ignoreall", !enable);
}

function function_23cd7b201182ed4f() {
  return self.europa.var_23cd7b201182ed4f;
}

function function_172075788b6d77b2(disable) {
  self.europa.var_32654821162ebb16 = disable ?? 1;

  if(self.europa.var_32654821162ebb16) {
    now = gettime();

    if(isDefined(self.europa.activatedtime)) {
      if(!isDefined(self.europa.var_57afd0dd5aae0336)) {
        self.europa.var_57afd0dd5aae0336 = function_e1f08bead161eea6();
      }

      self.europa.var_57afd0dd5aae0336 -= utility::function_6f5d2e1f1ff70482(now - self.europa.activatedtime);

      if(self.europa.var_57afd0dd5aae0336 < 0) {
        self.europa.var_57afd0dd5aae0336 = 0;
      }

      self.europa.activatedtime = now;
    }

    self notify(#"hash_5e70a2128e6f74bc");
    self.health = self.maxhealth;
    return;
  }

  if(self.europa.var_57afd0dd5aae0336) {
    thread function_a4eb423ee513f254(self.europa.var_57afd0dd5aae0336);
    return;
  }

  thread function_6195dc641a32aef();
}

function function_d29396b8dc8d6d36() {
  europa = self.europa;

  if(!isDefined(europa.cooldowns)) {
    europa.cooldowns = [];
  }

  if(!isDefined(europa.var_c0f4be36ab9b2bb0)) {
    europa.var_c0f4be36ab9b2bb0 = [];
  }

  function_f3455f197a2babfe("wander", 10);
  function_f3455f197a2babfe("recharge", self.aisettings.var_b76e214e68c0b349.rechargeduration);
  function_f3455f197a2babfe("skill_common", 10);
  function_f3455f197a2babfe("strategically_move", 2);
  function_f3455f197a2babfe("play_vo", 10);
  callback::callback(#"hash_7e3a7d30f11f29e6");
}

function function_f3455f197a2babfe(key, seconds) {
  self.europa.var_c0f4be36ab9b2bb0[key] = seconds ?? 0;
}

function function_b85fde7cbf122619(key) {
  return self.europa.var_c0f4be36ab9b2bb0[key];
}

function function_77fe61b379db2fef(key) {
  if(!isDefined(self.europa.var_c0f4be36ab9b2bb0[key])) {
    assertmsg("<dev string:x58>");
    return false;
  }

  if(self.europa.var_c0f4be36ab9b2bb0[key] <= 0) {
    return false;
  }

  if(isDefined(self.europa.cooldowns[key])) {
    seconds = function_b85fde7cbf122619(key);

    if(gettime() - self.europa.cooldowns[key] < seconds * 1000) {
      return true;
    }
  }

  return false;
}

function function_e746cae7b301ec8f(key) {
  if(!isDefined(self.europa.var_c0f4be36ab9b2bb0[key])) {
    assertmsg("<dev string:x58>");
    return;
  }

  if(self.europa.var_c0f4be36ab9b2bb0[key] > 0) {
    self.europa.cooldowns[key] = gettime();
  }
}

function function_9d28649eb456e6f2(key) {
  if(isDefined(key)) {
    if(isDefined(self.europa.cooldowns[key])) {
      self.europa.cooldowns[key] = undefined;
    }

    return;
  }

  self.europa.cooldowns = [];
}

function private function_d1bcfe9f51dccd4e(command) {
  self notify(#"hash_9ea9460d680548c6");
  self endon(#"hash_9ea9460d680548c6");
  level endon(#"game_ended");
  self endon(#"death");

  if(command) {
    command endon(#"hash_ec7f75448a29f5cb");
  }

  thread function_c5c56b4d9238af37(command);
  var_28885ce1396c1cd4 = command.param.var_28885ce1396c1cd4 ?? 0;
  move_to(command.param.pos, 0, {
    #command: command, #var_28885ce1396c1cd4: var_28885ce1396c1cd4
  });
  self waittill(#"europa_move_to_end", result);
  function_ed7cb25ebc1821ff(command);
}

function private function_c5c56b4d9238af37(command) {
  self notify(#"hash_e28d3d1dd765fbdf");
  self endon(#"hash_e28d3d1dd765fbdf");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_ee2f644b37cbbb22");
  var_660fd9d12a02b694 = 2500;
  var_fda14830399a1e84 = 4096;
  var_c87876ceb8fd59b2 = 10;
  targetpos = command.param.pos;

  while(true) {
    starttime = gettime();
    startpos = self.origin;
    msg = utility::waittill_any_timeout(var_c87876ceb8fd59b2, "europa_move_to_end", "europa_on_move_command_end", "europa_fake_stuck");

    if(msg == "europa_fake_stuck" || !command.var_586f37255c540409 && !namespace_80b5d0906f9b8d55::function_de2167ad4ee742f5() && gettime() - starttime > 1000 && distancesquared(self.origin, targetpos) > var_fda14830399a1e84 && distancesquared(startpos, self.origin) < var_660fd9d12a02b694) {
      message = function_6ab0868abe41859b("command " + command.type + ":" + msg);
      logstring(message);
      namespace_80b5d0906f9b8d55::function_71a68ebe6054d93f();
      thread function_84919f8f8db67077(targetpos);
      return;
    }

    if(msg != "timeout") {
      return;
    }
  }
}

function function_6ab0868abe41859b(var_b5a9ee851a90462c) {
  owner = function_9184cca58937bd7a();
  message = "[EUROPA] AI got stucked : " + var_b5a9ee851a90462c + ", origin: " + self.origin + ", origin reachable: " + function_14052c16a2a5aeb(self.origin) + ", ownerOrigin: " + (owner.origin ?? "undefined") + ", linked: " + self islinked() + ", in_hover_thread: " + self.europa.var_fa2f23c9ef92d618 + ", hovering_to_target: " + (self.europa.var_1b297aef4de9f134 ?? 0) + ", hoverMover: " + isDefined(self.europa.var_ee454ee4706f333d) + ", landPos: " + self.europa.var_295bd1f82638b81f + ", asm state: " + namespace_a68527531b15d998::function_972cfe27021b9096() + ":" + namespace_a68527531b15d998::function_61ef70c09bb251e6() + ", current action: " + self.europa.var_6481e81eb38197de + ", is_operating: " + self.europa.var_a40b8a3ef3e38ad1;

  if(self.europa.var_865efc00faa1dd36) {
    message += ", hoverType: " + self.europa.var_865efc00faa1dd36.type + ", sourceOrigin: " + self.europa.var_865efc00faa1dd36.sourceorigin + ", source reachable: " + function_14052c16a2a5aeb(self.europa.var_865efc00faa1dd36.sourceorigin) + ", targetOrigin: " + self.europa.var_865efc00faa1dd36.target.origin + ", target reachable: " + function_14052c16a2a5aeb(self.europa.var_865efc00faa1dd36.target.origin) + ", startTime: " + self.europa.var_865efc00faa1dd36.starttime + ", now: " + gettime() + ", command: " + self.europa.var_865efc00faa1dd36.command.type;
  } else {
    message += ", hoverParams: undefined";
  }

  return message;
}

function private function_ed7cb25ebc1821ff(command) {
  target = spawnStruct();
  target.origin = command.param.pos;
  set_target("defend_pos", target);
  thread function_2c8ab80dde2812e0(command.id);
}

function private function_40104215262cee15(currentpos, targetpos, minscore, maxscore, maxdist) {
  if(!isDefined(currentpos) || !isDefined(targetpos)) {
    return 0;
  }

  distance = distance(currentpos, targetpos);

  if(distance > maxdist) {
    distance = maxdist;
  }

  ratio = distance / maxdist;
  return maxscore - ratio * (maxscore - minscore);
}

function play_vo(var_9cf8c1e6c568eb81) {
  level endon(#"game_ended");
  self endon(#"death");

  if(function_77fe61b379db2fef(var_9cf8c1e6c568eb81) || function_77fe61b379db2fef("play_vo")) {
    return;
  }

  vo = function_d3e04a20180cdd49(var_9cf8c1e6c568eb81);

  if(vo.chance < 1 && randomfloatrange(0, 1) > vo.chance) {
    return;
  }

  function_e746cae7b301ec8f("play_vo");
  function_e746cae7b301ec8f(var_9cf8c1e6c568eb81);
  self setscriptablepartstate("sound_vo", var_9cf8c1e6c568eb81);
  wait 10;
  self setscriptablepartstate("sound_vo", "off");
}

function private function_95620b3cb03d0ed9(param) {
  if(!param.owner) {
    logstring("[EUROPA] Owner not exist. Failed to activate");
    return;
  }

  logstring("[EUROPA] on_activate");

  if(namespace_a68527531b15d998::is_playing()) {
    self function_786bb6aa1b76c7ee("move_to_type", "none");

    if(param.standup) {
      namespace_a68527531b15d998::function_8139c689ec307f5d();
      namespace_a68527531b15d998::function_8f949c842782e6ff(3);
      callback::callback(#"hash_8e420a8ff3313166", {
        #europa: self, #owner: param.owner
      });
    }
  } else {
    if(asm_bb::bb_isanimScripted()) {
      namespace_a68527531b15d998::function_4d732b0c87bec23e();
    }

    function_11308ac9cf87dd0c(param.owner.origin);
    namespace_a68527531b15d998::function_2bc66fee84f67ab3("europa_activate", "cap_europa_activate");
  }

  activate(param.owner);
}

function private function_e84a17cebb4017ce(param) {
  if(is_activated()) {
    thread function_6195dc641a32aef(param);
  }
}

function private function_bf6341a86c399f62(params) {
  thread play_vo("arrival");
}

function private function_6195dc641a32aef(param) {
  level endon(#"game_ended");
  self endon(#"death");
  self.europa.var_7dc6e957825d7b4f = 1;
  function_47761cd429bc0244();
  deactivate();
  thread play_vo("departure");

  if(!param.var_1e16f21a93bcbe7f) {
    timeouttime = gettime() + utility::function_4b74c15943231980(15);

    while(gettime() < timeouttime) {
      if(!function_6f53dbd8c6a86e93(self.origin)) {
        break;
      }

      if(!self.europa.moving) {
        pos = function_2e6b9adc1abf7589(self.origin, 0, 100);
        move_to(pos, 0, {
          #var_28885ce1396c1cd4: 1
        });
      }

      wait 0.5;
    }
  }

  returntype = "fly";

  if(function_6f53dbd8c6a86e93(self.origin)) {
    thread function_84919f8f8db67077(self.europa.chair.origin + (0, 0, 3000), 0.5);
    returntype = "land";
  }

  chair = self.europa.chair;
  return_to_chair(returntype);
}

function private function_ffa82f4c776a8a25(param) {
  owner = param.owner;

  if(!owner) {
    assertmsg("<dev string:x7c>");
    return;
  }

  var_ae32e7f69262149 = self.aisettings.var_b76e214e68c0b349.var_ae32e7f69262149 ?? 0;
  var_ac0207f68ffbac7 = self.aisettings.var_b76e214e68c0b349.var_ac0207f68ffbac7 ?? 0;
  function_c9a9bb7dc98bb01f(owner, owner.origin, owner.angles, var_ae32e7f69262149, var_ac0207f68ffbac7);
}

function private function_523a117bbae53962(param) {
  if(!function_23cd7b201182ed4f()) {
    return;
  }

  function_b17744a7c7824265();
  command = function_642f248ad11398eb(#"hash_5b8a88a5b8ddb5a8", param);
  thread play_vo("direction");

  if(namespace_daf15362c2bc6ee0::function_7aa0af620f357f22() && !namespace_daf15362c2bc6ee0::function_7f41fd033431baff()) {
    namespace_daf15362c2bc6ee0::function_410ff034b17b5af9();
  }

  if(namespace_daf15362c2bc6ee0::function_170c09b0fa122f9a(param.pos)) {
    thread function_94aaf145ca4ddfbf(command);
    namespace_daf15362c2bc6ee0::function_74492292e039960b(param.pos);
    return;
  }

  thread function_d1bcfe9f51dccd4e(command);
}

function private function_14c31762168cbf23(params) {
  function_b17744a7c7824265();
  command = function_642f248ad11398eb(#"hash_a81108c3938eece5", params);
  thread function_d1bcfe9f51dccd4e(command);
}

function private function_94aaf145ca4ddfbf(command) {
  self notify(#"hash_b77d243f847d198f");
  self endon(#"hash_b77d243f847d198f");
  level endon(#"game_ended");
  self endon(#"death");

  if(command) {
    command endon(#"hash_ec7f75448a29f5cb");
  }

  thread function_c5c56b4d9238af37(command);
  self waittill(#"hash_6581f960ad6a757", var_386c01eb444cabb9);
  function_ed7cb25ebc1821ff(command);
}

function private function_e1a9cc50addd5eb5(param) {
  function_b17744a7c7824265();
}

function private function_dc7e174d7036978d(param) {
  thread play_vo("combat_chat");
}

function private function_df044c5a3657555(param) {
  if(!level callback::exists(#"player_disconnect", &on_player_disconnect)) {
    level callback::add(#"player_disconnect", &on_player_disconnect);
  }
}

function function_55355e9c72387828(params) {
  if(function_530565df45250d79()) {
    return;
  }

  var_359a765be5422f83 = params.trap;
  var_799e410adc0b11e3 = (self.origin[0], self.origin[1], 0) - (var_359a765be5422f83.origin[0], var_359a765be5422f83.origin[1], 0);
  var_5c675bfcfa27c977 = 50;
  fx = utility::getfx("vfx_europa_spark");
  var_799e410adc0b11e3 = vectornormalize2(var_799e410adc0b11e3);
  hitpos = (self.origin[0], self.origin[1], var_359a765be5422f83.origin[2] + var_5c675bfcfa27c977);
  playFX(fx, hitpos, vectortoangles(var_799e410adc0b11e3 * -1));
  self playSound("vehicle_body_hit");
  thread knock_back(var_799e410adc0b11e3, 60, 0.1);
}

function knock_back(dir, distance, time) {
  level endon(#"game_ended");
  function_3f8e1b20262dddee();
  dir = vectornormalize2(dir);
  overridecontents = trace::create_contents(0, 1, 1, 1);
  start = self.origin + (0, 0, self.height);
  result = trace::ray_trace(start, start + dir * distance, [self], overridecontents);

  if(result["fraction"] < 1) {
    dir += result["normal"];
    dir = vectornormalize2(dir);
  }

  targetpos = self.origin + dir * distance;
  mover = utility::spawn_model("tag_origin", self.origin);
  self motionwarpcancel();
  self linkTo(mover);
  mover moveTo(targetpos, time);
  wait time;
  self setbtgoalpos(3, targetpos);
  self clearpath();
  self motionwarpcancel();
  self unlink();
  mover delete();
}

function on_player_disconnect(params) {
  europa = self.var_7c12ff1f16e900ce;

  if(europa && europa is_activated() && !europa.europa.var_32654821162ebb16) {
    europa utility::callsharedfunc(#"europa", #"hash_128edca9c946949c");
  }
}

function function_b96a740c364e59bb(taskid) {
  init();
  return anim.success;
}

function function_a8c5ce376e8c60b6(taskid) {
  if(function_91a12ec19e0f813f(taskid)) {
    return 20;
  }

  return 0;
}

function function_a5d232a2cfe53b06(taskid) {
  if(function_530565df45250d79()) {
    return 0;
  }

  target = function_b8c0ff578e3412("defend_ent") ?? function_b8c0ff578e3412("defend_pos");

  if(isDefined(target)) {
    if(!function_d7892682b3834ba1(self.origin, target.origin, 500)) {
      set_target("defend", target);
      return 30;
    }
  }

  return 0;
}

function function_51c549c69d7d441(taskid) {
  if(getdvarint(@ "hash_f5ee99eaad1fc8fa")) {
    return 0;
  }

  target = function_9184cca58937bd7a();

  if(!target) {
    return 0;
  }

  if(function_530565df45250d79()) {
    return 0;
  }

  if(target.vehicle && namespace_80b5d0906f9b8d55::function_bbedf00fba4c8da9()) {
    return 0;
  }

  var_5388b4087f2bda05 = 16384;
  var_7bc342855f050b97 = 65536;
  var_ce6093cfe0d10b5d = 100;
  var_ce3d9dcfe0aad9a3 = 300;
  followdistance = self.aisettings.var_b76e214e68c0b349.var_5c523c583308fb15;

  if(!function_d7892682b3834ba1(self.origin, target.origin, followdistance)) {
    followtarget = function_b8c0ff578e3412("follow");

    if(!followtarget || !self.europa.var_3db40bc5e846ed31 || distancesquared(self.europa.var_3db40bc5e846ed31, target.origin) > var_5388b4087f2bda05 || distancesquared(followtarget.origin, target.origin) > var_7bc342855f050b97) {
      pos = function_c698a4f9f4b345c5(target.origin, var_ce6093cfe0d10b5d, var_ce3d9dcfe0aad9a3);

      if(pos) {
        set_target("follow", {
          #origin: pos
        });
        self.europa.var_3db40bc5e846ed31 = target.origin;
      }
    }

    if(!function_b8c0ff578e3412("follow")) {
      return 0;
    }

    return 40;
  }

  return 0;
}

function function_bf1b77c282be029e(taskid, param) {
  if(isDefined(function_b8c0ff578e3412(param))) {
    return anim.success;
  }

  return anim.failure;
}

function function_1d647a483e1ffe24(taskid) {
  if(isDefined(function_3fc5b2fcd8b7fae1())) {
    return anim.success;
  }

  return anim.failure;
}

function function_2fa52ac02446d99e(taskid, param) {
  if(!isstring(param)) {
    assertmsg("<dev string:xaa>");
    return anim.failure;
  }

  if(function_77fe61b379db2fef(param)) {
    return anim.success;
  }

  return anim.failure;
}

function function_22d946275ca731c2(taskid, param) {
  if(!isstring(param)) {
    assertmsg("<dev string:xcc>");
    return anim.failure;
  }

  function_e746cae7b301ec8f(param);
  return anim.success;
}

function function_4729eb65e8433954(taskid) {
  if(is_activated()) {
    return anim.success;
  }

  return anim.failure;
}

function function_e05b335a40df6b8a(taskid, angle) {
  target = function_bde59859a3c2c9e5();

  if(!target) {
    return anim.failure;
  }

  if(function_598d98a9145213a8(target.origin, angle)) {
    return anim.success;
  }

  return anim.failure;
}

function function_f782ba9c0f1fb0e9(taskid) {
  target = function_bde59859a3c2c9e5();

  if(!target) {
    return anim.failure;
  }

  if(function_c397446cff09b606(target)) {
    return anim.success;
  }

  return anim.failure;
}

function function_37f4e3f4800c30d4(taskid, range) {
  target = function_bde59859a3c2c9e5();

  if(!target) {
    return anim.failure;
  }

  if(function_d7892682b3834ba1(self.origin, target.origin, range)) {
    return anim.success;
  }

  return anim.failure;
}

function function_41ca44a5bd6dc448(taskid, radius) {
  if(function_530565df45250d79() || function_e9ffefeaa3c0f880() || self.europa.var_fa2f23c9ef92d618) {
    return anim.failure;
  }

  target = function_bde59859a3c2c9e5();

  if(target.origin) {
    if(!function_14052c16a2a5aeb(target.origin)) {
      return anim.failure;
    }

    move_to(target.origin, radius);
  }

  set_target(taskid, target);
  return anim.success;
}

function function_e352a66ec33ed22d(taskid, param) {
  set_target(taskid, undefined);
  return anim.success;
}

function function_6b421383e65d9c49(taskid, param) {
  target = function_b8c0ff578e3412(taskid);

  if(!target) {
    return anim.failure;
  }

  if(self.var_1814c21e4ca79288) {
    return anim.failure;
  }

  goalpos = function_3fc5b2fcd8b7fae1();

  if(!isDefined(goalpos)) {
    if(!function_530565df45250d79()) {
      return anim.failure;
    }
  } else {
    if(self.europa.moving) {
      if(self.europa.var_fa2f23c9ef92d618) {
        return anim.running;
      }

      if(!isDefined(param)) {
        param = 0;
      }

      if(distancesquared(goalpos, target.origin) > squared(param + 100)) {
        move_to(target.origin, param);
        goalpos = function_3fc5b2fcd8b7fae1();
      }

      if(function_6619dc1ddecded7d(goalpos)) {
        return anim.failure;
      }

      return anim.running;
    }

    var_fe1dbf500eba53c1 = squared(50);

    if(isDefined(goalpos) && distancesquared(goalpos, self.origin) < var_fe1dbf500eba53c1) {
      return anim.success;
    }
  }

  return anim.failure;
}

function function_c5b758cbba6b0e34(taskid) {
  if(function_530565df45250d79() || function_e9ffefeaa3c0f880()) {
    return anim.failure;
  }

  target = function_bde59859a3c2c9e5();

  if(!target) {
    return anim.failure;
  }

  if(!function_14052c16a2a5aeb(target.origin)) {
    return anim.failure;
  }

  if(!function_3fc5b2fcd8b7fae1() || !function_d7892682b3834ba1(function_3fc5b2fcd8b7fae1(), target.origin, 64)) {
    set_goal_pos(target.origin);
    set_target(taskid, target);
  }

  return anim.success;
}

function function_27be26fa9f9b58f0(taskid) {
  if(self.europa.commands.size > 0 || namespace_daf15362c2bc6ee0::function_7aa0af620f357f22() || !function_23cd7b201182ed4f()) {
    return 100;
  }

  return 0;
}

function function_dcd3023545b550c0(taskid) {
  return anim.success;
}

function function_91a12ec19e0f813f(taskid) {
  if(getdvarint(@ "hash_7500985348badbdf")) {
    return anim.failure;
  }

  if(!self.enemy) {
    return anim.failure;
  }

  if(namespace_daf15362c2bc6ee0::function_7aa0af620f357f22()) {
    return anim.failure;
  }

  enemies = utility::callsharedfunc(#"zombie", #"hash_7a31792e034a0033");

  if(enemies) {
    if(enemies.size <= 1) {
      foreach(enemy in enemies) {
        if(enemy == self.enemy) {
          return anim.failure;
        }
      }
    }
  }

  set_target("combat", self.enemy);
  return anim.success;
}

function function_71a84d01402b3b47(taskid) {
  if(self.europa.moving || function_530565df45250d79() || function_e9ffefeaa3c0f880()) {
    return anim.success;
  }

  if(self.enemy) {
    if(!self cansee(self.enemy) || !self.baimedataimtarget) {
      if(self.enemy != self.europa.var_1c3497d519561530) {
        self.europa.var_1c3497d519561530 = self.enemy;
        self.europa.var_bb547cf0e9818979 = gettime();
      }

      if(!function_77fe61b379db2fef("strategically_move") && gettime() - self.europa.var_bb547cf0e9818979 > 2000) {
        var_efc221dde4d01dec = 10000;
        var_72b403276ffa3b91 = 100;
        posoffset = (0, 0, 0);
        owner = function_9184cca58937bd7a();

        if(!owner) {
          return anim.failure;
        }

        if(distancesquared(self.origin, owner.origin) < var_efc221dde4d01dec) {
          dir = vectornormalize2(self.origin - owner.origin);
          posoffset = dir * var_72b403276ffa3b91;
        }

        dirtoenemy = vectornormalize2(self.enemy.origin - self.origin);
        sign = randomintrange(0, 2) ? 1 : -1;
        newdir = rotatepointaroundvector((0, 0, 1), dirtoenemy, sign * randomfloatrange(60, 120));
        pos = self.origin + newdir * randomfloatrange(100, 150) + posoffset;
        newlocation = getclosestpointonnavmesh(pos);

        if(!function_14052c16a2a5aeb(newlocation)) {
          return anim.success;
        }

        move_to(newlocation, 50);
        function_e746cae7b301ec8f("strategically_move");
      }
    } else {
      self.europa.var_1c3497d519561530 = undefined;
      self.europa.var_bb547cf0e9818979 = 0;
    }
  }

  return anim.success;
}

function function_2da32337abdd390a(taskid, var_469072f93ecbd83b) {
  self.europa.var_6481e81eb38197de = var_469072f93ecbd83b;
  target = function_b8c0ff578e3412(var_469072f93ecbd83b);

  if(isDefined(target)) {
    function_957083fb057ca11(target);
  }

  callback::callback(function_a4859357bdc15f92(var_469072f93ecbd83b));
  return anim.success;
}

function function_94156d244d7b36bf(taskid, var_469072f93ecbd83b) {
  set_target(var_469072f93ecbd83b, undefined);
  callback::callback(function_8d0b7818fc98dbab(var_469072f93ecbd83b));
  self.europa.var_6481e81eb38197de = undefined;
  return anim.success;
}

function function_2c7dbdc420ea6927(taskid, angle) {
  set_target(taskid, undefined);
  return anim.success;
}

function function_4408c9b716fe3482(taskid, angle) {
  target = function_bde59859a3c2c9e5();

  if(!target) {
    return anim.failure;
  }

  set_target(taskid, target);
  self setlookat(target.origin);
  return anim.running;
}

function function_bbddcba89a86e4d3(taskid, angle) {
  target = function_b8c0ff578e3412(taskid);

  if(!target) {
    return anim.failure;
  }

  self orientmode("face point", target.origin);

  if(function_598d98a9145213a8(target.origin, angle)) {
    return anim.success;
  }

  return anim.running;
}

function function_f26c2eddc175800d(taskid) {
  if(getdvarint(@ "hash_d0a8d239e248dab2", 0)) {
    return 0;
  }

  if(isDefined(self.enemy)) {
    return 0;
  }

  if(function_77fe61b379db2fef("wander")) {
    return 0;
  }

  if(function_530565df45250d79()) {
    return 0;
  }

  var_4604ad058aefc6e = function_ce154cdc1f1c40c5();

  if(!var_4604ad058aefc6e) {
    var_4604ad058aefc6e = function_9184cca58937bd7a();

    if(!var_4604ad058aefc6e) {
      return 0;
    }
  }

  origin = var_4604ad058aefc6e.origin;
  var_d2ab79f3e2c1fb10 = 100;
  var_d2886ff3e29b9d5a = 300;

  if(!function_b8c0ff578e3412("wander")) {
    targetpos = function_c698a4f9f4b345c5(origin, var_d2ab79f3e2c1fb10, var_d2886ff3e29b9d5a);

    if(!targetpos) {
      return 0;
    }

    set_target("wander", {
      #origin: targetpos
    });
  }

  return 10;
}

function function_c698a4f9f4b345c5(origin, radiusmin, radiusmax) {
  var_bcf713aedc58ee32 = 3;
  var_707a3445d2aa65d9 = 128;
  overridecontents = trace::create_contents(0, 1, 1, 1);
  var_ec6b09ce744f2c23 = function_6f53dbd8c6a86e93(origin);
  traceoffset = (0, 0, 30);

  for(i = 0; i < var_bcf713aedc58ee32; i++) {
    var_639794d3fec083a5 = function_81bb9d06d0c4a338(origin, radiusmin, radiusmax);

    if(!function_14052c16a2a5aeb(var_639794d3fec083a5)) {
      continue;
    }

    if(abs(var_639794d3fec083a5[2] - origin[2]) > var_707a3445d2aa65d9) {
      continue;
    }

    result = trace::ray_trace(origin + traceoffset, var_639794d3fec083a5 + traceoffset, [self], overridecontents);

    if(result["fraction"] < 0.95) {
      continue;
    }

    var_fc1a3cd1d0106944 = function_6f53dbd8c6a86e93(var_639794d3fec083a5);

    if(var_fc1a3cd1d0106944 != var_ec6b09ce744f2c23) {
      continue;
    }

    return var_639794d3fec083a5;
  }
}

function private function_9440c2ef9b648e3f(params) {
  if(!isPlayer(self)) {
    return;
  }

  player = params.player;
  europa = player.var_7c12ff1f16e900ce;

  if(!isDefined(europa) || !europa function_23cd7b201182ed4f()) {
    return;
  }

  if(europa namespace_daf15362c2bc6ee0::function_7aa0af620f357f22() && !europa namespace_daf15362c2bc6ee0::function_7f41fd033431baff()) {
    europa namespace_daf15362c2bc6ee0::function_410ff034b17b5af9();
  }

  var_d0ce069109a9b693 = player calloutmarkerping_getEnt(params.pingindex);

  if(isDefined(var_d0ce069109a9b693)) {
    if(var_d0ce069109a9b693.origin && !europa function_14052c16a2a5aeb(var_d0ce069109a9b693.origin)) {
      return;
    }

    if(isai(var_d0ce069109a9b693) && var_d0ce069109a9b693.team != europa.team && isalive(var_d0ce069109a9b693)) {
      europa function_3953751a50269d5a(var_d0ce069109a9b693);
    } else if(player function_16fe8be4ed7ef494(var_d0ce069109a9b693.origin) && europa namespace_daf15362c2bc6ee0::function_170c09b0fa122f9a(var_d0ce069109a9b693)) {
      europa thread play_vo("direction");
      command = {
        #param: {
          #pos: var_d0ce069109a9b693.origin
        }, #type: #"hash_a81108c3938eece5"};
      europa thread function_c5c56b4d9238af37(command);
      europa namespace_daf15362c2bc6ee0::function_74492292e039960b(var_d0ce069109a9b693);
    }

    return;
  }

  var_85cfc28c45b380d0 = player calloutmarkerping_getorigin(params.pingindex);

  if(isDefined(var_85cfc28c45b380d0) && var_85cfc28c45b380d0 != (0, 0, 0)) {
    var_3622b729e11d9ac1 = (0, 0, -64);
    var_f10fb74cc31f63cc = var_85cfc28c45b380d0 + var_3622b729e11d9ac1;
    pos = getclosestpointonnavmesh(var_f10fb74cc31f63cc, europa);

    if(!europa function_14052c16a2a5aeb(pos)) {
      return;
    }

    if(getdvarint(@ "hash_ed1de8aa54c606cb")) {
      var_d5771d526bfbbcb6 = 100;
      sphere(var_85cfc28c45b380d0, 5, (1, 0, 0), 0, var_d5771d526bfbbcb6);
      sphere(var_f10fb74cc31f63cc, 5, (1, 1, 0), 0, var_d5771d526bfbbcb6);
      sphere(pos, 5, (0, 1, 0), 0, var_d5771d526bfbbcb6);
    }

    if(!pos || !player function_16fe8be4ed7ef494(pos) || !europa isposreachable(pos)) {
      return;
    }

    europa thread play_vo("direction");

    if(europa namespace_daf15362c2bc6ee0::function_170c09b0fa122f9a(pos)) {
      command = {
        #param: {
          #pos: pos
        }, #type: #"hash_a81108c3938eece5"};
      europa thread function_c5c56b4d9238af37(command);
      europa namespace_daf15362c2bc6ee0::function_74492292e039960b(pos);
    } else {
      europa utility::callsharedfunc(#"europa", #"hash_a81108c3938eece5", {
        #pos: pos, #owner: player
      });
    }

    if(getdvarint(@ "hash_e89da6e7b7cf282e", 0)) {
      var_e031ecd8e7e8b0c5 = function_6f53dbd8c6a86e93(pos);
      debug_utility::drawsphere(pos, 5, 1, var_e031ecd8e7e8b0c5 ? (0, 0, 1) : (0, 1, 0));
    }

    return;
  }

  europa function_3f8e1b20262dddee();
}

function private function_469402018352ab3a(params) {
  europa = self.var_7c12ff1f16e900ce;

  if(!isDefined(europa)) {
    return;
  }

  var_d0ce069109a9b693 = self calloutmarkerping_getEnt(params.pingindex);

  if(isai(var_d0ce069109a9b693)) {
    europa function_275c1fdf83748df1(var_d0ce069109a9b693);
  }
}

function function_16fe8be4ed7ef494(goalpos) {
  if(isDefined(goalpos) && isDefined(self.var_7c12ff1f16e900ce)) {
    range = self.var_7c12ff1f16e900ce.aisettings.var_b76e214e68c0b349.var_7d9c12dff7064129 ?? 1000;

    rangeoverride = getdvarint(@ "hash_5d59212bb8225300");

    if(rangeoverride) {
      range = rangeoverride;
    }

    return (distancesquared(goalpos, self.origin) < range * range);
  }

  return false;
}

function private function_e958301156bf64be(params) {
  if(level.europa && level.europa function_77fe61b379db2fef("recharge")) {
    level.europa function_9d28649eb456e6f2("recharge");
    level.europa notify(#"europa_recharge_finished");
  }
}

function function_12d5dcd0f2016a8e() {
  if(isDefined(level.player)) {
    return level.player;
  }

  foreach(player in level.players) {
    if(isalive(player)) {
      return player;
    }
  }

  return;
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:xf0>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x101>", "<dev string:x107>", &function_dd87cbe685ccc730, 0, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10d>", "<dev string:x11e>", &function_376052c70b0f9e38, 0, 10);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x127>", "<dev string:x137>", &function_e6ca81dac610caf6, 0, 11);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x148>", "<dev string:x15b>", &function_747dc100154976db, 0, 12);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x166>", "<dev string:x17c>", &function_2219762698f9ccae, 0, 13);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18a>", "<dev string:x1a2>", &function_b4f411b5498e9941, 0, 14);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b2>", "<dev string:x1cd>", &function_bca35d59953078aa, 0, 15);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1e0>", "<dev string:x1f8>", &function_346715d22fe4d5a3, 0, 16);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x208>", "<dev string:x22b>", &function_dfd3d9b92f8edcea, 1, 100);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x248>", "<dev string:x25d>", &function_da2d1ba098d18302, 0, 101);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x26c>", "<dev string:x282>", &function_419e139bf1745f4d, 0, 102);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x292>", "<dev string:x2a5>", &function_294997456dc0686a, 1, 103);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2b2>", "<dev string:x2d1>", &function_e958301156bf64be, 0, 104);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2ea>", "<dev string:x301>", &function_3c385d6b8bfbb563, 1, 105);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x312>", "<dev string:x323>", &function_19133d58623d1be7, 0, 106);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x32e>", "<dev string:x33f>", &function_6304013994cd9fde, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x34d>", "<dev string:x358>", &function_4aba939baa1aa300, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x368>", "<dev string:x375>", &function_449bf0a73b9aae81, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x387>", "<dev string:x396>", &function_a9067b2baed7329a, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3aa>", "<dev string:x3b7>", &function_277b34a7e01725a4, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c9>", "<dev string:x3d4>", &function_39517f0de03af76e, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e4>", "<dev string:x3f4>", &function_4881f3a55e7718f9, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x409>", "<dev string:x41b>", &function_6e6ed07d7b7ef1a1, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x432>", "<dev string:x445>", &function_a4721788b8eaf89b, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_dd87cbe685ccc730() {
  owner = function_12d5dcd0f2016a8e();
  origin = devgui::function_97024c0a6d1256a6();
  type = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc("<dev string:x45d>")[0];
  europa = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(type, origin, (0, 0, 0), owner.team);
  europa activate(owner);
  europa callback::callback(#"hash_8e420a8ff3313166", {
    #europa: europa, #owner: owner
  });
  europa function_c6256690f0f6f63d(europa.origin, europa.angles);
}

function function_376052c70b0f9e38() {
  if(level.europa && !level.europa is_activated()) {
    params = spawnStruct();
    params.owner = function_12d5dcd0f2016a8e();
    level.europa utility::callsharedfunc(#"europa", #"hash_cc6a196accc3d6bf", params);
  }
}

function function_e6ca81dac610caf6() {
  if(level.europa && !level.europa is_activated()) {
    params = spawnStruct();
    params.owner = function_12d5dcd0f2016a8e();
    params.standup = 1;
    level.europa utility::callsharedfunc(#"europa", #"hash_cc6a196accc3d6bf", params);
    level.europa function_3f8e1b20262dddee();
  }
}

function function_747dc100154976db() {
  if(level.europa && level.europa is_activated()) {
    level.europa utility::callsharedfunc(#"europa", #"hash_128edca9c946949c");
  }
}

function function_2219762698f9ccae() {
  if(level.europa) {
    params = spawnStruct();
    params.owner = function_12d5dcd0f2016a8e();
    level.europa utility::callsharedfunc(#"europa", #"hash_5c619c99b9d2e4bb", params);
  }
}

function function_bca35d59953078aa() {
  if(level.europa) {
    owner = level.europa function_9184cca58937bd7a();
    fwd = anglesToForward(owner.angles);
    level.europa thread utility::callsharedfunc(#"europa", #"hash_f5532cc95bd8a217", owner.origin + fwd * 500);
  }
}

function function_346715d22fe4d5a3() {
  if(level.europa) {
    level.europa utility::callsharedfunc(#"europa", #"hash_5a10c74557470ade");
  }
}

function function_b4f411b5498e9941() {
  player = function_12d5dcd0f2016a8e();
  player_forward = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + player_forward * 10000);

  if(isDefined(result["<dev string:x46c>"]) && result["<dev string:x475>"] < 1) {
    new_pos = utility::drop_to_ground(result["<dev string:x46c>"] + -1 * player_forward * 32, 24, -300) + (0, 0, 16);
    params = spawnStruct();
    params.owner = player;
    params.pos = new_pos;
    level.europa utility::callsharedfunc(#"europa", #"hash_a81108c3938eece5", params);
  }
}

function function_da2d1ba098d18302() {
  if(level.europa) {
    if(level.europa namespace_a68527531b15d998::is_playing()) {
      level.europa namespace_a68527531b15d998::function_8139c689ec307f5d();
    }
  }
}

function function_294997456dc0686a() {
  if(level.europa) {
    level.europa utility::callsharedfunc(#"europa", #"hash_c3e2334e7794ce1a", !level.europa function_23cd7b201182ed4f());
  }
}

function function_dfd3d9b92f8edcea() {
  if(level.europa) {
    level.europa utility::callsharedfunc(#"europa", #"hash_f611d6f3acf4e752", !level.europa.europa.var_32654821162ebb16);
  }
}

function function_419e139bf1745f4d() {
  devgui::function_3f8a26ec96988e80("<dev string:x47e>", @ "hash_ab97e6d8337d3740");

  if(getdvarint(@ "hash_ab97e6d8337d3740")) {
    level.europa thread function_4f6e100a3c7c05e4();
    return;
  }

  level.europa notify(#"hash_6db8eb7e73fd84b");
}

function private function_4f6e100a3c7c05e4() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_6db8eb7e73fd84b");

  while(true) {
    enemy = self.enemy;

    if(enemy) {
      sphere(enemy getapproxeyepos(), 2.5, (1, 0, 0));

      if(enemy tagexists("<dev string:x49f>")) {
        sphere(enemy gettagorigin("<dev string:x49f>"), 2.5, (0, 1, 0));
      }

      sphere(enemy.origin, 2.5, (0, 0, 1));
    }

    waitframe();
  }
}

function private function_44ab82a5d28e235b() {
  if(getdvarint(@ "hash_ab97e6d8337d3740")) {
    function_4f6e100a3c7c05e4();
  }
}

function private function_6304013994cd9fde() {
  if(level.europa) {
    if(level.europa utility::function_9f2c41c1dcc8c94("<dev string:x11e>", "<dev string:x4a7>")) {
      level.europa utility::function_7c10ea82c1e305b8("<dev string:x11e>", "<dev string:x4b3>");
      return;
    }

    level.europa utility::function_7c10ea82c1e305b8("<dev string:x11e>", "<dev string:x4a7>");
  }
}

function private function_4aba939baa1aa300() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x4bd>");
  }
}

function private function_449bf0a73b9aae81() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x4c5>");
  }
}

function private function_a9067b2baed7329a() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x4cf>");
  }
}

function private function_277b34a7e01725a4() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x4db>");
  }
}

function private function_39517f0de03af76e() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x4e5>");
  }
}

function private function_4881f3a55e7718f9() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x4ed>");
  }
}

function private function_6e6ed07d7b7ef1a1() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x4fa>");
  }
}

function private function_a4721788b8eaf89b() {
  if(level.europa) {
    level.europa thread play_vo("<dev string:x509>");
  }
}

function private function_3c385d6b8bfbb563() {
  devgui::function_3f8a26ec96988e80("<dev string:x519>", @ "hash_5450f470be697544");

  if(!level.europa) {
    return;
  }

  if(getdvarint(@ "hash_5450f470be697544")) {
    level.europa thread function_9823921a1d112c08();
    return;
  }

  level.europa notify(#"hash_c42a4c6310e191d1");
}

function private function_9823921a1d112c08() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_c42a4c6310e191d1");

  while(true) {
    var_fb47495f883c0b72 = function_b8c0ff578e3412("<dev string:x53b>");
    var_3612e60ff8ff077e = function_b8c0ff578e3412("<dev string:x542>");

    if(var_fb47495f883c0b72) {
      sphere(var_fb47495f883c0b72.origin, 5, (0, 1, 0));
      print3d(var_fb47495f883c0b72.origin, "<dev string:x549>", (0, 1, 0), 1, 1, utility::function_329f35afae907694(1));
    } else if(var_3612e60ff8ff077e) {
      sphere(var_3612e60ff8ff077e.origin, 5, (0, 1, 0));
      print3d(var_3612e60ff8ff077e.origin, "<dev string:x557>", (0, 1, 0), 1, 1, utility::function_329f35afae907694(1));
    }

    waitframe();
  }
}

function function_19133d58623d1be7() {
  if(level.europa) {
    level.europa notify(#"europa_fake_stuck");
  }
}

# /