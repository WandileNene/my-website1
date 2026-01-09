<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Sites.aspx.cs" Inherits="MES_M4.Sites" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sites</title>
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <style>
/*        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-image: url('Images/survey_bg.jpg');
            background-size: cover; 
            background-position: center;
        }*/
        .header-section {
            background-color: rgba(255,255,255,0.8);
            padding: 30px 0;
            margin : 30px, 30px , 30px 30px;
        }
        .filters-section {
            background-color: rgba(255,255,255,0.8);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        .filter-row {
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }
        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 5px;
            flex: 1;
        }
        .filter-label {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 0;
            white-space: nowrap;
            font-size: 0.9rem;
        }
        .filter-input {
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 10px 12px;
            font-size: 0.9rem;
            width: 100%;
            transition: all 0.3s ease;
        }
        .filter-input:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        .filter-input::placeholder {
            color: #6c757d;
            opacity: 0.7;
        }
        .site-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        .site-card {
            background-color: rgba(255,255,255,0.8);
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 25px;
            transition: all 0.3s ease;
            border: 1px solid #e9ecef;
        }
        .site-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .site-title {
            font-size: 1.4rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 15px;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
        }
        .site-info {
            margin-bottom: 20px;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            padding: 5px 0;
        }
        .info-label {
            font-weight: 600;
            color: #34495e;
            min-width: 100px;
        }
        .info-value {
            color: #2c3e50;
            text-align: right;
            flex: 1;
        }
        .address {
            background: #f8f9fa;
            padding: 12px;
            border-radius: 8px;
            margin: 15px 0;
            border-left: 4px solid #3498db;
        }
        .view-details-btn {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 8px;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s ease;
            font-size: 1rem;
            cursor: pointer;
        }
        .view-details-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.4);
        }
        .redBtn {
            background-color: red;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 10px; /* soft edges */
            cursor: pointer;
        }
        .redBtn:hover {
            opacity: 0.8;
        }
        /* Modal Styles */
        .modal-header {
            background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
            color: white;
            border-bottom: none;
            padding: 20px 25px;
        }
        .modal-title {
            font-weight: 700;
            font-size: 1.5rem;
        }
        .modal-body {
            padding: 0;
        }
        .detail-section {
            padding: 25px;
            border-bottom: 1px solid #e9ecef;
            margin-bottom: 0;
        }
        .detail-section:last-child {
            border-bottom: none;
        }
        .detail-section h6 {
            color: #2c3e50;
            font-weight: 700;
            margin-bottom: 20px;
            font-size: 1.2rem;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
        }
        .detail-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 15px;
        }
        .detail-item {
            display: flex;
            flex-direction: column;
            padding: 12px;
            background: #f8f9fa;
            border-radius: 8px;
            border-left: 4px solid #3498db;
        }
        .detail-label {
            font-weight: 600;
            color: #2c3e50;
            font-size: 0.9rem;
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .detail-value {
            color: #495057;
            font-size: 1rem;
            line-height: 1.4;
        }
        .long-text {
            grid-column: 1 / -1;
        }
        .long-text .detail-value {
            min-height: 60px;
            padding: 10px;
            background: white;
            border-radius: 4px;
            border: 1px solid #dee2e6;
        }
        .image-gallery {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }
        .gallery-image {
            width: 100%;
            height: 150px;
            object-fit: cover;
            border-radius: 8px;
            transition: transform 0.3s ease;
            border: 2px solid #e9ecef;
        }
        .gallery-image:hover {
            transform: scale(1.05);
            border-color: #3498db;
        }
        .survey-types-container {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 10px;
        }
        .survey-type-badge {
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
            color: white;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        .sketch-container {
            text-align: center;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
            border: 2px dashed #dee2e6;
        }
        .sketch-image {
            max-width: 100%;
            max-height: 300px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .no-data {
            text-align: center;
            color: #6c757d;
            font-style: italic;
            padding: 30px;
            background: #f8f9fa;
            border-radius: 8px;
            border: 2px dashed #dee2e6;
        }
        #loadingSpinner {
            padding: 40px;
        }
        .reset-filters {
            text-align: center;
            margin-top: 15px;
        }
        .reset-link {
            color: #3498db;
            text-decoration: none;
            font-size: 0.9rem;
            cursor: pointer;
        }
        .reset-link:hover {
            text-decoration: underline;
            color: #2980b9;
        }

        /* Mobile Responsive */
        @media (max-width: 768px) {
            .filter-row {
                flex-direction: column;
                gap: 10px;
            }
            .filter-group {
                width: 100%;
            }
            .site-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar navbar-expand-lg navbar-dark fixed-top shadow-sm" style="background-color: #003366;">
        <div class="container-fluid d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center">
                <img runat="server" src="Images/MESLogo.jpeg" alt="MES Logo" />
                <span class="navbar-brand mb-0 h5 text-white" style="margin-left:40px">Survey Management System</span>
            </div>
            <div>
                <a href="LoggedInViewer.aspx" style="text-decoration: none; color: #007bff;">&larr; Back to Menu</a>
            </div>
            <div class="d-flex align-items-center text-black">
                <span class="me-3">Logged in as: <strong><%= Session["Email"] %></strong></span>
                <a href="Home.aspx" title="Logout" class="text-black ms-3" onclick="return confirm('Are you sure you want to log out?')">
                    <i class="bi bi-box-arrow-right" style="font-size: 1.5rem;"></i>
                </a>
            </div>
        </div>
    </div>
    <form id="form1" runat="server">
        <!-- Header Section -->
        

        <div style="margin:110px 25px 30px 25px">
            <!-- Filters Section -->
            
            <div class="filters-section">
                <div>
                    <h1 class="text-center mb-3">Sites</h1>
                    <p class="text-center lead mb-0">Browse and manage all survey sites</p>
                </div>
                <br />
                <hr />
                <div class="filter-row">
                    <!-- Customer ID Filter -->
                    <div class="filter-group">
                        <span class="filter-label">Customer ID</span>
                        <input type="text" id="txtCustomerId" class="filter-input" placeholder="Filter by Customer ID..." />
                    </div>
                    
                    <!-- Site ID Filter -->
                    <div class="filter-group">
                        <span class="filter-label">Site ID</span>
                        <input type="text" id="txtSiteId" class="filter-input" placeholder="Filter by Site ID..." />
                    </div>
                    
                    <!-- Address Filter -->
                    <div class="filter-group">
                        <span class="filter-label">Address or Site Name</span>
                        <input type="text" id="txtAddress" class="filter-input" placeholder="Filter by address or site name..." />
                    </div>
                </div>
                <div class="reset-filters">
                    <a class="reset-link" onclick="resetFilters()">Clear all filters</a>
                </div>
            </div>

            <!-- Sites Grid -->
            <div class="site-grid">
                <asp:Repeater ID="rptSite" runat="server">
                    <ItemTemplate>
                        <div class="site-card" 
                             data-customerid='<%# Eval("CustomerID") %>'
                             data-siteid='<%# Eval("SiteID") %>'
                             data-address='<%# GetFormattedAddress(Container.DataItem) %>'
                             data-sitename='<%# Eval("SiteName") %>'>
                            <div class="site-title"><%# Eval("SiteName") %></div>
                            <div class="site-info">
                                <div class="info-row">
                                    <span class="info-label">Customer ID:</span>
                                    <span class="info-value"><%# Eval("CustomerID") %></span>
                                </div>
                                <div class="info-row">
                                    <span class="info-label">Site ID:</span>
                                    <span class="info-value"><%# Eval("SiteID") %></span>
                                </div>
                                <div class="address">
                                    <strong>Address:</strong><br />
                                    <%# GetFormattedAddress(Container.DataItem) %>
                                </div>
                            </div>
                            <button type="button" class="view-details-btn" 
                                    data-siteid='<%# Eval("SiteID") %>'
                                    data-sitename='<%# Eval("SiteName") %>'
                                    data-customerid='<%# Eval("CustomerID") %>'
                                    data-owner='<%# Eval("Owner") %>'
                                    data-address='<%# GetFormattedAddress(Container.DataItem) %>'
                                    data-terrain='<%# Eval("TerrainType") %>'
                                    data-soil='<%# Eval("SoilType") %>'
                                    data-zoning='<%# Eval("Zoning") %>'
                                    data-elevation='<%# Eval("Elevation") %>'
                                    data-infrastructure='<%# Eval("InfrastructureDetails") %>'
                                    data-visual='<%# Eval("VisualDescription") %>'
                                    data-observed='<%# Eval("ObservedFeatures") %>'
                                    data-status='<%# Eval("Status") %>'
                                    data-date='<%# Eval("DateUploaded", "{0:yyyy-MM-dd}") %>'
                                    onclick='openModalFromButton(this)'>
                                View Details
                            </button>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- No Results Message -->
            <div id="noResults" class="text-center py-5" style="display: none;">
                <div class="alert alert-warning">
                    <h4>No Sites Found</h4>
                    <p>No sites match your current filters. Try adjusting your search criteria.</p>
                    <button class="btn btn-outline-warning btn-sm" onclick="resetFilters()">Clear Filters</button>
                </div>
            </div>

            <!-- No Sites Message (from database) -->
            <asp:Panel ID="pnlNoSites" runat="server" Visible="false" CssClass="text-center py-5">
                <div class="alert alert-info">
                    <h4>No Sites Found</h4>
                    <p>There are currently no sites available in the database.</p>
                </div>
            </asp:Panel>
        </div>

        <!-- Site Details Modal -->
        <div class="modal fade" id="siteDetailsModal" tabindex="-1" aria-labelledby="siteDetailsLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="siteDetailsLabel">Site Details</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div id="siteDetailsContent">
                            <!-- Loading Spinner -->
                            <div id="loadingSpinner" class="text-center py-5">
                                <div class="spinner-border text-primary" role="status">
                                    <span class="visually-hidden">Loading...</span>
                                </div>
                                <p class="mt-3 text-muted">Loading site details...</p>
                            </div>

                            <!-- Content will be populated by JavaScript -->
                            <div id="siteDetailsData" style="display: none;">
                                <!-- Site Information -->
                                <div class="detail-section">
                                    <h6>📋 Site Information</h6>
                                    <div class="detail-grid">
                                        <div class="detail-item">
                                            <span class="detail-label">Site Name</span>
                                            <span class="detail-value" id="siteName"></span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">Customer ID</span>
                                            <span class="detail-value" id="customerId"></span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">Site Owner</span>
                                            <span class="detail-value" id="owner"></span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">Status</span>
                                            <span class="detail-value" id="status"></span>
                                        </div>
                                        <div class="detail-item long-text">
                                            <span class="detail-label">Address</span>
                                            <span class="detail-value" id="siteAddress"></span>
                                        </div>
                                    </div>
                                </div>

                                <!-- Site Characteristics -->
                                <div class="detail-section">
                                    <h6>🏞️ Site Characteristics</h6>
                                    <div class="detail-grid">
                                        <div class="detail-item">
                                            <span class="detail-label">Terrain Type</span>
                                            <span class="detail-value" id="terrainType"></span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">Soil Type</span>
                                            <span class="detail-value" id="soilType"></span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">Zoning Info</span>
                                            <span class="detail-value" id="zoningInfo"></span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">Elevation</span>
                                            <span class="detail-value" id="siteElevation"></span>
                                        </div>
                                        <div class="detail-item long-text">
                                            <span class="detail-label">Infrastructure Details</span>
                                            <span class="detail-value" id="infrastructure"></span>
                                        </div>
                                        <div class="detail-item long-text">
                                            <span class="detail-label">Visual Description</span>
                                            <span class="detail-value" id="visualDescription"></span>
                                        </div>
                                        <div class="detail-item long-text">
                                            <span class="detail-label">Observed Features</span>
                                            <span class="detail-value" id="observedFeatures"></span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">Date Uploaded</span>
                                            <span class="detail-value" id="dateUploaded"></span>
                                        </div>
                                    </div>
                                </div>

                                <!-- Site Sketch -->
                                <div class="detail-section">
                                    <h6>📐 Site Sketch</h6>
                                    <div class="sketch-container">
                                        <img id="siteSketch" class="sketch-image" src="" alt="Site Sketch" 
                                             onerror="this.style.display='none'" style="display: none;" />
                                        <div id="noSketch" class="no-data">
                                            <p>No site sketch available</p>
                                        </div>
                                    </div>
                                </div>

                                <!-- Survey Types -->
                                <div class="detail-section">
                                    <h6>🔍 Survey Types Conducted</h6>
                                    <div id="surveyTypesList" class="survey-types-container"></div>
                                    <div id="noSurveyTypes" class="no-data" style="display: none;">
                                        <p>No survey types recorded for this site</p>
                                    </div>
                                </div>

                                <!-- Survey Images -->
                                <div class="detail-section">
                                    <h6>📷 Survey Images</h6>
                                    <div class="image-gallery" id="surveyImages"></div>
                                    <div id="noSurveyImages" class="no-data" style="display: none;">
                                        <p>No survey images available for this site</p>
                                    </div>
                                </div>
                            </div>

                            <!-- Error Message -->
                            <div id="errorMessage" class="alert alert-danger m-3" style="display: none;">
                                <h6>❌ Error Loading Site Details</h6>
                                <p id="errorText" class="mb-0"></p>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script>
        // Filter functionality - real-time as user types
        function applyFilters() {
            var customerId = $('#txtCustomerId').val().trim().toLowerCase();
            var siteId = $('#txtSiteId').val().trim().toLowerCase();
            var address = $('#txtAddress').val().trim().toLowerCase();

            var visibleCount = 0;

            $('.site-card').each(function () {
                var $card = $(this);

                // Get data attributes
                var cardCustomerId = ($card.data('customerid') || '').toString().toLowerCase();
                var cardSiteId = ($card.data('siteid') || '').toString().toLowerCase();
                var cardAddress = ($card.data('address') || '').toString().toLowerCase();
                var cardSiteName = ($card.data('sitename') || '').toString().toLowerCase();

                var matchesCustomerId = !customerId || cardCustomerId.includes(customerId);
                var matchesSiteId = !siteId || cardSiteId.includes(siteId);
                var matchesAddress = !address || cardAddress.includes(address) || cardSiteName.includes(address);

                if (matchesCustomerId && matchesSiteId && matchesAddress) {
                    $card.show();
                    visibleCount++;
                } else {
                    $card.hide();
                }
            });

            // Show/hide no results message
            if (visibleCount === 0) {
                $('#noResults').show();
            } else {
                $('#noResults').hide();
            }
        }

        function resetFilters() {
            // Clear all filter inputs
            $('#txtCustomerId').val('');
            $('#txtSiteId').val('');
            $('#txtAddress').val('');

            // Show all cards
            $('.site-card').show();
            $('#noResults').hide();
        }

        // Modal functionality
        function openModalFromButton(button) {
            // Get all data from button attributes
            var $button = $(button);
            var siteData = {
                SiteID: $button.data('siteid'),
                SiteName: $button.data('sitename'),
                CustomerID: $button.data('customerid'),
                Owner: $button.data('owner'),
                Address: $button.data('address'),
                TerrainType: $button.data('terrain'),
                SoilType: $button.data('soil'),
                ZoningInfo: $button.data('zoning'),
                SiteElevation: $button.data('elevation'),
                Infrastructure: $button.data('infrastructure'),
                VisualDescription: $button.data('visual'),
                ObservedFeatures: $button.data('observed'),
                Status: $button.data('status'),
                DateUploaded: $button.data('date')
            };

            // Show modal IMMEDIATELY
            $('#siteDetailsModal').modal('show');

            // Populate basic data INSTANTLY
            populateModalData(siteData);

            // Load survey images and types via AJAX
            loadSurveyMedia(siteData.SiteID);
        }

        function loadSurveyMedia(siteId) {
            // Show loading states
            $('#surveyImages').html('<div class="text-center py-3"><div class="spinner-border spinner-border-sm"></div> Loading images...</div>');
            $('#surveyTypesList').html('<div class="text-center"><div class="spinner-border spinner-border-sm"></div> Loading survey types...</div>');

            $.ajax({
                type: "POST",
                url: "Sites.aspx/GetSurveyMedia",
                data: JSON.stringify({ siteId: siteId }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    if (response.d.Error) {
                        $('#surveyImages').html('<div class="alert alert-warning">Error: ' + response.d.Error + '</div>');
                        $('#surveyTypesList').html('<div class="alert alert-warning">Error loading survey types</div>');
                        return;
                    }

                    var data = response.d;
                    populateSurveyMedia(data);
                },
                error: function (xhr, status, error) {
                    $('#surveyImages').html('<div class="alert alert-warning">Failed to load images: ' + error + '</div>');
                    $('#surveyTypesList').html('<div class="alert alert-warning">Failed to load survey types</div>');
                }
            });
        }

        function populateSurveyMedia(data) {
            // Populate survey types
            var $typesList = $('#surveyTypesList');
            var $noTypes = $('#noSurveyTypes');

            if (data.SurveyTypes && data.SurveyTypes.length > 0) {
                $typesList.empty();
                data.SurveyTypes.forEach(function (type) {
                    $typesList.append('<span class="survey-type-badge">' + type + '</span>');
                });
                $noTypes.hide();
            } else {
                $typesList.empty();
                $noTypes.show();
            }

            // Populate survey images
            var $imagesContainer = $('#surveyImages');
            var $noImages = $('#noSurveyImages');

            if (data.SurveyImages && data.SurveyImages.length > 0) {
                $imagesContainer.empty();

                data.SurveyImages.forEach(function (img, index) {
                    if (img.Image && img.Image !== "") {
                        var imageUrl = img.Image;

                        // Fix image path if needed
                        if (imageUrl.startsWith("~/")) {
                            imageUrl = imageUrl.substring(2);
                        }
                        if (!imageUrl.startsWith("http") && !imageUrl.startsWith("/")) {
                            imageUrl = "/" + imageUrl;
                        }

                        var imageHtml =
                            '<div class="image-item">' +
                            '<img src="' + imageUrl + '" class="gallery-image" alt="Survey Image ' + (index + 1) + '" ' +
                            'onerror="this.parentNode.style.display=\'none\'" />' +
                            '<div class="image-caption text-center small text-muted mt-1">' + (img.DateUploaded || 'Unknown date') + '</div>' +
                            '</div>';

                        $imagesContainer.append(imageHtml);
                    }
                });
                $noImages.hide();
            } else {
                $imagesContainer.empty();
                $noImages.show();
            }
        }

        function populateModalData(data) {
            // Update modal with loaded data - INSTANTLY!
            $('#siteDetailsLabel').text('Site Details - ' + (data.SiteName || 'Unknown'));
            $('#siteName').text(data.SiteName || 'Not specified');
            $('#customerId').text(data.CustomerID || 'Not specified');
            $('#owner').text(data.Owner || 'Not specified');
            $('#siteAddress').text(data.Address || 'No address provided');
            $('#terrainType').text(data.TerrainType || 'Not specified');
            $('#soilType').text(data.SoilType || 'Not specified');
            $('#zoningInfo').text(data.ZoningInfo || 'Not specified');
            $('#siteElevation').text(data.SiteElevation ? data.SiteElevation + 'm' : 'Not specified');
            $('#infrastructure').text(data.Infrastructure || 'No infrastructure details');
            $('#visualDescription').text(data.VisualDescription || 'No visual description');
            $('#observedFeatures').text(data.ObservedFeatures || 'No observed features');
            $('#dateUploaded').text(data.DateUploaded || 'Date not available');

            var status = data.Status || 'Unknown';
            var statusElement = $('#status');
            statusElement.text(status);
            statusElement.removeClass('text-success text-warning text-danger text-secondary');

            if (status.toLowerCase() === 'active') statusElement.addClass('text-success');
            else if (status.toLowerCase() === 'pending') statusElement.addClass('text-warning');
            else if (status.toLowerCase() === 'inactive') statusElement.addClass('text-danger');
            else statusElement.addClass('text-secondary');

            $('#loadingSpinner').hide();
            $('#siteDetailsData').show();
        }

        // Real-time filtering as user types
        $(document).ready(function () {
            // Apply filters immediately when page loads (in case there are values in the inputs)
            applyFilters();

            // Real-time filtering with debounce
            var filterTimeout;
            $('.filter-input').on('input', function () {
                clearTimeout(filterTimeout);
                filterTimeout = setTimeout(applyFilters, 300);
            });

            // Allow Enter key to apply filters (though it's real-time now)
            $('.filter-input').on('keypress', function (e) {
                if (e.which === 13) { // Enter key
                    applyFilters();
                }
            });
        });
    </script>
</body>
</html>