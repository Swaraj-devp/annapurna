<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="../modules/header.jsp" />
<link href="https://stackpath.bootstrapcdn.com/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">

<!-- Defer scripts for proper loading -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js" defer></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" defer></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/css/bootstrap-select.min.css" rel="stylesheet" defer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/js/bootstrap-select.min.js" defer></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11" defer></script>

<style type="text/css">
    .table-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        margin-bottom: 20px;
    }
    .table-card {
        width: 18%; /* 5 tables per row */
        height: 150px;
        border-radius: 50%; /* Circular table */
        display: flex;
        align-items: center;
        justify-content: center;
        margin-bottom: 20px;
        font-size: 1.5rem;
        font-weight: bold;
        color: #333; /* Dark text */
        position: relative;
        border: 3px solid; /* Outline for table */
        transition: transform 0.3s ease;
    }
    .table-card:hover {
        transform: scale(1.05); /* Slight zoom effect on hover */
    }
    .table-status {
        position: absolute;
        bottom: 10px;
        left: 50%;
        transform: translateX(-50%);
        font-size: 0.9rem;
        font-weight: normal;
        color: #333; /* Dark text for status */
    }
    /* Subtle shadow and gradient background */
    .table-card::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        border-radius: 50%;
        background: radial-gradient(circle, rgba(255,255,255,0.9), rgba(240,240,240,0.9));
        z-index: -1;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    }

    /* Different outline colors for statuses */
    .free {
        border-color: green;
    }
    .engaged {
        border-color: red;
    }
    .reserved {
        border-color: orange;
    }

</style>

<div class="main-content app-content">
    <div class="container-fluid my-2">
        <div class="row justify-content-center">
            <div class="col-xl-10 col-lg-12">
                <div class="card custom-card">
                    <div class="card-header bg-primary text-white">
                        <div class="card-title">View Tables for Hotel</div>
                    </div>
                    <div class="card-body">
                        <form id="hotelTableForm" action="#" method="post">
                            <div class="table-container">
                                <!-- Iterate over the number of tables -->
                                <c:forEach var="i" begin="1" end="${numberOfTable}">
                                    <div class="table-card ${i % 3 == 0 ? 'engaged' : i % 2 == 0 ? 'free' : 'reserved'}" 
                                         data-table-number="${i}">
                                        Table ${i}
                                        <span class="table-status">
                                            ${i % 3 == 0 ? 'Engaged' : i % 2 == 0 ? 'Free' : 'Reserved'}
                                        </span>
                                    </div>
                                </c:forEach>
                            </div>
                            
                            <!-- Submit Button -->
                            <div class="d-flex justify-content-end mt-4">
                                <button type="submit" class="btn btn-primary">Submit</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script defer>
    $(document).ready(function() {
        // Event listener for free tables
        $('.free').on('click', function() {
        	 window.location.href = '/order';
        });

        
    });
</script>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/footer.jsp" />
