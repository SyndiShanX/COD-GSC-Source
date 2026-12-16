/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_ghoul\zombie_ghoul_metabones.gsc
*****************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\metabone;

#namespace zombie_ghoul_metabones;

function autoexec main() {
  metabone::function_cd947f1a3391c065("zombie_ghoul", &on_metabone_destroyed);
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;

  if(self getscriptablehaspart(metabone_name)) {
    if(zombie_utils::function_bf1464d09f4e4b40()) {
      metabone::function_13685edc76d22c67(metabone_name, 1);
      metabone::function_169ab69956ed127(metabone_name, 1);
      return;
    }

    self setscriptablepartstate(metabone_name, "destroyed");
    metabone::set_metabone_state(metabone_name, "destroyed");
    asm::function_7256f5ba459c840b("metabone_destroyed_in");
    self dodamage(self.maxhealth * 0.1, self.origin, params.eattacker, params.einflictor, undefined, undefined, "none", undefined, 65536);

    if(isDefined(self.var_6915af1933c2e5df)) {
      self.var_6915af1933c2e5df = arrayremove(self.var_6915af1933c2e5df, metabone_name);

      if(self.var_6915af1933c2e5df.size == 1) {
        metabone::function_13685edc76d22c67(self.var_6915af1933c2e5df[0]);
      }
    }

    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}