/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77b56b3c90870e4a.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_1f178188f191ffd8;

function private autoexec __init__system__() {
  system::register(#"hash_353ad2ffcee87e79", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CAPTURE_POINT", &function_4e61ed465dce1eb7);
}

function function_4e61ed465dce1eb7() {
  activity_common::function_944074f3079c1d4e("BR_CAPTURE_POINT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_CAPTURE_POINT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_CAPTURE_POINT", 2, &activity_ended);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_CAPTURE_POINT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "BR_CAPTURE_POINT");
}

function private activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private activity_begin() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  level endon(#"game_ended");
  activity.capturetime = 0;
  activity function_aef36b276b04bf23();
  activity.starttime = gettime();
  var_477da3259396767e = activity_instance_common::function_a45920af4495e9f(self).var_d5f28e79ca7a9bf7 ?? self;

  childthread function_ce0e2d07ff687f7d();

  namespace_9085ae059032a84f::updateprogress(0, var_477da3259396767e, 100);

  if(activity.var_332f929de1894b2b.capturesound) {
    activity.capturesound = utility::play_loopsound_in_space(activity.var_332f929de1894b2b.capturesound, activity_instance_common::function_776ee11e7acc64a5(activity));
  }

  while(true) {
    activity function_aef36b276b04bf23();
    players = activity_instance_common::function_4225efca86f0dea9(activity);
    var_68e47303e96108c2 = 0;
    activity.var_4a62b0f6788ba18e = activity.capturetime / 1000 / activity.var_332f929de1894b2b.capturetime;

    foreach(player in players) {
      player setclientomnvar("ui_securing_progress", activity.var_4a62b0f6788ba18e);
      var_68e47303e96108c2 = var_68e47303e96108c2 || player::isreallyalive(player);
    }

    var_fc150b0094fe4f92 = var_477da3259396767e namespace_9085ae059032a84f::function_837a0c8626c9b419();
    var_7553cce2fc4b1604 = namespace_9085ae059032a84f::function_d32fa66f2924c90d(var_fc150b0094fe4f92);

    if(isDefined(var_7553cce2fc4b1604)) {
      var_a40f96d515a0d5df = var_477da3259396767e namespace_9085ae059032a84f::function_9a67de09579cf0a2();
      namespace_9085ae059032a84f::updateprogress(int(activity.var_4a62b0f6788ba18e * 100), var_477da3259396767e, 100, {
        #players: var_a40f96d515a0d5df
      });
    }

    waitframe();

    if(activity.var_46c068bb614afa17 > 0) {
      activity.capturetime += activity.var_46c068bb614afa17 * level.frameduration;
    } else if(activity.var_46c068bb614afa17 == 0 && activity.var_332f929de1894b2b.var_ea76efcec2f52e5c > 0) {
      activity.capturetime -= activity.var_332f929de1894b2b.var_ea76efcec2f52e5c * level.frameduration;
    }

    if(activity.capturetime >= activity.var_332f929de1894b2b.capturetime * 1000) {
      activity.result = "succeeded";
      namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self, {
        #players: activity_instance_common::function_4225efca86f0dea9(activity)
      });
      activity_instance_common::endactivity(activity, 1);
      break;
    }

    if(activity.capturetime < 0) {
      activity.result = "decayed";
      activity_instance_common::endactivity(activity, 0);
      break;
    }

    var_616c5d85e138d415 = activity.var_332f929de1894b2b.var_93d21e3fbcd50ca8 * 1000 - gettime() - activity.starttime;

    if(var_616c5d85e138d415 < 0) {
      if(!activity.var_332f929de1894b2b.var_77fd9939c712151c || activity.var_46c068bb614afa17 == 0) {
        activity.result = "expired";
        activity_instance_common::endactivity(activity, 0);
        break;
      }
    }

    if(!var_68e47303e96108c2) {
      activity.result = "participants_died";
      activity_instance_common::endactivity(activity, 0);
      break;
    }
  }
}

