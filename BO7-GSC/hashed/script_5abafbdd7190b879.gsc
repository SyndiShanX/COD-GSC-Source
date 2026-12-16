/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5abafbdd7190b879.gsc
**********************************************/

#using script_21c19cfc7139d773;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\mp\gametypes\br_analytics;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;

#namespace namespace_f6f513cf19d2a10b;

function init() {
  callback::add(#"hash_9741c7ee14b21924", &function_b45827dc259331b);
  callback::add(#"player_laststand_exit", &function_2606e45ecaaa6f6e);
  callback::add(#"hash_8a9074faaf7b732f", &onplayerrevived);
  callback::add(#"hash_d4e35c0ab858b283", &function_9e4e612e205452a0);
  callback::add(#"hash_2f4476d05c5a28e6", &function_557baf1122339fa4);
  callback::add(#"hash_1384af1e0796f01c", &function_3b3de6615e4b0caf);
  callback::add(#"hash_71d665c8900d8802", &function_7287ce7611d8022c);
}

function function_b45827dc259331b(params) {
  if(!self.gulag) {
    utility::callsharedfunc(#"gametype", #"hash_57aad19264731fb6");

    if(!level.var_4b1d806e34262a54) {
      foreach(teammate in level.teamdata[self.team]["alivePlayers"]) {
        if(!isDefined(teammate)) {
          continue;
        }

        if(teammate != self) {
          teammate thread hud_message::showsplash("br_teammate_down", undefined, self);
          teammate thread namespace_a815064a7da3b72f::function_e05ce093ad06ba05(self);
        }
      }
    }
  }
}

function function_2606e45ecaaa6f6e(params) {
  if(params.revived) {
    var_46a1b10e3dccc319 = "crouch";

    if(self.var_37064d2e7bfab77c) {
      var_46a1b10e3dccc319 = "prone";
    }

    self.var_37064d2e7bfab77c = undefined;
    var_5495dd3c0596b514 = self setstance(var_46a1b10e3dccc319);

    if(!var_5495dd3c0596b514) {
      var_e99ccb312243622c = var_46a1b10e3dccc319 == "crouch";
      var_5495dd3c0596b514 = self setstance(var_e99ccb312243622c ? "prone" : "crouch");
    }
  }
}

function onplayerrevived(params) {
  if(params.selfrevive) {
    br_analytics::branalytics_selfrevive(self);
    playsoundatpos(self.origin + (0, 0, 15), #"hash_b1baac78c9ccfb69");
  }

  if(isDefined(level.forcegivesuper) && isDefined(self.var_5ad7275235a06b0)) {
    self[[level.forcegivesuper]](self.var_5ad7275235a06b0);
    self.var_5ad7275235a06b0 = undefined;
  }

  if(!self.gulag) {
    if(!level.var_4b1d806e34262a54) {
      foreach(teammate in level.teamdata[self.team]["alivePlayers"]) {
        if(!isDefined(teammate)) {
          continue;
        }

        if(teammate != self) {
          teammate thread hud_message::showsplash("br_teammate_revived", undefined, self);
        }
      }
    }
  }
}

function function_9e4e612e205452a0(params) {
  br_analytics::branalytics_secondwind(self, params.var_27d4a3941580b2e4, params.evictim, params.meansofdeath, params.weaponname, params.laststandmeansofdeath, params.laststandweaponname, params.var_8bdbcd3d7da5ab82, params.var_52b8bcac39b24683, params.bbledout, params.var_b717015fd4296ea6);
  thread hud_message::showsplash("br_second_wind");
}

function function_557baf1122339fa4(params) {
  if(level.var_894cf9c132c87505) {
    laststand::updatesquadmemberlaststandreviveprogress(self, params.reviver ?? self, params.progress);
  }
}

function function_5eabba4f2216b5d() {
  if(!level.gameended) {
    self.deathsdoorsfx = 0;
    damage_effects::function_e8cba6f10a4635e9();
    self notify(#"deaths_door_exit");

    if(isDefined(level.gamemodebundle.var_feb4b2aad25fbaf3) && soundexists(level.gamemodebundle.var_feb4b2aad25fbaf3)) {
      self playlocalsound(level.gamemodebundle.var_feb4b2aad25fbaf3);
    }

    self stoplocalsound("mvmt_heartbeat_plr_laststand");

    if(isDefined(self.heartbeatalias)) {
      self stoplocalsound(self.heartbeatalias);
    }

    self enableplayerbreathsystem(1);
  }
}

function function_3b3de6615e4b0caf(params) {
  function_5eabba4f2216b5d();
}

function function_7287ce7611d8022c(params) {
  function_5eabba4f2216b5d();
}