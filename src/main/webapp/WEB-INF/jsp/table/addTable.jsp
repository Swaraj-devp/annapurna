<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="../modules/header.jsp" />
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/5.3.0/css/bootstrap.min.css"
	rel="stylesheet">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/css/bootstrap-select.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/js/bootstrap-select.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
.row{
margin-left:200px;
}
#TableForm{

height: 250px;
margin-left: 10px;

}
</style>

<div class="main-content app-content">
	<div class="container-fluid my-4">
		<div class="row">
			<div class="col-xl-6">
				<div class="card custom-card">
					<div class="card-header justify-content-between">
						<div class="card-title">Add Table</div>
					</div>
					<div class="card-body">
						<form id="TableForm" action="#" method="post">

							<div class="col-xl-12 mb-4">
								<label for="hotelId" class="form-label">Hotel Name:</label> 
                                <select class="selectpicker form-control" id="hotelId" name="hotel" multiple required>
									<c:forEach var="hotel" items="${hotel}">
										<option value="${hotel.id}">${hotel.name}</option>
									</c:forEach>
								</select> 
                                
							</div>

							<div class="col-xl-12 mb-4">
								<label for="TableDropdown" class="form-label">No Of Table:</label> 
                                <select class="selectpicker form-control" id="TableDropdown" name="table" multiple required>
									<c:forEach var="table" items="${table}">
										<option value="${table.id}">${table.name}</option>
									</c:forEach>
								</select> 
                                
							</div>
					
				
					<div class="col-xl-4 mt-4 ">
                                <input type="submit" class="btn btn-primary btn-sm" value="Submit" />
                                 <button type="reset" class="btn btn-danger btn-sm" >cancel</button>
                            </div>
					</form>
				</div>
			</div>
		</div>
	</div>
</div>
</div>


<jsp:include page="../modules/footer.jsp" />
