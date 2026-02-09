<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="report.aspx.cs" Inherits="BIIS_PORTAL.pms.report" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <%--<style>
        #ctl00_navTop {
            display: none;
        }
    </style>--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <a href="../../pms/manage-projects.aspx" class="btn pull-right" style="background-color:#800000; margin:10px;">Back to List</a>

    <dx:ASPxDocumentViewer ID="ASPxDocumentViewer1" runat="server">
        <clientsideevents init="function(s,e){ ASPxDocumentViewer1.SaveToWindow('PDF');}" />
    </dx:ASPxDocumentViewer>
</asp:Content>
