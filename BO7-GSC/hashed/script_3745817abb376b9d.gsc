/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3745817abb376b9d.gsc
**********************************************/

#using script_7845ba34dcf9b77b;
#using script_d74ae0b4aa21186;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\utility\game_utility;

#namespace control_fob;

function createdecision() {
  return mind::function_6e220221dd563155(&evaluatescore);
}

function evaluatescore(bot) {
  finalscore = 0;
  target = undefined;
  fobs = bot interactable_fobs::getevent();

  foreach(fob in fobs) {
    var_65a5e9d49e561440 = fob.trigger.gameobject;
    distancetobot = distance(var_65a5e9d49e561440.origin, bot.origin);
    basescore = bots_gametype_super_shared::function_3649fa69baa2da26(distancetobot, self.constants.var_6f25ddad2801df76, self.constants.var_280ab218c5864a36);
    captureprogress = var_65a5e9d49e561440 gameobjects::getcaptureprogress();

    if(bot.team != var_65a5e9d49e561440 gameobjects::getownerteam()) {
      progressmultiplier = bots_gametype_super_shared::function_3649fa69baa2da26(captureprogress, self.constants.var_e504818f3c756bf6, self.constants.var_c3da6e739fb0d14b);
    } else {
      progressmultiplier = bots_gametype_super_shared::function_3649fa69baa2da26(captureprogress, self.constants.var_e504818f3c756bf6, self.constants.var_67f78eb887ac9fdf);
    }

    score = basescore * progressmultiplier;
    score += mind::function_5af570cf416d892e(fob.name);

    if(score > finalscore) {
      finalscore = score;
      target = fob.name;
    }
  }

  if(isDefined(target)) {
    self.generatedaction = mind::createactionbase("control_fob", target, "main", target, &actionprocess, self, undefined, self.constants.var_f35b00c7ad6a2d41, self.constants.var_4d6e31701cd8323);
  }

  return finalscore;
}

function actionprocess(bot) {
  var_985231f249339ce1 = self.argument;
  destination = utility::array_random(game_utility::getlocalestructarray(var_985231f249339ce1 + "_bot"));
  randompoint = br_circle::getrandompointincircle(destination.origin, destination.radius, undefined, undefined, 1, 1, undefined, undefined);
  bot bots_gametype_super_shared::setscriptgoal(randompoint, 32);
  result = undefined;
  timeout = gettime() + 20000;

  while(gettime() < timeout) {
    bot botpressbutton("sprint", 1);
    result = bot utility::waittill_any_in_array_or_timeout(["goal", "bad_path"], 1);

    if(result == "goal") {
      mind::function_fce0e7ad88c9e106("<dev string:x24>");

      wait randomfloatrange(1, 2.5);
      break;
    }

    if(result != "timeout") {
      return result;
    }
  }
}