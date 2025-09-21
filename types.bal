// types.bal

import ballerina/uuid;
import ballerina/time;

// Asset status enumeration
public enum AssetStatus {
    ACTIVE,
    UNDER_REPAIR,
    DISPOSED
}

// A component of an asset
public type Component record {|
    string componentId = uuid:createType1AsString();
    string name;
    string description;
|};

// Request for a component
public type ComponentRequest record {|
    string name;
    string description;
|};

// A maintenance schedule for an asset
public type Schedule record {|
    string scheduleId = uuid:createType1AsString();
    string maintenanceType;
    string dueDate; // YYYY-MM-DD format
|};

// Request for a schedule
public type ScheduleRequest record {|
    string maintenanceType;
    string dueDate;
|};

// A work order for an asset
public type WorkOrder record {|
    string workOrderId = uuid:createType1AsString();
    string title;
    string status; // e.g., OPEN, IN_PROGRESS, CLOSED
    string openedDate; // YYYY-MM-DD format
    map<Task> tasks = {};
|};

// Request for a work order
public type WorkOrderRequest record {|
    string title;
    string status;
    string openedDate;
|};

// A task under a work order
public type Task record {|
    string taskId = uuid:createType1AsString();
    string description;
    string assignedTo;
|};

// Request for a task
public type TaskRequest record {|
    string description;
    string assignedTo;
|};

// Main Asset record
public type Asset record {|
    string assetTag;
    string name;
    string faculty;
    string department;
    AssetStatus status;
    string acquiredDate; // YYYY-MM-DD format
    map<Component> components = {};
    map<Schedule> schedules = {};
    map<WorkOrder> workOrders = {};
|};

// Request for an asset
public type AssetRequest record {|
    string name;
    string faculty;
    string department;
    AssetStatus status;
    string acquiredDate;
|};

public type ApiResponse record {|
    string message;
    json data?;
|};

public type ErrorResponse record {|
    string message;
    string 'error;
|};

public type Response ApiResponse|ErrorResponse;