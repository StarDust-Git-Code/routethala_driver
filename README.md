# routethala_driver

A new Flutter project to share live location from bus driver to server.

## backend snippet from app to server (in JSON)


{
  "vehicle_id": "TN09BE5678",
  "password": "driver_password_123"
}


## backend snippet from server to app (in JSON)
## if auth sucess

{
  "status": "success",
  "message": "Authentication successful.",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "driver_info": {
    "driver_id": "driv_123xyz",
    "name": "Raja"
  }
}


## if auth failed

{
  "status": "error",
  "message": "Invalid credentials provided."
}


## Client → Server Message:
   ## The app sends a JSON object with the driver's current coordinates.


{
  "ride_id": "ride_xyz789",
  "latitude": 13.0827,
  "longitude": 80.2707,
  "timestamp": "2025-09-17T11:30:00Z"
}

##  End Ride (REST API)
When the driver presses the "End Ride" button, a final API call is made to terminate the trip.

Endpoint: POST /api/v1/driver/rides/end

Authentication: Bearer Token (Driver's JWT).

Request Body:
The app sends the unique ID of the ride to be terminated.




{
  "ride_id": "ride_xyz789"
}

## Backend Logic:

Verify that the ride_id belongs to the authenticated driver.

Update the ride's status in the database from "active" to "completed".

Stop the location tracking WebSocket session for this ride.

Perform final calculations (total distance, fare, etc.).

Trigger any necessary notifications to the passenger.

Success Response (HTTP 200 OK):

{
  "status": "success",
  "message": "Ride has been successfully completed."
}