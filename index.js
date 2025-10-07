$(document).ready(function(){

    //  create new elements when button is clicked
    $(".add-component-button").click(function(){
        
        // get parent element
        var parentElement = $(".components");

        // create the parent component
        var compParent = $("<div class='display-components'></div>");
        parentElement.append(compParent);

        // create input parent
        var inputParent = $("<div class='input-parent'></div>");

        // create input field
        var inputField = $("<input readonly type=text name='components[]' class='asset-detail'>");

        // get the value entered
        var entedValue = $("#entered-comp").val();
        console.log(entedValue)
        inputField.val(entedValue);

        inputParent.append(inputField);
        compParent.append(inputParent);

        // create remove parent
        var removeParent = $("<div class='remove-parent'></div>");
        
        compParent.append(removeParent);

        // create remove button
        var removeButton = $("<button type='button' class='remove' onclick='this.parentNode.parentNode.remove()'>Remove this</button>");
        removeParent.append(removeButton);
        parentElement.after(compParent);
    });

})

function showDepartments()
{
    //Departments and faculties object
    var deptsFaculty = {
        computing:['Cyber security', 'Sofware', 'Informatics', 'Communication Networks'],
        math:['Environmebtal Health', 'Math and Statistics'],
        engineering:['Oil and Gas', 'Mechanics']
    };

    // get the selected faculty
    var selectedFaculty = event.target.value;

    // get departments
    var depts = deptsFaculty[selectedFaculty];

    // dept select element
    var deptSelect = document.getElementById('dynamic-departments');

    function generateDepartments()
    {
        // create an empty option element
        var emptyOption = document.createElement('option');
        emptyOption.setAttribute('value', '');

        // add the empty option element to department select
        deptSelect.append(emptyOption);

        // dynamically create option elements for each department
        for(var x =0; x < depts.length; x++)
        {
            var value = depts[x];
            var optionElement = document.createElement('option');
            optionElement.setAttribute('value', value);
            optionElement.innerHTML = value;

            // add it to department select
            deptSelect.append(optionElement);
        }

    }

    if(deptSelect.innerHTML == '')
    {
        // call function to generate departments without clearing out
        generateDepartments();
    }
    else
    {
        // clear out first
        deptSelect.innerHTML = '';
        generateDepartments();
    }
}

