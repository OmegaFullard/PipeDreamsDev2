<%@ Page Title="Payment Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PaymentDetails.aspx.cs" Inherits="PipeDreamsDev2.PaymentDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-7">
                <h1 class="display-5 mb-4"><i class="fa fa-credit-card"></i> Payment Details</h1>
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><asp:Literal ID="litPaymentMethod" runat="server"></asp:Literal></h5>
                    </div>
                    <div class="card-body">
                        <div class="alert alert-info">
                            This demo does not connect to payment providers. Do not enter real payment or bank account information.
                        </div>

                        <asp:Panel ID="pnlCreditCard" runat="server" Visible="false">
                            <div class="mb-3">
                                <label for="txtCardName">Name on Card</label>
                                <asp:TextBox ID="txtCardName" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvCardName" runat="server" ControlToValidate="txtCardName" ErrorMessage="Name on card is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                            <div class="mb-3">
                                <label for="txtCardNumber">Card Number</label>
                                <asp:TextBox ID="txtCardNumber" runat="server" CssClass="form-control" MaxLength="19" placeholder="XXXX-XXXX-XXXX-XXXX"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvCardNumber" runat="server" ControlToValidate="txtCardNumber" ErrorMessage="Card number is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="txtExpiryDate">Expiry Date</label>
                                    <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" placeholder="MM/YY" MaxLength="5"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvExpiryDate" runat="server" ControlToValidate="txtExpiryDate" ErrorMessage="Expiry date is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="txtCVV">CVV</label>
                                    <asp:TextBox ID="txtCVV" runat="server" CssClass="form-control" MaxLength="4" placeholder="XXX"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvCVV" runat="server" ControlToValidate="txtCVV" ErrorMessage="CVV is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                                </div>
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnlPayPal" runat="server" Visible="false">
                            <p>Enter the email address associated with your PayPal account.</p>
                            <div class="mb-3">
                                <label for="txtPayPalEmail">PayPal Email</label>
                                <asp:TextBox ID="txtPayPalEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="100"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPayPalEmail" runat="server" ControlToValidate="txtPayPalEmail" ErrorMessage="PayPal email is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnlAffirm" runat="server" Visible="false">
                            <p>Enter the contact information associated with your Affirm account.</p>
                            <div class="mb-3">
                                <label for="txtAffirmEmail">Affirm Email</label>
                                <asp:TextBox ID="txtAffirmEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="100"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvAffirmEmail" runat="server" ControlToValidate="txtAffirmEmail" ErrorMessage="Affirm email is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                            <div class="mb-3">
                                <label for="txtAffirmPhone">Phone Number</label>
                                <asp:TextBox ID="txtAffirmPhone" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvAffirmPhone" runat="server" ControlToValidate="txtAffirmPhone" ErrorMessage="Phone number is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnlApplePay" runat="server" Visible="false">
                            <p>Continue with Apple Pay using an Apple Pay-enabled device and browser.</p>
                        </asp:Panel>

                        <asp:Panel ID="pnlBankTransfer" runat="server" Visible="false">
                            <p>Enter the account details to use for a bank transfer.</p>
                            <div class="mb-3">
                                <label for="txtAccountHolder">Account Holder</label>
                                <asp:TextBox ID="txtAccountHolder" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvAccountHolder" runat="server" ControlToValidate="txtAccountHolder" ErrorMessage="Account holder is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                            <div class="mb-3">
                                <label for="txtRoutingNumber">Routing Number</label>
                                <asp:TextBox ID="txtRoutingNumber" runat="server" CssClass="form-control" MaxLength="9"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvRoutingNumber" runat="server" ControlToValidate="txtRoutingNumber" ErrorMessage="Routing number is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                            <div class="mb-3">
                                <label for="txtAccountNumber">Account Number</label>
                                <asp:TextBox ID="txtAccountNumber" runat="server" CssClass="form-control" MaxLength="17"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvAccountNumber" runat="server" ControlToValidate="txtAccountNumber" ErrorMessage="Account number is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="PaymentDetails" />
                            </div>
                        </asp:Panel>

                        <asp:Button ID="btnContinue" runat="server" Text="Save and Return to Checkout" CssClass="btn btn-primary" OnClick="btnContinue_Click" ValidationGroup="PaymentDetails" />
                        <asp:Button ID="btnBack" runat="server" Text="Back to Checkout" CssClass="btn btn-outline-secondary ms-2" OnClick="btnBack_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>


