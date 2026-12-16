/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2ca303a73fb6436d.gsc
**********************************************/

#using script_d74ae0b4aa21186;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_super_shared;

#namespace namespace_cfbf3e363210f7ae;

function createdecision() {
  return mind::function_6e220221dd563155(&evaluatescore, &createaction);
}

function evaluatescore(bot) {
  return true;
}

function createaction(bot) {
  return mind::createactionbase("Auto Run Map", undefined, "main", "", &actionprocess, self);
}

function actionprocess(bot) {
  while(true) {
    if(getdvarint(@ "hash_5749a8474f4dab7d") == 1) {
      setDvar(@ "hash_57e665aef01b95a9", 0);
      var_75fd9f2f4173bb35 = getdvarvector(@ "hash_747a3d0ee28ac5a8", (0, 0, 0));
      bot bots_gametype_super_shared::setscriptgoal(var_75fd9f2f4173bb35, 20);
      result = bot utility::waittill_any_in_array_return(["goal", "bad_path"]);

      if(result == "goal") {
        setDvar(@ "hash_57e665aef01b95a9", 1);
      } else {
        setDvar(@ "hash_57e665aef01b95a9", 2);
      }

      setDvar(@ "hash_5749a8474f4dab7d", 0);
      continue;
    }

    wait 0.5;
  }
}