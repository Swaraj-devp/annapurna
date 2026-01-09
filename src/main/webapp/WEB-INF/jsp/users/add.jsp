<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<style>
.select {
	color: #d9dde2 !important;
}
</style>

<div class="main-content app-content" >
	<div class="container-fluid my-4">


		<!-- Start:: row-1 -->
		<div class="row">
			<div class="col-xl-12" >
				<div class="card custom-card">
					<div class="card-header justify-content-between">
						<div class="card-title">Add Supplier</div>
					</div>
					<div class="card-body">
						<form action="/suppliers" method="post"  onsubmit="return validateForm()">
							<div class="row">

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="supplierName" class="form-label">Supplier
											Name</label> 
											<span style="color: red;">*</span>
											<input type="text" class="form-control inp_krushi"
											id="supplierName" name="name" placeholder="swaraj  ghadage"
											pattern="[A-Za-z\s]+" 
											title="Only letters and spaces are allowed"  onkeyup="clearErrorMessage('supplierName', 'suplierError')">
									<small id="suplierError" style="color:red; display:none;">Please enter Suplier Name.</small>
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="address" class="form-label">Address</label> <input
											type="text" class="form-control inp_krushi" id="address"
											name="address" placeholder="hatid ,sangola">
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="state" class="form-label">State</label> <input
											type="text" class="form-control inp_krushi" id="state"
											name="state" placeholder="maharashtra" pattern="[A-Za-z\s]+"
											title="Only letters and spaces are allowed">
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="city" class="form-label">City</label> <input
											type="text" class="form-control inp_krushi" id="city"
											name="city" placeholder="sangola" pattern="[A-Za-z\s]+"
											title="Only letters and spaces are allowed">
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="pincode" class="form-label">Pincode</label> <input
											type="text" class="form-control inp_krushi" id="pincode"
											name="pincode" placeholder="413307" pattern="\d{6}"
											title="Only 6 digits are allowed">
									</div>
								</div>



								<div class="col-xl-4">
									<div class="mb-3">
										<label for="email" class="form-label">Email</label> 
										<span style="color: red;">*</span>
										<input
											type="email" class="form-control inp_krushi" id="email"
											name="email" placeholder="abc@gmail.com" onkeyup="clearErrorMessage('email', 'emError')">
											 <small id="emailError" style="color:red">Please Enter Valid Mail Id</small>
											 <small id="emError" style="color:red; display:none;">Please enter Email.</small>
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="mobileNo" class="form-label">Mobile No</label>
										
										 <input
											type="text" class="form-control inp_krushi" id="mobileNo"
											name="mobileNo" placeholder="8597456123" onkeyup="clearErrorMessage('mobileNo', 'mobileError')"
											pattern="\d{10}" title="Only 10 digits are allowed" maxlength="10" minlength="10" 
											  oninput="validateMobileNo(this)"
											>
											<small id="mobileError" style="color:red; display:none;">Please enter mobile number.</small>
									</div>
								</div>


								<div class="col-xl-4">
									<div class="mb-3">
										<label for="adharCardNo" class="form-label">Aadhar
											Card No</label> <span style="color: red;">*</span>
											<input type="text" class="form-control inp_krushi"
											id="adharCardNo" name="adharCardNo" placeholder="78945612398" onkeyup="clearErrorMessage('adharCardNo', 'adharCardNoError')"
											pattern="\d{12}" title="Only 12 digits are allowed">
											<small id="adharCardNoError" style="color:red; display:none;">Please enter mobile number.</small>
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="openingBalance" class="form-label">Opening
											Balance</label> <input type="text" class="form-control inp_krushi"
											id="openingBalance" name="openingBalance" placeholder="0000">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="credit" class="form-label">Credit</label> <select
											class="form-control   inp_krushi  " id="credit" name="credit">
											<option class="form-control" value="" disabled="disabled"
												selected="selected">Select Credit</option>
											<option value="cash">Cash</option>
											<option value="online">Online</option>
										</select>
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="gstNo" class="form-label">GST No</label> <input

											type="text" class="form-control inp_krushi" id="gstNo" name="gstNo"
											placeholder="Ab1234567890CDA"  
											>

									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="gst" class="form-label">GST</label> <select
											class=" inp_krushi form-control  form-select-lg inp_krushi "
											id="gst" name="gstType">
											<option value="" disabled="disabled" selected="selected">Select
												Gst</option>
											<option value="SGST">SGST</option>
											<option value="CGST">CGST</option>
										</select>
									</div>
								</div>
								
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="active" class="form-label">Active Or InActive</label> <select
											class=" inp_krushi form-control  form-select-lg inp_krushi "
											id="active" name="active">
											<option value="" disabled="disabled" selected="selected">Select
												Active Or InActive</option>
											<option value="Active">Active</option>
											<option value="InActive">InActive</option>
										</select>
									</div>
								</div>

								<div class="col-xl-12">
									<button class="btn btn-primary btn-sm" type="submit">Submit</button>
									&nbsp;&nbsp;&nbsp;&nbsp; <a href="javascript:history.back()">
										<button type="button" class="btn btn-danger btn-sm">Cancel</button>
									</a>
								</div>
							</div>
						</form>
					</div>


				</div>
			</div>
		</div>
	</div>
</div>
<jsp:include page="../modules/footer.jsp" />





                      <!--   /*  start Validation ***   */ -->
                      
                        <script type="text/javascript">
function validateForm() {
    let isValid = true;

    // Validate Customer Name
    const supName = document.getElementById('supplierName').value.trim();
    if (!supName) {
        document.getElementById('suplierError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('suplierError').style.display = 'none';
    }

    // Validate Area
    const email = document.getElementById('email').value.trim();
    if (!email) {
        document.getElementById('emError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('emError').style.display = 'none';
    }

    const mobile = document.getElementById('adharCardNo').value.trim();
    if (!mobile) {
        document.getElementById('adharCardNoError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('adharCardNoError').style.display = 'none';
    }

   

    return isValid;
}

// Attach event listener to the Submit button
document.getElementById('myForm').addEventListener('submit', function(event) {
    if (!validateForm()) {
        event.preventDefault(); // Prevent form submission if validation fails
    }
});

// Function to clear error message on keyup
function clearErrorMessage(inputId, errorId) {
    const input = document.getElementById(inputId).value.trim();
    if (input) {
        document.getElementById(errorId).style.display = 'none';
    }
}

function validateMobileNo(input) {
    input.value = input.value.replace(/\D/g, ''); // Remove non-numeric characters
}

</script>
          <!-- ********    End Validation     ********* -->


<script>
	document.addEventListener('DOMContentLoaded', function() {
		document.getElementById('myForm').addEventListener('submit',
				function(event) {
					// Get the mobile number input field
					var mobileNoField = document.getElementById('mobileNo');

					// Get the value of the mobile number input
					var mobileNoValue = mobileNoField.value;

					// Check if the value is not empty and does not already start with +91
					if (mobileNoValue && !mobileNoValue.startsWith('+91')) {
						// Prepend the +91 prefix
						mobileNoField.value = '+91' + mobileNoValue;
					}
				});
	});
	
	  var emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
	  document.getElementById("emailError").style.display = "none";
	  $("#email").on("blur", function () {  // 'blur' is better than 'mouseout' for input validation
	      var email = $(this).val();

	      if (email === "") {
	          $("#emailError").css("display", "none");
	      } else if (emailRegex.test(email)) {
	          $("#emailError").css("display", "none");
	      } else {
	          $("#emailError").css("display", "block");
	      }
	  });
</script>


