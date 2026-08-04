local Logger = require('util.logger')
local PERFORMANCE = require('constants.performance')

local profiler_service = {}

---------------------------------------------------------
-- Initialization
---------------------------------------------------------

function profiler_service:initialize()

   self.start_time = os.time()
   self.report_timer = 0

   Logger:info("=================================")
   Logger:info("PROFILER ONLINE")
   Logger:info("Serviço de perfilamento iniciado")
   Logger:info("=================================")

end

---------------------------------------------------------
-- Update
---------------------------------------------------------

function profiler_service:update(dt)

   -- Se o Profiler estiver desativado nas constantes, não executa
   if not PERFORMANCE.ENABLE_PROFILER then
      return
   end

   -- Garantir que dt é um valor numérico válido
   dt = (type(dt) == "number") and dt or 0
   self.report_timer = self.report_timer + dt

   -- Utiliza o intervalo configurado em constants/performance.lua
   if self.report_timer >= PERFORMANCE.PROFILER_REPORT_INTERVAL then

      self.report_timer = 0

      local memory_kb = collectgarbage("count")
      local memory_mb = memory_kb / 1024

      Logger:info(
         "REPORT | Memória Lua: "
         .. string.format("%.2f MB", memory_mb)
         .. " (" .. math.floor(memory_kb) .. " KB)"
      )

   end

end

return profiler_service