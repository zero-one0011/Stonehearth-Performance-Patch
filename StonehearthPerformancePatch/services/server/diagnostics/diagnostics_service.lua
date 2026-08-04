local Logger = require('util.logger')
local engine_explorer = require('services.server.diagnostics.engine_explorer')
local world_metrics = require('services.server.diagnostics.world_metrics_service')

local diagnostics_service = {}

---------------------------------------------------------
-- Initialization
---------------------------------------------------------

function diagnostics_service:initialize()
   self.world_metrics = world_metrics
   self.world_metrics:initialize()
   Logger:info("Diagnostics Service inicializado com World Metrics v0.2")
end

---------------------------------------------------------
-- Run Diagnostics Initial Check
---------------------------------------------------------

function diagnostics_service:run()
   Logger:info("========== DIAGNOSTICS RUN ==========")
   engine_explorer:run()
   Logger:info("=====================================")
end

---------------------------------------------------------
-- Update
---------------------------------------------------------

function diagnostics_service:update(dt)
   if self.world_metrics then
      self.world_metrics:update(dt)
   end
end

return diagnostics_service