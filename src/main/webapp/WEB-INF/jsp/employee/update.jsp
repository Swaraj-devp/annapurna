<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />
<link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>


<body>
    <div class="main-content app-content">
        <div class="container-fluid my-4">
            <div class="row">
                <div class="col-xl-12">
                    <div class="card custom-card">
                        <div class="card-header justify-content-between">
                            <div class="card-title">Employee Details</div>
                        </div>
                        <div class="card-body">
                            <form action="<c:url value='/employee/update'/>" method="post" >
                                <div class="row">
                                
                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="employeeName" class="form-label">Employee Name</label><span style="color: red;">*</span>
                                            <input type="text" class="form-control inp_krushi" id="employeeName" name="emp_name"
                                                placeholder="Enter Employee Name" pattern="[A-Za-z\s]+" title="Only letters and spaces are allowed" required
                                              value="${customer.emp_name}" onkeyup=" generatePassword()"  >
                                            
                                        </div>
                                    </div>
                                     <input type="hidden" class="form-control inp_krushi" id="customer_ID" name="id" value="${customer.id}" readonly>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="dateOfJoin" class="form-label">Date of Join</label><span style="color: red;">*</span>
                                            <input type="date" class="form-control inp_krushi" id="dateOfJoin" name="date_of_join" required  value="${customer.date_of_join}">
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="mobileNo" class="form-label">Mobile No</label><span style="color: red;">*</span>
                                            <input type="tel" class="form-control inp_krushi" id="mobile_No" name="mobile_nu"
                                                placeholder="Enter Mobile Number" pattern="[6789]\d{9}" onkeyup=" generatePassword()"  value="${customer.mobile_nu}"
                                               >
                                            
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="address" class="form-label">Address</label>
                                            <input class="form-control inp_krushi" id="address" name="address"
                                                placeholder="Enter Address" rows="3" required  value="${customer.address}">
                                        </div>
                                    </div>

                                    <div class="col-xl-3">
    <div class="mb-3">
        <label for="designation" class="form-label">Designation</label><span style="color: red;">*</span>
        <select class="form-control inp_krushi p-1" id="designation" name="designation" required>
            <option value="" disabled>Select Designation</option>
            <option value="Manager" <c:if test="${customer.designation == 'Manager'}">selected</c:if>>Manager</option>
            <option value="Supervisor" <c:if test="${customer.designation == 'Supervisor'}">selected</c:if>>Supervisor</option>
            <option value="Staff" <c:if test="${customer.designation == 'Staff'}">selected</c:if>>Staff</option>
        </select>
    </div>
</div>


                                    <div class="col-xl-3">
                                        <div class="mb-3">
                                            <label for="password" class="form-label">Password</label><span style="color: red;">*</span>
                                            <input type="password" class="form-control inp_krushi" id="password" name="password"  value="${customer.password}"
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