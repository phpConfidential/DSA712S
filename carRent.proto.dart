syntax = "proto3";

package carrental;

message Car {
  string plate = 1;
  string make = 2;
  string model = 3;
  int32 year = 4;
  double dailyPrice = 5;
  int32 mileage = 6;
  string status = 7;
}


message AddCarRequest {
  Car car = 1;
}

message AddCarResponse {
  string plate = 1;
  string message = 2;
}

message UpdateCarRequest {
  string plate = 1;
  double dailyPrice = 2;
  string status = 3;
}

message UpdateCarResponse {
  string plate = 1;
  string message = 2;
}

message SearchCarRequest {
  string plate = 1;
}

message SearchCarResponse {
  Car car = 1;
  bool available = 2;
  string message = 3;
}

message Empty {}


service CarRental {
  rpc add_car(AddCarRequest) returns (AddCarResponse);
  rpc update_car(UpdateCarRequest) returns (UpdateCarResponse);
  rpc list_available_cars(Empty) returns (stream Car);
  rpc search_car(SearchCarRequest) returns (SearchCarResponse);
}
