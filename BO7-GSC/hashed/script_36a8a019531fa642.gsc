/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_36a8a019531fa642.gsc
**********************************************/

#using script_2fe74ee229c972c3;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_4070bb0225f6675d = {
    #bundle: var_337abaf6a67108d0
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

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  InvalidOpCode(0x5e, callback::exists(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33), callback::exists(#"player_item_pickup", &on_item_pickup));

  if(callback::exists(#"player_item_pickup", &on_item_pickup)) {
    callback::remove(#"player_item_pickup", &on_item_pickup);
  }

  if(callback::exists(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33)) {
    callback::remove(#"hash_51b9b29ad97ed538", &function_af9817efdc908c33);
  }

  self.var_4070bb0225f6675d = undefined;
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
  bundle = self.var_4070bb0225f6675d.bundle;
  var_204029995c005e55 = bundle.var_1e9703bc542d4c9a ? o "hash_e5a918eaa558727a" : undefined;
  armor::function_d6afc5a95480993d(amount, var_204029995c005e55);

  if(bundle.var_c4081f370a4f33bd) {
    self playSound(bundle.var_c4081f370a4f33bd);
  }

  if(bundle.var_4bb3a1aa3c044964 && bundle.var_d3837cf5b1c6c5d7) {
    self setscriptablepartstate(bundle.var_4bb3a1aa3c044964, bundle.var_d3837cf5b1c6c5d7, 1);
  }
}