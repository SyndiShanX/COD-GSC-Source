/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73509e4ca816f793.gsc
**********************************************/

#using script_38b3a2dd00d469d7;
#using scripts\common\callbacks;
#using scripts\mp\gamescore;

#namespace namespace_91ed183d78607bac;

function register() {
  namespace_65703d98c062a7d0::function_773a5696d51dd0f1(#"streakPoints", {
    #description: undefined, #title: undefined, #var_a0b28827c4a84871: 500, #var_d510f1926ab220cf: 1, #defaulttimelimit: level.var_4e147a96a4a5740d.var_924db0d59654bc47 ?? 120, #var_a689daceff70fb12: 25, #callbacks: {
      #onspawn: &onspawn, #ondisconnect: &ondisconnect, #end: &end, #begin: &begin
    }
  });
}

function begin(task) {
  level callback::add(#"hash_fa7263897b3164e", &scoreeventcallback);

  foreach(player in level.players) {
    player function_b3348dc4576c0b31();
  }
}

function end(task) {
  level callback::remove(#"hash_fa7263897b3164e", &scoreeventcallback);
}

function onspawn(spawndata) {
  function_b3348dc4576c0b31();
}

function ondisconnect(var_c7eaf33350cac458) {
  self.var_1782c70df17dc221 = undefined;
  self.var_2bdf28a7c911141d = undefined;
}

function private function_b3348dc4576c0b31() {
  self.var_1782c70df17dc221 = gamescore::getplayerscore(self);
  self.var_2bdf28a7c911141d = 0;
}

function scoreeventcallback(params) {
  task = level.var_1304fc1c8fb51e7b.active;

  if(task.var_3c364bd0237b3818 != #"streakPoints") {
    return;
  }

  if(!self.team) {
    return;
  }

  streakpoints = gamescore::getplayerscore(self) - (self.var_1782c70df17dc221 ?? gamescore::getplayerscore(self));
  var_35984ea168f26cc6 = self.var_2bdf28a7c911141d + function_59c1da9efe149288(task);

  if(streakpoints >= var_35984ea168f26cc6) {
    self.var_2bdf28a7c911141d = streakpoints;
    namespace_65703d98c062a7d0::function_3e454447aae37e67(self.team, 1);
  }
}

function private function_59c1da9efe149288(task) {
  var_fee1e811e3723edd = int(task.var_35984ea168f26cc6 ?? 500);

  if(var_fee1e811e3723edd <= 0) {
    return 1;
  }

  return var_fee1e811e3723edd;
}