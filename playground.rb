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

  def change_gear(gear_number)
    set_gear(gear_number)
  end

  protected

  def set_gear(gear_number)
    puts "gear set to #{gear_number}"
  end
end

class Car < Vehicle
  def initialize
    puts 'car ready to drive!'
  end

  def close_door
    puts 'door closed'
  end
end

class Motorcycle < Vehicle
  def initialize
    puts 'motorcycle ready to drive!'
  end

  def close_seat
    puts 'seat closed'
  end
end

tiagos_car = Car.new

tiagos_car.close_door
tiagos_car.start_engine
tiagos_car.drive
tiagos_car.change_gear(1)
tiagos_car.change_gear(2)