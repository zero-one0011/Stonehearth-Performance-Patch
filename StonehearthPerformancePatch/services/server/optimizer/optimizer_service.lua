local Logger = require('util.logger')
local inventory_patch = require('services.server.optimizer.inventory_patch')
local ai_patch = require('services.server.optimizer.ai_patch')

local optimizer_service = {}

---------------------------------------------------------
-- Initialization
---------------------------------------------------------

function optimizer_service:initialize()
   Logger:info("Optimizer Service v0.4 inicializado")
   self.optimizations = {}

   self:_apply_patches()
end

---------------------------------------------------------
-- Internal Patch Loader
---------------------------------------------------------

function optimizer_service:_apply_patches()
   if inventory_patch and inventory_patch.apply then
      inventory_patch:apply()
   end

   if ai_patch and ai_patch.apply then
      ai_patch:apply()
   end
end

---------------------------------------------------------
-- Register Optimization
---------------------------------------------------------

function optimizer_service:register(name)
   table.insert(self.optimizations, name)
   Logger:info("Otimizador registado: " .. tostring(name))
end

---------------------------------------------------------
-- List Registered Optimizations
---------------------------------------------------------

function optimizer_service:list()
   Logger:info("========== SHPP OPTIMIZERS ==========")
   for _, opt in ipairs(self.optimizations) do
      Logger:info(" -> " .. opt)
   end
   Logger:info("=====================================")
end

return optimizer_service