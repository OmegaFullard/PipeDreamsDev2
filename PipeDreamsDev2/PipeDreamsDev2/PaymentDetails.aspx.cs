using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PipeDreamsDev2
{
    public partial class PaymentDetails : Page
    {
        protected Literal litPaymentMethod;
        protected Panel pnlCreditCard;
        protected Panel pnlPayPal;
        protected Panel pnlAffirm;
        protected Panel pnlApplePay;
        protected Panel pnlBankTransfer;
        protected TextBox txtCardName;
        protected TextBox txtCardNumber;
        protected TextBox txtExpiryDate;
        protected TextBox txtCVV;
        protected TextBox txtPayPalEmail;
        protected TextBox txtAffirmEmail;
        protected TextBox txtAffirmPhone;
        protected TextBox txtAccountHolder;
        protected TextBox txtRoutingNumber;
        protected TextBox txtAccountNumber;
        protected Button btnContinue;
        protected Button btnBack;

        private string SelectedPaymentMethod
        {
            get { return Request.QueryString["method"]; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsSupportedPaymentMethod(SelectedPaymentMethod))
            {
                Response.Redirect("~/Checkout.aspx");
                return;
            }

            litPaymentMethod.Text = GetPaymentMethodName(SelectedPaymentMethod);
            pnlCreditCard.Visible = SelectedPaymentMethod == "CreditCard";
            pnlPayPal.Visible = SelectedPaymentMethod == "PayPal";
            pnlAffirm.Visible = SelectedPaymentMethod == "Affirm";
            pnlApplePay.Visible = SelectedPaymentMethod == "ApplePay";
            pnlBankTransfer.Visible = SelectedPaymentMethod == "BankTransfer";
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            Session["CheckoutSelectedPaymentMethod"] = SelectedPaymentMethod;
            Session["CheckoutPaymentDetailsMethod"] = SelectedPaymentMethod;
            Response.Redirect("~/Checkout.aspx?paymentComplete=1");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Checkout.aspx?paymentComplete=1");
        }

        private bool IsSupportedPaymentMethod(string paymentMethod)
        {
            return paymentMethod == "CreditCard"
                || paymentMethod == "PayPal"
                || paymentMethod == "Affirm"
                || paymentMethod == "ApplePay"
                || paymentMethod == "BankTransfer";
        }

        private string GetPaymentMethodName(string paymentMethod)
        {
            switch (paymentMethod)
            {
                case "CreditCard": return "Credit Card";
                case "PayPal": return "PayPal";
                case "Affirm": return "Affirm";
                case "ApplePay": return "Apple Pay";
                case "BankTransfer": return "Bank Transfer";
                default: return string.Empty;
            }
        }
    }
}
