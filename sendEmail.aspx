<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="sendEmail.aspx.cs" Inherits="ohud11799App.demo.sendEmail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
    :root {
        --shelf-primary: #0d2c7d; 
        --shelf-accent: #3182ce;  
        --shelf-bg: #f7fafc;      
        --shelf-border: #e1e8f0;
    }

    .email-card {
        max-width: 650px;
        margin: 60px auto;
        padding: 50px;
        background: #ffffff;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(13, 44, 125, 0.08); 
        border: 1px solid var(--shelf-border);
        font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        direction: ltr; 
        text-align: left;
    }

    .title-section {
        text-align: center;
        margin-bottom: 40px;
    }

    .title-section h2 {
        color: var(--shelf-primary);
        font-size: 30px;
        font-weight: 600;
        margin-bottom: 12px;
    }

    .input-group {
        margin-bottom: 25px;
    }

    .input-group label {
        display: block;
        margin-bottom: 10px;
        color: var(--shelf-primary);
        font-weight: 600;
        font-size: 14px;
        letter-spacing: 0.5px;
    }

    .custom-input {
        width: 100%;
        padding: 15px;
        border: 1.5px solid var(--shelf-border);
        border-radius: 8px;
        font-size: 15px;
        background-color: var(--shelf-bg); 
        transition: all 0.3s ease;
        box-sizing: border-box;
    }

    /* --- تنسيق منطقة رفع الملفات الجديد --- */
    .file-upload-wrapper {
        position: relative;
        width: 100%;
        height: 100px;
        border: 2px dashed var(--shelf-border); /* حدود منقطة تعطي شكل منطقة رفع */
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        background-color: var(--shelf-bg);
        transition: all 0.3s ease;
        cursor: pointer;
    }

    .file-upload-wrapper:hover {
        border-color: var(--shelf-accent);
        background-color: #fff;
    }

    .file-upload-wrapper input[type="file"] {
        position: absolute;
        width: 100%;
        height: 100%;
        opacity: 0; /* نخفي الزر الافتراضي تماماً */
        cursor: pointer;
    }

    .upload-content {
        text-align: center;
        color: #718096;
    }

    .upload-content i {
        display: block;
        font-size: 24px;
        margin-bottom: 5px;
    }
    /* ------------------------------------ */

    .btn-vibrant-send {
        background: var(--shelf-primary);
        color: #ffffff;
        padding: 16px;
        border: none;
        border-radius: 8px;
        width: 100%;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 15px;
    }

    .btn-vibrant-send:hover {
        background: var(--shelf-accent);
        transform: translateY(-1px);
    }

    .status-msg {
        display: block;
        text-align: center;
        font-size: 14px;
        margin-bottom: 25px;
        color: #e53e3e;
        font-weight: bold;

    }
   
</style>

<div class="email-card">
    <div class="title-section">
        <h2>We’re Listening</h2>
        <p>Whether it’s a question, a suggestion, or a challenge.. your words matter to us.</p>
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="status-msg"></asp:Label>

    <div class="input-group">
        <label>Subject</label>
        <asp:TextBox ID="txtSubject" runat="server" CssClass="custom-input" placeholder="What is this regarding?"></asp:TextBox>
    </div>

    <div class="input-group">
        <label>Attachments (Optional)</label>
        <div class="file-upload-wrapper">
            <div class="upload-content">
                <span>Click here to upload files</span>
            </div>
            <asp:FileUpload ID="fuAttachment" runat="server" AllowMultiple="true" />
        </div>
    </div>

    <div class="input-group">
        <asp:TextBox ID="txtBody" runat="server" 
    TextMode="MultiLine" 
    Height="120px" 
    CssClass="custom-input" 
    placeholder="Write your message here..."
    Width="100%"></asp:TextBox>

    <asp:Button ID="btnSendMail" runat="server" OnClick="btnSendMail_Click" Text="Send Now" CssClass="btn-vibrant-send" />
