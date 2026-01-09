<%@ Page Title="Our Services" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Services.aspx.cs" Inherits="MES_M4.Services" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin: 10px 15px 10px 15px">
    <div class="bg-section">
        <div class="row" style="height: 500px">
             <section class="col-md-6 d-flex align-items-center text-start">
                <img runat="server" src="Images/MESMainLogoInvi.png" alt="MES LOGO" height="350" width="400" />
            </section>
            <section class="col-md-6 d-flex  align-items-center">
                <h1 style="font-size: 130px; font-weight: bold; font-family: 'Poppins', sans-serif;color: #001f3f;">Services</h1>
            </section>
        </div>
    </div>
    <div class="section-header mission-section">
        <h2 class="section-title">Our Expertise</h2>
        <p class="section-subtitle">Discover our expertise.</p>
    </div>
    <div class="custom-tab-pane-home">
        <div class="expertise-list">
            <div class="expertise-item">
                <div class="expertise-icon">
                    <i class="fas fa-drafting-compass"></i>
                </div>
                <h4>Topographic Surveying</h4>
                <p>Detailed land mapping, terrain analysis, and 3D modeling for construction and development projects.</p>
            </div>
    
            <div class="expertise-item">
                <div class="expertise-icon">
                    <i class="fas fa-road"></i>
                </div>
                <h4>Engineering Surveys</h4>
                <p>Precision measurements for infrastructure development, road construction, and utility mapping.</p>
            </div>
    
            <div class="expertise-item">
                <div class="expertise-icon">
                    <i class="fas fa-building"></i>
                </div>
                <h4>Structural Surveying</h4>
                <p>Comprehensive building assessments, structural integrity evaluations, and foundation mapping.</p>
            </div>
    
            <div class="expertise-item">
                <div class="expertise-icon">
                    <i class="fas fa-map-marked-alt"></i>
                </div>
                <h4>Land Development</h4>
                <p>Complete land assessment, subdivision planning, and development planning services.</p>
            </div>
    
            <div class="expertise-item">
                <div class="expertise-icon">
                    <i class="fas fa-ruler-combined"></i>
                </div>
                <h4>Cadastral Surveying</h4>
                <p>Property boundary determination, title surveys, and legal land documentation.</p>
            </div>
    
            <div class="expertise-item">
                <div class="expertise-icon">
                    <i class="fas fa-satellite"></i>
                </div>
                <h4>GIS & Mapping</h4>
                <p>Advanced geographic information systems, digital mapping, and spatial data analysis.</p>
            </div>
        </div>
    </div></div>
</asp:Content>
