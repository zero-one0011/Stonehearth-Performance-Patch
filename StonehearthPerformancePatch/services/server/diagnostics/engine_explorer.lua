local Logger = require('util.logger')

local engine_explorer = {}

function engine_explorer:run()

   Logger:info("========== ENGINE EXPLORER ==========")

   -- Checagem do Radiant
   if radiant then
      Logger:info("[OK] Engine 'radiant' identificada.")
   else
      Logger:error("[FALHA] Engine 'radiant' ausente/nil!")
   end

   -- Checagem do Stonehearth
   if stonehearth then
      Logger:info("[OK] Módulo global 'stonehearth' identificado.")
   else
      Logger:error("[FALHA] Módulo global 'stonehearth' ausente/nil!")
      return
   end

   -- Inspeção de Sub-Serviços do Stonehearth
   local services_to_check = {
      { name = "population", ref = stonehearth.population },
      { name = "calendar", ref = stonehearth.calendar },
      { name = "inventory", ref = stonehearth.inventory },
      { name = "ai", ref = stonehearth.ai },
      { name = "job", ref = stonehearth.job },
      { name = "town", ref = stonehearth.town }
   }

   for _, service in ipairs(services_to_check) do
      if service.ref then
         Logger:info("[OK] Serviço 'stonehearth." .. service.name .. "' encontrado.")
      else
         Logger:warning("[AVISO] Serviço 'stonehearth." .. service.name .. "' não encontrado ou ainda não carregado.")
      end
   end

   Logger:info("====================================")

end

return engine_explorer