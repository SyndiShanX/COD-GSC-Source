/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ba9a981a115a796.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_util;
#using scripts\mp\utility\player;

#namespace namespace_8142ac48f58d5dbd;

function private autoexec __init__system__() {
  system::register(#"hash_254b8624f4eaa1ec", undefined, &function_614a8f9dc1fb62a8, undefined);
}

function function_614a8f9dc1fb62a8() {
  if(isofflinetoolrun(31)) {
    return;
  }

  level.var_e930931d94528f15 = [];
  utility::registersharedfunc(#"gametype", #"hash_d12983acf2f30a1b", &function_e952f5fba28ce153);
  utility::registersharedfunc(#"gametype", #"hash_4874c6337bffafb0", &function_3a266864e2aaab38);
  utility::registersharedfunc(#"gametype", #"hash_cbc683d4d23144e5", &function_d813059cf766595b);
  utility::registersharedfunc(#"gametype", #"hash_6e7ad51030328c8e", &function_dd405184451573dc);
  utility::registersharedfunc(#"gametype", #"hash_9c548c8168f54b66", &function_2aa85d3415433ef6);
  function_3c78d6c0f31a686a();
}

function function_e952f5fba28ce153() {
  return level.var_e930931d94528f15;
}

function function_3a266864e2aaab38() {
  assert(isDefined(self.var_f421419fc98038df));
  return self.var_f421419fc98038df;
}

function function_d813059cf766595b(ref) {
  self.var_f421419fc98038df = ref;
  level.var_e930931d94528f15[level.var_e930931d94528f15.size] = self;
}

function function_dd405184451573dc() {
  if(arraycontains(level.var_e930931d94528f15, self)) {
    level.var_e930931d94528f15 = arrayremove(level.var_e930931d94528f15, self);
  }
}

function function_2aa85d3415433ef6(var_bb518dbbcf4bc35d) {
  if(isstring(var_bb518dbbcf4bc35d)) {
    return getxhash(var_bb518dbbcf4bc35d);
  }

  return var_bb518dbbcf4bc35d;
}

function function_38eb8a14ffd48c84(object, radius = 64, var_3b4ddede5e673740, var_2417ec53195d7cf5, var_ec9eab1b0cf732fb, var_b2107da793be51f7, use_time) {
  assert(!isDefined(var_2417ec53195d7cf5) || isfunction(var_2417ec53195d7cf5));

  if(isent(object)) {
    interaction::register_interact(object, radius, &function_12764ebdb5f7f026, var_b2107da793be51f7);
    object sethintonobstruction("show");
  } else {
    if(isDefined(var_b2107da793be51f7)) {
      assert(isfunction(var_b2107da793be51f7));
      object interaction::function_316e9b54139e4683(var_b2107da793be51f7);
    }

    object.var_fed1d7f321847873 = 1;
  }

  object.var_273fe2267bd28a97 = var_3b4ddede5e673740;
  object.var_1c547b46de148d6 = var_2417ec53195d7cf5;
  object.var_2031ad23a5f89690 = var_ec9eab1b0cf732fb;
  object.var_e518d23e9ec55b80 = use_time;
}

function function_12764ebdb5f7f026(player) {
  oldweapon = player.currentweapon;
  newweapon = "black_hat_sat_mp";
  player giveweapon(newweapon);
  player switchtoweaponimmediate(newweapon);
  wait 1;
  player player::_freezecontrols(1);
  player player::_freezelookcontrols(1);
  var_aa778d21f7d75252 = 0;
  var_c6b788247a482583 = player hud_util::createbar((0.7, 0.1, 0.8), 200, 40);
  var_c6b788247a482583 hud_util::setpoint("CENTER", "TOP", 0, 80);
  var_c6b788247a482583.alpha = 0.65;
  var_c6b788247a482583.bar.alpha = 0.65;

  if(isDefined(self.var_273fe2267bd28a97)) {
    self[[self.var_273fe2267bd28a97]](player);
  }

  while(isalive(player) && player useButtonPressed()) {
    if(var_aa778d21f7d75252 >= self.var_e518d23e9ec55b80) {
      self[[self.var_1c547b46de148d6]](undefined, player);
      break;
    }

    var_aa778d21f7d75252 += getframeduration() / 1000;
    var_c6b788247a482583 hud_util::updatebar(clamp(var_aa778d21f7d75252 / self.var_e518d23e9ec55b80, 0, 1));
    waitframe();
  }

  if(isDefined(self.var_2031ad23a5f89690)) {
    self[[self.var_2031ad23a5f89690]](player);
  }

  var_c6b788247a482583 hud_util::destroyelem();
  player player::_freezecontrols(0);
  player player::_freezelookcontrols(0);
  player switchtoweaponimmediate(oldweapon);
  player takeweapon(newweapon);
}

function private function_3c78d6c0f31a686a() {
  scriptable::scriptable_addusedcallback(&function_89370f3f1dd40a28);
}

function function_89370f3f1dd40a28(instance, part, state, player, bautouse, usestring) {
  if(!instance.var_fed1d7f321847873) {
    return;
  }

  instance thread function_12764ebdb5f7f026(player);
}