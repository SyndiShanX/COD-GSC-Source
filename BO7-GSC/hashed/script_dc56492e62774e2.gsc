/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dc56492e62774e2.gsc
*********************************************/

#using script_459d37d348a75c7f;
#using scripts\mp\ammopouch.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_9075675c9431bb97;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"pickup_master", &init);
}

function init() {
  utility::registersharedfunc(#"pickup_master", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"pickup_master", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"pickup_master"][rarity];
  self.var_94c1ce53da6bdae = {
    #var_c11f253808e848b6: var_337abaf6a67108d0.var_1e9703bc542d4c9a, #var_fd5d3fdf477d7170: var_337abaf6a67108d0.var_d3837cf5b1c6c5d7, #var_f79319b46c79ce3e: var_337abaf6a67108d0.var_4bb3a1aa3c044964
  };

  if(var_337abaf6a67108d0.var_a131d1e8da57e12b) {
    assert(!callback::exists(#"player_item_pickup", &on_item_pickup));
    callback::add(#"player_item_pickup", &on_item_pickup);
  } else {
    assert(!callback::exists(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33));
    callback::add(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  InvalidOpCode(0x5e, callback::exists(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33), callback::exists(#"player_item_pickup", &on_item_pickup));

  if(callback::exists(#"player_item_pickup", &on_item_pickup)) {
    callback::remove(#"player_item_pickup", &on_item_pickup);
  }

  if(callback::exists(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33)) {
    callback::remove(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33);
  }

  self.var_94c1ce53da6bdae = undefined;
}

function private on_item_pickup(params) {
  if(level.var_c29d903007598945.ammopouchitem) {
    var_5e755c77bdad2f94 = "itemspawnentry:" + level.var_c29d903007598945.ammopouchitem;
    var_4cf8a9a5437c6516 = namespace_263eda46b6c7ce3f::function_34cbf8d5ef381377();

    if(var_5e755c77bdad2f94 == params.itembundlename && var_4cf8a9a5437c6516) {
      function_a8dbb8fb51853892(var_4cf8a9a5437c6516);
    }
  }
}

function private function_af9817efdc908c33(params) {
  assert(params.var_a020da1150a5423e);
  function_a8dbb8fb51853892(params.var_a020da1150a5423e);
}

function private function_a8dbb8fb51853892(amount) {
  if(armor::function_58727dc0f7f004f2()) {
    return;
  }

  if(self.insertingarmorplate) {
    return;
  }

  armor::function_d6afc5a95480993d(amount);

  if(self.var_94c1ce53da6bdae.var_f79319b46c79ce3e && self.var_94c1ce53da6bdae.var_fd5d3fdf477d7170) {
    self setscriptablepartstate(self.var_94c1ce53da6bdae.var_f79319b46c79ce3e, self.var_94c1ce53da6bdae.var_fd5d3fdf477d7170, 1);
  }

  if(self.var_94c1ce53da6bdae.var_c11f253808e848b6) {
    self setclientomnvar(o "hash_e5a918eaa558727a", gettime());
  }
}