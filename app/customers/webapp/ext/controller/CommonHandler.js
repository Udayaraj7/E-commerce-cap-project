sap.ui.define([], function () {
    "use strict";

    return {
        commonFunction: function (oEvent) {
            debugger;

             const buttonTextA=sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::ButtonA")
            .getText();
            const buttonTextB=sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::ButtonB")
            .getText();
            const buttonTextC=sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::ButtonC")
            .getText();

             const isPressedBtnA=sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::ButtonA")
            ._buttonPressed;
             const isPressedBtnB=sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::ButtonB")
            ._buttonPressed;
            const isPressedBtnC=sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::ButtonC")
            ._buttonPressed;

            if(isPressedBtnA===0 && isPressedBtnB===false && isPressedBtnC===false)
            {
                      sap.m.MessageBox.success("Clicked on : " + buttonTextA);
            }
            else if(isPressedBtnA===false && isPressedBtnB===0 && isPressedBtnC===false)
            {
                      sap.m.MessageBox.success("Clicked on : " + buttonTextB);
            }
             else if(isPressedBtnA===false && isPressedBtnB===false && isPressedBtnC===0)
            {
                      sap.m.MessageBox.success("Clicked on : " + buttonTextC);
            }
           

        }
  
    };
});
