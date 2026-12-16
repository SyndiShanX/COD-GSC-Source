/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_mangler\zombie_mangler_audio.gsc
*******************************************************************/

#using script_595089f78ef8e11b;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_mangler_audio;

function function_2f4c36b7552ab5e1() {
  if(utility::flag("mangler_audio")) {
    return;
  }

  utility::flag_set("mangler_audio");
  zombie_vox::function_28083d2f068d5967("breath_inhale", "breath_inhale", "dx_ob_mngl_mnge_mang_ailightbreathin", 1, 1000);
  zombie_vox::function_28083d2f068d5967("breath_exhale", "breath_exhale", "dx_ob_mngl_mnge_mang_ailightbreathout", 1, 1000);
  zombie_vox::function_28083d2f068d5967("breath_inhale_heavy", "breath_inhale_heavy", "dx_ob_mngl_mnge_mang_aihardbreathin", 1, 1000);
  zombie_vox::function_28083d2f068d5967("breath_exhale_heavy", "breath_exhale_heavy", "dx_ob_mngl_mnge_mang_aihardbreathout", 1, 1000);
  zombie_vox::function_28083d2f068d5967("vox_unaware", "vox_unaware", "dx_ob_mngl_mngc_mang_aiua", 3, 4000);
  zombie_vox::function_28083d2f068d5967("vox_aware", "vox_aware", "dx_ob_mngl_mngc_mang_aiaw", 3, 4100);
  zombie_vox::function_28083d2f068d5967("vox_taunt", "vox_taunt", "dx_ob_mngl_mngc_mang_aitn", 3, 3600);
  zombie_vox::function_28083d2f068d5967("vox_berserk", "vox_berserk", "dx_ob_mngl_mnge_mang_airg", 2, 2700);
  zombie_vox::function_28083d2f068d5967("vox_fake_roar", "vox_fake_roar", "dx_ob_mngl_mnge_mang_airg", 2, 2700);
  zombie_vox::function_28083d2f068d5967("vox_calmdown", "vox_calmdown", "dx_ob_mngl_mnge_mang_aicd", 2, 1600);
  zombie_vox::function_28083d2f068d5967("vox_laugh", "vox_laugh", "dx_ob_mngl_mnge_mang_aiml", 2, 2800);
  zombie_vox::function_28083d2f068d5967("pain", "vox_pain", "dx_ob_mngl_mnge_mang_aipn", 3, 1700);
  zombie_vox::function_28083d2f068d5967("vox_pain", "vox_pain", "dx_ob_mngl_mnge_mang_aipn", 3, 1700);
  zombie_vox::function_28083d2f068d5967("vox_melee", "vox_melee", "dx_ob_mngl_mnge_mang_aims", 2, 1250);
  zombie_vox::function_28083d2f068d5967("vox_shoot", "vox_shoot", "dx_ob_mngl_mnge_mang_aims", 2, 1250);
  zombie_vox::function_28083d2f068d5967("vox_mantle", "vox_mantle", "dx_ob_mngl_mnge_mang_aimn", 2, 1000);
  zombie_vox::function_28083d2f068d5967("vox_land", "vox_land", "dx_ob_mngl_mnge_mang_aild", 2, 850);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
  level thread function_b148545d1d1e411();
}

function function_e2c7d181400a305d() {
  thread play_zombie_ambient_repeating();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
  utility::delaycallendon(1, ["death", "preventAmbientAudio"], &setscriptablepartstate, "ambient_audio", "on");
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  switch (event) {
    case #"hash_3790fac69eee7c05":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(1.5), 1);
      break;
    case #"hash_807ed7a578f41af3":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(2), 1);
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(2), 2);
      return;
    case #"hash_165cf835336dc9fa":
    case #"hash_29f73397d09a46eb":
    case #"hash_8f4226cc8eb98081":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(3), 1);
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(3), 2);
      break;
    default:
      break;
  }

  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(isDefined(self) && self isscriptable()) {
    self setscriptablepartstate("ambient_audio", "off");
    self setscriptablepartstate("sound_vo", "off");
  }

  level thread function_8dbbaafd4479600f("death", params.body, "death", "dx_ob_mngl_mnge_mang_aidt", 4);
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_44bb78e47c206b2b = 0;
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
        var_44bb78e47c206b2b = 1;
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