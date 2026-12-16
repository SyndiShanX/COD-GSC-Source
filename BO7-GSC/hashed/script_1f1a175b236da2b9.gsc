/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f1a175b236da2b9.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_ac28d65e8605696;
#using script_e92a9717969a5cd;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_238446286721819;

function private autoexec __init__system__() {
  system::register(#"hash_738b8cd4c54ffa0c", undefined, undefined, &post_main);
}

function post_main() {
  callback::add(#"hash_7e3a7d30f11f29e6", &function_448230096c284381);
  callback::add(#"hash_beea74f72e2a35fe", &on_init);

  devgui_init();
}

function private function_448230096c284381(params) {
  var_61e74f222e6e4cd6 = self.aisettings.var_b76e214e68c0b349.var_61e74f222e6e4cd6;

  if(isdvardefined(@ "hash_d42e67b841086d1f")) {
    var_61e74f222e6e4cd6 = getdvarfloat(@ "hash_d42e67b841086d1f");
  }

  if(isDefined(var_61e74f222e6e4cd6)) {
    europa::function_f3455f197a2babfe("ground_smash", var_61e74f222e6e4cd6);
  }
}

function private on_init(params) {
  utility::registersharedfunc(#"europa", #"hash_daff0d3946426012", &function_2e1bc83142d83fa6);
}

function function_2e1bc83142d83fa6(params) {
  ground_smash();
}

function function_f23ebbd2907ef635() {
  if(getdvarint(@ "hash_1f88b3eda6c37267")) {
    return false;
  }

  if(!europa::is_activated()) {
    return false;
  }

  if(europa::function_77fe61b379db2fef("ground_smash") || europa::function_77fe61b379db2fef("skill_common")) {
    return false;
  }

  if(europa::function_530565df45250d79()) {
    return false;
  }

  enemies = utility::callsharedfunc("zombie", #"hash_7a31792e034a0033");

  if(enemies) {
    settings = self.aisettings.var_b76e214e68c0b349;

    if(enemies.size <= settings.var_cd20e88cf1ce2a08) {
      return false;
    }
  }

  return true;
}

function function_a2bb6f57a48599e3(pos, var_879b577a5277fd1a) {
  var_1e73da4ea0fee70c = 0;
  var_ed36d408e2dc6f91 = self.aisettings.var_b76e214e68c0b349.var_ed36d408e2dc6f91;

  if(var_ed36d408e2dc6f91 > 0) {
    var_ed36d408e2dc6f91 *= var_879b577a5277fd1a ?? 1;
    targets = getaiarrayinradius(pos, var_ed36d408e2dc6f91);

    foreach(target in targets) {
      if(target.team != self.team && isalive(target)) {
        var_1e73da4ea0fee70c++;
      }
    }

    var_9c73035e23398ecc = self.aisettings.var_b76e214e68c0b349.var_9c73035e23398ecc ?? -1;

    if(var_9c73035e23398ecc >= 0 && var_1e73da4ea0fee70c >= var_9c73035e23398ecc) {
      return true;
    }
  }

  return false;
}

function ground_smash() {
  europa::function_e746cae7b301ec8f("ground_smash");
  europa::function_e746cae7b301ec8f("skill_common");
  thread function_56fd043108d30447();
}

function private function_56fd043108d30447() {
  level endon(#"game_ended");
  self endon(#"death");
  europa::function_47761cd429bc0244();
  self.europa.var_d0790221c4a1313e = 1;
  thread europa::play_vo("ground_pound");
  childthread function_204158493747f78();
  namespace_a68527531b15d998::play_scripted_anim("foot_stomp");
  self setscriptablepartstate("groundSmash", "default");
  self notify(#"hash_d61ec041bbbd3217");
  self.europa.var_d0790221c4a1313e = 0;
}

function private function_204158493747f78() {
  self waittill(#"smash");
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  damage = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

  if(!isDefined(damage)) {
    damage = 500;
  }

  self setscriptablepartstate("groundSmash", "smash");
  radius = self.aisettings.var_b76e214e68c0b349.var_ed36d408e2dc6f91 ?? 256;
  params = {
    #radius: radius, #damage: damage, #attacker: self
  };
  callback::callback(#"hash_a22cade132a5709e", params);
  self radiusdamage(self.origin, radius, damage, damage, self, "MOD_EXPLOSIVE", undefined);
}

function function_f16fd87651673217(taskid) {
  if(!function_f23ebbd2907ef635()) {
    return anim.failure;
  }

  if(!isDefined(self.enemy)) {
    return anim.failure;
  }

  if(europa::function_e9ffefeaa3c0f880()) {
    return anim.failure;
  }

  if(function_a2bb6f57a48599e3(self.enemy.origin)) {
    return anim.success;
  }

  return anim.failure;
}

function function_c663a575ae9ac4cf(taskid) {
  if(!function_f23ebbd2907ef635()) {
    return anim.failure;
  }

  if(function_a2bb6f57a48599e3(self.origin, 0.5)) {
    return anim.success;
  }

  return anim.failure;
}

function function_74007e7f97a3d273(taskid) {
  ground_smash();
  return anim.success;
}

function function_35c91b0c8bfbe517(taskid) {
  if(self.europa.var_d0790221c4a1313e) {
    return anim.success;
  }

  return anim.running;
}

function function_8c644b49179eb48b(taskid) {
  return anim.success;
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x4a>", &function_ef98242920aca219);
  devgui::function_77df7fe7dd273e10();
}

function function_ef98242920aca219() {
  europa = level.europa;

  if(isDefined(europa) && europa europa::is_activated()) {
    europa utility::callsharedfunc(#"europa", #"hash_daff0d3946426012");
  }
}

# /