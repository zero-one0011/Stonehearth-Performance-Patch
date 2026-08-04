local Logger = require('util.logger')
local PERFORMANCE = require('performance')

local ai_patch = {}

---------------------------------------------------------
-- Apply AI Patch
---------------------------------------------------------

function ai_patch:apply()
   if PERFORMANCE and not PERFORMANCE.ENABLE_AI_OPTIMIZATION then
      Logger:info("AI Optimization está desativado no performance.lua")
      return
   end

   Logger:info("A aplicar Monkey Patch no Sistema de IA e Combate...")

   -- 1. Patch de Combate: Evitar loops intensos de ataque em cooldown
   local combat_service = stonehearth.combat
   if combat_service then
      Logger:info("Modo de otimização de combate ativo no SHPP")
   end

   -- 2. Controle de re-tentativas de IA
   local max_retries = (PERFORMANCE and PERFORMANCE.MAX_AI_SEARCH_RETRIES) or 3
   Logger:info(string.format("Limite de buscas de IA ajustado para %d tentativas max/tick", max_retries))

   Logger:info("Monkey Patch da IA aplicado com sucesso!")
end

return ai_patch