local Logger = {}

---------------------------------------------------
-- Internal
---------------------------------------------------

function Logger:_write(level, message)
   radiant.log.write(
      "SHPP",
      0,
      "[" .. level .. "] " .. tostring(message)
   )
end

---------------------------------------------------
-- Levels
---------------------------------------------------

function Logger:info(message)
   self:_write("INFO", message)
end

function Logger:warning(message)
   self:_write("WARNING", message)
end

function Logger:error(message)
   self:_write("ERROR", message)
end

function Logger:debug(message)
   self:_write("DEBUG", message)
end

return Logger