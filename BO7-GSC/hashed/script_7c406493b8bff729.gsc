/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c406493b8bff729.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_402d76744547791e;

function function_f77bfc70f00f34af() {
  if(utility::flag("karkinos_audio")) {
    return;
  }

  utility::flag_set("karkinos_audio");
  zombie_vox::function_28083d2f068d5967("vox_pain", "dx_zm_akrk_krns_kark_akclbr", "dx_zm_akrk_krns_kark_akclbr", 3, 900);
  zombie_vox::function_28083d2f068d5967("vox_melee", "dx_zm_akrk_krns_kark_akthpn", "dx_zm_akrk_krns_kark_akthpn", 1, 900);
  zombie_vox::function_28083d2f068d5967("vox_roar", "dx_zm_akrk_krns_kark_akchfw", "dx_zm_akrk_krns_kark_akchfw", 2, 2000);
  zombie_vox::function_28083d2f068d5967("vox_exit_run", "dx_zm_akrk_krns_kark_akhmsl", "dx_zm_akrk_krns_kark_akhmsl", 2, 1000);
  zombie_vox::function_28083d2f068d5967("vox_exit_sprint", "dx_zm_akrk_krns_kark_akhmsl", "dx_zm_akrk_krns_kark_akhmsl", 2, 1000);
  zombie_vox::function_28083d2f068d5967("vox_exit_walk", "dx_zm_akrk_krns_kark_akhmsl", "dx_zm_akrk_krns_kark_akhmsl", 2, 1000);
  zombie_vox::function_28083d2f068d5967("charge_intro", "dx_zm_akrk_krns_kark_akrshmro", "dx_zm_akrk_krns_kark_akrshmro", 2, 2000);
  zombie_vox::function_28083d2f068d5967("charge_start", "dx_zm_akrk_krns_kark_akchfw", "dx_zm_akrk_krns_kark_akchfw", 1, 2000);
  zombie_vox::function_28083d2f068d5967("charge_takeoff", "dx_zm_akrk_krns_kark_akhmsl", "dx_zm_akrk_krns_kark_akhmsl", 1, 1000);
  zombie_vox::function_28083d2f068d5967("slam_impact", "dx_zm_akrk_krns_kark_akthtr", "dx_zm_akrk_krns_kark_akthtr", 1, 800);
  zombie_vox::function_28083d2f068d5967("slam_reset", "dx_zm_akrk_krns_kark_akthpn", "dx_zm_akrk_krns_kark_akthpn", 1, 900);
  zombie_vox::function_28083d2f068d5967("trident_stab", "dx_zm_akrk_krns_kark_akthpn", "dx_zm_akrk_krns_kark_akthpn", 1, 900);
  zombie_vox::function_28083d2f068d5967("trident_swing", "dx_zm_akrk_krns_kark_akthpn", "dx_zm_akrk_krns_kark_akthpn", 1, 900);
  zombie_vox::function_28083d2f068d5967("trident_throw", "dx_zm_akrk_krns_kark_akthtr", "dx_zm_akrk_krns_kark_akthtr", 2, 800);
  zombie_vox::function_28083d2f068d5967("trident_pullback", "dx_zm_akrk_krns_kark_akthpn", "dx_zm_akrk_krns_kark_akthpn", 1, 900);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
  callback::get_template(self.animsetname) callback::add(#"hash_50f7ad9b02c9f421", &function_bcd86e56903664bd);
  callback::get_template(self.animsetname) callback::add(#"hash_805e7303a0ba39b1", &function_91072996680f6bc3);
  callback::get_template(self.animsetname) callback::add(#"hash_b05c7cceb18ef6b1", &function_f8b2073dae4134f5);
  callback::get_template(self.animsetname) callback::add(#"hash_e8d22dc3a3e6f70c", &function_b34ad4c51b8f3af);
  level thread function_b148545d1d1e411();
}

function private function_f8b2073dae4134f5(params) {
  if(function_c7d4cf0bd0c880a5()) {
    return;
  }

  function_6b64f07272c0222d();
  zombie_vox::function_e7828eef0e4316d6(self, "dx_zm_akrk_krns_kark_akberg", "dx_zm_akrk_krns_kark_akberg", 3, 4000);
}

function private function_bcd86e56903664bd(params) {
  if(function_c7d4cf0bd0c880a5()) {
    return;
  }

  self endon(#"death");
  wait 1.5;
  function_6b64f07272c0222d();
  zombie_vox::function_e7828eef0e4316d6(self, "dx_zm_akrk_krns_kark_akacclshrn", "dx_zm_akrk_krns_kark_akacclshrn", 3, 2500);
}

function private function_91072996680f6bc3(params) {
  zombie_vox::function_e7828eef0e4316d6(self, "dx_zm_akrk_krns_kark_akclbr", "dx_zm_akrk_krns_kark_akclbr", 3, 1000);
}

function private function_c7d4cf0bd0c880a5(var_f4b6d1cabea0bba1 = "all") {
  if(!isDefined(self.var_2ad6aa1ef34d0fb6) || !isDefined(self.var_2ad6aa1ef34d0fb6[var_f4b6d1cabea0bba1]) || gettime() > self.var_2ad6aa1ef34d0fb6[var_f4b6d1cabea0bba1]) {
    return false;
  }

  return true;
}

function private function_6b64f07272c0222d(var_f4b6d1cabea0bba1 = "all", var_f3f58290156b52c = 20000) {
  if(!isDefined(self.var_2ad6aa1ef34d0fb6)) {
    self.var_2ad6aa1ef34d0fb6 = [];
  }

  self.var_2ad6aa1ef34d0fb6[var_f4b6d1cabea0bba1] = gettime() + var_f3f58290156b52c;
}

function function_6002bb87417d96f4(params) {
  if(!function_c7d4cf0bd0c880a5() && !level function_c7d4cf0bd0c880a5("spawn")) {
    function_6b64f07272c0222d();
    level function_6b64f07272c0222d("spawn", 15000);
    zombie_vox::function_e7828eef0e4316d6(self, "dx_zm_akrk_krns_kark_akspw", "dx_zm_akrk_krns_kark_akspw", 3, 3000);
  }

  thread function_432dc4f08ed5f3eb();
}

function function_432dc4f08ed5f3eb() {
  self endon(#"death");

  while(true) {
    wait randomintrange(10, 20);

    if(utility::percent_chance(60) && self.enemy && !function_c7d4cf0bd0c880a5() && !function_c7d4cf0bd0c880a5("combat")) {
      function_6b64f07272c0222d();
      function_6b64f07272c0222d("combat", 10000);
      level thread zombie_vox::function_e7828eef0e4316d6(self, "dx_zm_akrk_krns_kark_akencm", "dx_zm_akrk_krns_kark_akencm", 1, 2000);
    }
  }
}

function function_b34ad4c51b8f3af(params) {
  if(!isDefined(params.event)) {
    return;
  }
}

function function_a0aefe119b891db7() {
  thread play_zombie_ambient_repeating();
  thread function_715f70042ac404fc();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
}

function private function_715f70042ac404fc() {
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  self setscriptablepartstate("ambient_audio", "on");
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  zombie callback::callback(#"hash_e8d22dc3a3e6f70c", {
    #event: event
  });

  switch (event) {
    case #"hash_b7fdf49b050ebc74":
      if(zombie function_c7d4cf0bd0c880a5()) {
        return;
      }

      zombie function_6b64f07272c0222d();
      break;
    default:
      break;
  }

  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));
  level thread function_8dbbaafd4479600f("death", params.body, undefined, "dx_zm_akrk_krns_kark_akdt", 4);
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_a50f94f03edff6b3 = 0;
  var_4c32391f3ad61ce9 = 1;

  while(true) {
    if(!val::get("play_ambient_vo")) {
      wait 1;
      continue;
    }

    params = function_1b87ac2ceedba500();

    if(!var_4c32391f3ad61ce9) {
      if(utility::percent_chance(params.var_dc8cb35f39318c8e) || var_a50f94f03edff6b3 >= 15) {
        var_a50f94f03edff6b3 = 0;
        var_71ab6a9a43dcf7e6 = params.var_a2ca231ce4d6b000;
      } else {
        var_a50f94f03edff6b3++;
        var_71ab6a9a43dcf7e6 = params.var_b58be3780347f93f ? "breath_exhale_heavy" : "breath_exhale";
      }

      var_4c32391f3ad61ce9 = 1;
    } else {
      var_71ab6a9a43dcf7e6 = params.var_b58be3780347f93f ? "breath_inhale_heavy" : "breath_inhale";
      var_4c32391f3ad61ce9 = 0;
    }

    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1) {
        zombie_vox::function_5ac4bed4a907abf5(var_71ab6a9a43dcf7e6);
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
      }
    }

    waitframe();
  }
}

function private function_1b87ac2ceedba500() {
  params = spawnStruct();
  params.var_a2ca231ce4d6b000 = "vox_unaware";
  params.var_b58be3780347f93f = 0;
  params.var_dc8cb35f39318c8e = 5;

  if(isDefined(self.enemy)) {
    var_419305557a246c4c = ["vox_aware", "vox_taunt"];
    params.var_a2ca231ce4d6b000 = var_419305557a246c4c[randomintrange(0, var_419305557a246c4c.size)];

    if(asm_bb::bb_movetyperequested("run") || asm_bb::bb_movetyperequested("sprint") || asm_bb::bb_movetyperequested("super_sprint")) {
      params.var_b58be3780347f93f = 1;
      params.var_dc8cb35f39318c8e = 5;
    } else {
      params.var_dc8cb35f39318c8e = 10;
    }
  }

  return params;
}

function private function_b148545d1d1e411() {
  level endon(#"game_ended");
  level.var_7538460147be1e93 = 0;

  while(true) {
    level.var_7538460147be1e93 = 0;
    wait 0.1;
  }
}