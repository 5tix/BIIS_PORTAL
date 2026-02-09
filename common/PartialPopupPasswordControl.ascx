
<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="PartialPopupPasswordControl.ascx.cs" Inherits="BIIS_PORTAL.common.PartialPopupPasswordControl" %>

<dx:ASPxPopupControl ID="popupPassword" ClientInstanceName="popupPassword" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
    <ContentCollection>
        <dx:PopupControlContentControl runat="server">
            <div style="padding: 40px;">
                <div class="row">
                    <h4 style="text-align: center;">Confirm Saving Action</h4>
                    <label style="text-align: center; float: left; width: 100%; font-size: 16px; margin-bottom: 30px; color: #000000; font-weight: 500;">Input your Account Password to continue saving action.</label>
                </div>
                <div class="row center-align">
                    <dx:ASPxTextBox ID="txtConfirmPW" ClientInstanceName="txtConfirmPW" runat="server" Width="100%" Password="true" NullText="&#xf084; &nbsp; Password" >
                        <ClientSideEvents GotFocus="onPasswordChanged" />
                        <ValidationSettings EnableCustomValidation="true" ErrorTextPosition="Bottom" Display="Dynamic" SetFocusOnError="true" 
                            ValidationGroup="ValidationPassword">
                            <RequiredField IsRequired="True" ErrorText="Password field is required" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                    <dx:ASPxLabel runat="server" CssClass="passwordErrMsg" ClientInstanceName="passwordErrMsg"></dx:ASPxLabel>
                </div>
                <div class="row center-align">
                    <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" Style="text-transform: none; float: left; font-size: 16px; margin: 2px 5px !important; width: auto; text-align: center; font-weight: bold; letter-spacing: 0.5px; color: red;"></dx:ASPxLabel>
                </div>
                <div class="row center-align">

                    <dx:ASPxButton ID="btnCancel" ClientInstanceName="btnCancel" runat="server" Text="Cancel" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                        <ClientSideEvents Click="onPopupClose" />
                    </dx:ASPxButton>
                    <dx:ASPxButton ID="btnConfirm" ClientInstanceName="btnConfirm" runat="server" Text="Confirm" AutoPostBack="false" CssClass="btn green" UseSubmitBehavior="false" AllowFocus="false" ValidationGroup="ValidationPassword">
                        <ClientSideEvents Click="onClickConfirmPassword" />
                    </dx:ASPxButton>
                </div>
            </div>
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>

<dx:ASPxCallback runat="server" ID="cbPopupPassword" OnCallback="cbPopupPassword_Callback" ClientInstanceName="cbPopupPassword" ClientSideEvents-CallbackComplete="onCallbackCompletePassword" />
