# @name    EnergyDashboard
# @desc    TC002 energy dashboard with locally animated power flows
# @version 1.7
# @display 52x16
# @config  topic text "MQTT data topic" default="ha_blueprints/tc002/energy_dashboard" help="Must match the Home Assistant blueprint"

import json

class EnergyDashboard
  var topic
  var has_data, last_data_ms
  var solar_watts, grid_watts, battery_soc, battery_power, sun_elevation
  var no_storage, solar_low, solar_high, grid_tolerance, battery_tolerance
  var solar_text, grid_text, battery_text, home_text
  var solar_color, grid_color, battery_color, home_color, battery_flow_color
  var battery_fill_count, home_error_logged
  var house_color, house_outline, window_base_color, door_color
  var door_handle_color, pole_color, grass_color
  var fill_cells

  def init()
    self.topic = store.get("topic")
    self.has_data = false
    self.last_data_ms = 0
    self.solar_watts = nil
    self.grid_watts = nil
    self.battery_soc = nil
    self.battery_power = nil
    self.sun_elevation = nil
    self.no_storage = false
    self.solar_low = 1000
    self.solar_high = 10000
    self.grid_tolerance = 20
    self.battery_tolerance = 5
    self.solar_text = "--"
    self.grid_text = "--"
    self.battery_text = "--"
    self.home_text = "--"
    self.solar_color = 0x718096
    self.grid_color = 0x718096
    self.battery_color = 0x718096
    self.home_color = 0xE9E3D0
    self.battery_flow_color = 0x718096
    self.battery_fill_count = 0
    self.home_error_logged = false
    self.house_color = 0x5A5D5F
    self.house_outline = 0x65686A
    self.window_base_color = 0x17181A
    self.door_color = 0xA68A63
    self.door_handle_color = 0xF0D8A5
    self.pole_color = 0x465159
    self.grass_color = 0x222D25
    self.fill_cells = [
      [1, 14], [2, 14], [3, 14], [4, 14],
      [1, 13], [2, 13], [3, 13], [4, 13],
      [1, 12], [2, 12], [3, 12], [4, 12],
      [1, 11], [2, 11], [3, 11], [4, 11]
    ]
  end

  def setup()
    if self.topic == nil || self.topic == ""
      log("EnergyDashboard: MQTT data topic is empty")
      return
    end
    mqtt.subscribe(self.topic, / topic, payload -> self.on_data(payload))
  end

  def format_power(value)
    if value == nil return "--" end
    var watts = value
    if watts < 0 watts = -watts end
    if watts < 999.5
      var rounded = round(watts)
      if watts > 0 && rounded == 0 rounded = 1 end
      return str(rounded) + "W"
    elif watts < 9950
      return format("%.1fkW", watts / 1000.0)
    end
    return str(round(watts / 1000.0)) + "kW"
  end

  def on_data(payload)
    var data = json.load(payload)
    if !isinstance(data, map)
      log("EnergyDashboard: expected a JSON object on the MQTT data topic")
      return
    end

    self.solar_watts = num(data.find("solar"))
    self.grid_watts = num(data.find("grid"))
    self.battery_soc = num(data.find("battery_soc"))
    self.battery_power = num(data.find("battery_power"))
    self.sun_elevation = num(data.find("sun_elevation"))
    self.no_storage = data.find("no_storage") == true
    self.solar_low = num(data.find("solar_low"), 1000)
    self.solar_high = num(data.find("solar_high"), 10000)
    self.grid_tolerance = num(data.find("grid_tolerance"), 20)
    self.battery_tolerance = num(data.find("battery_tolerance"), 5)
    self.has_data = true
    self.last_data_ms = now_ms()

    if self.solar_watts != nil && self.solar_watts < 0
      self.solar_watts = -self.solar_watts
    end
    self.solar_text = self.format_power(self.solar_watts)
    self.grid_text = self.format_power(self.grid_watts)

    if self.battery_soc != nil
      self.battery_soc = clamp(round(self.battery_soc), 0, 100)
      self.battery_text = str(self.battery_soc) + "%"
      self.battery_fill_count = round(self.battery_soc * 16 / 100.0)
      if self.battery_soc < 25
        self.battery_color = 0xFB7185
      elif self.battery_soc < 60
        self.battery_color = 0xF6C85F
      else
        self.battery_color = 0x43E6B5
      end
    else
      self.battery_text = "--"
      self.battery_fill_count = 0
      self.battery_color = 0x718096
    end

    if self.solar_watts == nil
      self.solar_color = 0x718096
    elif self.solar_watts == 0
      self.solar_color = 0xB49B68
    elif self.solar_watts >= max(self.solar_high, self.solar_low)
      self.solar_color = 0xF6D365
    elif self.solar_watts >= min(self.solar_high, self.solar_low)
      self.solar_color = 0xFFB45F
    else
      self.solar_color = 0xFF9253
    end

    if self.grid_watts == nil
      self.grid_color = 0x718096
    elif self.grid_watts > self.grid_tolerance
      self.grid_color = 0xFF6B6B
    elif self.grid_watts < -self.grid_tolerance
      self.grid_color = 0x4ADE80
    else
      self.grid_color = 0x94A3B8
    end

    self.battery_flow_color = 0x718096
    if self.battery_power != nil && self.battery_power > self.battery_tolerance
      self.battery_flow_color = 0x43E6B5
    elif self.battery_power != nil && self.battery_power < -self.battery_tolerance
      self.battery_flow_color = 0xF6C85F
    end

    self.update_scene_colors()

    var home_valid = self.solar_watts != nil && self.grid_watts != nil
    if !self.no_storage
      home_valid = home_valid && self.battery_power != nil
    end
    if home_valid
      var home_watts = self.solar_watts + self.grid_watts
      if !self.no_storage home_watts -= self.battery_power end
      if home_watts < 0
        self.home_text = "ERR"
        self.home_color = 0xFF6B6B
        if !self.home_error_logged
          log("EnergyDashboard: calculated house consumption is negative; check sensor signs and timing")
          self.home_error_logged = true
        end
      else
        self.home_text = self.format_power(home_watts)
        self.home_color = 0xE9E3D0
        self.home_error_logged = false
      end
    else
      if !self.no_storage && self.battery_power == nil
        self.home_text = "BAT?"
        self.home_color = 0xF6C85F
      else
        self.home_text = "--"
        self.home_color = 0x718096
      end
      self.home_error_logged = false
    end
  end

  def update_scene_colors()
    if self.sun_elevation == nil
      self.house_color = 0xA0A2A2
      self.house_outline = 0xA9ABAB
      self.window_base_color = 0x40392E
      self.door_color = 0x40392E
      self.door_handle_color = 0x544B3C
      self.pole_color = 0x68736F
      self.grass_color = 0x334536
    elif self.sun_elevation >= 5
      self.house_color = 0xD6DBDC
      self.house_outline = 0xEEF0EF
      self.window_base_color = 0x40392E
      self.door_color = 0x40392E
      self.door_handle_color = 0x544B3C
      self.pole_color = 0x78877E
      self.grass_color = 0x355D42
    elif self.sun_elevation >= -6
      self.house_color = 0xA0A2A2
      self.house_outline = 0xA9ABAB
      self.window_base_color = 0x40392E
      self.door_color = 0x40392E
      self.door_handle_color = 0x544B3C
      self.pole_color = 0x68736F
      self.grass_color = 0x334536
    else
      self.house_color = 0x5A5D5F
      self.house_outline = 0x65686A
      self.window_base_color = 0x17181A
      self.door_color = 0xA68A63
      self.door_handle_color = 0xF0D8A5
      self.pole_color = 0x465159
      self.grass_color = 0x222D25
    end
  end

  def draw_sun()
    rect_fill(0, 0, 5, 1, self.solar_color)
    rect_fill(0, 1, 4, 1, self.solar_color)
    rect_fill(0, 2, 4, 1, self.solar_color)
    rect_fill(0, 3, 3, 1, self.solar_color)
    rect_fill(0, 4, 1, 1, self.solar_color)
  end

  def draw_moon()
    var color = 0xB9C9DE
    rect_fill(2, 0, 3, 1, color)
    rect_fill(1, 1, 2, 1, color)
    rect_fill(0, 2, 2, 3, color)
    rect_fill(1, 5, 2, 1, color)
    rect_fill(2, 6, 3, 1, color)
  end

  def draw_battery()
    if self.no_storage return end
    rect(0, 10, 6, 6, self.battery_color)
    rect_fill(2, 9, 2, 1, self.battery_color)
    rect_fill(1, 11, 4, 4, 0x182536)
    var i = 0
    for cell : self.fill_cells
      if i < self.battery_fill_count
        pixel(cell[0], cell[1], self.battery_color)
      end
      i += 1
    end
  end

  def draw_house()
    line(23, 6, 27, 2, self.house_outline)
    line(28, 2, 32, 6, self.house_outline)
    rect_fill(24, 6, 8, 9, self.house_color)
    rect(24, 6, 8, 9, self.house_outline)
    line(26, 3, 24, 5, 0x252E39)
    line(28, 3, 26, 5, 0x252E39)
    line(26, 3, 28, 3, 0x3A4653)
    line(25, 4, 27, 4, 0x3A4653)
    line(24, 5, 26, 5, 0x3A4653)
    rect_fill(25, 8, 2, 2, self.window_base_color)
    rect_fill(29, 8, 2, 2, self.window_base_color)
    rect_fill(27, 11, 2, 4, self.door_color)
    pixel(28, 13, self.door_handle_color)
    pixel(19, 15, self.grass_color)
    pixel(20, 15, self.grass_color)
    pixel(21, 15, self.grass_color)
    pixel(22, 15, self.grass_color)
    pixel(33, 15, self.grass_color)
    pixel(34, 15, self.grass_color)
    pixel(35, 15, self.grass_color)
    pixel(36, 15, self.grass_color)
    pixel(37, 15, self.grass_color)
    line(23, 15, 32, 15, self.grass_color)
    line(33, 14, 50, 14, 0x24303A)
    line(51, 0, 51, 15, self.pole_color)
    line(49, 6, 51, 6, self.pole_color)
    line(49, 15, 51, 15, self.pole_color)
  end

  def draw_windows()
    if self.sun_elevation == nil || self.sun_elevation >= -6 return end
    var phase = (now_ms() / 10000) % 4
    if phase == 0 || phase == 2
      rect_fill(25, 8, 2, 2, 0xF6D58A)
    end
    if phase == 1 || phase == 2
      rect_fill(29, 8, 2, 2, 0xF6D58A)
    end
    if phase == 3
      pixel(28, 13, 0x403528)
    end
  end

  def draw_flow_pixel(x, y, color, line_start, line_end)
    if x >= line_start && x <= line_end
      pixel(x, y, color)
    end
  end

  def draw_particle(x, y, direction, head, middle, tail, line_start, line_end)
    self.draw_flow_pixel(x, y, head, line_start, line_end)
    self.draw_flow_pixel(x - (3 * direction), y, middle, line_start, line_end)
    self.draw_flow_pixel(x - (6 * direction), y, tail, line_start, line_end)
  end

  def draw_flows()
    line(6, 14, 22, 14, 0x143A37)
    line(33, 14, 50, 14, 0x24303A)
    var frame = now_ms() / 150

    if self.grid_watts != nil && self.grid_watts > self.grid_tolerance
      for offset : [0, 9]
        var pos = (frame + offset) % 18
        self.draw_particle(50 - pos, 14, -1, 0xFF6B6B, 0xA94450, 0x683640, 33, 50)
      end
    elif self.grid_watts != nil && self.grid_watts < -self.grid_tolerance
      for offset : [0, 9]
        var pos = (frame + offset) % 18
        self.draw_particle(33 + pos, 14, 1, 0x4ADE80, 0x2B8A52, 0x1C5738, 33, 50)
      end
    end

    if !self.no_storage && self.battery_power != nil && self.battery_power > self.battery_tolerance
      for offset : [0, 8]
        var pos = (frame + offset) % 17
        self.draw_particle(22 - pos, 14, -1, 0x43E6B5, 0x2D9B7C, 0x1E6554, 6, 22)
      end
    elif !self.no_storage && self.battery_power != nil && self.battery_power < -self.battery_tolerance
      for offset : [0, 8]
        var pos = (frame + offset) % 17
        self.draw_particle(6 + pos, 14, 1, 0xF6C85F, 0xAE8D43, 0x68562F, 6, 22)
      end
    end

    if self.solar_watts != nil && self.solar_watts > 0
      var panel = (now_ms() / 600) % 4
      if panel == 0 pixel(26, 3, self.solar_color)
      elif panel == 1 pixel(25, 4, self.solar_color)
      elif panel == 2 pixel(27, 4, self.solar_color)
      else pixel(24, 5, self.solar_color)
      end
    end
  end

  def draw_values()
    font("small")
    var pv_text = self.solar_watts == nil ? "PV?" : self.solar_text
    var pv_color = self.solar_watts == nil ? 0xF6C85F : self.solar_color
    var grid_text = self.grid_watts == nil ? "NETZ?" : self.grid_text
    var grid_color = self.grid_watts == nil ? 0xF6C85F : self.grid_color
    var battery_text = self.battery_soc == nil ? "AKKU?" : self.battery_text
    var battery_text_color = self.battery_soc == nil ? 0xF6C85F : self.battery_color
    var home_color = self.home_text == "BAT?" ? 0xF6C85F : self.home_color
    text(7, 5, pv_text, pv_color)
    var home_x = 50 - text_ink_width(self.home_text)
    if home_x < 33 home_x = 33 end
    text(home_x, 5, self.home_text, home_color)
    if !self.no_storage
      text(7, 13, battery_text, battery_text_color)
    end
    var grid_x = 50 - text_ink_width(grid_text)
    if grid_x < 33 grid_x = 33 end
    text(grid_x, 13, grid_text, grid_color)
  end

  def draw_missing_data()
    clear()
    font("small")
    var title = "HA DATEN"
    var message = "FEHLEN"
    var color = 0xF6C85F
    text((width() - text_ink_width(title)) / 2, 5, title, color)
    text((width() - text_ink_width(message)) / 2, 13, message, color)
  end

  def draw()
    var fresh = self.has_data && now_ms() - self.last_data_ms < 180000
    if !fresh
      self.draw_missing_data()
      return
    end
    clear()
    if self.sun_elevation == nil
      font("small")
      text(2, 5, "?", 0xF6C85F)
    elif self.sun_elevation < -6
      self.draw_moon()
    else
      self.draw_sun()
    end
    self.draw_house()
    self.draw_battery()
    self.draw_flows()
    self.draw_windows()
    self.draw_values()
  end
end

return EnergyDashboard()