</div>
    <!-- === مكتبة الأيقونات === -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

<!-- === CSS === -->
<style>
    :root {
        --nav-color: #0d2c7d;
    }

    body {
        margin: 0;
        padding: 0;
        background-color: #f7fbff;
    }

    .fixed-nav {
        position: fixed;
        top: 0px;
        left: 0;
        width: 100%;
        height: 75px;
        background-color: var(--nav-color);
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0 30px;
        z-index: 99999;
        direction: ltr;
        box-sizing: border-box;
    }

    .user-container {
        position: relative;
        display: flex;
        align-items: center;
        gap: 12px;
        direction: ltr;
    }

    .my-dropdown {
        position: absolute;
        top: 50px; 
        right: 0; 
        width: 250px;
        background-color: #121212;
        border-radius: 15px;
        padding: 15px 0;
        box-shadow: 0 10px 40px rgba(0,0,0,0.6);
        display: none;
        flex-direction: column;
        z-index: 100000;
    }

    .show-menu {
        display: flex !important;
    }

    .drop-header {
        padding: 10px 20px;
        border-bottom: 1px solid #222;
        margin-bottom: 10px; 
        text-align: left;
    }

    .drop-item {
        width: 100%;
        border: none;
        background: none;
        color: #aaa;
        padding: 14px 20px;
        text-align: left;
        display: flex;
        align-items: center;
        gap: 12px;
        font-size: 15px;
        cursor: pointer;
        transition: 0.3s;
        text-decoration: none !important;
    }

        .drop-item i {
            order: -1;
        }

        .drop-item:hover {
            background-color: #1e1e1e;
            color: white;
            transform: translateX(-5px);
        }

    .nav-box, .home-btn-fixed {
        color: white !important;
        background: rgba(255,255,255,0.1);
        height: 40px;
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        text-decoration: none !important;
        transition: 0.3s;
    }

    nav-links {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .home-btn-fixed {
        margin: 0;
        white-space: nowrap;
    }

    .home-btn-fixed {
        padding: 0 15px;
        font-weight: bold;
        font-size: 15px;
        gap: 8px;
    }

    .nav-box {
        width: 40px;
    }

    .right-group {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .logo-img {
        height: 50px;
        width: auto;
    }
</style>

<!-- === HTML/ASPX === -->
<div class="fixed-nav">
    <div class="right-group">
        <img alt="Logo" class="logo-img" src="/images/image4.png" />
        <a href="/NorahShelfWeb/homePage.aspx" class="home-btn-fixed"><i class="fas fa-home"></i> Home Page</a>

        <div class="nav-links" style="display: flex; gap: 10px;">
            <a runat="server" href="~/About" class="home-btn-fixed">About</a>
        </div>
    </div>

    <div class="user-container">
           <!-- أيقونة تغيير اللغة -->
<a href="javascript:void(0);" class="home-btn-fixed" id="langBtn" onclick="toggleLanguage(event)">
    <i class="fas fa-globe"></i> <span id="langText">AR</span>
</a>

        <!-- أيقونة الدعم الفني - تظهر دائماً بجانب الأزرار الأخرى -->
        <a href="sendEmail.aspx" class="nav-box" title="Support">
            <i class="fas fa-headset"></i>
        </a>

        <!-- قسم الزائر (تسجيل الدخول) -->
        <asp:PlaceHolder ID="PlaceHolderGuest" runat="server">
            <a href="logIn.aspx" class="home-btn-fixed">Log In <i class="fas fa-sign-in-alt"></i></a>
        </asp:PlaceHolder>

        <!-- قسم المستخدم المسجل (أيقونة الرأس والقائمة) -->
        <asp:PlaceHolder ID="PlaceHolderUser" runat="server" Visible="false">
            <div style="position: relative; display: flex; align-items: center;">
                <div class="nav-box" onclick="toggleUserMenu(event)">
                    <i class="fas fa-user-circle" style="font-size: 20px;"></i>
                </div>
                <div id="userDropdownMenu" class="my-dropdown">
                    <div class="drop-header">
                        <div style="color: white; font-weight: bold; font-size: 16px;">
                            <asp:Label ID="lblUserName" runat="server" />
                        </div>
                        <div style="color: #777; font-size: 12px; margin-top: 4px;">
                            <asp:Label ID="lblUserEmail" runat="server" />
                        </div>
                    </div>
                    <a href="proFile.aspx" class="drop-item"><i class="fas fa-user-circle"></i>Profile</a>
                    <a href="MyBook.aspx" class="drop-item"><i class="fas fa-book"></i>My Books</a>
                    <a href="favorites.aspx" class="drop-item"><i class="fas fa-heart"></i>Favorites </a>
                    <a href="javascript:__doPostBack('btnLogout','')" class="drop-item" style="color: #ff4d4d !important;">
                        <i class="fas fa-sign-out-alt"></i> Log Out
                    </a>
                </div>
            </div>
        </asp:PlaceHolder>
    </div>
</div>

<!-- === JavaScript === -->
<script>
    function toggleUserMenu(event) {
        event.stopPropagation();
        var menu = document.getElementById("userDropdownMenu");
        if (menu) { menu.classList.toggle("show-menu"); }
    }
    window.addEventListener("click", function () {
        var menu = document.getElementById("userDropdownMenu");
        if (menu && menu.classList.contains("show-menu")) { menu.classList.remove("show-menu"); }
    });
</script>
     <script>
         function toggleLanguage(event) {
             event.preventDefault(); // منع الصفحة من إعادة التحميل
             var langText = document.getElementById("langText");
             var body = document.body;

             // إذا كان النص الحالي AR (أي الواجهة إنجليزية) حوله لـ EN واقلب الصفحة للعربي
             if (langText.innerText === "AR") {
                 langText.innerText = "EN";
                 body.style.direction = "ltr";
             }
             // العكس: ارجع للواجهة الإنجليزية
             else {
                 langText.innerText = "AR";
                 body.style.direction = "ltr";
             }
         }
    </script>
   <script>
       function toggleLanguage(event) {
           event.preventDefault();

           var langText = document.getElementById("langText");
           var body = document.body;

           const title = document.querySelector(".title-section h2");
           const subtitle = document.querySelector(".title-section p");

           const labels = document.querySelectorAll(".input-group label");

           const subjectInput = document.getElementById("<%= txtSubject.ClientID %>");
        const messageInput = document.getElementById("<%= txtBody.ClientID %>");

        const sendBtn = document.getElementById("<%= btnSendMail.ClientID %>");

           const uploadText = document.querySelector(".upload-content span");

           if (langText.innerText === "AR") {

               // عربي
               langText.innerText = "EN";
               body.style.direction = "rtl";

               title.innerText = "نحن نستمع إليك";
               subtitle.innerText =
                   "سواء كان سؤالاً أو اقتراحاً أو تحدياً... كلماتك تهمنا.";

               labels[0].innerText = "الموضوع";
               labels[1].innerText = "المرفقات (اختياري)";

               subjectInput.placeholder = "بخصوص ماذا؟";
               messageInput.placeholder = "اكتب رسالتك هنا...";

               uploadText.innerText = "اضغط هنا لرفع الملفات";

               sendBtn.value = "إرسال";

           } else {

               // إنجليزي
               langText.innerText = "AR";
               body.style.direction = "ltr";

               title.innerText = "We’re Listening";
               subtitle.innerText =
                   "Whether it’s a question, a suggestion, or a challenge.. your words matter to us.";

               labels[0].innerText = "Subject";
               labels[1].innerText = "Attachments (Optional)";

               subjectInput.placeholder = "What is this regarding?";
               messageInput.placeholder = "Write your message here...";

               uploadText.innerText = "Click here to upload files";

               sendBtn.value = "Send Now";
           }
       }
   </script>
</asp:Content>