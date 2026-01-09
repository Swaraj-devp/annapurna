<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<!-- Include Bootstrap and SweetAlert CSS/JS -->
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@10"></script>
<style>
body {
	background-color: rgba(242, 246, 249, 1) !important;
}
</style>

<!-- Start::app-content -->
<div class="main-content app-content">
	<div class="container-fluid my-5">
		<div class="row">
			<div class="col-xl-12">
				<div class="card custom-card">
					<div class="card-header">
						<div class="card-title">Add Hotel Menu</div>
					</div>
					<div class="card-body">
						<form id="menuForm"
							action="${pageContext.request.contextPath}/menus/add"
							method="post">
							<%-- <div class="row">
								<!-- Hotel Select -->
								<div class="col-xl-5 mb-4">
									<label for="hotelSelect" class="form-label">Select
										Hotel:</label> <select class="form-control" id="hotelSelect"
										name="hotel_id" required>
										<option value="">Select Hotel</option>
										<c:forEach var="hotel" items="${hotels}">
											<option value="${hotel.id}">${hotel.hotel_name}</option>
										</c:forEach>
									</select>
								</div>
							</div> --%>

							<div class="row">
								<!-- Menu Name -->
								<div class="col-xl-5 mb-4">
									<label for="menuName" class="form-label">Menu Name:</label> <input
										type="text" class="form-control" id="menuName"
										placeholder="Enter Menu Name">
								</div>
								<!-- Menu Rate -->
								<div class="col-xl-5 mb-4">
									<label for="menuRate" class="form-label">Menu Rate:</label> <input
										type="number" class="form-control" id="menuRate"
										placeholder="Enter Menu Rate">
								</div>
								<!-- Add Button -->
								<div class="col-xl-2 mb-4">
									<label class="form-label d-block">&nbsp;</label>
									<button type="button" class="btn btn-success" id="addMenuBtn">+</button>
								</div>
							</div>

							<!-- Table to display added menu items -->
							<div class="row">
								<div class="col-xl-12">
									<table class="table table-bordered" id="menuTable">
										<thead>
											<tr>
												<th>Menu Name</th>
												<th>Menu Rate</th>
												<th>Action</th>
											</tr>
										</thead>
										<tbody>
											<!-- Dynamically added rows will go here -->
										</tbody>
									</table>
								</div>
							</div>

							<!-- Hidden fields to capture all menu items -->
							<div id="menuFields"></div>

							<!-- Submit Button -->
							<div class="row">
								<div class="col-xl-4">
									<input type="submit" class="btn btn-primary btn-sm"
										id="submitMenu" value="Submit Menu" />
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>

<!-- JavaScript for adding menu items to table -->
<!-- JavaScript for dynamically adding menu items to table -->
<script>
    var menuData = [];

    document.getElementById('addMenuBtn').addEventListener('click', function() {
        var menuName = document.getElementById('menuName').value;
        var menuRate = document.getElementById('menuRate').value;

        if (menuName !== "" && menuRate !== "") {
            // Add the menu to the table
            var table = document.getElementById('menuTable').getElementsByTagName('tbody')[0];
            var newRow = table.insertRow(table.rows.length);

            // Create table cells
            var nameCell = newRow.insertCell(0);
            var rateCell = newRow.insertCell(1);
            var actionCell = newRow.insertCell(2);

            // Set cell values
            nameCell.innerHTML = menuName;
            rateCell.innerHTML = menuRate;
            actionCell.innerHTML = '<button type="button" class="btn btn-danger btn-sm removeBtn">Remove</button>';

            // Push data to array for submission
            menuData.push({ menu_name: menuName, menu_rate: menuRate });

            // Reset the input fields
            document.getElementById('menuName').value = "";
            document.getElementById('menuRate').value = "";
        } else {
            alert("Please enter both Menu Name and Menu Rate.");
        }
    });

    // Remove row functionality
    document.addEventListener('click', function(event) {
        if (event.target && event.target.classList.contains('removeBtn')) {
            var row = event.target.closest('tr');
            var index = row.rowIndex - 1; // Adjust index as per table header
            menuData.splice(index, 1); // Remove data from array
            row.remove(); // Remove from table
        }
    });

    document.getElementById('submitMenu').addEventListener('click', function(e) {
        e.preventDefault();

      
        if ( menuData.length === 0) {
            alert('Please select a hotel and add at least one menu item.');
            return;
        }

      
        var dataToSend = menuData.map(function(menu) {
            return {
            	menuName: menu.menu_name,
            	menuRate:menu.menu_rate,// Use 'name' instead of 'menu_name'
               /*  hotel: {
                    id: hotelId 
                } */
            };
        });


        $.ajax({
            url: '${pageContext.request.contextPath}/menus/add',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(dataToSend),
            success: function(result) {
                Swal.fire({
                    icon: 'success',
                    title: 'Menu Added',
                    text: 'Menu has been added successfully!',
                }).then(() => {
                    window.location.href = '/menus/all';
                });
            },
            error: function(xhr, status, error) {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'An error occurred while adding the menu.',
                });
            }
        });
    });
</script>
<!-- <script>
    $(document).ready(function() {
        $('#teacherForm').on('submit', function(event) {
            event.preventDefault();
            const formData = $(this).serialize();

            $.ajax({
                type: 'POST',
                url: $(this).attr('action'),
                data: formData,
                success: function(response) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Thanks!',
                        text: 'Teacher added successfully!',
                    }).then(()=> {
                    	 window.location.href = '/teachers/TeacherList';// Reset form fields
                    });
                },
                error: function() {
                    Swal.fire({
                        icon: 'error',
                        title: 'Oops!',
                        text: 'Something went wrong!',
                    });
                }
            });
        });
    });
</script> -->

<jsp:include page="../modules/footer.jsp" />
