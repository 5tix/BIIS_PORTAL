<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="pds.aspx.cs" Inherits="BIIS_PORTAL.oja.pds" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        #ctl00_navTop {
            display: none;
        }
    </style>
    <script>
        function exiteh() {
            window.opener = null
            window.close();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxDocumentViewer ID="ASPxDocumentViewer1" ClientInstanceName="ASPxDocumentViewer1" runat="server">
        <ClientSideEvents Init="function(s,e){ ASPxDocumentViewer1.SaveToWindow('PDF'); exiteh(); }" />
    </dx:ASPxDocumentViewer>
</asp:Content>
