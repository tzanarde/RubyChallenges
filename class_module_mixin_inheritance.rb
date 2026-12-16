module Engine
  def start_engine
    puts 'engine started'
  end
end

class Vehicle
  include Engine
  def drive
    puts 'driving'
  end

  def change_gear
    puts 'gear changed'
  end
end

class Car < Vehicle
  def close_door
    puts 'door closed'
  end
end

class Motorcycle < Vehicle
  def close_seat
    puts 'seat closed'
  end
end

tiagos_car = Car.new

tiagos_car.close_door
tiagos_car.start_engine
tiagos_car.drive
tiagos_car.change_gear
tiagos_car.change_gear