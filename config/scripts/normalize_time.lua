function normalize_timestamp(tag, timestamp, record)
  if record["ts"] ~= nil then
      local iso = os.date("!%Y-%m-%dT%H:%M:%SZ", record["ts"])
      record["@timestamp"] = iso
      record["ts"] = nil
      return 1, timestamp, record
  end

  -- Fallback for nginx style
  local raw_time = record["time"] or record["@timestamp"]

  local day, month_str, year, hour, min, sec = string.match(raw_time or "", "(%d+)/(%a+)/(%d+):(%d+):(%d+):(%d+)")
  local months = {
      Jan = "01", Feb = "02", Mar = "03", Apr = "04", May = "05", Jun = "06",
      Jul = "07", Aug = "08", Sep = "09", Oct = "10", Nov = "11", Dec = "12"
  }

  if day and month_str and year then
      local month = months[month_str]
      if month then
          record["@timestamp"] = string.format("%s-%s-%sT%s:%s:%sZ", year, month, day, hour, min, sec)
          record["time"] = nil -- optional: remove original time field
          return 1, timestamp, record
      end
  end

  local year2, month2, day2, hour2, min2, sec2 = string.match(raw_time or "", "(%d+)/(%d+)/(%d+) (%d+):(%d+):(%d+)")
  if year2 then
      record["@timestamp"] = string.format("%s-%s-%sT%s:%s:%sZ", year2, month2, day2, hour2, min2, sec2)
      record["time"] = nil -- optional
      return 1, timestamp, record
  end

  return 1, timestamp, record
end
