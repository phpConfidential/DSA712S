import ballerina/grpc;
import ballerina/io;

CarRentalClient carClient = check new("http://localhost:9090");


AddCarRequest addReq = {
    car: {
        plate: "NA 101 W",
        make: "Toyota",
        model: "Corolla",
        year: 2023,
        dailyPrice: 58.0,
        mileage: 10000,
        status: "AVAILABLE"
    }
};

AddCarResponse addRes = check carClient->add_car(addReq);
io:println("Add Car Response: ", addRes.message);

UpdateCarRequest updateReq = {
    plate: "NA 101 W",
    dailyPrice: 58.0,
    status: "AVAILABLE"
};

UpdateCarResponse updateRes = check carClient->update_car(updateReq);
io:println("Update Car Response: ", updateRes.message);


stream<Car, error> carsStream = check carClient->list_available_cars({});
io:println("\nAvailable Cars:");
error? e = from var car in carsStream
             do io:println(car);

SearchCarRequest searchReq = { plate: "NA 101 W" };
SearchCarResponse searchRes = check carClient->search_car(searchReq);
io:println("\nSearch Car Response: ", searchRes.message);
