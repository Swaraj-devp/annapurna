<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:include page="../modules/header.jsp" />

<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Hotel Details</div>
                    </div>
                    <div class="card-body">
                        <div class="row">
                           
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="hotel_name" class="form-label">Hotel Name:</label>
                                    <p class="form-control-plaintext" id="hotel_name">${hotel.hotel_name}</p>
                                </div>
                            </div>

                            
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="hotel_owner" class="form-label">Hotel Owner:</label>
                                    <p class="form-control-plaintext" id="hotel_owner">${hotel.hotel_owner}</p>
                                </div>
                            </div>

                            
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="contact_no" class="form-label">Contact No:</label>
                                    <p class="form-control-plaintext" id="contact_no">${hotel.contact_no}</p>
                                </div>
                            </div>

                           
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="address" class="form-label">Address:</label>
                                    <p class="form-control-plaintext" id="address">${hotel.address}</p>
                                </div>
                            </div>

                           
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="status" class="form-label">Status:</label>
                                    <p class="form-control-plaintext" id="status">${hotel.status}</p>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
                <div class="card-footer d-none border-top-0"></div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />

