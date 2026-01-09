<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="MES_M4.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .hero {
            background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)), url('../Images/herobackground.jpeg');
            background-size: cover;
            background-position: center;
            height: 400px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
            text-align: center;
            
        }

        .hero h1 {
            font-size: 48px;
            margin-bottom: 15px;
            font-weight: bold;
        }

        .breadcrumb-custom {
            color: #ddd;
            font-size: 14px;
        }

        .breadcrumb-custom a {
            color: #0094ff;
            text-decoration: none;
        }

        .contact-container {
            max-width: 1200px;
            margin: 80px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
        }

        .form-section h2 {
            font-size: 36px;
            margin-bottom: 15px;
            color: #222;
            font-weight: bold;
        }

        .form-section > p {
            color: #666;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .contact-form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 15px;
            display: block;
        }

       
        .form-group label:after {
            content: " *";
            color: #dc3545;
        }

        .form-group input[type="text"],
        .form-group input[type="email"],
        .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
            transition: border-color 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #0094ff;
        }

        .form-group textarea {
            min-height: 120px;
            resize: vertical;
        }

        .submit-btn {
            background: #0094ff;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
        }

        .submit-btn:hover {
            background: #007acc;
        }

        .contact-info {
            display: flex;
            flex-direction: column;
            gap: 30px;
        }

        .info-card {
            background: #f8f8f8;
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        .info-icon {
            width: 60px;
            height: 60px;
            background: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            color: #0094ff;
            font-size: 24px;
        }

        .info-card h3 {
            font-size: 20px;
            margin-bottom: 10px;
            color: #222;
            font-weight: 600;
        }

        .info-card p {
            color: #666;
            font-size: 15px;
            margin: 0;
        }

        .map-section {
            width: 100%;
            padding: 0;
            margin: 40px 0 80px 0;
        }

        .map-container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .map-container iframe {
            width: 100%;
            height: 400px;
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border: 1px solid #c3e6cb;
        }

        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border: 1px solid #f5c6cb;
        }

        .field-validation-error {
            color: #dc3545;
            font-size: 13px;
            margin-top: 5px;
        }

        
        .submit-btn:disabled {
            background: #cccccc;
            cursor: not-allowed;
        }

        @media (max-width: 968px) {
            .contact-container {
                grid-template-columns: 1fr;
                gap: 40px;
                margin: 60px auto;
            }

            .hero h1 {
                font-size: 36px;
            }

            .hero {
                height: 300px;
            }
        }

        @media (max-width: 768px) {
            .form-section h2 {
                font-size: 28px;
            }
        }
        

            /* ===== Nica Smart Contact Panel Styles ===== */
        .nica-contact {
            background: rgba(255, 255, 255, 0.7);
            border-radius: 5px;
            padding: 50px;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        .nica-contact h1 {
            margin-bottom: 12px;
            color: #001f3f;
        }

        .nica-contact p.lead {
            color: #6c757d;
            margin-bottom: 18px;
            line-height: 1.6;
        }

        /* Grid layout for cards */
        .nica-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 18px;
        }

        /* Info cards - glass effect */
        .info-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            color: #333; /* text darker for contrast on white background */
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.15);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .info-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2);
        }

        .info-card .info-icon {
            font-size: 28px;
            color: #0094ff;
            margin-bottom: 10px;
        }

        .info-card h3 {
            margin: 6px 0 12px;
            color: #001f3f;
            font-size: 1.05rem;
        }

        .contact-link {
            color: #001f3f;
            text-decoration: none;
            transition: color 0.18s ease;
        }

        .contact-link:hover {
            color: #0094ff;
            text-decoration: underline;
        }

        /* Small action buttons inside cards */
        .small-actions {
            margin-top: 12px;
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .btn-sm {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 10px;
            border-radius: 8px;
            font-size: 0.9rem;
            cursor: pointer;
            border: none;
            background: rgba(23, 32, 42, 0.85);
            color: #fff;
            transition: all 0.2s ease;
        }

        .btn-sm:hover {
            background: rgba(0, 148, 255, 0.85);
            transform: translateY(-2px);
            color: #fff;
        }

        .btn-primary {
            background: #0094ff;
            color: #fff;
            border: none;
        }

        .btn-ghost {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: #001f3f;
        }

        .address-line {
            display: block;
            color: #333;
            margin: 6px 0;
        }

        .actions-row {
            display: flex;
            gap: 10px;
            margin-top: 12px;
            flex-wrap: wrap;
        }

        .nica-bottom {
            margin-top: 18px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
            color: #6c757d;
            font-size: 0.95rem;
        }

        /* Modal map styles */
        .nica-modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, 0.6);
            z-index: 9999;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .nica-modal .modal-panel {
            width: 100%;
            max-width: 900px;
            height: 70vh;
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            position: relative;
            display: flex;
            flex-direction: column;
        }

        .nica-modal .modal-header {
            padding: 10px 14px;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .nica-modal .modal-body {
            flex: 1;
        }

        .nica-modal iframe {
            width: 100%;
            height: 100%;
            border: 0;
            display: block;
        }

        .nica-modal .close-x {
            background: transparent;
            border: none;
            font-size: 20px;
            cursor: pointer;
        }

        /* Responsive tweaks */
        @media (max-width: 480px) {
            .actions-row { flex-direction: column; }
            .nica-bottom { font-size: 0.9rem; }
        }

    </style>
    <div style="margin: 10px 15px 10px 15px;">
    <div class="bg-section">
        <div class="row" style="height: 500px">
             <section class="col-md-6 d-flex align-items-center text-start">
                <img runat="server" src="Images/MESMainLogoInvi.png" alt="MES LOGO" height="350" width="400" />
            </section>
            <section class="col-md-6 d-flex  align-items-center">
                <h1 style="font-size: 130px; font-weight: bold; font-family: 'Poppins', sans-serif;color: #001f3f;">Contact Us</h1>
            </section>
        </div>
    </div>
    <div class="nica-contact" style="padding:30px 150px 30px 150px;">
    
    <h1><b>Get In Touch</b></h1>
    <p class="lead">Questions, quotes or a quick hello — reach us by phone, email, WhatsApp or save our contact directly to your phone.</p>

    <div class="nica-grid">

        <!-- PHONE + CELL -->
        <div class="info-card" id="card-phone">
            <div class="info-icon"><i class="fas fa-phone"></i></div>
            <h3>Phone & Cell</h3>
            <a class="contact-link" href="tel:+27315160757" id="mainPhone">(+27) 31-516-0757</a><br>
            <a class="contact-link" href="tel:+27748048175" id="cellPhone">(+27) 74-804-8175</a>

            <div class="small-actions">
                <button class="btn-sm btn-ghost" data-copy="+27315160757" title="Copy main phone">
                    <i class="fa-regular fa-copy"></i> Copy Main
                </button>
                <button class="btn-sm btn-ghost" data-copy="+27748048175" title="Copy cell">
                    <i class="fa-regular fa-copy"></i> Copy Cell
                </button>
                <a class="btn-sm btn-primary" href="tel:+27315160757"><i class="fa-solid fa-phone"></i> Call</a>
                <a class="btn-sm" id="whatsappButton" title="Chat on WhatsApp"><i class="fa-brands fa-whatsapp"></i> WhatsApp</a>
            </div>
        </div>

        <!-- EMAIL -->
        <div class="info-card" id="card-email">
            <div class="info-icon"><i class="fas fa-envelope"></i></div>
            <h3>Email</h3>
            <a class="contact-link" id="emailLink" href="mailto:innovatexmes@gmail.com?subject=Client%20Enquiry&body=Hi%20MES%2C%0D%0A%0D%0AI would like to enquire about...">
                innovatexmes@gmail.com
            </a>

            <div class="small-actions">
                <button class="btn-sm btn-ghost" data-copy="innovatexmes@gmail.com" title="Copy email">
                    <i class="fa-regular fa-copy"></i> Copy Email
                </button>
                <a class="btn-sm btn-primary" id="mailtoButton" href="mailto:innovatexmes@gmail.com?subject=Client%20Enquiry">
                    <i class="fa-solid fa-paper-plane"></i> Send Email
                </a>
                <button class="btn-sm" id="downloadVCard"><i class="fa-regular fa-id-badge"></i> Save Contact</button>
            </div>
        </div>

        <!-- LOCATIONS -->
        <div class="info-card" id="card-loc">
            <div class="info-icon"><i class="fas fa-map-marker-alt"></i></div>
            <h3>Our Locations</h3>

            <span class="address-line">
                <strong>KZN:</strong>
                <a href="#" class="contact-link map-link" data-address="18 Ametis Crescent, Edel Park, Vryheid">18 Ametis Crescent, Edel Park, Vryheid</a>
            </span>

            <span class="address-line">
                <a href="#" class="contact-link map-link" data-address="1305 Oeda Zondi St, Ohlange">1305 Oeda Zondi St, Ohlange</a>
            </span>

            <span class="address-line">
                <strong>GP:</strong>
                <a href="#" class="contact-link map-link" data-address="Unit 8 Barlin Court, Germiston">Unit 8 Barlin Court, Germiston</a>
            </span>

            <span class="address-line">
                <strong>EC:</strong>
                <a href="#" class="contact-link map-link" data-address="5 Jodane, Amalinda, East London">5 Jodane, Amalinda, East London</a>
            </span>

            <div class="small-actions">
                <button class="btn-sm btn-ghost" data-copy="18 Ametis Crescent, Edel Park, Vryheid">Copy KZN</button>
                <a class="btn-sm" id="openMapsAll" href="#" title="Open all locations on Google Maps"><i class="fa-solid fa-location-dot"></i> Open Maps</a>
            </div>
        </div>

    </div>

    <div class="nica-bottom">
        <div>Prefer messaging? <button class="btn-sm btn-primary" id="whatsPopup"><i class="fa-brands fa-whatsapp"></i> WhatsApp Us</button></div>
        <div>Office established <strong>2017</strong> • <span id="contactCopyStatus" style="margin-left:8px;"></span></div>
    </div>
</div>

<!-- Modal (simple) -->
<div class="nica-modal" id="nicaMapModal" aria-hidden="true" role="dialog" aria-label="Map">
    <div class="modal-panel" role="document">
        <div class="modal-header">
            <strong id="modalTitle">Location</strong>
            <button class="close-x" id="closeModal" aria-label="Close map">&times;</button>
        </div>
        <div class="modal-body">
            <iframe id="mapFrame" allowfullscreen loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
        </div>
    </div>
</div>

    <section class="map-section">
        <div class="map-container">
            <iframe 
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3529.8619114269427!2d30.78210128106664!3d-27.78322871461553!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x1eee2ebbfcb62135%3A0xb45021deffee8a4!2s18%20Ametis%20Cres%2C%20Vryheid%2C%203100!5e0!3m2!1sen!2sza!4v1760609264264!5m2!1sen!2sza" 
                allowfullscreen="" 
                loading="lazy"
                referrerpolicy="no-referrer-when-downgrade">
            </iframe>
        </div>
    </section> </div> <script>
/* ===== Nica JS =====
   Edit the siteData object if you want to change numbers/emails/whatsapp message etc.
*/
(function(){
    const siteData = {
        company: "Mndeni Engineering Surveyors Inc.",
        phoneMain: "+27315160757",
        phoneCell: "+27748048175",
        email: "innovatexmes@gmail.com",
        whatsappNumber: "27748048175", // international without '+' for wa.me (country code +27)
        whatsappMessage: "Hello Mndeni Surveyors — I would like to enquire about your services.",
        addresses: [
            "18 Ametis Crescent, Edel Park, Vryheid",
            "1305 Oeda Zondi St, Ohlange",
            "Unit 8 Barlin Court, Germiston",
            "5 Jodane, Amalinda, East London"
        ]
    };

    // WhatsApp buttons
    const whatsappButton = document.getElementById('whatsappButton');
    const whatsPopup = document.getElementById('whatsPopup');
    function openWhats(number, msg) {
        const url = `https://wa.me/${number}?text=${encodeURIComponent(msg)}`;
        window.open(url, '_blank');
    }
    whatsappButton && whatsappButton.addEventListener('click', ()=> openWhats(siteData.whatsappNumber, siteData.whatsappMessage) );
    whatsPopup && whatsPopup.addEventListener('click', ()=> openWhats(siteData.whatsappNumber, siteData.whatsappMessage) );

    // Copy buttons (delegation)
    document.addEventListener('click', function(e){
        const btn = e.target.closest('[data-copy]');
        if(!btn) return;
        const text = btn.getAttribute('data-copy');
        navigator.clipboard?.writeText(text).then(()=>{
            showCopyStatus('Copied: ' + text, 2200);
        }).catch(()=> { showCopyStatus('Copy failed — please copy manually', 2200); });
    });

    function showCopyStatus(msg, ms=1800){
        const el = document.getElementById('contactCopyStatus');
        if(!el) return;
        el.textContent = msg;
        setTimeout(()=> el.textContent = '', ms);
    }

    // Map modal
    const modal = document.getElementById('nicaMapModal');
    const mapFrame = document.getElementById('mapFrame');
    const modalTitle = document.getElementById('modalTitle');
    const closeModal = document.getElementById('closeModal');

    document.querySelectorAll('.map-link').forEach(a=>{
        a.addEventListener('click', function(e){
            e.preventDefault();
            const addr = this.dataset.address || this.textContent.trim();
            modalTitle.textContent = addr;
            // embed without API key
            const src = `https://www.google.com/maps?q=${encodeURIComponent(addr)}&output=embed`;
            mapFrame.src = src;
            modal.style.display = 'flex';
            modal.setAttribute('aria-hidden','false');
        });
    });

    closeModal.addEventListener('click', function(){ closeMap(); });
    modal.addEventListener('click', function(e){ if(e.target === modal) closeMap(); });
    function closeMap(){
        modal.style.display = 'none';
        modal.setAttribute('aria-hidden','true');
        mapFrame.src = '';
    }

    // Open maps for all addresses (opens Google Maps search with multiple results in new tab)
    document.getElementById('openMapsAll').addEventListener('click', function(e){
        e.preventDefault();
        const q = siteData.addresses.map(a => encodeURIComponent(a)).join('%20|%20');
        const url = `https://www.google.com/maps/search/?api=1&query=${q}`;
        window.open(url, '_blank');
    });

    // vCard download
    document.getElementById('downloadVCard').addEventListener('click', function(){
        const vc = makeVCard();
        const blob = new Blob([vc], { type: 'text/vcard' });
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = (siteData.company.replace(/\s+/g,'_') || 'contact') + '.vcf';
        document.body.appendChild(a);
        a.click();
        a.remove();
        setTimeout(()=> URL.revokeObjectURL(url), 3000);
    });

    function makeVCard(){
        // basic vCard 3.0
        return [
            'BEGIN:VCARD',
            'VERSION:3.0',
            `FN:${siteData.company}`,
            `ORG:${siteData.company}`,
            `TEL;TYPE=WORK,VOICE:${siteData.phoneMain}`,
            `TEL;TYPE=CELL,VOICE:${siteData.phoneCell}`,
            `EMAIL;TYPE=INTERNET:${siteData.email}`,
            `NOTE:Saved from website contact panel.`,
            // include first address as ADR (semi-colon separated: PO box;ext;street;city;region;postal;country)
            `ADR;TYPE=WORK:;;${escapeV(siteData.addresses[0] || '')};;;`,
            'END:VCARD'
        ].join('\\r\\n');
    }
    function escapeV(s){ return s.replace(/\\n/g,' ').replace(/;/g,','); }

    // Optional: make email link go to Gmail specifically if user has gmail? We provide default mailto already.
    // Instead, provide a "Compose in Gmail" helper if desired:
    const mailtoButton = document.getElementById('mailtoButton');
    mailtoButton && mailtoButton.addEventListener('click', function(e){
        // mailto link will already open default mail app. No extra code needed.
    });

    // Accessibility: keyboard close for modal
    document.addEventListener('keydown', function(e){
        if(e.key === 'Escape' && modal.style.display === 'flex') closeMap();
    });

    // Nice little UI touch: set whatsapp button href & title
    whatsappButton && (whatsappButton.title = 'Chat on WhatsApp');
})();
    </script>
</asp:Content>