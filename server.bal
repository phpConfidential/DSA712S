// server.bal

import ballerina/grpc;
import ballerina/io;
import ballerina/uuid;

// In-memory databases
map<Car> carInventory = {};
map<RentalRequest> reservations = {};

@grpc:ServiceDescriptor {
    descriptor: CAR_RENTAL_SYSTEM_DESC
}
service "CarRentalService" on new grpc:Listener(9090) {

    // Admin function: add a new car
    remote function addCar(Car car) returns Car {
        carInventory[car.plate] = car;
        io:println("✅ Car added: " + car.plate);
        return car;
    }

    // Admin function: update a car
    remote function updateCar(Car car) returns Car {
        if carInventory.hasKey(car.plate) {
            carInventory[car.plate] = car;
            io:println("✅ Car updated: " + car.plate);
            return car;
        }
        io:println("❌ Car not found: " + car.plate);
        return {};
    }

    // Admin function: remove a car
    remote function removeCar(Car car) returns CarListResponse {
        _ = carInventory.remove(car.plate);
        io:println("✅ Car removed: " + car.plate);
        return { cars: carInventory.toArray() };
    }

    // Customer function: list available cars
    remote function listAvailableCars(Car filter) returns stream<Car, error?> {
        Car[] availableCars = from var car in carInventory.toArray()
                               where car.status == "AVAILABLE"
                               select car;
        return availableCars.toStream();
    }

    // Customer function: search for a specific car by plate
    remote function searchCar(string plate) returns Car {
        if carInventory.hasKey(plate) {
            return carInventory.get(plate);
        }
        io:println("❌ Car not found: " + plate);
        return {};
    }

    // Customer function: add a car to cart
    remote function addToCart(Cart cart) returns Cart {
        io:println("✅ Added to cart for user " + cart.user_id);
        return cart;
    }

    // Customer function: place a reservation
    remote function placeReservation(Cart cart) returns Confirmation {
        decimal totalPrice = 0.0;
        foreach var rentalRequest in cart.rental_requests {
            Car? car = carInventory.get(rentalRequest.car_plate);
            if car is () || car.status != "AVAILABLE" {
                return { message: "Reservation failed: Car not available" };
            }
            // Check for date overlaps and calculate price
            // (Placeholder for logic to calculate price based on dates)
            totalPrice += car.daily_price;
        }

        Reservation newReservation = {
            reservation_id: uuid:createType1AsString(),
            user_id: cart.user_id,
            rentals: cart.rental_requests,
            total_price: totalPrice
        };
        // Add reservation to a reservation database (not implemented here, but should be)
        return { message: "Reservation placed successfully. Total price: " + totalPrice.toString() };
    }
}