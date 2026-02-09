



function InterpolNominalSearch(containerId) {
    if (!ASPxClientEdit.ValidateEditorsInContainerById(containerId))
        return;

    if (!ASPxGridViewInterpol.InCallBack) {
        ASPxGridViewInterpol.PerformCallback('search');
        
    }

}
function InterpolSltdSearch(containerId) {

    if (!ASPxClientEdit.ValidateEditorsInContainerById(containerId))
        return;

    if (!ASPxGridViewInterpolSltdTdawn.InCallBack) {
        ASPxGridViewInterpolSltdTdawn.PerformCallback('search');
       
    }


}
function OnInterpolMoreInfoClick(cbPanel, dbType, key) {

    cbPanel.PerformCallback(dbType + "|" + key);

}