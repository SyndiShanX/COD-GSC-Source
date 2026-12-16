/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3248423a626adca0.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace carepackage_boobytrap;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_34292592f6ad91a4);

  if(!isDefined(level.sharedfuncs[#"blackhat"][#"boobytrapcrate"])) {
    utility::registersharedfunc(#"blackhat", #"boobytrapcrate", &function_dcccd6ffef3302cb);
  }

  if(!isDefined(level.sharedfuncs[#"blackhat"][#"hash_3b864e571f199211"])) {
    utility::registersharedfunc(#"blackhat", #"hash_3b864e571f199211", &function_e84326d26a4a2488);
  }
}

function function_34292592f6ad91a4(params) {
  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_carepackage_boobytrap", &function_a2c76cb8c48ece7d);
  }
}

function function_a2c76cb8c48ece7d() {
  setdvarifuninitialized(@ "hash_a0537dfed15cb647", 0);

  if(!isDefined(level.sharedfuncs[#"perk"][#"boobytrapcrate"])) {
    utility::registersharedfunc(#"perk", #"boobytrapcrate", &function_dcccd6ffef3302cb);
  }

  if(!isDefined(level.sharedfuncs[#"perk"][#"hash_3b864e571f199211"])) {
    utility::registersharedfunc(#"perk", #"hash_3b864e571f199211", &function_e84326d26a4a2488);
  }
}

function function_dcccd6ffef3302cb(var_d36594454b12f04f) {
  self.var_bb6b1a90c3f77d0 = var_d36594454b12f04f;
  trapperteam = undefined;

  if(isPlayer(var_d36594454b12f04f)) {
    self setentityowner(var_d36594454b12f04f);
    trapperteam = var_d36594454b12f04f.team;
  }

  if(self.useteammodels) {
    foreach(player in level.players) {
      if(player.team == trapperteam) {
        self.var_88accb953478a622 hidefromplayer(player);
        self.var_36e300d147bf6f25 showtoplayer(player);
      }
    }
  }

  self setscriptablepartstate(#"boobytrap", #"armed");

  if(isDefined(trapperteam)) {
    var_2ad199a3a6ea8bd1 = isDefined(self.useobject);

    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(!isDefined(player.team)) {
        continue;
      }

      if(trapperteam != player.team) {
        continue;
      }

      self disableplayeruse(player);

      if(var_2ad199a3a6ea8bd1) {
        self.useobject disableplayeruse(player);
      }
    }

    self.var_9d00a9e419829084 = &function_65bbf87307466eb5;
  }
}

function function_65bbf87307466eb5(player) {
  if(getdvarint(@ "hash_a0537dfed15cb647", 0) != 0) {
    return true;
  }

  if(!isDefined(self.var_bb6b1a90c3f77d0)) {
    return true;
  }

  if(!isDefined(self.var_bb6b1a90c3f77d0.team)) {
    return true;
  }

  if(!isDefined(player.team)) {
    return true;
  }

  if(self.var_bb6b1a90c3f77d0.team != player.team) {
    return true;
  }

  return false;
}

function function_e84326d26a4a2488() {
  attacker = self.var_bb6b1a90c3f77d0;

  if(isPlayer(attacker)) {
    self setscriptabledamageowner(attacker);
  }

  self.var_88529b256d95a199 = 1;
  self setscriptablepartstate(#"boobytrap", #"tripped");

  if(!isDefined(self.var_53caaa320dbae415)) {
    wait 0.5;
  }

  if(isDefined(self)) {
    self.owner = undefined;
    self setscriptablepartstate(#"boobytrap", #"detonate");
    self notify(#"carepackage_detonated");
  }
}