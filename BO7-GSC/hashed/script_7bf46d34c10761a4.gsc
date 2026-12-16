/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7bf46d34c10761a4.gsc
**********************************************/

#using script_47366beb5ba9fa22;
#using script_d74ae0b4aa21186;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_super_shared;

#namespace capture_hardpoint;

function createdecision() {
  return mind::function_6e220221dd563155(&evaluatescore);
}

function evaluatescore(bot) {
  currenthardpoint = bot namespace_c11142cfacfb2826::getevent()[0];
  var_76959898e36638ad = currenthardpoint.numtouching[bot.team];
  var_8f181844f4dfd50c = (level.var_bb021b9622bb5bba - gettime()) / 1000;
  finalscore = self.constants.basescore;
  finalscore += bots_gametype_super_shared::function_3649fa69baa2da26(var_8f181844f4dfd50c, self.constants.var_9b7deb85eca56732, self.constants.var_8b93445f3af471a7);
  finalscore += self.constants.teammatemodifier[var_76959898e36638ad];
  finalhardpoint = currenthardpoint;

  if(finalscore < self.constants.var_6c5a34a2a051ce06) {
    finalscore = self.constants.var_6c5a34a2a051ce06;
    finalhardpoint = namespace_c11142cfacfb2826::function_e91d7f8f23d73054();
  }

  self.generatedaction = mind::createactionbase("Capture Flag", finalhardpoint, "main", finalhardpoint.objectivekey, &actionprocess, self);
  return finalscore;
}

function actionprocess(bot) {
  assert(isDefined(self.argument));
  targethardpoint = self.argument;
  var_219817d2c232cb2 = 10;
  nodes = function_6c6fc385b1f592f5(targethardpoint);

  while(true) {
    nodepoint = utility::array_random(nodes);
    bot bots_gametype_super_shared::setscriptgoal(nodepoint.origin, var_219817d2c232cb2);
    result = utility::waittill_any_ents_or_timeout_return(15, bot, "bad_path", bot, "long_path", bot, "goal");

    if(result == "goal") {
      wait 1;
    }
  }
}

function function_6c6fc385b1f592f5(targethardpoint, allowempty) {
  nodes = [];

  if(isDefined(targethardpoint.trigger)) {
    if(!isDefined(targethardpoint.nodes)) {
      nodes = getnodesintrigger(targethardpoint.trigger);
    }

    if(nodes.size <= 0 && isDefined(targethardpoint.trigger.target)) {
      target = targethardpoint.trigger.target;
      possibleents = getEntArray("script_origin", #classname);

      if(isDefined(possibleents)) {
        foreach(ent in possibleents) {
          if(ent.targetname == target) {
            nodes[nodes.size] = ent;
          }
        }
      }
    }
  }

  if(!allowempty) {
    assert(nodes.size > 0, "<dev string:x24>");
  }

  return nodes;
}