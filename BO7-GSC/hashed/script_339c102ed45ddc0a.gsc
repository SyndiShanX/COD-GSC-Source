/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_339c102ed45ddc0a.gsc
**********************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using script_7ebf3468c1644f46;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;

#namespace namespace_9154afce9aa785d8;

function function_cadac76a5d6fe53a() {
  if(self.var_40eed1312db06ecd) {
    return;
  }

  thread function_dd8799bff44cec91();
  thread function_f4dc875cc9ecefc9();
  thread function_97c8dcb5ae4826c1();
  data = vehicle::get_data(%"hash_62a07b56f29782f5");
  a_players = getplayersinradius(self.origin, data.wondervehicle.var_b778a8190d433900);

  foreach(player in a_players) {
    player thread function_191f3271a3fd4887();
  }

  self.var_40eed1312db06ecd = 1;
  self stopsounds();
  vehicle_occupancy::function_d96c2b596c63c80e();
}

function private function_191f3271a3fd4887() {
  self notify(#"hash_b4740c82868cdbf5");
  self endon(#"hash_b4740c82868cdbf5");
  level endon(#"game_ended");
  player = self;
  player endon(#"death_or_disconnect");
  player val::set("pluto_breakdown", "ignoreme");
  wait 1.5;
  player val::reset("pluto_breakdown", "ignoreme");
}

function private function_97c8dcb5ae4826c1() {
  self setscriptablepartstate("breakdown_blast_vfx", "on");
  function_85ea1ebcf7aa4529(self.origin);
}

function function_85ea1ebcf7aa4529(origin) {
  data = vehicle::get_data(%"hash_62a07b56f29782f5");
  a_ai = getaiarrayinradius(origin, data.wondervehicle.var_b778a8190d433900, zm_utility::function_bd2c15d9f0354e97());

  foreach(zom in a_ai) {
    if(!isalive(zom)) {
      continue;
    }

    if(zom.var_698cf8d8d4a8cbb9) {
      if(!zom val::get("damageshield")) {
        zom.nuked = 1;
        zom.full_gib = 1;
        zom.forceannihilate = 1;
        zom.no_powerups = 1;
        zom.var_a13bed1ac47e1b2c = 1;
        zom kill();
      }

      continue;
    }

    if(zom.aicategory != "normal") {
      if(zom.aicategory == "hvt" || zom.aicategory == "boss") {
        continue;
      }

      zom zm_cleanup_manager::function_44f5bec4abb163f1(undefined, 1);
      continue;
    }

    zom.nuked = 1;
    zom.full_gib = 1;
    zom.forceannihilate = 1;
    zom.no_powerups = 1;
    zom.var_a13bed1ac47e1b2c = 1;
    zom zm_cleanup_manager::function_dd62e2042418b7e5();
    zom kill();
  }
}

function private function_f4dc875cc9ecefc9() {
  a_players = vehicle_occupancy::get_all_occupants(self, 0);

  if(!a_players) {
    a_players = [];
  }

  foreach(player in level.players) {
    if(player getmovingplatformparent() == self && !arraycontains(a_players, player)) {
      a_players[a_players.size] = player;
    }
  }

  foreach(player in a_players) {
    player playRumbleOnEntity("heavy_1s");
    player earthquakeforplayer(0.5, 1, self.origin, 150);
  }
}

function private function_dd8799bff44cec91() {
  level endon(#"game_ended");
  self endon(#"death");
  vehicle = self;

  if(!vehicle.tedd.var_6d2e819ffaca153a) {
    vehicle.tedd.var_6d2e819ffaca153a = 0;
  }

  if(vehicle.tedd.var_6d2e819ffaca153a < 6) {
    currenttime = gettime();

    if(!vehicle.tedd.var_378646e8fe2bf8c7 || currenttime - vehicle.tedd.var_378646e8fe2bf8c7 >= utility::function_4b74c15943231980(1200)) {
      vehicle.tedd.var_378646e8fe2bf8c7 = currenttime;
      vehicle.tedd.var_6d2e819ffaca153a++;
      vehicle utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_1ada61fb670b3e69");
    }
  }
}