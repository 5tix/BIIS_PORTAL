<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Biometric-Identification.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.Biometric_Identification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script>

        function CapturePhoto(img) {



            if (!gridFaceSource.Incallback) {
                gridFaceSource.PerformCallback("biomatch " + img);
            }



        }


        function gridFaceSource_ToolbarItemClick(s, e) {
            var btnName = e.item.name;

            if (btnName == 'btnCamera') {

                window.open('camera.aspx', 'null', 'width = 900, height = 520, toolbar = no, scrollbars = no, location = no, resizable = yes');
            }
            else if (btnName == 'btnBrowse') {

                document.getElementById('ctl00_contentplaceholder_MasterRoot_Content_upload1_TextBox0_Input').click();

            }

        }


        function Identify(s, e) {
            if (!gridFaceResult.Incallback) {
                gridFaceResult.PerformCallback();
            }


        }

    </script>




</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">





        <h4>Biometric Identification</h4>


        <dx:ASPxUploadControl runat="server" ID="upload1" OnFileUploadComplete="upload1_FileUploadComplete" ClientVisible="false" AutoStartUpload="true" UploadMode="Advanced">

            <ClientSideEvents FileUploadComplete="function(s,e) { gridFaceSource.Refresh(); }" />

        </dx:ASPxUploadControl>

        <div class="row">
            <div class="col s12 m4">
                <h5>Face Image Source</h5>
                <dx:ASPxGridView Width="100%" runat="server" ID="gridFaceSource" ClientInstanceName="gridFaceSource" AutoGenerateColumns="False" OnCustomCallback="gridFaceSource_CustomCallback">
                    <ClientSideEvents ToolbarItemClick="gridFaceSource_ToolbarItemClick" />
                    <Toolbars>
                        <dx:GridViewToolbar ItemAlign="Left">
                            <Items>
                                <dx:GridViewToolbarItem BeginGroup="true" Name="btnCamera" Text="Camera"></dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem BeginGroup="true" Name="btnBrowse" Text="Browse"></dx:GridViewToolbarItem>

                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                    <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                    <Images>
                        <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <EditFormLayoutProperties>
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                        <SettingsItemCaptions VerticalAlign="Middle" />
                    </EditFormLayoutProperties>
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                    <%--<SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" AllowFocusedRow="true"/>--%>
                    <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" />

                    <SettingsEditing EditFormColumnCount="1"></SettingsEditing>

                    <%--<SettingsSearchPanel Visible="true" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />--%>
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                    </Styles>

                    <Templates>
                        <EmptyDataRow>
                            <%if (gridFaceSource.JSProperties.Any(a => a.Key == "cpNoFaceDetected"))
                                { %>
                            <h6 style="color: red;"><%= gridFaceSource.JSProperties["cpNoFaceDetected"] %></h6>
                            <%}
                                else
                                { %>
                            <h4>No Result Found</h4>

                            <%} %>
                        </EmptyDataRow>
                    </Templates>

                    <Columns>
                        <dx:GridViewDataBinaryImageColumn FieldName="Image">
                            <PropertiesBinaryImage ImageHeight="250" ImageWidth="300">
                            </PropertiesBinaryImage>
                        </dx:GridViewDataBinaryImageColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>

            <div class="col s12 m8">



                <div class="row">
                    <div class="col s6">
                        <dx:ASPxComboBox runat="server" ID="cboIsReportee" Width="100%" Caption="Record">
                            <CaptionSettings Position="Top" VerticalAlign="Top" />
                            <Items>
                                <dx:ListEditItem Value="1" Text="REPORTEE ONLY" Selected="true" />
                                <dx:ListEditItem Value="3" Text="ALL" />
                            </Items>
                        </dx:ASPxComboBox>
                    </div>
                    <div class="col s6">
                        <dx:ASPxSpinEdit runat="server" ID="spinScore" Width="100%" MinValue="1" MaxValue="100" Caption="Score">
                            <CaptionSettings Position="Top" VerticalAlign="Top" />
                            <ClientSideEvents Init="function(s,e){ s.SetValue(60) }" />
                        </dx:ASPxSpinEdit>
                    </div>

                </div>
                <div class="row">
                    <div class="col s12">
                        <dx:ASPxButton runat="server" AutoPostBack="false" UseSubmitBehavior="false" Text="Identify Selected Image" CssClass="right">
                            <ClientSideEvents Click="Identify" />
                        </dx:ASPxButton>
                    </div>
                </div>







                <dx:ASPxGridView Width="100%" runat="server" ID="gridFaceResult" ClientInstanceName="gridFaceResult" AutoGenerateColumns="False" KeyFieldName="ProfileId" OnCustomCallback="gridFaceResult_CustomCallback">


                    <Images>
                        <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                    <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                    </Styles>

                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ProfileId"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="FullName"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Alias"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataBinaryImageColumn FieldName="Photo"></dx:GridViewDataBinaryImageColumn>
                        <dx:GridViewDataSpinEditColumn FieldName="Score"></dx:GridViewDataSpinEditColumn>
                    </Columns>




                </dx:ASPxGridView>
            </div>
        </div>









        <dx:ASPxPopupControl runat="server" HeaderText="Camera" ClientInstanceName="popupCamera" CloseAction="CloseButton" Width="300" Height="300" AutoUpdatePosition="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter">
            <ClientSideEvents PopUp="function(s,e){ startVideo('videoFeed'); }" CloseUp="function(s,e){ stopVideo('videoFeed'); }" />
            <ContentCollection>
                <dx:PopupControlContentControl>

                    <div style="margin-left: 50px; margin-right: 30px">


                        <div style="width: 100%; height: auto">
                            <video id="videoFeed" width="300" height="300" />
                            <br />
                        </div>

                        <%--  <label class="btn btn-primary mb-3" onclick="getFrame('videoFeed', 'currentFrame')">Capture Frame</label>--%>
                        <label style="width: 100%" class="btn btn-primary mb-3" onclick="CapturePhoto()">Capture</label>

                        <br />
                        <br />

                        <div class="d-none" style="width: 100%; display: none">
                            <canvas class="d-none" id="currentFrame" width="300" height="300"></canvas>
                        </div>

                    </div>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>








    </div>

</asp:Content>
