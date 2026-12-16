/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49d5fcbd3b667277.gsc
**********************************************/

#using script_38b3a2dd00d469d7;

#namespace namespace_6e83184658f2320c;

function register() {
  namespace_65703d98c062a7d0::function_773a5696d51dd0f1(#"hold", {
    #description: undefined, #title: undefined, #var_d510f1926ab220cf: 1, #defaulttimelimit: level.var_4e147a96a4a5740d.var_924db0d59654bc47 ?? 120, #var_a689daceff70fb12: 30, #callbacks: {
      #begin: &begin
    }
  });
}

function begin(task) {
  level thread function_ddcf362c880fce4a(task);
}

function private function_ddcf362c880fce4a(task) {
  level endon(#"game_ended");
  level endon(#"hash_974fecacc94e1b75");

  while(true) {
    wait 1;
    var_27836a09f9688985 = function_16a2c8d3b8e157d5();

    if(var_27836a09f9688985) {
      namespace_65703d98c062a7d0::function_3e454447aae37e67(var_27836a09f9688985, 1);
    }
  }
}

function private function_16a2c8d3b8e157d5() {
  best = undefined;
  var_5c1a63a334ac25c7 = -1;
  TIE = 0;

  foreach(team in level.teamnamelist) {
    count = 0;

    foreach(player in level.players) {
      if(player.team == team && isalive(player)) {
        count++;
      }
    }

    if(count > var_5c1a63a334ac25c7) {
      var_5c1a63a334ac25c7 = count;
      best = team;
      TIE = 0;
      continue;
    }

    if(count == var_5c1a63a334ac25c7) {
      TIE = 1;
    }
  }

  if(TIE || var_5c1a63a334ac25c7 <= 0) {
    return;
  }

  return best;
}