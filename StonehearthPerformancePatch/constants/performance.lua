local performance = {
   -- Ativar/Desativar Logs de Relatório em Jogo
   ENABLE_PROFILER_LOGS = false,        -- Mudar para true se quiseres ver os logs no stonehearth.log
   ENABLE_WORLD_METRICS_LOGS = false,   -- Mudar para true para ver a contagem de cidadãos/itens a cada intervalo

   -- Intervalos de Relatório (em segundos)
   PROFILER_INTERVAL = 60,
   WORLD_METRICS_INTERVAL = 60,

   -- Otimizações Ativas
   ENABLE_INVENTORY_PATCH = true,
   INVENTORY_CACHE_TTL = 5.0,           -- Tempo de vida do cache do inventário em segundos

   ENABLE_AI_OPTIMIZATION = true,
   MAX_AI_SEARCH_RETRIES = 3,           -- Tentativas máximas de busca de IA por tick
}

return performance