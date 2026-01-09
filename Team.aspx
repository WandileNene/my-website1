<%@ Page Title="Our Team" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Team.aspx.cs" Inherits="MES_M4.Team" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin: 10px 15px 10px 15px">
    <div class="bg-section">
        <div class="row" style="height: 500px">
             <section class="col-md-6 d-flex align-items-center text-start">
                <img runat="server" src="Images/MESMainLogoInvi.png" alt="MES LOGO" height="350" width="400" />
            </section>
            <section class="col-md-6 d-flex  align-items-center">
                <h1 style="font-size: 130px; font-weight: bold; font-family: 'Poppins', sans-serif;color: #001f3f;">Our Team</h1>
            </section>
        </div>
    </div>
    <div class="section-header mission-section" style="padding: 40px;"  >
        <h2 class="section-title">Our Team</h2>
        <p class="section-subtitle">Discover the team behind our success and the values that drive us forward.</p>
    </div>

    <div class="custom-tab-pane-home">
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
    </div></div>
</asp:Content>
