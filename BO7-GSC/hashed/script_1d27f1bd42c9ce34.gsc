/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d27f1bd42c9ce34.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm_utility.gsc;
#using script_636b34758a0fb434;
#using script_6549c4611bbb9960;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_bdb08507b3b7b94;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_f001a1688ab0d593;

function precache(classname, aitypescriptbundle) {
  callback::add(#"hash_624845fc58779d48", &function_35186947bda7ecc6);
  level callback::add("on_zombie_uranus_spawned", &function_8e78a1d3adea1f9);
  utility::registersharedfunc(#"zombie_uranus", #"hash_f14721ab0299a7f7", &function_1661aad3eeb00a4a);
  utility::registersharedfunc(#"zombie_uranus", #"hash_60b929ba0ef8ba4e", &function_3461a78fffb28167);
  utility::registersharedfunc(#"zombie_uranus", #"hash_918c6230c5839b4d", &function_1aaf11927a768374);
  utility::registersharedfunc(#"zombie_uranus", #"hash_7f15bcf85cab1554", &function_d08c53756bf824c7);
  utility::registersharedfunc(#"zombie_uranus", #"hash_97a8f5361cf37a44", &function_81580264fdddc27b);
  utility::registersharedfunc(#"zombie_uranus", #"hash_42c16ac0465085db", &function_6c099fa409b7cc96);
}

function function_35186947bda7ecc6(params) {
  callback::add("on_first_ai_init", &function_36ce05ba4258918d);
}

function function_36ce05ba4258918d(params) {
  callback::remove("on_first_ai_init", &function_36ce05ba4258918d);
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
}

function function_8e78a1d3adea1f9(params) {
  self.var_33d9fb83f023e633 = 1;
  self.var_772c1d46c61305f8 = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_825b17c932865df = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_f4fe407b99f5aa39 = 1;
  self.var_1dee334bf7b8a2d9 = 1;
  self.var_dfe404a5b854dd0c = 1;
  self.var_1bc1a37495c8ca04 = 1;
  self.var_bfa7ca2a8740bf7b = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.ignore_enemy_count = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.var_5a9c952260ab1cf = 1;
  self.no_powerups = 1;
  self.allowfriendlyfire = 1;
  self.var_1f6335e27ced5dca = 1;
  val::set(#"zombie_uranus", "damage", 0);
  val::set(#"zombie_uranus", "ignore_cleanup", 1);
  utility::ent_flag_set("zm_mod_health_regen_disable");
  namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  callback::add(#"on_ai_killed", &function_4c3c58b0ad321dd0);
}

function function_4c3c58b0ad321dd0(params) {
  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function function_1661aad3eeb00a4a(pos, angles) {
  type = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc("zombie_uranus")[0];

  if(!type) {
    assertmsg("<dev string:x24>" + "<dev string:x38>");
    return;
  }

  newai = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(type, pos, angles, zm_utility::function_bd2c15d9f0354e97());
  newai zombie_uranus::function_83ac02c07904cecb(angles);
  newai thread function_e92b4dea7af4c455();
  return newai;
}

function private function_e92b4dea7af4c455() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    level waittill(#"hash_d0c471d8de66097", phase);
    zombie_uranus::function_28d3f05a6fe4ac36(phase);
  }
}

function function_3461a78fffb28167(lighting) {
  var_f510312f33d00b77 = lighting.var_756ca0d63c9bc9df ?? 1;

  var_2e0e3018fd243789 = getdvarint(@ "hash_75dda2418901c635");

  if(var_2e0e3018fd243789 > 0) {
    var_f510312f33d00b77 = var_2e0e3018fd243789;
  }

  if(var_f510312f33d00b77 > 0) {
    function_ad915db840c90fb3(1023, var_f510312f33d00b77, 2, undefined, undefined);
  }

  level.var_c01a444b7616e3e = lighting;

  if(lighting.visionname && lighting.visionname != "") {
    foreach(player in level.players) {
      player function_8d2c97ac7b75ae7f(lighting.visionname);
    }

    return;
  }

  foreach(player in level.players) {
    player function_56c4b97143bf409();
  }
}

function function_8d2c97ac7b75ae7f(visionset) {
  if(!isDefined(self.var_6f51477ea1a3152c)) {
    self.var_6f51477ea1a3152c = [];
  }

  vision_utility::function_89d3efe42060754c(visionset, 2);
  self.var_6f51477ea1a3152c[self.var_6f51477ea1a3152c.size] = visionset;
}

function function_56c4b97143bf409() {
  if(!self.var_6f51477ea1a3152c) {
    return;
  }

  foreach(vision in self.var_6f51477ea1a3152c) {
    vision_utility::function_6cb9d8e0202ee81(vision);
  }

  self.var_6f51477ea1a3152c = [];
}

function private function_1aaf11927a768374(fog) {
  self notify(#"hash_8075779a7a82af41");
  self endon(#"hash_8075779a7a82af41");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_8ffe3b46be74b0c2");
  gestures = ["iw9_ges_gas_cough_long", "iw9_ges_gas_cough"];
  nullweapon = nullweapon();

  if(isalive(self) && !self.inlaststand && self getcurrentweapon() != nullweapon) {
    self playgestureviewmodel(gestures[0]);
  }

  while(isalive(self) && !self.inlaststand) {
    gesture = randomint(100) > 60 ? gestures[0] : gestures[1];

    if(self getcurrentweapon() != nullweapon) {
      self playgestureviewmodel(gesture);
    }

    self playlocalsound("gas_player_cough");
    duration = randomintrange(5, 8);
    wait duration;
  }
}

function private function_d08c53756bf824c7() {
  self notify(#"hash_8ffe3b46be74b0c2");
}

function private function_81580264fdddc27b(fog) {
  self notify(#"hash_de4eb637fefbca78");
  self endon(#"hash_de4eb637fefbca78");
  self endon(#"death_or_disconnect");
  self endon(#"hash_e778f6e29f2c7f39");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  var_594f884852f63e34 = 1;
  var_48bfdc95313d4804 = getxhashasset(settings.toxicshock);
  shellshock_utility_cpmp::_shellshock(var_48bfdc95313d4804, #"stun", var_594f884852f63e34, 0, 100);

  while(true) {
    shellshock_utility_cpmp::_shellshock(var_48bfdc95313d4804, #"gas", var_594f884852f63e34, 0);
    wait 0.5;
  }
}

function private function_6c099fa409b7cc96() {
  self notify(#"hash_e778f6e29f2c7f39");
}