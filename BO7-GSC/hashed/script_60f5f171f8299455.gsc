/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60f5f171f8299455.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\playerhealth;

#namespace namespace_3b8461e49e1c492b;

function function_29d953fffbc016d2() {
  level callback::add(#"player_spawned", &function_9c776bb73e5f8aa6);
  level callback::add(#"player_disconnect", &function_687d6390c87dd1d2);
  level callback::add(#"player_laststand", &function_3866eebe55689108);
  level callback::add("on_player_max_health_change", &on_player_max_health_change);
  utility::registersharedfunc(#"health", #"hash_291dc25cfb86af01", &function_f6da758a8ee4c988);
  utility::registersharedfunc(#"health", #"hash_bbb5964adc2eedfb", &function_1c546d630583f860);
  utility::registersharedfunc(#"health", #"hash_543de172d3c33d53", &function_498c1e052b23b090);
  utility::registersharedfunc(#"health", #"hash_5a1b27fe9a788ec4", &function_517ae12f52d0fb01);
}

function function_8747738d3cfe9a6a() {
  return self.var_9fea5ca5a09c28c;
}

function function_1050a266d4743956(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    self.var_9fea5ca5a09c28c = 1;
    return;
  }

  self.var_9fea5ca5a09c28c = undefined;
}

function private function_9c776bb73e5f8aa6(params) {
  max_health = int(getmatchrulesdata("commonOption", "maxHealth"));

  if(!isnumber(max_health)) {
    max_health = self.maxhealth;
  }

  self.var_68e0e97561171104 = {
    #var_bf1e0e4b5f8f0636: 100, #var_26c23587d612a939: [], #var_2f19b4cc7180f14d: max_health
  };
  function_1a9f22ae5fbc86d2(self, 0);
}

function private function_687d6390c87dd1d2(params) {
  self.var_68e0e97561171104 = undefined;
}

function private function_3866eebe55689108(params) {
  if(isnumber(self.var_68e0e97561171104.var_e3eb0edac3b4f14) && self.var_68e0e97561171104.var_e3eb0edac3b4f14 != self.var_68e0e97561171104.var_2f19b4cc7180f14d) {
    self.maxhealth = self.var_68e0e97561171104.var_2f19b4cc7180f14d;
    self.var_68e0e97561171104.var_e3eb0edac3b4f14 = undefined;
    self.var_68e0e97561171104.var_26c23587d612a939 = [];
  }
}

function private on_player_max_health_change(params) {
  if(!function_8747738d3cfe9a6a() && isDefined(self.var_68e0e97561171104) && isnumber(params.var_46b63e1fa3237394)) {
    if(isnumber(self.var_68e0e97561171104.var_e3eb0edac3b4f14)) {
      self.var_68e0e97561171104.var_e3eb0edac3b4f14 = undefined;
      self.var_68e0e97561171104.var_26c23587d612a939 = [];
    }

    self.var_68e0e97561171104.var_2f19b4cc7180f14d = params.var_46b63e1fa3237394;
  }
}

function function_f6da758a8ee4c988(player, var_82ee80dfabd57175, var_f707281bd40d9a81, var_451dcdb37cd40978) {
  if(!isPlayer(player) || !isstring(var_82ee80dfabd57175) && !isxhash(var_82ee80dfabd57175) || !isnumber(var_f707281bd40d9a81)) {
    return false;
  }

  if(player.health + var_f707281bd40d9a81 <= player.maxhealth) {
    player.health += var_f707281bd40d9a81;
    sparams = {
      #var_451dcdb37cd40978: var_451dcdb37cd40978, #var_f707281bd40d9a81: var_f707281bd40d9a81, #var_82ee80dfabd57175: var_82ee80dfabd57175, #player: player
    };
    player callback::callback(#"hash_11343ded26b4d165", sparams);
    player playerhealth::function_7d6457fb2e45f88c();
    return true;
  }

  var_71cf3f71eed42476 = player.health + var_f707281bd40d9a81 - player.maxhealth;
  var_d6c59b9aa651329 = 0;

  foreach(amount in player.var_68e0e97561171104.var_26c23587d612a939) {
    var_d6c59b9aa651329 += amount;
  }

  var_af8a03f98a6776f8 = player.var_68e0e97561171104.var_26c23587d612a939[var_82ee80dfabd57175] ?? 0;

  if(isnumber(var_451dcdb37cd40978) && var_451dcdb37cd40978 > 0) {
    if(var_af8a03f98a6776f8 + var_71cf3f71eed42476 > var_451dcdb37cd40978) {
      var_71cf3f71eed42476 = var_451dcdb37cd40978 - var_af8a03f98a6776f8;
    }
  }

  var_dc463258b3c8111c = min(var_d6c59b9aa651329 + var_71cf3f71eed42476, 100);
  var_4c2c1ce4085bf731 = var_dc463258b3c8111c - var_d6c59b9aa651329;

  if(var_4c2c1ce4085bf731 <= 0) {
    return false;
  }

  var_912929c2c2c84c23 = var_4c2c1ce4085bf731 + var_af8a03f98a6776f8;
  var_912929c2c2c84c23 = int(var_912929c2c2c84c23);
  var_dc463258b3c8111c = int(var_dc463258b3c8111c);
  player.var_68e0e97561171104.var_26c23587d612a939[var_82ee80dfabd57175] = var_912929c2c2c84c23;
  player.maxhealth = player.var_68e0e97561171104.var_2f19b4cc7180f14d + var_dc463258b3c8111c;
  player.var_68e0e97561171104.var_e3eb0edac3b4f14 = player.maxhealth;
  player.maxhealth = player.maxhealth;
  player.health = player.maxhealth;
  player thread function_1679135e759a0395();
  sparams = {
    #var_451dcdb37cd40978: var_451dcdb37cd40978, #var_f707281bd40d9a81: var_f707281bd40d9a81, #var_82ee80dfabd57175: var_82ee80dfabd57175, #player: player
  };
  player callback::callback(#"hash_11343ded26b4d165", sparams);
  return true;
}

function private function_1679135e759a0395() {
  self notify(#"hash_3b64f67f71bd8479");
  self endon(#"hash_3b64f67f71bd8479");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  function_1a9f22ae5fbc86d2(self, 1);

  while(true) {
    if(self.health < (self.var_68e0e97561171104.var_e3eb0edac3b4f14 ?? self.health)) {
      function_fee762877758f297(self.var_68e0e97561171104.var_e3eb0edac3b4f14 - self.health);

      if(self.health <= 0) {
        assertmsg("<dev string:x24>");
        iprintlnbold("<dev string:x7f>");
        stack = getscriptcallstack();
        println(stack);

        self.maxhealth = self.var_68e0e97561171104.var_2f19b4cc7180f14d ?? 150;
        self.var_68e0e97561171104.var_e3eb0edac3b4f14 = self.var_68e0e97561171104.var_2f19b4cc7180f14d ?? 150;
      } else {
        self.maxhealth = self.health;
        self.var_68e0e97561171104.var_e3eb0edac3b4f14 = self.health;
      }
    }

    if(self.health <= self.var_68e0e97561171104.var_2f19b4cc7180f14d) {
      self.maxhealth = self.var_68e0e97561171104.var_2f19b4cc7180f14d;
      self.var_68e0e97561171104.var_26c23587d612a939 = [];
      break;
    }

    waitframe();
  }

  function_1a9f22ae5fbc86d2(self, 0);
  self.var_68e0e97561171104.var_e3eb0edac3b4f14 = undefined;
}

function private function_fee762877758f297(damage_amount) {
  foreach(source, amount in self.var_68e0e97561171104.var_26c23587d612a939) {
    if(damage_amount <= 0) {
      break;
    }

    if(amount - damage_amount > 0) {
      self.var_68e0e97561171104.var_26c23587d612a939[source] = amount - damage_amount;
      damage_amount = 0;
      self notify(#"hash_1324defb714fa79f");
      continue;
    }

    self.var_68e0e97561171104.var_26c23587d612a939[source] = 0;
    damage_amount -= amount;
    self notify(#"hash_35869df7704b8ab7");
  }
}

function private function_1a9f22ae5fbc86d2(player, isactive) {
  var_25f925f48ee1e217 = player.sessionuimemberindex;

  if(var_25f925f48ee1e217 != -1) {
    function_a9a8165656e26139("ui_is_player_at_squad_index_transformed", var_25f925f48ee1e217, 1, isactive);
  }
}

function function_1c546d630583f860() {
  foreach(amount in self.var_68e0e97561171104.var_26c23587d612a939) {
    if(amount > 0) {
      return true;
    }
  }

  return false;
}

function function_498c1e052b23b090(var_11a20b4467c24576) {
  var_e483bd69f3355b77 = 0;

  foreach(source, amount in self.var_68e0e97561171104.var_26c23587d612a939) {
    var_e483bd69f3355b77 += amount;

    if(source === var_11a20b4467c24576) {
      return amount;
    }
  }

  if(isDefined(var_11a20b4467c24576)) {
    return 0;
  }

  return var_e483bd69f3355b77;
}

function function_aaa1259d369b69ea(var_2f19b4cc7180f14d, var_26c23587d612a939) {
  self endon(#"death_or_disconnect");

  if(!isDefined(var_2f19b4cc7180f14d)) {
    return;
  }

  self.maxhealth = var_2f19b4cc7180f14d;
  self.health = self.maxhealth;
  callback::callback("on_player_max_health_change", {
    #var_46b63e1fa3237394: var_2f19b4cc7180f14d
  });

  if(isarray(var_26c23587d612a939) && var_26c23587d612a939.size > 0) {
    waitframe();
    waitframe();

    if(isPlayer(self) && isalive(self)) {
      foreach(index, var_1f614523f4a40c50 in var_26c23587d612a939) {
        function_f6da758a8ee4c988(self, index, var_1f614523f4a40c50);
      }
    }
  }
}

function private function_9c3957f3d1d26e05(var_11a20b4467c24576) {
  var_b3631c42fce636bd = function_498c1e052b23b090(var_11a20b4467c24576);
  var_b1a3672832e77f33 = abs(var_b3631c42fce636bd - self.var_68e0e97561171104.var_bf1e0e4b5f8f0636);
  return var_b1a3672832e77f33;
}

function private function_517ae12f52d0fb01(var_11a20b4467c24576) {
  var_b1a3672832e77f33 = function_9c3957f3d1d26e05(var_11a20b4467c24576);

  if(var_b1a3672832e77f33 > 0) {
    return false;
  }

  return true;
}