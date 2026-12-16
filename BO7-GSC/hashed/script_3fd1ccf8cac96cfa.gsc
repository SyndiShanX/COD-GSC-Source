/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3fd1ccf8cac96cfa.gsc
**********************************************/

#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4478f81b31480314;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2fe6aa497ac0e3e9;

function private autoexec __init__system__() {
  system::register(#"hash_ceff068e2d1b627e", #"hash_ce62f84363d95682", &pre_main, undefined);
}

function private pre_main() {
  utility::registersharedfunc(#"hash_ce62f84363d95682", #"hash_aafc637a8f249873", &function_714b45076a2319e);
  utility::registersharedfunc(#"hash_ce62f84363d95682", #"hash_de9e76cf8acd3fb6", &function_390979b4e3f992d5);
}

function private function_714b45076a2319e(player) {
  var_23f5dda23530d048 = undefined;
  var_c54c030e4bd2dd2e = -1;

  if(isDefined(player.bgb) && isDefined(level.bgb[player.bgb])) {
    var_c54c030e4bd2dd2e = level.bgb[player.bgb].item_index;
  }

  var_23f5dda23530d048 = gettime();

  if(self.disabled) {
    wait 0.1;
    return;
  }

  cost = function_390979b4e3f992d5(player, self.var_6cef968c18cb97fd);

  if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) && player currency::attempt_purchase(#"essence", cost)) {
    self.var_63b51af02d83e713 = player;
    self.var_15d2744d244af3ed = cost;
  } else {
    return;
  }

  if(isDefined(level.var_fae6e4a3f78b3a15)) {
    player thread[[level.var_fae6e4a3f78b3a15]]();
  }

  player thread namespace_adb04aeb7ba103ef::function_d678573c9dccd089();
  player.var_71280c614e54bce2++;
  self.var_63b51af02d83e713 = player;
  self.var_539dee4c827eb058 = 1;
  self.var_8c58cdcaa8138341 = namespace_adb04aeb7ba103ef::function_7a24f6084a281eac(player);
  thread namespace_adb04aeb7ba103ef::function_71d78524ff5f16e2("open");

  if(self.var_8c58cdcaa8138341 && isDefined(self.var_af4220017118ec4b)) {
    player callback::callback("on_gobblegum_purchased", {
      #cost: cost, #name: self.var_af4220017118ec4b
    });
  }

  self waittill(#"gumball_available");
  self.var_871b76b970146df8 = 1;
}

function function_390979b4e3f992d5(player, var_6cef968c18cb97fd) {
  var_6cef968c18cb97fd = level.var_e8ab6fe908f0124d;

  if(player.var_71280c614e54bce2 < 1) {
    return 0;
  }

  cost = var_6cef968c18cb97fd;

  if(player.var_71280c614e54bce2 >= 1) {
    round = zm_utility::get_round_number();
    var_f7ecca2a80264ff8 = int(round / 10);

    if(var_f7ecca2a80264ff8 > 0) {
      var_9ffbca0b3e24ae17 = pow(level.var_7d97f961e8f522d8, var_f7ecca2a80264ff8);
      cost = var_9ffbca0b3e24ae17 * level.var_c5ba997d23c10a7f + 500;
    }
  }

  if(player.var_71280c614e54bce2 >= 2) {
    cost *= level.var_8fa1adc73c6dd067;
  }

  return int(cost);
}