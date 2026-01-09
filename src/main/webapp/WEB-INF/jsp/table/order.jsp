<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="../modules/header.jsp" />
<link href="https://stackpath.bootstrapcdn.com/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">

<!-- Defer scripts for proper loading -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js" defer></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" defer></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/css/bootstrap-select.min.css" rel="stylesheet" defer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/js/bootstrap-select.min.js" defer></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11" defer></script>

<style type="text/css">
    .table-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        margin-bottom: 20px;
    }
    .table-card {
        width: 18%; /* 5 tables per row */
        height: 150px;
        border-radius: 50%; /* Circular table */
        display: flex;
        align-items: center;
        justify-content: center;
        margin-bottom: 20px;
        font-size: 1.5rem;
        font-weight: bold;
        color: #333; /* Dark text */
        position: relative;
        border: 3px solid; /* Outline for table */
        transition: transform 0.3s ease;
    }
    .table-card:hover {
        transform: scale(1.05); /* Slight zoom effect on hover */
    }
    .table-status {
        position: absolute;
        bottom: 10px;
        left: 50%;
        transform: translateX(-50%);
        font-size: 0.9rem;
        font-weight: normal;
        color: #333; /* Dark text for status */
    }
    /* Subtle shadow and gradient background */
    .table-card::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        border-radius: 50%;
        background: radial-gradient(circle, rgba(255,255,255,0.9), rgba(240,240,240,0.9));
        z-index: -1;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    }

    /* Different outline colors for statuses */
    .free {
        border-color: green;
    }
    .engaged {
        border-color: red;
    }
    .reserved {
        border-color: orange;
    }

</style>

<div class="main-content app-content">
    <div class="container-fluid my-2">
        <div class="row justify-content-center">
            <div class="col-xl-10 col-lg-12">
                <div class="card custom-card">
                    <div class="card-header bg-primary text-white">
                        <div class="card-title">View Tables for Hotel</div>
                    </div>
                    <div class="card-body">
                        
                         <!-- Modal for taking order -->
<!-- Menu Order Modal -->

                <h5 class="modal-title" id="orderModalLabel">Take Order for Table <span id="tableNumber"></span></h5>
                
            <div class="modal-body">
                <form id="orderForm">
                    <div class="row g-2 align-items-center mb-3">
                        <!-- Dropdown for Menu Items -->
                        <div class="col-md-4">
                            <label for="menuName" class="form-label">Menu Name</label>
                            <select class="form-control" id="menuName" required>
                                <option value="">Select Menu</option>
                                <!-- Dummy JSON menu items populated here -->
                                <option value="100">Burger</option>
                                <option value="150">Pizza</option>
                                <option value="200">Pasta</option>
                                <option value="50">Fries</option>
                            </select>
                        </div>

                        <!-- Show rate based on selected menu -->
                        <div class="col-md-2">
                            <label for="rate" class="form-label">Rate</label>
                            <input type="text" class="form-control" id="rate" readonly>
                        </div>

                        <!-- Quantity Input -->
                        <div class="col-md-2">
                            <label for="quantity" class="form-label">Qty</label>
                            <input type="number" class="form-control" id="quantity" value="1" required>
                        </div>

                        <!-- Total Calculation -->
                        <div class="col-md-2">
                            <label for="total" class="form-label">Total</label>
                            <input type="text" class="form-control" id="total" readonly>
                        </div>

                        <!-- Add Button -->
                        <div class="col-md-2 d-flex align-items-end">
                            <button type="button" id="addToOrder" class="btn btn-primary">+</button>
                        </div>
                    </div>
                </form>

                <!-- Table to Display the Orders -->
                <table class="table mt-3" id="orderTable">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Menu Name</th>
                            <th>Rate</th>
                            <th>Quantity</th>
                            <th>Total</th>
                            <th>Action</th> <!-- Added Action column -->
                        </tr>
                    </thead>
                    <tbody></tbody>
                </table>

                <!-- Grand Total -->
                <div class="d-flex justify-content-end">
                    <h5>Grand Total: <span id="grandTotal">0</span></h5>
                </div>
            </div>
        </div>
    </div>
</div>

                      
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


<script>
document.getElementById('menuName').addEventListener('change', function() {
    var rate = this.value;
    document.getElementById('rate').value = rate;
    calculateTotal(); 
});

document.getElementById('quantity').addEventListener('input', function() {
    calculateTotal(); 
});

function calculateTotal() {
    var rate = document.getElementById('rate').value;
    var quantity = document.getElementById('quantity').value;
    var total = (rate && quantity) ? rate * quantity : 0;
    document.getElementById('total').value = total.toFixed(2);
}

$('#addToOrder').click(function() {
    var menuName = $('#menuName option:selected').text();
    var rate = parseFloat($('#rate').val());
    var quantity = parseInt($('#quantity').val());
    var total = parseFloat($('#total').val());

    if (!menuName || !rate || !quantity || !total) {
        alert("Please fill all fields correctly.");
        return;
    }

    // Check if the menu item already exists
    var existingRow = $('#orderTable tbody tr').filter(function() {
        return $(this).find('td:nth-child(2)').text() === menuName;
    });

    if (existingRow.length > 0) {
        // If it exists, update the quantity and total
        var currentQuantity = parseInt(existingRow.find('td:nth-child(4)').text());
        var newQuantity = currentQuantity + quantity; // Update quantity
        var newTotal = newQuantity * rate; // Calculate new total

        existingRow.find('td:nth-child(4)').text(newQuantity); // Update quantity in the table
        existingRow.find('td:nth-child(5)').text(newTotal.toFixed(2)); // Update total in the table
        
        // Update the grand total
        var currentGrandTotal = parseFloat($('#grandTotal').text()) || 0;
        var updatedGrandTotal = currentGrandTotal - (currentQuantity * rate) + newTotal; // Adjust grand total
        $('#grandTotal').text(updatedGrandTotal.toFixed(2));
    } else {
        // If it doesn't exist, add a new row
        var rowCount = $('#orderTable tbody tr').length + 1;

        var newRow = 
            '<tr>' +
                '<td>' + rowCount + '</td>' +
                '<td>' + menuName + '</td>' +
                '<td>' + rate + '</td>' +
                '<td>' + quantity + '</td>' +
                '<td>' + total + '</td>' +
                '<td><button type="button" class="btn btn-danger btn-sm removeBtn">Remove</button></td>' +
            '</tr>';

        $('#orderTable tbody').append(newRow);
        updateGrandTotal(total); // Update grand total with the new item's total
    }

    resetFields(); // Reset fields after adding/updating
});

function updateGrandTotal(newTotal) {
    var currentGrandTotal = parseFloat($('#grandTotal').text()) || 0;
    var newTotalValue = currentGrandTotal + parseFloat(newTotal);
    $('#grandTotal').text(newTotalValue.toFixed(2));
}

function resetFields() {
    $('#menuName').val(""); 
    $('#rate').val(""); 
    $('#quantity').val(1); 
    $('#total').val(""); 
}

$(document).on('click', '.removeBtn', function() {
    var totalToRemove = $(this).closest('tr').find('td:nth-child(5)').text();
    $(this).closest('tr').remove(); 
    updateGrandTotal(-totalToRemove);
});
</script>



<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/footer.jsp" />
