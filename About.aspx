<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"CodeBehind="About.aspx.cs" Inherits="MES_M4.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    
    <div style="margin: 10px 15px 10px 15px">
        <div class="row" style="min-height: 500px">
             <section class="col-md-6 d-flex align-items-center text-start">
                <img runat="server" src="Images/MESMainLogoInvi.png" alt="MES LOGO" height="350" width="400" />
            </section>
            <section class="col-md-6 d-flex  align-items-center">
                <h1 style="font-size: 8vw; font-weight: bold; font-family: 'Poppins', sans-serif;color: #001f3f;">About Us</h1>
            </section>
        </div>
    

    <div class="mission-section">
        <div class="container">
        <div class="mission-content">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <h2 class="section-title-left">Our Mission</h2>
                    <p class="section-text">To provide accurate and reliable surveying and engineering services that meet the highest professional standards, using modern technology to ensure efficiency and precision while building lasting client relationships.</p>
                    
                    <h2 class="section-title-left mt-5">Who We Are</h2>
                    <p class="section-text">We are Mndeni Surveyor and Engineering Inc., a professional surveying and engineering company dedicated to providing accurate, reliable, and innovative solutions for land development, construction, and infrastructure projects.</p>
                    
                    <h2 class="section-title-left mt-5">Company Objectives</h2>
                    <p class="section-text">At Mndeni Surveyor and Engineering Inc., our goal is to provide accurate and reliable surveying and engineering services that meet the highest professional standards. We are committed to delivering quality projects on time and within budget, using modern technology to ensure efficiency and precision.</p>
                </div>
                <div class="col-lg-6">
                    <div class="building-photo">
                        <img src='<%= ResolveUrl("~/Images/equip.jpeg") %>' 
                                alt="Mndeni Surveyors Office Building" 
                                class="img-fluid rounded shadow">
                        <div class="building-caption mt-3">
                            <p>MNDENI ENGINEERING SURVEYORS INC.<br><strong>Precision Involved!</strong></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        </div>
    </div>
    <div class="container">
     <div class="section-header mission-section" style="padding: 40px;"  >
         <h2 class="section-title">Our Values</h2>
         <p class="section-subtitle">Here's our top values in the company.</p>
    </div>

      <div class="custom-tab-pane-home">
          <div class="values-grid-tabbed">
              <div class="value-member-tabbed">
                  <div class="value-icon-tabbed">
                      <i class="fas fa-handshake"></i>
                  </div>
                  <h4>Integrity</h4>
                  <p class="value-description">
                      We uphold the highest ethical standards, delivering honest and reliable 
                      surveying and engineering solutions that build trust and ensure long-term 
                      client relationships.
                  </p>
              </div>
      
              <div class="value-member-tabbed">
                  <div class="value-icon-tabbed">
                      <i class="fas fa-lightbulb"></i>
                  </div>
                  <h4>Innovation</h4>
                  <p class="value-description">
                      We embrace modern technology and creative approaches to provide precise 
                      and efficient services, constantly evolving to meet the changing demands 
                      of the industry.
                  </p>
              </div>
      
              <div class="value-member-tabbed">
                  <div class="value-icon-tabbed">
                      <i class="fas fa-users"></i>
                  </div>
                  <h4>Collaboration</h4>
                  <p class="value-description">
                      We build strong partnerships with clients and stakeholders to achieve 
                      successful project outcomes, working together to overcome challenges 
                      and deliver exceptional results.
                  </p>
              </div>
      
              <div class="value-member-tabbed">
                  <div class="value-icon-tabbed">
                      <i class="fas fa-award"></i>
                  </div>
                  <h4>Excellence</h4>
                  <p class="value-description">
                      We are committed to delivering the highest quality in every project, 
                      paying attention to detail and ensuring precision in all our surveying 
                      and engineering services.
                  </p>
              </div>
          </div>
     </div>
    </div>
    <div class="stats-section">
        <div class="container">
            <div class="stats-container">
                <h3 class="stats-title">Our Track Record</h3>
            
                <div class="stats-horizontal">
                    <div class="stat-item-horizontal">
                        <div class="stat-number-horizontal">2017</div>
                        <div class="stat-label-horizontal">Year Established</div>
                    </div>
                
                    <div class="stat-item-horizontal">
                        <div class="stat-number-horizontal">15</div>
                        <div class="stat-label-horizontal">Skilled Surveyors</div>
                    </div>
                
                    <div class="stat-item-horizontal">
                        <div class="stat-number-horizontal">56+</div>
                        <div class="stat-label-horizontal">Completed Projects</div>
                    </div>
                </div>
            
            
                <div class="company-tagline-compact">
                    <h4>MNDENI ENGINEERING SURVEYORS INC.</h4>
                    <p>Precision Involved!</p>
                </div>
            </div>
        </div>
    </div></div>
</asp:Content>
