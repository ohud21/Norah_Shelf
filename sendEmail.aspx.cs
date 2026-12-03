using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Net.Mail;
using System.Configuration;
using System.IO;
using ohud11799App.App_Code; // تأكد من وجود هذا النيم سبيس لكلاس CRUD
using System.Drawing;
using System.Web.Security;

namespace ohud11799App.demo
{
    public partial class sendEmail : System.Web.UI.Page
    {
        // جلب الإعدادات من الويب كونفيج مرة واحدة
        string smtpUser = ConfigurationManager.AppSettings["emailUserName"];
        string smtpPass = ConfigurationManager.AppSettings["emailPassword"];
        string smtpHost = ConfigurationManager.AppSettings["HostsmtpAddress"];
        int smtpPort = Convert.ToInt32(ConfigurationManager.AppSettings["PortNumber"]);
        bool enableSsl = Convert.ToBoolean(ConfigurationManager.AppSettings["EnableSSL"]);


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CheckLoginStatus();
            }
        }

        private void CheckLoginStatus()
        {
            if (Session["UserName"] != null)
            {
                // مستخدم مسجل دخول
                PlaceHolderGuest.Visible = false;
                PlaceHolderUser.Visible = true;

                // تعبئة اسم المستخدم وإيميله في القائمة السوداء
                lblUserName.Text = Session["UserName"].ToString();
                lblUserEmail.Text = Session["Email"]?.ToString() ?? Session["UserName"].ToString();
            }
            else
            {
                // زائر غير مسجل
                PlaceHolderGuest.Visible = true;
                PlaceHolderUser.Visible = false;
            }
        }

        protected void btnSendMail_Click(object sender, EventArgs e)
        {
            // التحقق من أن المستخدم مسجل دخول
            if (Session["UserName"] == null)
            {
                ShowMessage("Please login to send a message.", Color.Red);
                return;
            }

            if (string.IsNullOrEmpty(txtSubject.Text) || string.IsNullOrEmpty(txtBody.Text))
            {
                ShowMessage("Please fill in Subject and Message Body.", Color.Red);
                return;
            }

            try
            {
                // نأخذ إيميل المستخدم من حسابه المسجل
                string userEmail = Session["Email"]?.ToString() ?? Session["UserName"].ToString();

                // 2. إعداد رسالة البريد الإلكتروني
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(smtpUser);
                mail.To.Add(new MailAddress(smtpUser));
                mail.ReplyToList.Add(new MailAddress(userEmail));
                mail.Subject = $"New Contact: {txtSubject.Text} | From: {userEmail}";

                // 3. بناء نص الرسالة
                string finalBody = $"<h3>Message Details:</h3>" +
                                   $"<p><strong>From:</strong> {userEmail}</p>" +
                                   $"<p><strong>Subject:</strong> {txtSubject.Text}</p>" +
                                   $"<hr/>" +
                                   $"<p>{txtBody.Text.Replace(Environment.NewLine, "<br/>")}</p>";

                mail.Body = finalBody;
                mail.IsBodyHtml = true;

                // 4. إرفاق الملفات مباشرة من الذاكرة (بدون مجلد)
                if (fuAttachment.HasFile)
                {
                    foreach (HttpPostedFile file in fuAttachment.PostedFiles)
                    {
                        string fileName = Path.GetFileName(file.FileName);
                        Attachment attachment = new Attachment(file.InputStream, fileName);
                        mail.Attachments.Add(attachment);
                    }
                }

                // 5. إعداد وإرسال الإيميل عبر SMTP
                SmtpClient smtpClient = new SmtpClient(smtpHost, smtpPort);
                smtpClient.Credentials = new NetworkCredential(smtpUser, smtpPass);
                smtpClient.EnableSsl = enableSsl;
                smtpClient.Timeout = 30000;

                smtpClient.Send(mail);

                // 6. حفظ نسخة في قاعدة البيانات


                // 7. رسالة نجاح وتنظيف الحقول
                ShowMessage("Your message has been sent successfully!", Color.Green);
                ClearFields();
            }
            catch (Exception ex)
            {
                ShowMessage("Error sending email: " + ex.Message, Color.Red);
            }
        }



        private void ShowMessage(string msg, Color color)
        {
            lblMsg.Text = msg;
            lblMsg.ForeColor = color;
        }

        private void ClearFields()
        {

            txtSubject.Text = "";
            txtBody.Text = "";
            fuAttachment.Attributes.Clear(); // إعادة تعيين ملف أبلود
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // مسح الجلسة
            Session.Abandon();
            Session.Clear();


            // مسح كوكي المصادقة إذا موجود
            if (FormsAuthentication.IsEnabled)
            {
                FormsAuthentication.SignOut();
            }

            // إعادة التوجيه لصفحة الدخول
            Response.Redirect("logIn.aspx");
        }
    }
    protected void btnLanguage_Click(object sender, EventArgs e)
    {
        // هنا تضعين منطق تحويل اللغة الخاص بمشروعكم عند الضغط على الزر
    }
}