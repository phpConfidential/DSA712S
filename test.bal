import ballerina/http;
import ballerina/io;
type UserData record {
    string name;
    string password;
};

// create a record for Assets
type Asset record
{
    readonly string id;
    string name;
    string faculty;
    string dept;
    string status;
    string date;
    string[]components;
    string schedule;
};

// create a record for work orders
type WorkOrder record 
{
    readonly string id;
    string status;
    string serviceDate;
    string dueDate;
    string description;
};

// create update work order record
type UpdateWorkOrder record {
    string status;
    string id;
};

// create an empty table
table<WorkOrder> key(id) workOrderTable = table[];

// create the first table
table<Asset> key(id) assetTable = table [
    {
        id: "001", 
        name: "Dell Laptopn x3",
        faculty: "computing", 
        dept: "Software",
        status: "Active",
        date: "23/09/2023",
        components: ["DDR4 RAM", "256GB SSD"],
        schedule: "yearly"
    },
    {
        id: "002",
        name: "CISCO Router V3",
        faculty: "computing",
        dept: "Communication networks",
        status: "active",
        date: "23/09/2022",
        components: ["sfp modules", "Power play"],
        schedule: "yearly"
    },
    {
        id: "003",
        name: "Steam Engine",
        faculty: "engineering",
        dept: "oil and gas",
        status: "active",
        date: "19/10/203",
        components: ["gaskets", "washers", "springs"],
        schedule: "quaterly"
    }
];

function confirmId(string id) returns boolean
{
    // get table with given id as key
    Asset? randomTable = assetTable[id];
    if randomTable is Asset
    {
        // get key value
        string idValue = randomTable.id;

        if id == idValue
        {
            // return true if new key matches the found key
            return true;
        }
        else {
            return false;
        }
    }
    return false;
}

@http:ServiceConfig
{
    cors: {
        allowOrigins: ["http://127.0.0.1:5500"],
        allowMethods: ["POST", "GET"],
        allowHeaders: ["Content-Type"],
        allowCredentials: false
    }
}

service on new http:Listener(8080)
{
    // resource function to add all assets
    resource function post addNew(@http:Payload Asset assetDetails) returns boolean
    {
        // get id
        string id = assetDetails.id;

        // check results for existing id
        boolean results = confirmId(id);

        if results
        {
            // return false right away when the key exists
            return false;

        }
        else {
            // create new asset record
            Asset newAsset = {
                id:assetDetails.id,
                name: assetDetails.name,
                faculty: assetDetails.faculty,
                dept: assetDetails.dept,
                status: assetDetails.status,
                date: assetDetails.date,
                components: assetDetails.components,
                schedule: assetDetails.schedule
            };

            // insert in to the table
            assetTable.put(newAsset);
            return true;
        }
    }

    // resource function to view all assets
    resource function get viewAll() returns json
    {
        json allAssets = assetTable.toJson();
        io:println(allAssets);
        return allAssets;
    }

    // resource function to view assets by faculty
    resource function get facultyFilter(@http:Query string filter) returns json
    {
        // create an empty JSON array
        json[] found = [];

        // iterate over the record
        foreach Asset myAsset in assetTable
        {
            // get the faculty of the asset
            string getFaculty = myAsset.faculty;

            if getFaculty == filter
            {
                // add it to the filtered array
                found.push(myAsset.toJson());
                io:println(found);
        
            }
        }

        // return the entire array as a json string
        return found;
    }

    //
    resource function get selectById(@http:Query string id) returns json
    {
        Asset? randomTable = assetTable[id];
        json[] byId = [];

        if randomTable is Asset
        {
            if randomTable.id == id
            {
                // return the array
                return randomTable.toJson();
            }
            else {
                return byId;
            }
        }
        else {
            return byId;
        }
        
    }

    // resource function to add new work orders
    resource function post newWorkOrder(@http:Payload WorkOrder workOrderDetails) returns boolean
    {
        // get the id from the work order
        string receivedId = workOrderDetails.id;

        boolean exist = confirmId(receivedId);

        if exist
        {
            // create a record of the work order details
            WorkOrder newWorkOrder = {
                id: workOrderDetails.id,
                status: workOrderDetails.status,
                serviceDate: workOrderDetails.serviceDate,
                dueDate: workOrderDetails.dueDate,
                description: workOrderDetails.description
            };

            // add work order to the table
            workOrderTable.put(newWorkOrder);
            io:println(workOrderTable);

            return true;
        }
        return false;
    }

    // resource function to update work order
    resource function post updateWorkOrder(@http:Payload UpdateWorkOrder update) returns boolean
    {
        // check if it exists
        boolean exists = confirmId(update.id);
        if exists
        {
            // check if there are work orders
            int count = workOrderTable.length();

            if(count > 0)
            {
                // get table by asset id
                WorkOrder? myTable = workOrderTable[update.id];

                if myTable is WorkOrder
                {
                    // change the status
                    myTable.status = update.status;
                    return true;
                }
            }
            return false;
        }
        return false;
    }

    resource function get test() returns string
    {
        return "Hello this is working";
    }
}
