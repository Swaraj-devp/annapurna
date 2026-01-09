<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<!-- Link to DataTable and jQuery CDN -->
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
<!-- Keep your existing custom CSS -->
<link rel="stylesheet" href="styles.css">

<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>


<div class="main-content app-content">
    <div class="my-4 mx-2">
        <!-- Start:: row-1 -->
        <div class="row">
            <div class="col-xl-12 m-25">
                <div class="card custom-card shadow-sm">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Employee List</h5>
                        <a href="/employee" class="btn btn-primary btn-sm">Add Employee</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table id="supplierTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                   <tr>
                                        <th>Employee Name</th>
                                        <th>Joinig Date</th>
                                        <th>Mobile No</th>
                                        <th>Address</th>
                                        <th>Designation</th>
                                        <th>Password</th>
                                        <th>Edit</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="customer" items="${emp}">
                                        <tr>
                                           <%--  <td>
                                                <a href="${pageContext.request.contextPath}/customers/details?Customer_ID=${customer.customer_ID}">
                                                    ${customer.customer_name}
                                                </a>
                                            </td> --%>
                                            <td>${customer.emp_name}</td>
                                            <td>${customer.date_of_join}</td>
                                            <td>${customer.mobile_nu}</td>
                                            <td>${customer.address}</td>
                                             <td>${customer.designation}</td>
                                              <td>${customer.password}</td>
                                            <td>&nbsp; &nbsp;&nbsp; &nbsp;
                                                <a href="/employee/select-employee?id=${customer.id}"> -
                                                <i class="fas fa-pencil-alt"></i>
                                                </a>
                                                &nbsp; &nbsp;
                                                <a href="/employee/delete-employee?id=${customer.id}" onclick="return confirm('Are you sure you want to delete this customer?');">
                                                    <i class="fas fa-trash"></i>
                                                </a> 
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />

<!-- Initialize DataTable -->
<script>
    $(document).ready(function() {
        $('#supplierTable').DataTable({
            "paging": true,           // Enable pagination
            "ordering": true,         // Enable sorting
            "info": true,             // Show table information
            "searching": true,        // Enable search/filter
            "lengthChange": false,    // Hide the option to change page length
            "language": {
                "search": "Filter records:",  // Change placeholder text for search
            }
        });
    });
</script>
