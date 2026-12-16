/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40faca4b75c4139d.gsc
**********************************************/

#using script_16703a7a81b5d957;
#using script_16ea1b94f0f381b3;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace specialty_resolute;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_8923879b1afb77e0);
}

function function_8923879b1afb77e0(params) {
  bundle = level.perkbundles["specialty_resolute"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_resolute", &function_7317ef9e860e25fd, &function_7608fc6b3ad769f8, ["specialty_delaymine"], undefined);
  }
}

function function_7317ef9e860e25fd() {
  self.resolutespeedmod = 0;
  self.var_f0a34c974e1623a5 = 1;
  self.var_b38065f0a75f3418 = self.var_9842326056fd7207.var_6d931968481d74e4 ?? getdvarint(@ "hash_87db853764e7f565", 3000);
  self.var_4f537e9f98aea3dc = self.var_9842326056fd7207.var_4ee89a57b15ba9d ?? getdvarfloat(@ "hash_240d7605dc136330", 0.15);
  self.lastshottime = self.var_b38065f0a75f3418 * -1;
  thread function_8f76cc56e3de5388();
}

function function_7608fc6b3ad769f8() {
  self.var_b38065f0a75f3418 = undefined;
  self.var_4f537e9f98aea3dc = undefined;
  self.var_f0a34c974e1623a5 = 0;
  self notify(#"resolute_unset");
}

function function_8f76cc56e3de5388() {
  self notify(#"hash_3b838889f11d8d8");
  self endon(#"hash_3b838889f11d8d8");
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    if(self.resolutespeedmod <= 0) {
      utility::waittill_any("resolute_shot", "resolute_unset");
    }

    if(!self.var_f0a34c974e1623a5) {
      break;
    }

    speedmod = 0;
    timestamp = gettime();
    var_8327890ff4f1a28 = player::isreallyalive(self);

    if(var_8327890ff4f1a28 && self.lastshottime + self.var_b38065f0a75f3418 >= timestamp) {
      speedmod = self.var_4f537e9f98aea3dc;
    }

    if(speedmod != self.resolutespeedmod) {
      self.resolutespeedmod = speedmod;

      if(!common::function_8ff835bf23198a0("resoluteSpeedMod")) {
        common::function_ac4bf3256b2545e3("resoluteSpeedMod", speedmod);
      } else if(speedmod <= 0) {
        common::function_d85a92c557ea5a52("resoluteSpeedMod");
      }

      if(var_8327890ff4f1a28) {
        weapons::updatemovespeedscale();
      }

      if(speedmod > 0) {
        namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_resolute");
        perkfunctions::function_fd784ee883797b4b("resolute");
        wait(self.lastshottime + self.var_b38065f0a75f3418 - timestamp) / 1000;
      } else {
        perkfunctions::function_11ff2063f097a68f("resolute");
      }

      continue;
    }

    if(self.resolutespeedmod > 0) {
      wait(self.lastshottime + self.var_b38065f0a75f3418 - timestamp) / 1000;
    }
  }

  if(isDefined(self.resolutespeedmod)) {
    self.resolutespeedmod = undefined;

    if(common::function_8ff835bf23198a0("resoluteSpeedMod")) {
      common::function_d85a92c557ea5a52("resoluteSpeedMod");
    }

    perkfunctions::function_11ff2063f097a68f("resolute");

    if(player::isreallyalive(self)) {
      weapons::updatemovespeedscale();
    }
  }
}