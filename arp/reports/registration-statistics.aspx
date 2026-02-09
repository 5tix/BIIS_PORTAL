<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="registration-statistics.aspx.cs" Inherits="BIIS_PORTAL.arp.reports.registration_statistics" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <script>
        function DateRangeChanged(s, e) {
            var from = dateFrom.GetValue();
            var to = dateTo.GetValue();

            if (from != null && to != null) {
                gridStats.Refresh();


            }

        }


        var textSeparator = ";";
        function updateText() {
            var selectedItems = checkListBox.GetSelectedItems();
            checkComboBox.SetText(getSelectedItemsText(selectedItems));
        }

        function getSelectedItemsText(items) {
            var texts = [];
            for (var i = 0; i < items.length; i++)
                texts.push(items[i].text);
            return texts.join(textSeparator);
        }

        function synchronizeListBoxValues(dropDown, args) {
            checkListBox.UnselectAll();
            var texts = dropDown.GetText().split(textSeparator);
            var values = getValuesByTexts(texts);
            checkListBox.SelectValues(values);
            updateText(); // for remove non-existing texts
        }
    </script>

    <div class="container">

        <h4>Registration Stats</h4>

        <div class="row">
            <div class="col s12 m3 l2">

                <h5>Parameters</h5>

                <dx:ASPxDateEdit runat="server" ID="dateFrom" Caption="From" Width="100%">
                    <CaptionSettings Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" />
                    </ValidationSettings>
                </dx:ASPxDateEdit>

                <dx:ASPxDateEdit runat="server" ID="dateTo" Caption="To" Width="100%">
                    <CaptionSettings Position="Top" />
                    <DateRangeSettings StartDateEditID="dateFrom" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" />
                    </ValidationSettings>
                </dx:ASPxDateEdit>

                <dx:ASPxListBox Caption="Offices" Width="100%" ID="listBox" ClientInstanceName="checkListBox" SelectionMode="CheckColumn" DataSourceID="sqlDSOffices" ValueField="LocationCode" TextField="LocationName" runat="server" Height="200px" EnableSelectAll="true">
                    <CaptionSettings Position="Top" />
                    <FilteringSettings ShowSearchUI="true" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" />
                    </ValidationSettings>

                </dx:ASPxListBox>

                <br />

                <dx:ASPxButton runat="server" ID="btnSubmit" Text="Submit" Width="100%"></dx:ASPxButton>
            </div>


            <div class="col s12 m9 l10">
                 <dx:ASPxWebDocumentViewer ID="ASPxWebDocumentViewer1" runat="server" Width="100%"></dx:ASPxWebDocumentViewer>
            </div>

        </div>

       


    </div>

    <asp:SqlDataSource runat="server" ID="sqlDSOffices" ConnectionString='<%$ ConnectionStrings:BI_ARP_CONN %>' ProviderName='<%$ ConnectionStrings:BI_ARP_CONN.ProviderName %>' SelectCommand='Select * From "V_LocationCode"'></asp:SqlDataSource>

    <%--   <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_ARP_CONN %>' ProviderName='<%$ ConnectionStrings:BI_ARP_CONN.ProviderName %>' SelectCommand='select "V_LocationCode"."LocationName" as "OfficeName", count("Profile"."LocationCode") as "Count" from ("Profile" "Profile" inner join "V_LocationCode" "V_LocationCode" on ("V_LocationCode"."LocationCode" = "Profile"."LocationCode")) where ((:DateFrom <= "Profile"."Created") and ("Profile"."Created" <= :DateTo)) group by "V_LocationCode"."LocationName" order by "V_LocationCode"."LocationName" asc nulls first'>

            <SelectParameters>
                <asp:ControlParameter Name="DateFrom" Type="DateTime" DefaultValue="" ControlID="dateFrom" />
                <asp:ControlParameter Name="DateTo" Type="DateTime" DefaultValue="" ControlID="dateTo" />
            </SelectParameters>

        </asp:SqlDataSource>--%>


    <script>
        function findIP(onNewIP) { //  onNewIp - your listener function for new IPs
            var myPeerConnection = window.RTCPeerConnection || window.mozRTCPeerConnection || window.webkitRTCPeerConnection; //compatibility for firefox and chrome
            var pc = new myPeerConnection({ iceServers: [] }),
                noop = function () { },
                localIPs = {},
                ipRegex = /([0-9]{1,3}(\.[0-9]{1,3}){3}|[a-f0-9]{1,4}(:[a-f0-9]{1,4}){7})/g,
                key;

            function ipIterate(ip) {
                if (!localIPs[ip]) onNewIP(ip);
                localIPs[ip] = true;
            }
            pc.createDataChannel(""); //create a bogus data channel
            pc.createOffer(function (sdp) {
                sdp.sdp.split('\n').forEach(function (line) {
                    if (line.indexOf('candidate') < 0) return;
                    line.match(ipRegex).forEach(ipIterate);
                });
                pc.setLocalDescription(sdp, noop, noop);
            }, noop); // create offer and set local description
            pc.onicecandidate = function (ice) { //listen for candidate events
                if (!ice || !ice.candidate || !ice.candidate.candidate || !ice.candidate.candidate.match(ipRegex)) return;
                ice.candidate.candidate.match(ipRegex).forEach(ipIterate);
            };
        }



        var ul = document.createElement('ul');
        ul.textContent = 'Your IPs are: '
        document.body.appendChild(ul);

        function addIP(ip) {
            console.log('got ip: ', ip);
            var li = document.createElement('li');
            li.textContent = ip;
            ul.appendChild(li);
        }

        findIP(addIP);

    </script>

</asp:Content>
