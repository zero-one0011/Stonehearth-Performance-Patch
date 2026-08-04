local Logger = require('util.logger')
local PERFORMANCE = require('performance')

local world_metrics_service = {}

function world_metrics_service:initialize()
   self.metrics_timer = 0
   Logger:info("World Metrics Service v1.0 inicializado")
end

function world_metrics_service:collect_metrics()
   if PERFORMANCE and not PERFORMANCE.ENABLE_WORLD_METRICS_LOGS then
      return
   end

   Logger:info("========== WORLD METRICS REPORT ==========")

   self:_collect_population_metrics()
   self:_collect_inventory_metrics()
   self:_collect_ai_job_metrics()

   Logger:info("==========================================")
end

function world_metrics_service:_collect_population_metrics()
   local pop_service = stonehearth.population
   if not pop_service then return end

   local total_entities = 0
   Logger:info("--- Detalhamento de População & Fações ---")

   for faction_id, pop in pairs(pop_service:get_all_populations()) do
      local citizens = pop:get_citizens()
      if citizens then
         local count = citizens:get_size()
         total_entities = total_entities + count

         local faction_name = tostring(faction_id)
         if pop.get_city_name and pop:get_city_name() ~= "" then
            faction_name = faction_name .. " (" .. pop:get_city_name() .. ")"
         end

         Logger:info(string.format("Fação '%s': %d entidades", faction_name, count))
      end
   end

   Logger:info(string.format("Total Geral de Entidades Vivas Mapeadas: %d", total_entities))
end

function world_metrics_service:_collect_inventory_metrics()
   local inventory_service = stonehearth.inventory
   if not inventory_service then return end

   local pop_service = stonehearth.population
   if not pop_service then return end

   for player_id, _ in pairs(pop_service:get_all_populations()) do
      local inventory = inventory_service:get_inventory(player_id)
      if inventory then
         local items_count = 0
         local containers_count = 0

         local item_tracker = inventory:get_item_tracker('stonehearth:basic_inventory_tracker')
         if item_tracker then
            if item_tracker.get_tracking_data then
               local tracking_data = item_tracker:get_tracking_data()
               if tracking_data and tracking_data.get_size then
                  items_count = tracking_data:get_size()
               end
            elseif item_tracker._tracking_data and item_tracker._tracking_data.get_size then
               items_count = item_tracker._tracking_data:get_size()
            end
         end

         local container_tracker = inventory:get_container_tracker()
         if container_tracker then
            if container_tracker.get_containers then
               local containers = container_tracker:get_containers()
               if containers and containers.get_size then
                  containers_count = containers:get_size()
               end
            elseif container_tracker._containers and container_tracker._containers.get_size then
               containers_count = container_tracker._containers:get_size()
            end
         end

         Logger:info(string.format("Inventário (%s) | Itens Rastreáveis: ~%d | Contêineres/Baús: %d", 
            tostring(player_id), items_count, containers_count))
      end
   end
end

function world_metrics_service:_collect_ai_job_metrics()
   local town_service = stonehearth.town
   if town_service and stonehearth.population then
      for player_id, _ in pairs(stonehearth.population:get_all_populations()) do
         local town = town_service:get_town(player_id)
         if town then
            Logger:info(string.format("IA Town (%s) | Serviços e tarefas de vila ativos", tostring(player_id)))
         end
      end
   end
end

function world_metrics_service:update(dt)
   dt = (type(dt) == "number") and dt or 0
   self.metrics_timer = self.metrics_timer + dt

   local interval = (PERFORMANCE and PERFORMANCE.WORLD_METRICS_INTERVAL) or 60
   if self.metrics_timer >= interval then
      self.metrics_timer = 0
      self:collect_metrics()
   end
end

return world_metrics_service