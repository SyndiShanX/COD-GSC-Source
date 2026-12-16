/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5adad3b6e57811aa.gsc
**********************************************/

#using script_37d9a569491ff1e0;
#using script_54a9e44119886147;
#using script_d74ae0b4aa21186;
#using scripts\mp\bots\bots_gametype_super_shared;

#namespace namespace_95c62566abc47727;

function createdecision() {
  return mind::function_6e220221dd563155(&evaluatescore);
}

function evaluatescore(bot) {
  if(getDvar(@ "bot_notarget") == "<dev string:x24>") {
    return 0;
  }

  finalscore = 0;
  target = undefined;
  nearbyevent = bot nearby_targets::getevent(self.constants.nearbyenemydistance, 2);

  foreach(player in nearbyevent.result) {
    if(!isai(player) && getDvar(@ "bot_notarget") == "<dev string:x28>") {
      continue;
    }

    distancetoplayer = distance(bot.origin, player.origin);

    if(distancetoplayer <= 1) {
      continue;
    }

    score = 0;
    basescore = bots_gametype_super_shared::function_3649fa69baa2da26(distancetoplayer, self.constants.var_6f25ddad2801df76, self.constants.var_280ab218c5864a36);

    if(bot bots_gametype_super_shared::function_4c51ebd039307c1a(player)) {
      score = basescore + self.constants.attackermodifier;
    } else if(bot botcanseeentity(player)) {
      score = basescore;
    } else if(distancetoplayer < self.constants.var_25466031dbd60293) {
      var_418c57d56f5d60dc = bots_gametype_super_shared::function_3649fa69baa2da26(distancetoplayer, self.constants.var_642e1e5b43a46ef6, self.constants.var_7fae8b56893010b6);
      score = basescore + var_418c57d56f5d60dc;
    }

    if(score > finalscore) {
      finalscore = score;
      target = player;
    }
  }

  if(isDefined(target)) {
    self.generatedaction = combat_action::createaction(target);
  }

  return finalscore;
}