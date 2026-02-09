<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="BIIS_PORTAL.Expats.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">

        <h6 id="statusSignalR"></h6>

        <img id="imgVisPage" alt="VisPage" style="border-style: dotted; border-width: 1px" width="300" height="250" />

        Passport Number
        <input type="text" id="txtPassportNumber" placeholder="Passport #" />
        Issue At
        <input type="text" id="txtIssuedAt" placeholder="Issued At" />
        Expiry
        <input type="text" id="txtExpiry" placeholder="Expiry" />

        <br />
        Surname
         <input type="text" id="txtSurname" placeholder="Surname" />
        Given Name 
        <input type="text" id="txtGivenName" placeholder="Given Name" />
        Middle Name 
        <input type="text" id="txtMiddleName" placeholder="Middle Name" />
        Sex 
        <input type="text" id="txtSex" placeholder="Sex" />
        Dob 
        <input type="text" id="txtBirthDate" placeholder="Dob" />
        Citizenship 
        <input type="text" id="txtCitizenship" placeholder="Citizenship" />




        <div class="row p-1">
            <div class="col-1">User</div>
            <div class="col-5">
                <input type="text" id="txtPassportNumber1" />
            </div>
        </div>
        <div class="row p-1">
            <div class="col-1">Message</div>
            <div class="col-5">
                <input type="text" class="w-100" id="messageInput" />
            </div>
        </div>
        <div class="row p-1">
            <div class="col-6 text-end">
                <input type="button" id="sendButton" value="Send Message" />
            </div>
        </div>
        <div class="row p-1">
            <div class="col-6">
                <hr />
            </div>
        </div>
        <div class="row p-1">
            <div class="col-6">
                <ul id="messagesList"></ul>
            </div>
        </div>
    </div>





    <script src="../assets/js/signalr/dist/browser/signalr.js"></script>
    <script src="chat.js"></script>


</asp:Content>