//
document.addEventListener("DOMContentLoaded", function(){

    // show only the first tab-content-child element
    function showDefault(contentClass)
    {
        var content = document.querySelectorAll(contentClass);
        console.log(content);

        for(var i = 0; i < content.length; i++)
        {
            if(i == 0)
            {
                // change display to block
                content[i].style.display = 'block';

            }
            else
            {
                content[i].style.display = 'none';

            }
        }
    }

    // function dynamically handles asset filters and displays view all assets
    function tableContent(dataJSON, tableName, body)
    {
        // clean table before adding
        var tableBody = document.getElementById(body);
        tableBody.innerHTML = "";

        for(var i = 0; i < dataJSON.length; i++)
        {
            // create an object
            var arrayObject = dataJSON[i];

            // create a table row element
            var tableRow = document.createElement("tr");

            for(var key in arrayObject)
            {
                // create a td element
                var tdElement = document.createElement("td");
                
                // add the value as innertext
                tdElement.textContent = arrayObject[key];
                
                // add it to the table row
                tableRow.appendChild(tdElement);
            }
            // finnaly add the table row to the actual table
            var assetTable = document.getElementById(tableName);
            tableBody.appendChild(tableRow);
        }
    }

    // function displays the tab content corresponding to a button
    function displayTab(buttons, tabParent, idValue)
    {
        for(var x = 0; x < tabParent.length; x++)
        {
            // check if the id value matches
            if(idValue == tabParent[x].getAttribute("id"))
            {
                // show the element
                tabParent[x].style.display = "block";
            }
            else
            {
                // hide the element
                tabParent[x].style.display = "none";
            }
        }

        // add and remove active button class
        for(var i = 0; i < buttons.length; i++)
        {
            // remove the class
            buttons[i].classList.remove("active");
        }
        // add it to the active clicked button
        event.target.classList.add("active");
    }

    function addActive(className)
    {
        var elements = document.querySelectorAll(className);

        for(var i = 0; i < elements.length; i++)
        {
            // remove class from all
            if(i == 0)
            {
                // add the active class
                elements[i].classList.add("active");
            }
            else
            {
                elements[i].classList.remove("active");
            }
        }
    }

    // function to handle the display of search filters
    function displayParameter(parameterValue, parameterParent)
    {

        if(parameterValue == "")
        {
            return false;
        }
        else
        {
            // change the display to block
            parameterParent.style.display = "block";
            // get an array
            var filters = parameterParent.children;

            for(var i = 0; i < filters.length; i++)
            {
                if(parameterValue == filters[i].getAttribute("id"))
                {
                    // display this
                    filters[i].style.display = 'block';
                }
                else
                {
                    filters[i].style.display = 'none';
                }
            }
            return true;
        }
    }

    // call function to only show default tab content
    showDefault('.tab-content-child');
    showDefault('.asset-management-task');
    showDefault('.workorderType');
    
    // add active class by default
    addActive(".manage-button");
    addActive(".action-button");

    // get all tab-buttons and add the click event listener to them
    var tabButtons = document.querySelectorAll(".action-button");
    for(var i = 0; i < tabButtons.length; i++)
    {
        // add the event listener to the button
        tabButtons[i].addEventListener("click", function(){
            
            // get the button id value
            var idValue = event.target.id;
            
            // get tab content child elements
            var tabContent = document.querySelectorAll('.tab-content-child');


            // call function to display tab when button is clicked
            displayTab(tabButtons, tabContent, idValue);
        })
    };

    // get the new asset form
    var newAssetForm = document.getElementById("new-asset-form");
    newAssetForm.addEventListener("submit", async function (event){
        // prevent the form from auto submission
        event.preventDefault();
        
        // create an asset object
        var assetObject = {};

        // create an empty array
        var components = [];

        var assetDetails = document.querySelectorAll('.asset-detail');

        for(var i = 0; i < assetDetails.length; i++)
        {
            // get name attribute as key
            var nameAttr = assetDetails[i].getAttribute("name");

            // get value as value
            var nameValue = assetDetails[i].value;

            if(nameAttr == "components[]")
            {
                // push the value in to the array
                components.push(nameValue);

            }
            else
            {
                // creat key value pairs
                assetObject[nameAttr] = nameValue;
            }
        }
        // finally add component key to the object
        assetObject["components"] = components;

        // convert the array to a JSON object
        var serverJSON = JSON.stringify(assetObject);
        
        // url
        var url = "http://127.0.0.1:8080/addNew";

        try
        {
            //
            var response = await fetch(url, {method:"POST", headers:{'Content-Type':'application/json'}, body:serverJSON});

            if(response.ok)
            {
                var serverText = await response.text();

                if(serverText == "true")
                {
                    var resultsPane = document.querySelector('.submit-results');
                    resultsPane.style.display = 'block';
                    resultsPane.style.backgroundColor = 'green';
                    document.querySelector('#submit-message').textContent = "New asset successfuly added";
                }
                else
                {
                    var resultsPane = document.querySelector('.submit-results');
                    resultsPane.style.display = 'block';
                    resultsPane.style.backgroundColor = 'yellow';
                    document.querySelector('#submit-message').textContent = "Failed to add asset, Asset ID exists.";
                }
            }
            else
            {
                alert("Something went wrong");
                console.log(await response.text());
                console.log(await response.status);
            }
        }
        catch(error)
        {
            alert("Failed to submit");
            
        }
    });

    // view all assets function
    var viewAssetsForm = document.getElementById('view-all-assets-form');
    viewAssetsForm.addEventListener("submit", async function(event){
        event.preventDefault();
        
        try
        {
            // response object
            var response = await fetch("http://127.0.0.1:8080/viewAll", {method:"GET", headers:{"Content-Type":"application/json"}});

            if(response.ok)
            {
                // receive server data as JSON object and convert to a javascript object
                var data = await response.json();

                // set data in an array
                var dataArray = data;

                // call function to display all assets
                tableContent(dataArray, "asset-table", "asset-table-body");
            }
            else
            {
                console.log("Failde to collect data as json");
            }
        }
        catch(error)
        {
            alert("Failed to submit");
            console.log("Ntwork error encountered "+ error)
        }
    })

    // filter assets by faculty function
    var facultyFilter = document.getElementById("filter");
    facultyFilter.addEventListener("change", async function(event){
        // prevent the default behaviour
        event.preventDefault();
        
        // get the value
        var filterValue = event.target.value;
        console.log(filterValue);

        if(filterValue == "")
        {
            alert("Faculty can not filter with null");
        }
        else
        {
            try
            {
                var response = await fetch(`http://127.0.0.1:8080/facultyFilter?filter=${filterValue}`,
                    {method:"GET", headers:{"Content-Type":"application/json"}}
                );

                if(response.ok)
                {
                    // get data as json object
                    var dataJson = await response.json();

                    // call function to display filtered results
                    tableContent(dataJson, "filter-asset-table", "filter-table-body");
                }
                else
                {
                    console.log("Status is other than 200");
                }
            }
            catch(error)
            {
                console.log("An error occured: ", error);
            }
        }
    });

    // Add event listener to management buttons
    var manageButtons = document.querySelectorAll(".manage-button");
    for(var i = 0; i < manageButtons.length; i++)
    {
        manageButtons[i].addEventListener("click", function(event){
            // get the button id value
            var idValue = event.target.id;
            console.log(idValue);

            var magementTask = document.querySelectorAll(".asset-management-task");
            var workorderType = document.querySelectorAll('.workorderType');

            // call function to display tab when the button is clicked
            displayTab(manageButtons, magementTask, idValue);
            displayTab(manageButtons, workorderType, idValue);
        })
    };

    // 
    var managementFilter = document.getElementById("management-filter-value");
    managementFilter.addEventListener("change", function(event){
        // show filter input element based on what's chosen
        var filterValue = event.target.value;

        console.log(filterValue);

        var filterValueParent = document.getElementById("filter-input-parent");

        // call function to display filters
        var results = displayParameter(filterValue, filterValueParent);

        // add an event listener to the submit filter button
        var submitFilter = document.getElementById("submit-filter-button");
        submitFilter.addEventListener("click", function(){

            if(filterValue == "assetId")
            {
                // get the value
                var x = document.querySelector("#assetId-value").value;

                if(x == "")
                {
                    alert("ASSET ID CAN NOT BE NULL");
                }
                else
                {
                    async function selectById(params) {
                        try
                        {
                            url = `http://127.0.0.1:8080/selectById?id=${x}`
                            var response = await fetch(url, {method:"GET", headers:{"Content-Type":"application/json"}});
                            if(response.ok)
                            {
                                var jsonArray = await response.json();
                                console.log(jsonArray);

                                if(jsonArray.length == 0)
                                {
                                    alert("No asset is found by that ID");
                                }
                                else
                                {
                                    // show data to the front end
                                    var htmlContent = `<form method='post>
                                        <div><input type='text' value=${jsonArray[0]["id"]}></div>
                                    </form>'`
                                    document.querySelector("#fetched").innerHTML = htmlContent;
                                }
                            }
                            else
                            {
                                console.log("The status is not 200"+ error);
                            }
                        }
                        catch(error)
                        {
                            console.log("AN ERROR OCCURED...."+error)
                        }
                    }

                    selectById();
                }
            }
        })
    });

    // new workOrder function
    var workOrder = document.querySelector("#new-workOrder-Form");
    workOrder.addEventListener("submit", async function(event){
        // prevent default
        event.preventDefault();

        console.log(document.getElementById("workOrderId").value);
        var workOrderObject = {
            id:document.querySelector("#workOrderId").value,
            status:document.querySelector("#workOrderStatus").value,
            serviceDate:document.querySelector("#serviceDate").value,
            dueDate:document.querySelector("#dueDate").value,
            description:document.querySelector("#description").value
        };
        try
        {

            var url = "http://127.0.0.1:8080/newWorkOrder";

            var responseObject = await fetch(url, {method:"POST", headers:{"Content-Type": "application/json"}, body:JSON.stringify(workOrderObject)});

            if(responseObject.ok)
            {
                // get the returned data
                var serverResponse = await responseObject.text();
                if(serverResponse == "true")
                {
                    // remove the content
                    var content = document.querySelector("#workOrder-statusUpdate");
                    content.textContent = "";
                    content.textContent =  "New work order added successfully";
                    content.style.backgroundColor = "green";
                }
                else
                {
                    var content = document.querySelector("#workOrder-statusUpdate");
                    content.textContent = "";
                    content.textContent =  "Failed to add new work order. Asset ID does not exist";
                    content.style.backgroundColor = "red";
                }
            }
        }
        catch(error)
        {
            console.log("An error has occured: ", error);
        }
    });

    // update work order function
    var updateWorkOrder = document.querySelector("#update-workOrderForm");
    updateWorkOrder.addEventListener("submit", async function(event){
        event.preventDefault();

        var updateObject = {
            id:document.querySelector("#updateId").value,
            status:document.querySelector("#updateStatus").value
        };

        try
        {
            var url = "http://127.0.0.1:8080/updateWorkOrder";

            var response = await fetch (url, {method:"POST", headers:{"Content-Type":"application/json"}, body:JSON.stringify(updateObject)});
            if(response.ok)
            {
                var serverText = await response.text();
                console.log(serverText);
                var succes = serverText == "true"? true:false;

                if(succes)
                {
                    alert("Updated successfully");
                }
                else
                {
                    alert("Incorrect Asset ID or there are no work orders to update");
                }
            }
        }
        catch(error)
        {
            console.log("An error has occured: ", error);
        }

    });
})