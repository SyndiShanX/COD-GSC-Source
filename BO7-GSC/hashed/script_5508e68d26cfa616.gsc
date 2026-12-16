/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5508e68d26cfa616.gsc
**********************************************/

#using script_50bca8faff139478;
#using script_67605b5c43809ec1;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_6e6e63b05b3ca3bb;

function private autoexec __init__system__() {
  system::register(#"hash_4ccba213c4c1865e", #"common_item", &function_f8834c04c5bdc6, undefined);
}

function function_f8834c04c5bdc6() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("parachute");
  common_item::function_84174b793b5fe9a7("parachute", #"use", &function_38437cf93247ad5d);
  common_item::function_84174b793b5fe9a7("parachute", #"hash_7e229a719d57bfe1", &function_5822363eefc0c325);
  common_item::function_84174b793b5fe9a7("parachute", #"hash_9e49dfaa7c147654", &function_5822363eefc0c325);
  common_item::function_84174b793b5fe9a7("parachute", #"hash_81f5492dbb4688f", &function_2fa19b99f8af8db);
  common_item::function_84174b793b5fe9a7("parachute", #"hash_3a8f206ff8490fd2", &function_aa692dad3adbb300);
  common_item::function_84174b793b5fe9a7("parachute", #"hash_3b20384273982dc8", &function_3e7bd79c20d60046);
  common_item::function_84174b793b5fe9a7("parachute", #"database_additem", &function_e0c2c29a7bd50d36);
  callback::add(#"hash_545fcfd191daba2c", &function_ae1ffeb4ec440a25);
}

function function_5822363eefc0c325(itembundle, item, auto_use, var_51e0c31d31f04b31) {
  if(isDefined(item.type) && utility::issharedfuncdefined(item.type, #"canpickup")) {
    var_93ca4f09d0d5e3f8 = self[[utility::getsharedfunc(item.type, #"canpickup")]](itembundle, item, auto_use, var_51e0c31d31f04b31);
    return var_93ca4f09d0d5e3f8;
  }

  return 1;
}

function function_38437cf93247ad5d(itembundle, item, autouse, var_981c264073bf1154) {
  if(self.var_68634fd3aa140988) {
    return item.count;
  }

  function_8be019d1d7d64d49(1, itembundle, item);
  return 0;
}

function function_3e7bd79c20d60046(...) {
  if(self.var_68634fd3aa140988) {
    name = common_item_database::function_db2360bc1c33f6f9(self.var_68634fd3aa140988);

    if(name) {
      return {
        #count: self.var_95c08e89b1ad4839 ?? 1, #name: name
      };
    }
  }
}

function function_2fa19b99f8af8db(itemstruct) {
  item = itemstruct.item;

  if(isDefined(item.type) && utility::issharedfuncdefined(item.type, #"hash_81f5492dbb4688f")) {
    caninteract = self[[utility::getsharedfunc(item.type, #"hash_81f5492dbb4688f")]](itemstruct);
    return caninteract;
  }

  return 1;
}

function function_aa692dad3adbb300(...) {
  if(!self.var_68634fd3aa140988) {
    return;
  }

  var_4421ffce67f4202a = function_3e7bd79c20d60046();
  function_8be019d1d7d64d49(0);
  return var_4421ffce67f4202a;
}

function private function_8be019d1d7d64d49(var_bf98b84ed85e62cd, itembundle, item) {
  if(itembundle) {
    self.var_68634fd3aa140988 = common_item::function_779887309ec71dfe(itembundle);
  } else {
    self.var_68634fd3aa140988 = undefined;
  }

  self.var_95c08e89b1ad4839 = itembundle.var_ce8c6e2548d43c80 ? item.count : undefined;
  val::set("parachute", "base_jumping", var_bf98b84ed85e62cd);

  if(hasomnvar("ui_parachute_id")) {
    if(self.var_68634fd3aa140988) {
      self setclientomnvar("ui_parachute_id", self.var_68634fd3aa140988);
      self setclientomnvar("ui_parachute_quantity", item.count);
    } else {
      self setclientomnvar("ui_parachute_id", 0);
      self setclientomnvar("ui_parachute_quantity", 0);
    }
  }

  if(var_bf98b84ed85e62cd && itembundle.var_ce8c6e2548d43c80) {
    thread function_4b738f5059cfefc4();
    return;
  }

  self notify(#"hash_e245bab4226fd4d7");
}

function private function_4b738f5059cfefc4() {
  self notify(#"hash_7e4953fcb5ce49d3");
  self endon(#"hash_7e4953fcb5ce49d3");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_e245bab4226fd4d7");

  while(true) {
    self waittill(#"skydive_deployparachute");
    function_ae1ffeb4ec440a25();
  }
}

function private function_ae1ffeb4ec440a25(params) {
  if(!self.var_68634fd3aa140988 || !self.var_95c08e89b1ad4839) {
    return;
  }

  self.var_95c08e89b1ad4839--;
  self setclientomnvar("ui_parachute_quantity", self.var_95c08e89b1ad4839);

  if(self.var_95c08e89b1ad4839 > 0) {
    return;
  }

  if(level.gamemodebundle.var_9e7d5810e8c3bfcc) {
    thread quickprompt::function_661f2ac4b89488a1(level.gamemodebundle.var_9e7d5810e8c3bfcc);
  }

  self setentitysoundcontext("parachute", "last");
  thread function_1c02e05a47d29a35();
  thread function_aa692dad3adbb300(self);
}

function private function_1c02e05a47d29a35() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!self isparachutedeployed()) {
    while(!self isparachutedeployed()) {
      waitframe();
    }
  }

  while(self isparachutedeployed()) {
    waitframe();
  }

  self setentitysoundcontext("parachute", "default");
}

function private function_e0c2c29a7bd50d36(itembundlename) {
  level.var_60df68ace0baea06 = 1;
}