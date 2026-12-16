/********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_abom\zombie_abom_crawler_deploy.gsc
********************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_2550b633082f1bd9;

function ZombieAbomShouldCrawlerDeploy(taskid, params) {
  if(self function_c607805e62ad17af() < 2000) {
    return anim.failure;
  }

  self.var_e9d572d303e71533 = function_46f9072493651dc9(self.var_e9d572d303e71533);

  if(self.var_e9d572d303e71533.size < 5) {
    return anim.success;
  }

  return anim.failure;
}

function function_75ca857f74ffa83f(taskid, params) {
  if(!self.var_ef590d4074c114) {
    return anim.failure;
  }

  if(self.var_208dd1687f1032bd && gettime() - self.var_208dd1687f1032bd < self.var_ef590d4074c114) {
    return anim.failure;
  }

  self.var_e9d572d303e71533 = function_46f9072493651dc9(self.var_e9d572d303e71533);

  if(self.var_e9d572d303e71533.size < 5) {
    return anim.success;
  }

  return anim.failure;
}

function function_3da2363383bb66b2() {
  self.var_e9d572d303e71533 = [];
  thread function_ef893f4fcdd967ca();
}

function private function_ef893f4fcdd967ca() {
  self endon(#"death");

  while(true) {
    self waittill(#"start_crawler_deploy");

    if(isDefined(self.enemy)) {
      self getenemyinfo(self.enemy);
    }

    thread function_5749898cbd01c557();
  }
}

function private function_5749898cbd01c557() {
  self endon(#"death");
  self endon(#"start_crawler_deploy");

  while(true) {
    self waittill(#"spawn_crawler");

    if(self.var_e9d572d303e71533.size < 5) {
      function_c14569f7e9b91c3a();
    }

    waitframe();
  }
}

function private function_c14569f7e9b91c3a() {
  aitypes = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.crawlersubclass);
  assert(aitypes.size > 0);
  var_86378c265bd6b3c6 = undefined;

  foreach(aitype in aitypes) {
    strlen = aitype.size;

    if(!isDefined(var_86378c265bd6b3c6) || var_86378c265bd6b3c6.size > strlen) {
      var_86378c265bd6b3c6 = aitype;
    }
  }

  var_fd1a257c13b43f01 = var_86378c265bd6b3c6;
  Crawler = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_fd1a257c13b43f01, self.origin, self.angles, self.team);

  if(isDefined(Crawler)) {
    Crawler thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn_abom_crawler", "spawn_end", undefined, undefined, "spawn_animating");
    Crawler.var_2058466b83c7a86 = self;
    params = spawnStruct();
    params.zombie = Crawler;
    Crawler callback::callback("on_abom_crawler_spawned", params);
    self.var_e9d572d303e71533[self.var_e9d572d303e71533.size] = Crawler;

    if(utility::flag("level_stealth_initialized") && isDefined(self.enemy)) {
      Crawler aieventlistenerevent("attack", self.enemy, self.enemy.origin);
    }
  }
}