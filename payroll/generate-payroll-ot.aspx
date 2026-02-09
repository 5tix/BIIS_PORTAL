<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="generate-payroll-ot.aspx.cs" Inherits="BIIS_PORTAL.payroll.generate_payroll_ot" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>



<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        #ctl00_navTop, .page-footer {
            display: none;
        }

        body {
            background: transparent;
        }

        * {
            font-family: Abel !important;
        }

        .dx-designer .dx-texteditor:not(.dx-multiline):not(.dx-textarea) .dx-texteditor-input {
            font-size: 12px;
            margin: -10px 0 0 10px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxWebDocumentViewer ID="webdocvwrPayroll" runat="server"></dx:ASPxWebDocumentViewer>
</asp:Content>
