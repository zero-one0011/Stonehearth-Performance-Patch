local Logger = require('util.logger')
local PERFORMANCE = require('performance')

local inventory_patch = {}

---------------------------------------------------------
-- State / Cache Table
---------------------------------------------------------

local _cache = {
   items = {},
   last_update = 0
}

---------------------------------------------------------
-- Apply Monkey Patch
---------------------------------------------------------

function inventory_patch:apply()
   if not PERFORMANCE.ENABLE_INVENTORY_PATCH then
      Logger:info("Inventory Patch está desativado no performance.lua")
      return
   end

   local inventory_service = stonehearth.inventory
   if not inventory_service then
      Logger:error("Não foi possível encontrar stonehearth.inventory para aplicar o patch")
      return
   end

   Logger:info("A aplicar Monkey Patch no Inventory Service...")

   -- Guardar referência da função original do jogo
   if not inventory_service._shpp_original_get_inventory then
      inventory_service._shpp_original_get_inventory = inventory_service.get_inventory

      -- Sobrecrever a função com o nosso wrapper com Cache
      inventory_service.get_inventory = function(self, player_id)
         local now = radiant.gamestate.get_game_time and radiant.gamestate.get_game_time() or os.time()
         local ttl = PERFORMANCE.INVENTORY_CACHE_TTL or 5.0

         -- Se o cache ainda for válido, reutilizar se existir
         if _cache.items[player_id] and (now - _cache.last_update < ttl) then
            return _cache.items[player_id]
         end

         -- Caso contrário, chamar a função original do Stonehearth
         local result = inventory_service._shpp_original_get_inventory(self, player_id)

         -- Atualizar o cache
         _cache.items[player_id] = result
         _cache.last_update = now

         return result
      end

      Logger:info("Monkey Patch aplicado com sucesso no Inventory Service!")
   else
      Logger:warning("Monkey Patch do inventário já tinha sido aplicado anteriormente")
   end
end

return inventory_patch