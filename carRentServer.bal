import ballerina/grpc;
import ballerina/io;


service / on new grpc:Listener(9090) {

    
    remote function add_car(AddCarRequest req) returns AddCarResponse {
        if cars.hasKey(req.car.plate) {
            return { plate: req.car.plate, message: "Car already exists" };
        }
        cars[req.car.plate] = req.car;
        return { plate: req.car.plate, message: "Car added successfully" };
    }


    remote function list_available_cars(Empty req) returns stream<Car, error> {
        stream<Car, error> carStream = from var entry in cars
            where entry.value.status == "AVAILABLE"
            select entry.value;
        return carStream;
    }


    remote function search_car(SearchCarRequest req) returns SearchCarResponse {
        if cars.hasKey(req.plate) {
            Car car = cars[req.plate];
            boolean available = car.status == "AVAILABLE";
            return { car: car, available: available, message: available ? "Car available" : "Car not available" };
        }
        return { car: {}, available: false, message: "Car not found" };
    }
}
