import ballerina/http;
import ballerina/io;
type UserData record {
    string name;
    string password;
};

// define the asset table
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

    resource function get viewAll() returns json
    {
        json allAssets = assetTable.toJson();
        io:println(allAssets);
        return allAssets;
    }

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

    resource function get test() returns string
    {
        return "Hello this is working";
    }
}