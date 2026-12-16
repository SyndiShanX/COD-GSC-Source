/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67bad8bd9685e057.gsc
**********************************************/

#using script_47366beb5ba9fa22;
#using script_d74ae0b4aa21186;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\gameobjects;

#namespace capture_flag;

function createdecision() {
  return mind::function_6e220221dd563155(&evaluatescore);
}

function evaluatescore(bot) {
  domflag = undefined;

  if(isDefined(self.var_fb665fadc7596915) && bot.team != self.var_fb665fadc7596915 gameobjects::getownerteam()) {
    domflag = self.var_fb665fadc7596915;
  } else {
    self.var_fb665fadc7596915 = undefined;
    domflags = bot namespace_c11142cfacfb2826::getevent();

    if(domflags.size <= 0) {
      return 0;
    }

    domflag = function_c50d6835a29303db(domflags);
  }

  self.generatedaction = mind::createactionbase("Capture Flag", domflag, "main", "", &actionprocess, self);
  return self.constants.basescore;
}

function function_c50d6835a29303db(domflags) {
  weights = self.constants.var_e2a49e9ea25a80d0;
  weightssize = min(weights.size, domflags.size);
  weightstotal = 0;

  for(i = 0; i < weightssize; i++) {
    weightstotal += weights[i];
  }

  index = 0;
  weightsadded = 0;
  weight = randomintrange(0, weightstotal);

  while(index < weightssize) {
    weightsadded += weights[index];

    if(weight < weightsadded) {
      break;
    }

    index++;
  }

  return domflags[index];
}

function actionprocess(bot) {
  assert(isDefined(self.argument));
  domflag = self.argument;
  self.decision.var_fb665fadc7596915 = domflag;
  var_219817d2c232cb2 = 16;

  while(bot.team != domflag gameobjects::getownerteam()) {
    randompoint = function_f64bc9182083d5ce(domflag.curorigin, domflag.trigger.radius, domflag.trigger.height, var_219817d2c232cb2);
    bot bots_gametype_super_shared::setscriptgoal(randompoint, var_219817d2c232cb2);
    result = utility::waittill_any_ents_or_timeout_return(15, bot, "bad_path", bot, "long_path", bot, "goal");

    if(result == "goal") {
      wait 1;
    }
  }
}

function function_f64bc9182083d5ce(flagorigin, flagradius, flagheight, wanderradius) {
  maxdistpercent = (flagradius - wanderradius) / flagradius;
  r = randomfloatrange(0, flagradius * maxdistpercent);
  theta = randomfloat(360);
  offset = (r * cos(theta), r * sin(theta), 0);
  var_3f4643679b6da444 = (flagheight + 30) * -1;
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
  randompoint = utility::drop_to_ground(flagorigin + offset, flagheight, var_3f4643679b6da444, undefined, contents);
  return getclosestpointonnavmesh(randompoint);
}