<jsp:include page="../modules/header.jsp" />
<link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">

<body>
    <div class="main-content app-content">
        <div class="container-fluid my-4">
            <div class="row">
                <div class="col-xl-12">
                    <div class="card custom-card">
                        <div class="card-header justify-content-between">
                            <div class="card-title">Add New Employee</div>
                        </div>
                        <div class="card-body">
                            <form action="employee/addEmp" method="post" >
                                <div class="row">
                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="employeeName" class="form-label">Employee Name</label><span style="color: red;">*</span>
                                            <input type="text" class="form-control inp_krushi" id="employeeName" name="emp_name"
                                                placeholder="Enter Employee Name" pattern="[A-Za-z\s]+" title="Only letters and spaces are allowed" required
                                                onkeyup=" generatePassword()">
                                            <small id="employeeNameError" style="color:red; display:none;">Please Enter The Employee Name.</small>
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="dateOfJoin" class="form-label">Date of Join</label><span style="color: red;">*</span>
                                            <input type="date" class="form-control inp_krushi" id="dateOfJoin" name="date_of_join" required>
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="mobileNo" class="form-label">Mobile No</label><span style="color: red;">*</span>
                                            <input type="tel" class="form-control inp_krushi" id="mobile_No" name="mobile_nu"
                                                placeholder="Enter Mobile Number" pattern="[6789]\d{9}" required
                                                onkeyup=" generatePassword()">
                                            <small id="mobileNoError" style="color:red; display:none;">Please Enter a Valid Mobile Number.</small>
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="address" class="form-label">Address</label>
                                            <textarea class="form-control inp_krushi" id="address" name="address"
                                                placeholder="Enter Address" rows="3" required></textarea>
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="designation" class="form-label">Designation</label><span style="color: red;">*</span>
                                            <select class="form-control inp_krushi p-1" id="designation" name="designation" required>
                                                <option value="" disabled selected>Select Designation</option>
                                                <option value="Manager">Manager</option>
                                                <option value="Supervisor">Supervisor</option>
                                                <option value="Staff">Staff</option>
                                            </select>
                                           
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="password" class="form-label">Password</label><span style="color: red;">*</span>
                                            <input type="password" class="form-control inp_krushi" id="password" name="password"
                                                placeholder="Auto-generated Password" required minlength="8" readonly>
                                        </div>
                                    </div>

                                    <div class="col-xl-12">
                                        <button class="btn btn-success btn-sm" type="submit">Submit</button>
                                        &nbsp;&nbsp;&nbsp; <a href="#">
                                            <button type="button" class="btn btn-danger btn-sm">Cancel</button>
                                        </a>
                                    </div>
                                </div>
                            </form>
                        </div>
                        <div class="card-footer d-none border-top-0"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    <!-- JavaScript for Auto Password Generation -->
    <script>
        function generatePassword() {
            const name = document.getElementById('employeeName').value.trim();
            const mobile = document.getElementById('mobile_No').value.trim();

            if (name && mobile.length === 10) {
                const firstName = name.split(' ')[0]; // Get first name only
                const lastFourDigits = mobile.slice(-4); // Extract last four digits of mobile number

                // Concatenate first name and last four digits to form the password
                const password = firstName + lastFourDigits;
                document.getElementById('password').value = password;
            } else {
                document.getElementById('password').value = ''; // Clear password if conditions are not met
            }
        }

        function clearErrorMessage(inputId, errorId) {
            const inputField = document.getElementById(inputId);
            if (inputField.value) {
                document.getElementById(errorId).style.display = 'none';
            }
        }
    </script>
</body>
<jsp:include page="../modules/footer.jsp" />
