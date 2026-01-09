<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="MES_M4.Home" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
        
   <style>
       body {
           margin: 0 !important;
           padding: 0 !important;
           font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
           line-height: 1.6;
       }
       
       html {
          scroll-behavior: smooth;
       }

       .container {
           max-width: 100vw !important;
           width: 100% !important;
           padding: 0 !important;
           margin: 0 !important;
       }

       .row {
            margin-left: 0 !important;
            margin-right: 0 !important;
       }

       .col-lg-12, .col-md-4 {
            padding-left: 5px !important;
            padding-right: 5px !important;
       }
       .container {
            max-width: 100% !important;
            padding-left: 10px !important;
            padding-right: 10px !important;
            margin: 0 !important;
       }

       .body-content {
           max-width: 100% !important;
           padding: 0 10px !important;
       }
       .hero-section {
           background: linear-gradient(rgba(0,0,0,0.0), rgba(0,0,0,0.0)), url('../images/herobackground.jpeg');
           background-size: cover;
           background-position: center;
           background-repeat: no-repeat;
           color: white;
           padding: 0;
           margin-bottom: 0;
           min-height: 400px;
           display: flex;
           align-items: center;
           position: relative;
       }

       .hero-logo {
           position: absolute;
           top: 30px;
           left: 40px;
           z-index: 10;
       }

       .hero-logo img {
           height: 50px;
           width: auto;
       }

       .hero-content {
           text-align: left;
           max-width: 600px;
           padding-left: 120px;
       }

       .hero-title {
           font-size: 5rem;
           font-weight: 700;
           color: #002855;
           margin: 0 0 30px 0;
           text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
           letter-spacing: -1px;
           line-height: 1.1;
       }

       .hero-btn {
           background: white;
           color: #333;
           padding: 12px 35px;
           border: none;
           border-radius: 0;
           font-size: 0.95rem;
           font-weight: 600;
           letter-spacing: 1px;
           text-transform: uppercase;
           cursor: pointer;
           transition: all 0.3s ease;
           display: inline-block;
           text-decoration: none;
       }

       .hero-btn:hover {
           background: #0094ff;
           color: white;
           transform: translateY(-2px);
           box-shadow: 0 5px 15px rgba(0,0,0,0.3);
       }
       .container, .body-content, .hero-section .container {
           max-width: 100% !important;
       }
       .navbar {
           min-height: 50px !important;
           padding: 5px 0 !important;
       }

       .navbar-brand {
           padding: 10px 15px !important;
           font-size: 18px !important;
       }

       .navbar-nav > li > a {
           padding: 15px 10px !important;
       }

       body {
           padding-top: 0px !important;
           margin: 0 !important;
       }
       
       .mission-section {
          background: #f8f9fa;
          padding: 80px 0;
          position: relative;
       }

       .mission-content {
           background: white;
           padding: 50px 40px;
           border-radius: 12px;
           box-shadow: 0 10px 30px rgba(0,0,0,0.08);
           margin-bottom: 30px;
       }

       .section-title-left {
           font-size: 2.2rem;
           font-weight: 700;
           color: #333;
           margin-bottom: 25px;
           text-align: left;
           line-height: 1.3;
           border-bottom: 3px solid #0094ff;
           padding-bottom: 15px;
           letter-spacing: -0.5px;
       }

       .section-text {
           font-size: 1.15rem;
           color: #444;
           line-height: 1.7;
           text-align: left;
           margin-bottom: 30px;
           font-weight: 400;
       }

       .text-content-block {
           background: #f8f9fa;
           padding: 40px;
           border-radius: 10px;
           border-left: 4px solid #0094ff;
       } 

       .text-content-block p {
           font-size: 1.05rem;
           color: #555;
           line-height: 1.7;
           margin-bottom: 20px;
       }

       .text-content-block p:last-child {
            margin-bottom: 0;
       }
      
       .building-photo {
          text-align: center;
          padding: 20px;
       }

       .building-photo img {
          width: 100%;
          max-width: 500px;
          height: auto;
          border-radius: 10px;
          box-shadow: 0 10px 30px rgba(0,0,0,0.2);
          transition: transform 0.3s ease;
       }

       .building-photo img:hover {
          transform: scale(1.02);
       }

       .building-caption {
          margin-top: 15px;
          padding: 10px;
          background: #f8f9fa;
          border-radius: 5px;
          border-left: 3px solid #0094ff;
       }

       .building-caption p {
         margin: 0;
         font-style: italic;
         color: #666;
         font-size: 0.9rem;
       }

       
       .tabbed-section {
           background: linear-gradient(rgba(255,255,255,0.2), rgba(255,255,255,0.2)), url('../images/back1.jpeg');
           background-size: cover;
           background-position: center;
           padding: 80px 40px;
           border-radius: 15px;
           margin: 40px 0;
       }

       .section-header {
           text-align: center;
           margin-bottom: 50px;
       }

       .section-title {
           font-size: 3rem;
           font-weight: 800;
           color: #333;
           margin-bottom: 15px;
           line-height: 1.2;
       }

       .section-subtitle {
           font-size: 1.3rem;
           color: #0094ff;
           font-weight: 600;
           max-width: 600px;
           margin: 0 auto;
           line-height: 1.6;
       }

       .tabs-container {
           margin-top: 40px;
       }

       .nav-tabs {
           border-bottom: 3px solid #e9ecef;
           justify-content: center;
           margin-bottom: 50px;
       }

       .nav-tabs .nav-link {
           border: none;
           padding: 15px 35px;
           font-weight: 600;
           color: #666;
           font-size: 1.1rem;
           border-bottom: 3px solid transparent;
           transition: all 0.3s ease;
           margin: 0 10px;
       }

       .nav-tabs .nav-link:hover {
           color: #0094ff;
           background: transparent;
           border-bottom: 3px solid #0094ff;
       }

       .nav-tabs .nav-link.active {
           color: #0094ff;
           background: transparent;
           border: none;
           border-bottom: 3px solid #0094ff;
       }

       .tab-content {
           background: transparent;
       }

       .tab-pane {
           padding: 20px 0;
       }
       
       .custom-tab-nav {
           display: flex;
           justify-content: center;
           margin-bottom: 50px;
           border-bottom: 3px solid #e9ecef;
           flex-wrap: wrap;
       }

       .custom-tab-btn {
           border: none;
           padding: 15px 35px;
           font-weight: 600;
           color: #666;
           font-size: 1.1rem;
           background: transparent;
           border-bottom: 3px solid transparent;
           transition: all 0.3s ease;
           margin: 0 10px;
           cursor: pointer;
       }

       .custom-tab-btn:hover {
           color: #0094ff;
           border-bottom: 3px solid #0094ff;
       }

       .custom-tab-btn.active {
          color: #0094ff;
          border-bottom: 3px solid #0094ff;
       }


       .custom-tab-pane {
          display: none;
          padding: 20px 0;
          animation: fadeIn 0.5s ease-in;
       }

       .custom-tab-pane.active {
          display: block;
       }

       @keyframes fadeIn {
          from { opacity: 0;transform: translateY(10px) }
          to { opacity: 1; transform: translateY(0)}
       }

       
       .team-grid-tabbed {
           display: grid;
           grid-template-columns: repeat(3, 1fr);
           gap: 30px;
       }

       .team-member-tabbed {
           text-align: center;
           padding: 30px 20px;
           background: rgba(255,255,255,0.95);
           border-radius: 12px;
           box-shadow: 0 5px 20px rgba(0,0,0,0.1);
           transition: all 0.3s ease;
           border: 1px solid #e9ecef;
       }

       .team-member-tabbed:hover {
           transform: translateY(-8px);
           box-shadow: 0 15px 35px rgba(0,0,0,0.15);
       }

       .team-member-tabbed img {
           width: 120px;
           height: 120px;
           object-fit: cover;
           border-radius: 50%;
           margin-bottom: 20px;
           border: 4px solid #f8f9fa;
            background: #f0f0f0;
           box-shadow: 0 4px 15px rgba(0,0,0,0.1);
       }

       .team-member-tabbed h4 {
           font-size: 1.2rem;
           font-weight: 700;
           margin-bottom: 10px;
           color: #333;
       }

       .team-member-tabbed .position {
           color: #0094ff;
           font-weight: 600;
           margin-bottom: 15px;
           font-size: 0.95rem;
       }

       .team-member-tabbed .short-description {
           color: #666;
           font-size: 0.9rem;
           line-height: 1.6;
           text-align: center;
       }

       
       .values-grid-tabbed {
           display: grid;
           grid-template-columns: repeat(2, 1fr);
           gap: 30px;
       }

       .value-member-tabbed {
           text-align: left;
           padding: 30px 25px;
           background: rgba(255,255,255,0.95);
           border-radius: 12px;
           box-shadow: 0 5px 20px rgba(0,0,0,0.1);
           transition: all 0.3s ease;
           border: 1px solid #e9ecef;
           position: relative;
           overflow: hidden;
       }

       .value-member-tabbed:hover {
           transform: translateY(-8px);
           box-shadow: 0 15px 35px rgba(0,0,0,0.15);
       }

       .value-member-tabbed:before {
           content: '';
           position: absolute;
           top: 0;
           left: 0;
           width: 4px;
           height: 100%;
           background: #0094ff;
       }

       .value-icon-tabbed {
           width: 60px;
           height: 60px;
           background: linear-gradient(135deg, #0094ff, #0077cc);
           border-radius: 12px;
           display: flex;
           align-items: center;
           justify-content: center;
           margin-bottom: 20px;
           box-shadow: 0 4px 15px rgba(0,148,255,0.3);
       }

       .value-icon-tabbed i {
           color: white;
           font-size: 1.5rem;
       }

       .value-member-tabbed h4 {
           font-size: 1.3rem;
           font-weight: 700;
           margin-bottom: 15px;
           color: #333;
       }

       .value-member-tabbed .value-description {
           color: #666;
           font-size: 0.95rem;
           line-height: 1.6;
           text-align: left;
           margin-bottom: 0;
       }

       
       .expertise-list {
           display: grid;
           grid-template-columns: repeat(2, 1fr);
           gap: 25px;
       }

       .expertise-item {
           background: rgba(255,255,255,0.95);
           padding: 25px;
           border-radius: 12px;
           box-shadow: 0 5px 20px rgba(0,0,0,0.1);
           transition: all 0.3s ease;
           border-left: 4px solid #0094ff;
       }

       .expertise-item:hover {
           transform: translateX(10px);
           box-shadow: 0 8px 25px rgba(0,0,0,0.15);
       }

       .expertise-icon {
           width: 50px;
           height: 50px;
           background: linear-gradient(135deg, #0094ff, #0077cc);
           border-radius: 10px;
           display: flex;
           align-items: center;
           justify-content: center;
           margin-bottom: 15px;
       }

       .expertise-icon i {
           color: white;
           font-size: 1.3rem;
       }

       .expertise-item h4 {
           font-size: 1.2rem;
           font-weight: 700;
           margin-bottom: 10px;
           color: #333;
       }

       .expertise-item p {
           color: #666;
           font-size: 0.9rem;
           line-height: 1.5;
           margin-bottom: 0;
       }

      
       .projects-section {
           background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
           padding: 80px 0;
       }

       .projects-main-title {
           font-size: 2.8rem;
           font-weight: 800;
           color: #333;
           margin-bottom: 1rem;
       }

       .projects-subtitle {
           font-size: 1.2rem;
           color: #666;
           max-width: 700px;
           margin: 0 auto;
       }

       .project-row {
           margin-bottom: 60px;
       }

       .project-image-large {
           border-radius: 15px;
           overflow: hidden;
           box-shadow: 0 15px 35px rgba(0,0,0,0.1);
           transition: all 0.3s ease;
       }

       .project-image-large:hover {
           transform: translateY(-5px);
           box-shadow: 0 20px 40px rgba(0,0,0,0.15);
       }

       .project-image-large img {
           width: 100%;
           height: 400px;
           object-fit: cover;
           transition: transform 0.5s ease;
       }

       .project-image-large:hover img {
           transform: scale(1.05);
       }

       .project-details {
           padding: 30px;
       }

       .project-features .feature-item {
           margin-bottom: 10px;
       }

       
       .stats-section {
           background: linear-gradient(135deg, #003d82 0%, #003d82 100%);
           color: white;
           padding: 30px 0;
           border-radius: 8px;
           margin: 20px 0;
       }

       .stats-container {
           text-align: center;
       }

       .stats-title {
           font-size: 1.5rem;
           font-weight: 700;
           margin-bottom: 20px;
           color: white;
       }
       .stats-horizontal {
           display: flex;
           justify-content: space-around;
           align-items: center;
           flex-wrap: wrap;
       }
       .stat-item-horizontal {
           flex: 1;
           min-width: 120px;
           padding: 10px 5px;
           transition: all 0.3s ease;
       }

       .stat-number-horizontal {
           font-size: 2.2rem;
           font-weight: 800;
           color: #0094ff;
           line-height: 1;
           margin-bottom: 5px;
       }
       .stat-label-horizontal {
           font-size: 0.9rem;
           color: rgba(255,255,255,0.9);
           font-weight: 600;
           margin-bottom: 3px;
       }

       .company-tagline-compact {
          border-top: 1px solid #0094ff;
          padding-top: 15px;
          margin-top: 20px;
       }

       .company-tagline-compact h4 {
          font-size: 1.2rem;
          margin-bottom: 5px;
       }

       .company-tagline-compact p {
          font-size: 0.9rem;
       }

       .feature-badge {
           transition: all 0.3s ease;
       }

       

       
       .cta-section {
           background: linear-gradient(135deg, #1a1a1a 0%, #2d2d2d 100%);
           color: white;
           padding: 80px 0;
           text-align: center;
       }

       .cta-section h2 {
           font-size: 2.5rem;
           font-weight: 700;
           margin-bottom: 20px;
       }

       .cta-section .lead {
           font-size: 1.3rem;
           margin-bottom: 30px;
           opacity: 0.9;
           font-weight: 300;
       }

       .cta-section .btn {
           padding: 12px 35px;
           font-size: 1.1rem;
           font-weight: 600;
           border-radius: 8px;
       }

       .footer-section a:hover {
          color: #0094ff !important;
          text-decoration: underline !important;
       }

       .footer-section ul li {
          transition: all 0.3s ease;
       }

       .footer-section ul li:hover {
          transform: translateX(5px);
       }
       
       @media (max-width: 1024px) {
           .team-grid-tabbed {
               grid-template-columns: repeat(2, 1fr);
           }
           
           .values-grid-tabbed {
               grid-template-columns: repeat(2, 1fr);
           }
           
           .expertise-list {
               grid-template-columns: repeat(2, 1fr);
           }
       }

       @media (max-width: 768px) {
           .tabbed-section {
               padding: 50px 20px;
           }
           
           .section-title {
               font-size: 2.2rem !important;
           }
           
           .section-subtitle {
               font-size: 1.1rem !important;
           }
           
           .nav-tabs .nav-link {
               padding: 12px 20px;
               font-size: 1rem;
               margin: 0 5px;
           }
           
           .team-grid-tabbed {
               grid-template-columns: 1fr;
               gap: 20px;
           }
           
           .values-grid-tabbed {
               grid-template-columns: 1fr;
               gap: 20px;
           }
           
           .expertise-list {
               grid-template-columns: 1fr;
               gap: 20px;
           }
           
           .team-member-tabbed img {
               width: 100px;
               height: 100px;
           }
           
           .value-icon-tabbed {
               width: 50px;
               height: 50px;
           }
           
           .value-icon-tabbed i {
               font-size: 1.3rem;
           }
           
           .mission-content {
               padding: 30px 20px;
           }
           
           .section-title-left {
               font-size: 1.8rem;
           }
           
           .hero-section {
               padding: 30px 0;
               min-height: 200px;
           }
           .hero-content {
               padding-left: 40px;
               padding-right: 20px;
           }
           
           .hero-title {
               font-size: 3rem;
           }
           
           

           .projects-main-title {
               font-size: 2.2rem !important;
           }

           .project-content {
              padding: 20px !important;
           }
    
           .project-image {
              height: 200px !important;
           }

           .project-image-large img {
               height: 300px !important;
           }

           .project-details {
               padding: 20px !important;
           }
    
           .stats-section {
               padding: 30px 20px !important;
               margin: 30px 0 !important;
           }
           .stats-title {
              font-size: 1.6rem !important;
              margin-bottom: 20px !important;
           }
    
           .stat-number {
              font-size: 2.2rem !important;
           }
    
           .stat-label {
             font-size: 1rem !important;
           }
    
           .company-tagline h4 {
             font-size: 1.3rem !important;
           }
    
           .company-tagline p {
              font-size: 1rem !important;
           }

           .cta-section {
               padding: 60px 20px !important;
           }

           .cta-section h2 {
               font-size: 2rem !important;
           }
       }
   </style>
   
    
    <div class="row" style="height: 500px">
        <section class="col-md-6 d-flex align-items-center text-start">
            <img runat="server" src="Images/MESMainLogoInvi.png" alt="MES LOGO" height="350" width="400" />
        </section>
        <section class="col-md-6 d-flex  align-items-center">
            <h1 style="font-size: 130px; font-weight: bold; font-family: 'Poppins', sans-serif;color: #001f3f;">Welcome</h1>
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
    <div class="tabbed-section">
        <div class="section-header">
            <h2 class="section-title">Our People & Principles</h2>
            <p class="section-subtitle">Discover the team behind our success and the values that drive us forward</p>
        </div>
        
        <div class="tabs-container">
            
            <div class="custom-tab-nav">
                <button type="button" class="custom-tab-btn active" data-tab="team">Our Team</button>
                <button type="button" class="custom-tab-btn" data-tab="values">Our Values</button>
                <button type="button" class="custom-tab-btn" data-tab="expertise">Our Expertise</button>
            </div>
            
           
            <div class="tab-content">
                
                <div id="team-tab" class="custom-tab-pane active">
                    <div class="team-grid-tabbed">
                        <div class="team-member-tabbed">
                            <img src='<%= ResolveUrl("~/Images/teams/mndeni-buthelezi.jpg") %>'
                                 alt="Mndeni Buthelezi" />
                            <h4>Mndeni Buthelezi</h4>
                            <p class="position">CEO & Founder</p>
                            <p class="short-description">BTech Engineering Surveying from DUT. Registered with South African Geomatics Council.</p>
                        </div>
                        
                        <div class="team-member-tabbed">
                            <img src='<%= ResolveUrl("~/Images/teams/xolane-kunene.jpg") %>'
                                 alt="Xolane Kunene" />
                            <h4>Xolane Kunene</h4>
                            <p class="position">Topographical Surveyor</p>
                            <p class="short-description">National Diploma in Engineering Surveying. Completing BTech at DUT.</p>
                        </div>
                        
                        <div class="team-member-tabbed">
                            <img src='<%= ResolveUrl("~/Images/teams/sandile-zulu.jpg") %>'
                                 alt="Sandile Zulu" />
                            <h4>Sandile Zulu</h4>
                            <p class="position">Topographic Surveyor</p>
                            <p class="short-description">National Diploma in Engineering Surveying. Expertise in construction projects.</p>
                        </div>
                        
                        <div class="team-member-tabbed">
                            <img src='<%= ResolveUrl("~/Images/teams/siyabonga-zitha.jpg") %>'
                                 alt="Siyabonga Zitha" />
                            <h4>Siyabonga Zitha</h4>
                            <p class="position">Engineering Surveyor</p>
                            <p class="short-description">National Diploma in Engineering Surveying. Expertise in bridges and roads.</p>
                        </div>
                        
                        <div class="team-member-tabbed">
                            <img src='<%= ResolveUrl("~/Images/teams/sphesihle-khumalo.jpg") %>'
                                 alt="Sphesihle Khumalo" />
                            <h4>Sphesihle Khumalo</h4>
                            <p class="position">Topographical Surveyor</p>
                            <p class="short-description">Registered with SAGC. Qualified Engineering Surveyor.</p>
                        </div>
                        
                        <div class="team-member-tabbed">
                            <img src='<%= ResolveUrl("~/Images/teams/wenzile-mkhize.jpg") %>'
                                 alt="Wenzile Mkhize" />
                            <h4>Wenzile Mkhize</h4>
                            <p class="position">Surveyor In Training</p>
                            <p class="short-description">Currently studying Diploma in Engineering Surveying at MUT.</p>
                        </div>
                    </div>
                </div>
                
                
                <div id="values-tab" class="custom-tab-pane">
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
                
                
                <div id="expertise-tab" class="custom-tab-pane">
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
                </div>
            </div>
        </div>
    </div>
</div>                    
                
<div class="projects-section py-5" style="background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);">
    <div class="container">
        <div class="row">
            <div class="col-12 text-center mb-5">
                <h2 class="projects-main-title" style="font-size: 2.8rem; font-weight: 800; color: #333; margin-bottom: 1rem;">Our Projects</h2>
                <p class="projects-subtitle" style="font-size: 1.2rem; color: #666; max-width: 600px; margin: 0 auto;">Showcasing our expertise in landmark surveying and engineering projects</p>
            </div>
        </div>

        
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
</div>


<script type="text/javascript">
    
    document.addEventListener('DOMContentLoaded', function () {
        
        const tabButtons = document.querySelectorAll('.custom-tab-btn');
        const tabPanes = document.querySelectorAll('.custom-tab-pane');

        
        tabButtons.forEach(button => {
            button.addEventListener('click', function (e) {
                e.preventDefault(); 

                
                const targetTab = this.getAttribute('data-tab');

                
                tabButtons.forEach(btn => btn.classList.remove('active'));
                tabPanes.forEach(pane => pane.classList.remove('active'));

                
                this.classList.add('active');

                
                const targetPane = document.getElementById(targetTab + '-tab');
                if (targetPane) {
                    targetPane.classList.add('active');
                }
            });
        });

        
        const teamTab = document.getElementById('team-tab');
        if (teamTab) {
            teamTab.classList.add('active');
        }
    });
</script>


</asp:Content>
