using System;
using System.Net.Mail;
using System.Web.UI;

namespace socialvista
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlForgotPasswordModal.CssClass = "modal-overlay hidden";
                lblForgotStatus.Text = string.Empty;
            }
        }

        protected void btnSendReset_Click(object sender, EventArgs e)
        {
            string userId = string.Empty;
            if (txtForgotId != null && !string.IsNullOrEmpty(txtForgotId.Text))
            {
                userId = txtForgotId.Text.Trim();
            }
            if (string.IsNullOrEmpty(userId))
            {
                ShowForgotStatus("Enter your email or user ID to continue.", false);
                return;
            }

            // This example treats the entered user ID as the registered email address.
            // In a full system you would look up the account email by user ID first.
            string email = userId;
            if (!IsValidEmail(email))
            {
                ShowForgotStatus("Please enter a valid email address.", false);
                return;
            }

            try
            {
                SendPasswordResetEmail(email);
                ShowForgotStatus("A password recovery email has been sent. Check your inbox.", true);
            }
            catch (Exception)
            {
                ShowForgotStatus("Unable to send email. Please confirm SMTP settings or contact support.", false);
            }
        }

        private void ShowForgotStatus(string message, bool success)
        {
            lblForgotStatus.Text = message;
            lblForgotStatus.CssClass = success ? "status-message success" : "status-message error";
            pnlForgotPasswordModal.CssClass = "modal-overlay";
        }

        private bool IsValidEmail(string email)
        {
            try
            {
                var addr = new MailAddress(email);
                return addr.Address == email;
            }
            catch
            {
                return false;
            }
        }

        private void SendPasswordResetEmail(string email)
        {
            var message = new MailMessage();
            message.To.Add(email);
            message.Subject = "SocialVista Password Recovery";
            message.IsBodyHtml = true;
            message.Body = @"
                <p>Hello,</p>
                <p>We received a request to recover the password for your SocialVista account.</p>
                <p>If you did not request this, please ignore this email.</p>
                <p>To reset your password, click the link below or visit the login page and use the forgot password flow.</p>
                <p><a href=""https://localhost:5055/"">Open SocialVista Login</a></p>
                <p>Thank you,<br/>SocialVista Support Team</p>";
            message.From = new MailAddress("noreply@socialvista.com", "SocialVista");

            using (var client = new SmtpClient())
            {
                client.Send(message);
            }
        }
    }
}
