<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<!-- Link to DataTable and jQuery CDN -->
<link rel="stylesheet"
	href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
<!-- Keep your existing custom CSS -->
<link rel="stylesheet" href="styles.css">

<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script
	src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>


<div class="main-content app-content">
	<div class="my-4 mx-2">
		<!-- Start:: row-1 -->
		<div class="row">
			<div class="col-xl-12 m-25">
				<div class="card custom-card shadow-sm">
					<div
						class="card-header d-flex justify-content-between align-items-center">
						<h5 class="card-title mb-0">Menus List</h5>

					</div>
					<div class="card-body p-0">
						<div class="table-responsive">
							<table id="hotelTable"
								class="table table-bordered table-striped mb-0">
								<thead class="table-dark">
									<tr>
										<th>#</th>
										<th>Sr.No</th>
										<th>Name</th>
										<th>Rate</th>
										
										<th>Action</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="menus" items="${menus}" varStatus="status">
    <tr>
        <td>
            <a href="${pageContext.request.contextPath}/menus/details/${menus.id}">
                <i class="fas fa-eye" style="color: green" id="detailsModal"></i>
            </a>
        </td>
        <td>${status.index+1}</td>
        <td>${menus.menuName}</td>
        <td>${menus.menuRate}</td>
        <td>
            <a href="${pageContext.request.contextPath}/menus/update/${menus.id}">
                <i class="fas fa-edit" style="color: red"></i>
            </a>
            <a href="${pageContext.request.contextPath}/menus/deactivateMenu/${menus.id}" onclick="return confirm('Are you sure you want to delete this menu?');">
                <i class="fas fa-trash" style="color: red"></i>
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
		$('#hotelTable').DataTable({
			"paging" : true, // Enable pagination
			"ordering" : true, // Enable sorting
			"info" : true, // Show table information
			"searching" : true, // Enable search/filter
			"lengthChange" : false, // Hide the option to change page length
			"language" : {
				"search" : "Filter records:", // Change placeholder text for search
			}
		});
	});
</script>







