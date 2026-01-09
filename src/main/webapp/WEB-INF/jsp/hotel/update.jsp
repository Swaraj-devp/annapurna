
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
						<div class="card-title">Update Hotel</div>
					</div>
					<div class="card-body">
						<form id="hotelForm"
							action="${pageContext.request.contextPath}/hotels/update"
							 method="post">


							<div class="row">
								<!-- Name Field -->
								<div class="col-xl-5 mb-4">
									<label for="hotel_name" class="form-label">Name:</label> <input
										type="hidden" class="form-control" id="id" name="id"
										value="${hotel.id}"> <input type="text"
										class="form-control" id="hotelName" name="hotel_name"
										value="${hotel.hotel_name}" placeholder="Enter Name">



								</div>

								<!-- Owner Field -->
								<div class="col-xl-5 mb-4">
									<label for="hotel_owner" class="form-label">Owner:</label> <input
										type="text" class="form-control" id="hotelOwner"
										name="hotel_owner" placeholder="Enter Owner"
										value="${hotel.hotel_owner }" required>
								</div>

								<!-- Contact Field -->
								<div class="col-xl-5 mb-4">
									<label for="contact" class="form-label">Contact</label>
									<div class="input-group">
										<div class="input-group-text">+91</div>
										<input type="number" class="form-control" name="contact_no"
											id="contactNo" placeholder="Enter contact here"
											value="${hotel.contact_no}" required>
									</div>
								</div>


								<div class="col-xl-5 mb-6">
									<label for="address" class="form-label">Address:</label>
									<textarea class="form-control" id="address" name="address"
										placeholder="Enter Address" required>${hotel.address}</textarea>
								</div>


								<!-- Submit and Reset Buttons -->
								<div class="col-xl-4">
									<input type="submit" class="btn btn-primary btn-sm"
										value="Update Hotel" />
									<button type="reset" class="btn btn-danger btn-sm">Cancel</button>
								</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>

<!-- Success and Error Handling with AJAX -->
<script>
    $(document).ready(function() {
        $('#hotelForm').on('submit', function(event) {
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
                        text: 'Hotel Updated successfully!',
                    }).then(()=> {
                        window.location.href = "/hotels/show"; // Redirect to the hotel list page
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
</script>

<jsp:include page="../modules/footer.jsp" />