function private function_aef36b276b04bf23() {
  var_13e11de746892e66 = self.var_332f929de1894b2b.captureradius * self.var_332f929de1894b2b.captureradius;
  var_fd3831dced9696b6 = activity_instance_common::function_776ee11e7acc64a5(self);
  var_d2c434c9e44edf6d = squared(self.var_332f929de1894b2b.captureradius * 2);
  var_af2efbc13d736e22 = 0;
  var_be30cdd048eb4d5d = [];

  foreach(player in activity_instance_common::function_4225efca86f0dea9(self)) {
    var_a72d50521669fc39 = distance2dsquared(player.origin, var_fd3831dced9696b6);
    var_d0bafdea5ab9dc78 = 1;
    var_d0bafdea5ab9dc78 &= var_a72d50521669fc39 < var_13e11de746892e66;
    var_d0bafdea5ab9dc78 &= self.var_332f929de1894b2b.captureheight == 0 || abs(player.origin[2] - var_fd3831dced9696b6[2]) <= self.var_332f929de1894b2b.captureheight;
    var_d0bafdea5ab9dc78 &= !player::isinlaststand(player) || self.var_332f929de1894b2b.var_ee2ff84181cb78d4;
    var_d0bafdea5ab9dc78 &= player::isreallyalive(player);

    if(var_d0bafdea5ab9dc78) {
      var_be30cdd048eb4d5d[var_be30cdd048eb4d5d.size] = player;
      var_af2efbc13d736e22++;
    }

    var_7d0c2af40c799a2b = player getclientomnvar("ui_securing");
    var_71feba3241243cd7 = var_7d0c2af40c799a2b == 46;
    var_71feba3241243cd7 |= var_7d0c2af40c799a2b == 47;
    var_9e75fd75ab7b99ba = var_d0bafdea5ab9dc78 || self.var_332f929de1894b2b.var_ea76efcec2f52e5c > 0 && var_71feba3241243cd7 && var_a72d50521669fc39 < var_d2c434c9e44edf6d;

    if(var_9e75fd75ab7b99ba) {
      var_ba2da5fb97c99f0b = undefined;

      switch (activity_instance_common::function_a45920af4495e9f(self).var_f05781a0c58e1aaf ?? "") {
        case #"hash_ad6cd9fa15067b56":
          var_ba2da5fb97c99f0b = 46;
          break;
        case #"hash_a017438730c08880":
          var_ba2da5fb97c99f0b = 47;
          break;
        default:
          assertmsg("<dev string:x24>");
          break;
      }

      player setclientomnvar("ui_securing", var_ba2da5fb97c99f0b);
    } else {
      player setclientomnvar("ui_securing", 0);
    }

    additionaldata = activity_instance_common::function_a45920af4495e9f(self);

    if(additionaldata.var_f05781a0c58e1aaf == "BONGO_REDEPLOY_STATION") {
      if(var_d0bafdea5ab9dc78) {
        player br_public::updatebrscoreboardstat("isInRedeployZone", 1);
        continue;
      }

      player br_public::updatebrscoreboardstat("isInRedeployZone", 0);
    }
  }

  foreach(player in additionaldata.var_d5f28e79ca7a9bf7.playerparticipants) {
    player setclientomnvar("ui_securing_players", var_af2efbc13d736e22);
  }

  if(var_af2efbc13d736e22 > 0) {
    entities = getentarrayinradius(undefined, undefined, var_fd3831dced9696b6, self.var_332f929de1894b2b.captureradius, 1);

    if(entities) {
      foreach(ent in entities) {
        if(self.var_332f929de1894b2b.captureheight == 0 || abs(ent.origin[2] - var_fd3831dced9696b6[2]) <= self.var_332f929de1894b2b.captureheight) {
          if(ent.var_57b273c971318b8f && ent.team == self.player.team) {
            var_af2efbc13d736e22++;
          }
        }
      }
    }
  }

  self.var_21196410eda12485 = var_be30cdd048eb4d5d;
  self.var_46c068bb614afa17 = var_af2efbc13d736e22;
}

function private activity_ended(success) {
  participatingplayers = activity_instance_common::function_4225efca86f0dea9(self);
  additionaldata = activity_instance_common::function_a45920af4495e9f(self);
  namespace_9085ae059032a84f::updatetimer(0, additionaldata.var_d5f28e79ca7a9bf7 ?? self);

  foreach(player in participatingplayers) {
    player setclientomnvar("ui_securing", 0);

    if(additionaldata.var_f05781a0c58e1aaf == "BONGO_REDEPLOY_STATION") {
      player br_public::updatebrscoreboardstat("isInRedeployZone", 0);
    }
  }

  if(self.capturesound) {
    self.capturesound stoploopsound(self.var_332f929de1894b2b.capturesound);
  }
}

function private player_joined_activity(var_8fb6571535ac1544) {
  function_aef36b276b04bf23();
  additionaldata = activity_instance_common::function_a45920af4495e9f(self);

  if(additionaldata.var_f05781a0c58e1aaf != "BONGO_REDEPLOY_STATION" && additionaldata.var_f05781a0c58e1aaf != "BONGO_RELAY_ANTENNA") {
    return;
  }

  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_63a0465c6e14c930(self, player);
  }
}

function private player_left_activity(var_8fb6571535ac1544) {
  function_aef36b276b04bf23();
  additionaldata = activity_instance_common::function_a45920af4495e9f(self);

  if(additionaldata.var_f05781a0c58e1aaf != "BONGO_REDEPLOY_STATION" && additionaldata.var_f05781a0c58e1aaf != "BONGO_RELAY_ANTENNA") {
    return;
  }

  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_d9845418c8b51cff(self, player);
  }
}

function private function_ce0e2d07ff687f7d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  origin = activity_instance_common::function_776ee11e7acc64a5(self);

  while(true) {
    print3d(origin + (0, 0, 128), self.var_46c068bb614afa17 + "<dev string:x49>", (0, 0.75, 0), 1, 1);
    print3d(origin + (0, 0, 64), self.var_332f929de1894b2b.var_93d21e3fbcd50ca8 - (gettime() - self.starttime) / 1000 + "<dev string:x5c>", (0, 0.75, 0), 1, 1);
    sphere(origin, self.var_332f929de1894b2b.captureradius, (0, 0.75, 0));
    waitframe();
  }
}

# /