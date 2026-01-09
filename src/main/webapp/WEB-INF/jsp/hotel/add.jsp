<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<!-- Include Bootstrap and SweetAlert CSS/JS -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@10"></script>

<style>
.error-message {
	color: red;
	font-size: 0.575rem;
	margin-top: 0.25rem;
}
.form-control.is-invalid {
	border-color: #dc3545;
	background-image: none;
}
.form-control.is-valid {
	border-color: #28a745;
	background-image: none;
}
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
						<div class="card-title">Add Hotel</div>
					</div>
					<div class="card-body">
						<form id="hotelForm" action="/hotels/add" method="post" onsubmit="return validateForm()">
							<div class="row">
								<!-- Name Field -->
								<div class="col-xl-5 mb-4">
									<label for="hotel_name" class="form-label">Name:</label>
									<input type="text" class="form-control" id="hotelName" name="hotel_name" placeholder="Enter Name"
										onkeyup="validateName()">
									<span id="nameError" class="error-message"></span>
								</div>

								<!-- Owner Field -->
								<div class="col-xl-5 mb-4">
									<label for="hotel_owner" class="form-label">Owner:</label>
									<input type="text" class="form-control" id="hotelOwner" name="hotel_owner" placeholder="Enter Owner"
										onkeyup="validateOwner()">
									<span id="ownerError" class="error-message"></span>
								</div>

								<!-- Contact Field -->
								<div class="col-xl-5 mb-4">
									<label for="contact" class="form-label">Contact:</label>
									<div class="input-group">
										<div class="input-group-text">+91</div>
										<input type="tel" class="form-control" name="contact_no" id="contactNo" placeholder="Enter contact here"
											onkeyup="validateContact()">
									</div>
									<span id="contactError" class="error-message"></span>
								</div>

								<!-- Address Field -->
								<div class="col-xl-5 mb-4">
									<label for="address" class="form-label">Address:</label>
									<textarea class="form-control" id="address" name="address" placeholder="Enter Address" minlength="5" maxlength="200"></textarea>
									<div class="invalid-feedback">Please enter a valid address (5-200 characters).</div>
								</div>
							</div>

							<!-- Submit and Reset Buttons -->
							<div class="col-xl-4">
								<input type="submit" class="btn btn-primary btn-sm" value="Add Hotel" />
								<button type="reset" class="btn btn-danger btn-sm">Cancel</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>

<script>
    function validateForm() {
        let isValid = true;

        if (!validateName()) {
            isValid = false;
        }
        if (!validateOwner()) {
            isValid = false;
        }
        if (!validateContact()) {
            isValid = false;
        }

        return isValid;
    }

    function validateName() {
        const nameField = document.getElementById('hotelName');
        const nameError = document.getElementById('nameError');
        if (!nameField.value.trim()) {
            nameError.textContent = "Name is required.";
            nameField.classList.add('is-invalid');
            return false;
        } else {
            nameError.textContent = "";
            nameField.classList.remove('is-invalid');
            return true;
        }
    }

    function validateOwner() {
        const ownerField = document.getElementById('hotelOwner');
        const ownerError = document.getElementById('ownerError');
        if (!ownerField.value.trim()) {
            ownerError.textContent = "Owner name is required.";
            ownerField.classList.add('is-invalid');
            return false;
        } else {
            ownerError.textContent = "";
            ownerField.classList.remove('is-invalid');
            return true;
        }
    }

    function validateContact() {
        const contactField = document.getElementById('contactNo');
        const contactError = document.getElementById('contactError');
        if (!contactField.value.trim()) {
            contactError.textContent = "Contact number is required.";
            contactField.classList.add('is-invalid');
            return false;
        } else {
            contactError.textContent = "";
            contactField.classList.remove('is-invalid');
            return true;
        }
    }

    $(document).ready(function() {
        $('#hotelForm').on('submit', function(event) {
            event.preventDefault();

            if (validateForm()) {
                const formData = $(this).serialize();

                $.ajax({
                    type: 'POST',
                    url: $(this).attr('action'),
                    data: formData,
                    success: function(response) {
                        Swal.fire({
                            icon: 'success',
                            title: 'Hotel added successfully!',
                        }).then(() => {
                            window.location.href = "/hotels/show"; // Redirect after success
                        });
                    },
                    error: function() {
                        Swal.fire({
                            icon: 'error',
                            title: 'Error!',
                            text: 'Something went wrong while adding the hotel.'
                        });
                    }
                });
            }
        });
    });
</script>

<jsp:include page="../modules/footer.jsp" />
