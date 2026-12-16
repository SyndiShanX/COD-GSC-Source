/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1857592f79a8c5ba.gsc
**********************************************/

#using scripts\asm\asm_bb;
#using scripts\asm\cap;
#using scripts\common\utility;

#namespace cap_use_armor_plate_solo;

function function_dc4deb370b43479a(asmname, statename, params) {
  armoranim = asm_cap::cap_lookupanimfromalias(statename, self.armorplateinstance.animname);
  return armoranim;
}

function function_936e13c95e00bf94(asmname, statename, params) {
  utility::issharedfuncdefined(#"ai", #"onusedarmorplate", 1);

  utility::callsharedfunc(#"ai", #"onusedarmorplate");
}

function function_5f5df041945f32bd(asmname, statename, params) {
  if(!self.armorplateinstance) {
    return true;
  }

  if(self.health < self.armorplateinstance.var_6005996933d0a1cb - 75) {
    return true;
  }

  covernode = asm_bb::bb_getcovernode();

  if(covernode) {
    if(self iscoverinvalidagainstenemy(covernode)) {
      return true;
    }
  }

  return false;
}

function function_9116eb052e7d35a9(asmname, statename, params) {
  self.var_e67935bc245fa39a = gettime();
  self.armorplateinstance = undefined;
}

function private isrighthand(note) {
  res = 1;
  hand = getsubstr(note, 7);

  if(hand == "left") {
    res = 0;
  }

  return res;
}

function private notehandler_armorplate(note, statename) {
  self endon(#"death");
  self endon(statename + "_finished");
  scriptablepart = "armor_plate";

  if(isstartstr(note, "attach")) {
    if(isrighthand(note)) {
      self setscriptablepartstate(scriptablepart, "active_right");
    } else {
      self setscriptablepartstate(scriptablepart, "active_left");
    }

    return;
  }

  if(isstartstr(note, "detach")) {
    self setscriptablepartstate(scriptablepart, "default");
  }
}

function armorplatenotehandler(note, params) {
  scriptablepart = "armor_plate";

  if(self isscriptable() && self getscriptablehaspart(scriptablepart)) {
    statename = self asmgetcurrentstate(self.asmname);
    notehandler_armorplate(note, statename);
  }
}