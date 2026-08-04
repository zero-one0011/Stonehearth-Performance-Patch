local shpp = {}

local profiler = require('services.server.profiler.profiler_service')
local diagnostics = require('services.server.diagnostics.diagnostics_service')
local optimizer = require('services.server.optimizer.optimizer_service')
local world_metrics = require('services.server.diagnostics.world_metrics_service')

function shpp:_on_init()

   self.profiler = profiler
   self.diagnostics = diagnostics
   self.optimizer = optimizer
   self.world_metrics = world_metrics

   if self.profiler and self.profiler.initialize then
      self.profiler:initialize()
   end

   if self.diagnostics and self.diagnostics.initialize then
      self.diagnostics:initialize()
      if self.diagnostics.run then
         self.diagnostics:run()
      end
   end

   if self.optimizer and self.optimizer.initialize then
      self.optimizer:initialize()
      self.optimizer:register("Profiler")
      self.optimizer:register("Diagnostics")
      self.optimizer:register("WorldMetrics")
      self.optimizer:register("InventoryCachePatch")
      self.optimizer:register("AIOptimizationPatch")
      self.optimizer:list()
   end

   if self.world_metrics and self.world_metrics.initialize then
      self.world_metrics:initialize()
   end

   radiant.log.write("SHPP", 0, "=================================")
   radiant.log.write("SHPP", 0, "Stonehearth Performance Patch")
   radiant.log.write("SHPP", 0, "RELEASE VERSION v1.0.0")
   radiant.log.write("SHPP", 0, "Todas as otimizações ativas")
   radiant.log.write("SHPP", 0, "=================================")

end

function shpp:_on_update(dt)

   if self.profiler and self.profiler.update then
      self.profiler:update(dt)
   end

   if self.world_metrics and self.world_metrics.update then
      self.world_metrics:update(dt)
   end

end

radiant.events.listen(radiant, 'radiant:init', shpp, shpp._on_init)

radiant.events.listen(radiant, 'radiant:game_loop_tick', shpp, function(dt)
   shpp:_on_update(dt)
end)

return shpp