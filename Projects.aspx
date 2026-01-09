<%@ Page Title="Our Projects" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Projects.aspx.cs" Inherits="MES_M4.Projects" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin: 10px 15px 10px 15px">
    <div class="bg-section">
        <div class="row" style="height: 500px">
             <section class="col-md-6 d-flex align-items-center text-start">
                <img runat="server" src="Images/MESMainLogoInvi.png" alt="MES LOGO" height="350" width="400" />
            </section>
            <section class="col-md-6 d-flex  align-items-center">
                <h1 style="font-size: 130px; font-weight: bold; font-family: 'Poppins', sans-serif;color: #001f3f;">Our Projects</h1>
            </section>
        </div>
    </div>
    <div class="section-header mission-section" style="padding: 40px; margin-top: 70px;" >
        <h2 class="section-title">Our Projects</h2>
        <p class="section-subtitle">Showcasing our expertise in landmark surveying and engineering projects.</p>
    </div>

    <div class="projects-section py-5" >
        
        
        <div class="row mb-5">
            
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="project-card" style="background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); transition: all 0.3s ease; height: 100%;">
                    <div class="project-image" style="height: 250px; overflow: hidden;">
                        <img src='<%= ResolveUrl("~/Images/emondlo.png") %>' 
                             alt="Obsidian Bank Project" 
                             style="width: 100%; height: 100%; object-fit: cover; transition: transform 0.3s ease;">
                    </div>
                    <div class="project-content p-4">
                        <h4 style="font-weight: 700; color: #333; margin-bottom: 10px; font-size: 1.3rem;">EMONDLO TAXI RANK</h4>
                        <p style="color: #666; margin-bottom: 15px; line-height: 1.6;">Topographic survey and precision measurements for taxi rank construction </p>
                        <div class="project-features">
                            <span class="feature-badge" style="background: #e3f2fd; color: #0094ff; padding: 4px 12px; border-radius: 20px; font-size: 0.85rem; font-weight: 600; display: inline-block; margin-right: 8px; margin-bottom: 8px;">Structural Survey</span>
                            <span class="feature-badge" style="background: #e3f2fd; color: #0094ff; padding: 4px 12px; border-radius: 20px; font-size: 0.85rem; font-weight: 600; display: inline-block; margin-right: 8px; margin-bottom: 8px;">Topographic Mapping</span>
                        </div>
                    </div>
                </div>
            </div>

            
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="project-card" style="background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); transition: all 0.3s ease; height: 100%;">
                    <div class="project-image" style="height: 250px; overflow: hidden;">
                        <img src='<%= ResolveUrl("~/Images/jozini.png") %>' 
                             alt="Eureka Vision Theater Project" 
                             style="width: 100%; height: 100%; object-fit: cover; transition: transform 0.3s ease;">
                    </div>
                    <div class="project-content p-4">
                        <h4 style="font-weight: 700; color: #333; margin-bottom: 10px; font-size: 1.3rem;">JOZINI SHEMULA BULK PIPE</h4>
                        <p style="color: #666; margin-bottom: 15px; line-height: 1.6;">Topographic surveying and land assemssment precision measurements for Jozini pipeline construction.</p>
                        <div class="project-features">
                            <span class="feature-badge" style="background: #e3f2fd; color: #0094ff; padding: 4px 12px; border-radius: 20px; font-size: 0.85rem; font-weight: 600; display: inline-block; margin-right: 8px; margin-bottom: 8px;">Topographic Survey</span>
                            
                        </div>
                    </div>
                </div>
            </div>

            
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="project-card" style="background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); transition: all 0.3s ease; height: 100%;">
                    <div class="project-image" style="height: 250px; overflow: hidden;">
                        <img src='<%= ResolveUrl("~/Images/ezimbileni.png") %>' 
                             alt="Roseton Building Project" 
                             style="width: 100%; height: 100%; object-fit: cover; transition: transform 0.3s ease;">
                    </div>
                    <div class="project-content p-4">
                        <h4 style="font-weight: 700; color: #333; margin-bottom: 10px; font-size: 1.3rem;">EZIMBILINI SETTLEMENT ROAD</h4>
                        <p style="color: #666; margin-bottom: 15px; line-height: 1.6;">Road development engineering survey and land assessment for modern urban living spaces.</p>
                        <div class="project-features">
                            <span class="feature-badge" style="background: #e3f2fd; color: #0094ff; padding: 4px 12px; border-radius: 20px; font-size: 0.85rem; font-weight: 600; display: inline-block; margin-right: 8px; margin-bottom: 8px;">Topographical Survey</span>
                            <span class="feature-badge" style="background: #e3f2fd; color: #0094ff; padding: 4px 12px; border-radius: 20px; font-size: 0.85rem; font-weight: 600; display: inline-block; margin-right: 8px; margin-bottom: 8px;">Land Development</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div></div>
</asp:Content>