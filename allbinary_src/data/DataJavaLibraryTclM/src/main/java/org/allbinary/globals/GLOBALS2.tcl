#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.globals

if {[info object isa class ::GLOBALS2]} {
    oo::define ::GLOBALS2 superclass ::JObject
} else {
oo::class create ::GLOBALS2 {
    superclass ::JObject
}
}

oo::define ::GLOBALS2 {
    method initDefaults_GLOBALS2 {} {
    }
    method initFields_GLOBALS2 {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.globals.GLOBALS2} ::GLOBALS2

namespace eval ::GLOBALS2 {
    variable GETCURRENTLOCATIONValue {}
    variable GETCURRENTLOCATIONSet 0
    proc staticGet_GETCURRENTLOCATION {} {
        variable GETCURRENTLOCATIONValue
        variable GETCURRENTLOCATIONSet
        if {!$GETCURRENTLOCATIONSet} {
            set GETCURRENTLOCATIONSet 1
            set GETCURRENTLOCATIONValue "Get Current Location"
        }
        return $GETCURRENTLOCATIONValue
    }
    proc staticSet_GETCURRENTLOCATION {value} {
        variable GETCURRENTLOCATIONValue
        variable GETCURRENTLOCATIONSet
        set GETCURRENTLOCATIONSet 1
        set GETCURRENTLOCATIONValue $value
    }
    variable GETCURRENTHOMELOCATIONValue {}
    variable GETCURRENTHOMELOCATIONSet 0
    proc staticGet_GETCURRENTHOMELOCATION {} {
        variable GETCURRENTHOMELOCATIONValue
        variable GETCURRENTHOMELOCATIONSet
        if {!$GETCURRENTHOMELOCATIONSet} {
            set GETCURRENTHOMELOCATIONSet 1
            set GETCURRENTHOMELOCATIONValue "Get Current Home Location"
        }
        return $GETCURRENTHOMELOCATIONValue
    }
    proc staticSet_GETCURRENTHOMELOCATION {value} {
        variable GETCURRENTHOMELOCATIONValue
        variable GETCURRENTHOMELOCATIONSet
        set GETCURRENTHOMELOCATIONSet 1
        set GETCURRENTHOMELOCATIONValue $value
    }
    variable GENERATEALLSTORESValue {}
    variable GENERATEALLSTORESSet 0
    proc staticGet_GENERATEALLSTORES {} {
        variable GENERATEALLSTORESValue
        variable GENERATEALLSTORESSet
        if {!$GENERATEALLSTORESSet} {
            set GENERATEALLSTORESSet 1
            set GENERATEALLSTORESValue "Generate All Stores"
        }
        return $GENERATEALLSTORESValue
    }
    proc staticSet_GENERATEALLSTORES {value} {
        variable GENERATEALLSTORESValue
        variable GENERATEALLSTORESSet
        set GENERATEALLSTORESSet 1
        set GENERATEALLSTORESValue $value
    }
    variable LICENSEAGREEMENTValue {}
    variable LICENSEAGREEMENTSet 0
    proc staticGet_LICENSEAGREEMENT {} {
        variable LICENSEAGREEMENTValue
        variable LICENSEAGREEMENTSet
        if {!$LICENSEAGREEMENTSet} {
            set LICENSEAGREEMENTSet 1
            set LICENSEAGREEMENTValue "License Agreement"
        }
        return $LICENSEAGREEMENTValue
    }
    proc staticSet_LICENSEAGREEMENT {value} {
        variable LICENSEAGREEMENTValue
        variable LICENSEAGREEMENTSet
        set LICENSEAGREEMENTSet 1
        set LICENSEAGREEMENTValue $value
    }
    variable CREATEDATABASESValue {}
    variable CREATEDATABASESSet 0
    proc staticGet_CREATEDATABASES {} {
        variable CREATEDATABASESValue
        variable CREATEDATABASESSet
        if {!$CREATEDATABASESSet} {
            set CREATEDATABASESSet 1
            set CREATEDATABASESValue "Create Databases"
        }
        return $CREATEDATABASESValue
    }
    proc staticSet_CREATEDATABASES {value} {
        variable CREATEDATABASESValue
        variable CREATEDATABASESSet
        set CREATEDATABASESSet 1
        set CREATEDATABASESValue $value
    }
    variable VIEWNAMEValue {}
    variable VIEWNAMESet 0
    proc staticGet_VIEWNAME {} {
        variable VIEWNAMEValue
        variable VIEWNAMESet
        if {!$VIEWNAMESet} {
            set VIEWNAMESet 1
            set VIEWNAMEValue "VIEW_NAME"
        }
        return $VIEWNAMEValue
    }
    proc staticSet_VIEWNAME {value} {
        variable VIEWNAMEValue
        variable VIEWNAMESet
        set VIEWNAMESet 1
        set VIEWNAMEValue $value
    }
    variable SETSHIPPINGTYPEValue {}
    variable SETSHIPPINGTYPESet 0
    proc staticGet_SETSHIPPINGTYPE {} {
        variable SETSHIPPINGTYPEValue
        variable SETSHIPPINGTYPESet
        if {!$SETSHIPPINGTYPESet} {
            set SETSHIPPINGTYPESet 1
            set SETSHIPPINGTYPEValue "Set Shipping Type"
        }
        return $SETSHIPPINGTYPEValue
    }
    proc staticSet_SETSHIPPINGTYPE {value} {
        variable SETSHIPPINGTYPEValue
        variable SETSHIPPINGTYPESet
        set SETSHIPPINGTYPESet 1
        set SETSHIPPINGTYPEValue $value
    }
    variable VIEWSUMMARYValue {}
    variable VIEWSUMMARYSet 0
    proc staticGet_VIEWSUMMARY {} {
        variable VIEWSUMMARYValue
        variable VIEWSUMMARYSet
        if {!$VIEWSUMMARYSet} {
            set VIEWSUMMARYSet 1
            set VIEWSUMMARYValue "View Summary"
        }
        return $VIEWSUMMARYValue
    }
    proc staticSet_VIEWSUMMARY {value} {
        variable VIEWSUMMARYValue
        variable VIEWSUMMARYSet
        set VIEWSUMMARYSet 1
        set VIEWSUMMARYValue $value
    }
    variable SETValue {}
    variable SETSet 0
    proc staticGet_SET {} {
        variable SETValue
        variable SETSet
        if {!$SETSet} {
            set SETSet 1
            set SETValue "Set"
        }
        return $SETValue
    }
    proc staticSet_SET {value} {
        variable SETValue
        variable SETSet
        set SETSet 1
        set SETValue $value
    }
    variable SELECTValue {}
    variable SELECTSet 0
    proc staticGet_SELECT {} {
        variable SELECTValue
        variable SELECTSet
        if {!$SELECTSet} {
            set SELECTSet 1
            set SELECTValue "Select"
        }
        return $SELECTValue
    }
    proc staticSet_SELECT {value} {
        variable SELECTValue
        variable SELECTSet
        set SELECTSet 1
        set SELECTValue $value
    }
    variable SELECTNEWValue {}
    variable SELECTNEWSet 0
    proc staticGet_SELECTNEW {} {
        variable SELECTNEWValue
        variable SELECTNEWSet
        if {!$SELECTNEWSet} {
            set SELECTNEWSet 1
            set SELECTNEWValue "Select New"
        }
        return $SELECTNEWValue
    }
    proc staticSet_SELECTNEW {value} {
        variable SELECTNEWValue
        variable SELECTNEWSet
        set SELECTNEWSet 1
        set SELECTNEWValue $value
    }
    variable SELECTEXISTINGValue {}
    variable SELECTEXISTINGSet 0
    proc staticGet_SELECTEXISTING {} {
        variable SELECTEXISTINGValue
        variable SELECTEXISTINGSet
        if {!$SELECTEXISTINGSet} {
            set SELECTEXISTINGSet 1
            set SELECTEXISTINGValue "Select Existing"
        }
        return $SELECTEXISTINGValue
    }
    proc staticSet_SELECTEXISTING {value} {
        variable SELECTEXISTINGValue
        variable SELECTEXISTINGSet
        set SELECTEXISTINGSet 1
        set SELECTEXISTINGValue $value
    }
    variable PROCESSValue {}
    variable PROCESSSet 0
    proc staticGet_PROCESS {} {
        variable PROCESSValue
        variable PROCESSSet
        if {!$PROCESSSet} {
            set PROCESSSet 1
            set PROCESSValue "Process"
        }
        return $PROCESSValue
    }
    proc staticSet_PROCESS {value} {
        variable PROCESSValue
        variable PROCESSSet
        set PROCESSSet 1
        set PROCESSValue $value
    }
    variable LOGINSUCCESSValue {}
    variable LOGINSUCCESSSet 0
    proc staticGet_LOGINSUCCESS {} {
        variable LOGINSUCCESSValue
        variable LOGINSUCCESSSet
        if {!$LOGINSUCCESSSet} {
            set LOGINSUCCESSSet 1
            set LOGINSUCCESSValue "Login Successful"
        }
        return $LOGINSUCCESSValue
    }
    proc staticSet_LOGINSUCCESS {value} {
        variable LOGINSUCCESSValue
        variable LOGINSUCCESSSet
        set LOGINSUCCESSSet 1
        set LOGINSUCCESSValue $value
    }
    variable LOGINFAILEDValue {}
    variable LOGINFAILEDSet 0
    proc staticGet_LOGINFAILED {} {
        variable LOGINFAILEDValue
        variable LOGINFAILEDSet
        if {!$LOGINFAILEDSet} {
            set LOGINFAILEDSet 1
            set LOGINFAILEDValue "Login Failed"
        }
        return $LOGINFAILEDValue
    }
    proc staticSet_LOGINFAILED {value} {
        variable LOGINFAILEDValue
        variable LOGINFAILEDSet
        set LOGINFAILEDSet 1
        set LOGINFAILEDValue $value
    }
    variable NONEValue {}
    variable NONESet 0
    proc staticGet_NONE {} {
        variable NONEValue
        variable NONESet
        if {!$NONESet} {
            set NONESet 1
            set NONEValue "None"
        }
        return $NONEValue
    }
    proc staticSet_NONE {value} {
        variable NONEValue
        variable NONESet
        set NONESet 1
        set NONEValue $value
    }
    variable TOPValue {}
    variable TOPSet 0
    proc staticGet_TOP {} {
        variable TOPValue
        variable TOPSet
        if {!$TOPSet} {
            set TOPSet 1
            set TOPValue "Top"
        }
        return $TOPValue
    }
    proc staticSet_TOP {value} {
        variable TOPValue
        variable TOPSet
        set TOPSet 1
        set TOPValue $value
    }
    variable LEFTValue {}
    variable LEFTSet 0
    proc staticGet_LEFT {} {
        variable LEFTValue
        variable LEFTSet
        if {!$LEFTSet} {
            set LEFTSet 1
            set LEFTValue "Left"
        }
        return $LEFTValue
    }
    proc staticSet_LEFT {value} {
        variable LEFTValue
        variable LEFTSet
        set LEFTSet 1
        set LEFTValue $value
    }
    variable RIGHTValue {}
    variable RIGHTSet 0
    proc staticGet_RIGHT {} {
        variable RIGHTValue
        variable RIGHTSet
        if {!$RIGHTSet} {
            set RIGHTSet 1
            set RIGHTValue "Right"
        }
        return $RIGHTValue
    }
    proc staticSet_RIGHT {value} {
        variable RIGHTValue
        variable RIGHTSet
        set RIGHTSet 1
        set RIGHTValue $value
    }
    variable BACKValue {}
    variable BACKSet 0
    proc staticGet_BACK {} {
        variable BACKValue
        variable BACKSet
        if {!$BACKSet} {
            set BACKSet 1
            set BACKValue "Back"
        }
        return $BACKValue
    }
    proc staticSet_BACK {value} {
        variable BACKValue
        variable BACKSet
        set BACKSet 1
        set BACKValue $value
    }
    variable BOTTOMValue {}
    variable BOTTOMSet 0
    proc staticGet_BOTTOM {} {
        variable BOTTOMValue
        variable BOTTOMSet
        if {!$BOTTOMSet} {
            set BOTTOMSet 1
            set BOTTOMValue "Bottom"
        }
        return $BOTTOMValue
    }
    proc staticSet_BOTTOM {value} {
        variable BOTTOMValue
        variable BOTTOMSet
        set BOTTOMSet 1
        set BOTTOMValue $value
    }
    variable FRONTValue {}
    variable FRONTSet 0
    proc staticGet_FRONT {} {
        variable FRONTValue
        variable FRONTSet
        if {!$FRONTSet} {
            set FRONTSet 1
            set FRONTValue "Front"
        }
        return $FRONTValue
    }
    proc staticSet_FRONT {value} {
        variable FRONTValue
        variable FRONTSet
        set FRONTSet 1
        set FRONTValue $value
    }
    variable AUTHORIZEValue {}
    variable AUTHORIZESet 0
    proc staticGet_AUTHORIZE {} {
        variable AUTHORIZEValue
        variable AUTHORIZESet
        if {!$AUTHORIZESet} {
            set AUTHORIZESet 1
            set AUTHORIZEValue "Authorize"
        }
        return $AUTHORIZEValue
    }
    proc staticSet_AUTHORIZE {value} {
        variable AUTHORIZEValue
        variable AUTHORIZESet
        set AUTHORIZESet 1
        set AUTHORIZEValue $value
    }
    variable AUTHORIZEANDEVALBODYValue {}
    variable AUTHORIZEANDEVALBODYSet 0
    proc staticGet_AUTHORIZEANDEVALBODY {} {
        variable AUTHORIZEANDEVALBODYValue
        variable AUTHORIZEANDEVALBODYSet
        if {!$AUTHORIZEANDEVALBODYSet} {
            set AUTHORIZEANDEVALBODYSet 1
            set AUTHORIZEANDEVALBODYValue "Authorize AND EVAL BODY"
        }
        return $AUTHORIZEANDEVALBODYValue
    }
    proc staticSet_AUTHORIZEANDEVALBODY {value} {
        variable AUTHORIZEANDEVALBODYValue
        variable AUTHORIZEANDEVALBODYSet
        set AUTHORIZEANDEVALBODYSet 1
        set AUTHORIZEANDEVALBODYValue $value
    }
    variable AUTHORIZEANDEVALBODYONERRORValue {}
    variable AUTHORIZEANDEVALBODYONERRORSet 0
    proc staticGet_AUTHORIZEANDEVALBODYONERROR {} {
        variable AUTHORIZEANDEVALBODYONERRORValue
        variable AUTHORIZEANDEVALBODYONERRORSet
        if {!$AUTHORIZEANDEVALBODYONERRORSet} {
            set AUTHORIZEANDEVALBODYONERRORSet 1
            set AUTHORIZEANDEVALBODYONERRORValue "Authorize AND EVAL BODY On Error"
        }
        return $AUTHORIZEANDEVALBODYONERRORValue
    }
    proc staticSet_AUTHORIZEANDEVALBODYONERROR {value} {
        variable AUTHORIZEANDEVALBODYONERRORValue
        variable AUTHORIZEANDEVALBODYONERRORSet
        set AUTHORIZEANDEVALBODYONERRORSet 1
        set AUTHORIZEANDEVALBODYONERRORValue $value
    }
    variable AUTHORIZEORDEREVALBODYONERRORValue {}
    variable AUTHORIZEORDEREVALBODYONERRORSet 0
    proc staticGet_AUTHORIZEORDEREVALBODYONERROR {} {
        variable AUTHORIZEORDEREVALBODYONERRORValue
        variable AUTHORIZEORDEREVALBODYONERRORSet
        if {!$AUTHORIZEORDEREVALBODYONERRORSet} {
            set AUTHORIZEORDEREVALBODYONERRORSet 1
            set AUTHORIZEORDEREVALBODYONERRORValue "Authorize Order Eval On Error"
        }
        return $AUTHORIZEORDEREVALBODYONERRORValue
    }
    proc staticSet_AUTHORIZEORDEREVALBODYONERROR {value} {
        variable AUTHORIZEORDEREVALBODYONERRORValue
        variable AUTHORIZEORDEREVALBODYONERRORSet
        set AUTHORIZEORDEREVALBODYONERRORSet 1
        set AUTHORIZEORDEREVALBODYONERRORValue $value
    }
    variable AUTHORIZEFORMEVALBODYONERRORValue {}
    variable AUTHORIZEFORMEVALBODYONERRORSet 0
    proc staticGet_AUTHORIZEFORMEVALBODYONERROR {} {
        variable AUTHORIZEFORMEVALBODYONERRORValue
        variable AUTHORIZEFORMEVALBODYONERRORSet
        if {!$AUTHORIZEFORMEVALBODYONERRORSet} {
            set AUTHORIZEFORMEVALBODYONERRORSet 1
            set AUTHORIZEFORMEVALBODYONERRORValue "Authorize Form Eval On Error"
        }
        return $AUTHORIZEFORMEVALBODYONERRORValue
    }
    proc staticSet_AUTHORIZEFORMEVALBODYONERROR {value} {
        variable AUTHORIZEFORMEVALBODYONERRORValue
        variable AUTHORIZEFORMEVALBODYONERRORSet
        set AUTHORIZEFORMEVALBODYONERRORSet 1
        set AUTHORIZEFORMEVALBODYONERRORValue $value
    }
    variable AUTHORIZEORDERANDSKIPBODYValue {}
    variable AUTHORIZEORDERANDSKIPBODYSet 0
    proc staticGet_AUTHORIZEORDERANDSKIPBODY {} {
        variable AUTHORIZEORDERANDSKIPBODYValue
        variable AUTHORIZEORDERANDSKIPBODYSet
        if {!$AUTHORIZEORDERANDSKIPBODYSet} {
            set AUTHORIZEORDERANDSKIPBODYSet 1
            set AUTHORIZEORDERANDSKIPBODYValue "Authorize Order Skip"
        }
        return $AUTHORIZEORDERANDSKIPBODYValue
    }
    proc staticSet_AUTHORIZEORDERANDSKIPBODY {value} {
        variable AUTHORIZEORDERANDSKIPBODYValue
        variable AUTHORIZEORDERANDSKIPBODYSet
        set AUTHORIZEORDERANDSKIPBODYSet 1
        set AUTHORIZEORDERANDSKIPBODYValue $value
    }
    variable AUTHORIZEORDERANDEVALBODYValue {}
    variable AUTHORIZEORDERANDEVALBODYSet 0
    proc staticGet_AUTHORIZEORDERANDEVALBODY {} {
        variable AUTHORIZEORDERANDEVALBODYValue
        variable AUTHORIZEORDERANDEVALBODYSet
        if {!$AUTHORIZEORDERANDEVALBODYSet} {
            set AUTHORIZEORDERANDEVALBODYSet 1
            set AUTHORIZEORDERANDEVALBODYValue "Authorize Order Eval"
        }
        return $AUTHORIZEORDERANDEVALBODYValue
    }
    proc staticSet_AUTHORIZEORDERANDEVALBODY {value} {
        variable AUTHORIZEORDERANDEVALBODYValue
        variable AUTHORIZEORDERANDEVALBODYSet
        set AUTHORIZEORDERANDEVALBODYSet 1
        set AUTHORIZEORDERANDEVALBODYValue $value
    }
    variable EDITPRICINGValue {}
    variable EDITPRICINGSet 0
    proc staticGet_EDITPRICING {} {
        variable EDITPRICINGValue
        variable EDITPRICINGSet
        if {!$EDITPRICINGSet} {
            set EDITPRICINGSet 1
            set EDITPRICINGValue "Edit Pricing"
        }
        return $EDITPRICINGValue
    }
    proc staticSet_EDITPRICING {value} {
        variable EDITPRICINGValue
        variable EDITPRICINGSet
        set EDITPRICINGSet 1
        set EDITPRICINGValue $value
    }
    variable UPDATEPRICINGValue {}
    variable UPDATEPRICINGSet 0
    proc staticGet_UPDATEPRICING {} {
        variable UPDATEPRICINGValue
        variable UPDATEPRICINGSet
        if {!$UPDATEPRICINGSet} {
            set UPDATEPRICINGSet 1
            set UPDATEPRICINGValue "Update Pricing"
        }
        return $UPDATEPRICINGValue
    }
    proc staticSet_UPDATEPRICING {value} {
        variable UPDATEPRICINGValue
        variable UPDATEPRICINGSet
        set UPDATEPRICINGSet 1
        set UPDATEPRICINGValue $value
    }
    variable SETPAYMENTMETHODValue {}
    variable SETPAYMENTMETHODSet 0
    proc staticGet_SETPAYMENTMETHOD {} {
        variable SETPAYMENTMETHODValue
        variable SETPAYMENTMETHODSet
        if {!$SETPAYMENTMETHODSet} {
            set SETPAYMENTMETHODSet 1
            set SETPAYMENTMETHODValue "Set Payment Method"
        }
        return $SETPAYMENTMETHODValue
    }
    proc staticSet_SETPAYMENTMETHOD {value} {
        variable SETPAYMENTMETHODValue
        variable SETPAYMENTMETHODSet
        set SETPAYMENTMETHODSet 1
        set SETPAYMENTMETHODValue $value
    }
    variable BACKUPValue {}
    variable BACKUPSet 0
    proc staticGet_BACKUP {} {
        variable BACKUPValue
        variable BACKUPSet
        if {!$BACKUPSet} {
            set BACKUPSet 1
            set BACKUPValue "Backup"
        }
        return $BACKUPValue
    }
    proc staticSet_BACKUP {value} {
        variable BACKUPValue
        variable BACKUPSet
        set BACKUPSet 1
        set BACKUPValue $value
    }
    variable RESTOREValue {}
    variable RESTORESet 0
    proc staticGet_RESTORE {} {
        variable RESTOREValue
        variable RESTORESet
        if {!$RESTORESet} {
            set RESTORESet 1
            set RESTOREValue "Restore"
        }
        return $RESTOREValue
    }
    proc staticSet_RESTORE {value} {
        variable RESTOREValue
        variable RESTORESet
        set RESTORESet 1
        set RESTOREValue $value
    }
    variable SUMMARYValue {}
    variable SUMMARYSet 0
    proc staticGet_SUMMARY {} {
        variable SUMMARYValue
        variable SUMMARYSet
        if {!$SUMMARYSet} {
            set SUMMARYSet 1
            set SUMMARYValue "Summary"
        }
        return $SUMMARYValue
    }
    proc staticSet_SUMMARY {value} {
        variable SUMMARYValue
        variable SUMMARYSet
        set SUMMARYSet 1
        set SUMMARYValue $value
    }
    variable DESCRIPTIONValue {}
    variable DESCRIPTIONSet 0
    proc staticGet_DESCRIPTION {} {
        variable DESCRIPTIONValue
        variable DESCRIPTIONSet
        if {!$DESCRIPTIONSet} {
            set DESCRIPTIONSet 1
            set DESCRIPTIONValue "Description"
        }
        return $DESCRIPTIONValue
    }
    proc staticSet_DESCRIPTION {value} {
        variable DESCRIPTIONValue
        variable DESCRIPTIONSet
        set DESCRIPTIONSet 1
        set DESCRIPTIONValue $value
    }
    variable IMGValue {}
    variable IMGSet 0
    proc staticGet_IMG {} {
        variable IMGValue
        variable IMGSet
        if {!$IMGSet} {
            set IMGSet 1
            set IMGValue "img"
        }
        return $IMGValue
    }
    proc staticSet_IMG {value} {
        variable IMGValue
        variable IMGSet
        set IMGSet 1
        set IMGValue $value
    }
    variable HREFValue {}
    variable HREFSet 0
    proc staticGet_HREF {} {
        variable HREFValue
        variable HREFSet
        if {!$HREFSet} {
            set HREFSet 1
            set HREFValue "href"
        }
        return $HREFValue
    }
    proc staticSet_HREF {value} {
        variable HREFValue
        variable HREFSet
        set HREFSet 1
        set HREFValue $value
    }
    variable KEYWORDValue {}
    variable KEYWORDSet 0
    proc staticGet_KEYWORD {} {
        variable KEYWORDValue
        variable KEYWORDSet
        if {!$KEYWORDSet} {
            set KEYWORDSet 1
            set KEYWORDValue "keyword"
        }
        return $KEYWORDValue
    }
    proc staticSet_KEYWORD {value} {
        variable KEYWORDValue
        variable KEYWORDSet
        set KEYWORDSet 1
        set KEYWORDValue $value
    }
    variable TYPEValue {}
    variable TYPESet 0
    proc staticGet_TYPE {} {
        variable TYPEValue
        variable TYPESet
        if {!$TYPESet} {
            set TYPESet 1
            set TYPEValue "TYPE"
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
    variable DATAValue {}
    variable DATASet 0
    proc staticGet_DATA {} {
        variable DATAValue
        variable DATASet
        if {!$DATASet} {
            set DATASet 1
            set DATAValue "DATA"
        }
        return $DATAValue
    }
    proc staticSet_DATA {value} {
        variable DATAValue
        variable DATASet
        set DATASet 1
        set DATAValue $value
    }
    variable NUMValue {}
    variable NUMSet 0
    proc staticGet_NUM {} {
        variable NUMValue
        variable NUMSet
        if {!$NUMSet} {
            set NUMSet 1
            set NUMValue "NUM"
        }
        return $NUMValue
    }
    proc staticSet_NUM {value} {
        variable NUMValue
        variable NUMSet
        set NUMSet 1
        set NUMValue $value
    }
    variable PRICEValue {}
    variable PRICESet 0
    proc staticGet_PRICE {} {
        variable PRICEValue
        variable PRICESet
        if {!$PRICESet} {
            set PRICESet 1
            set PRICEValue "PRICE"
        }
        return $PRICEValue
    }
    proc staticSet_PRICE {value} {
        variable PRICEValue
        variable PRICESet
        set PRICESet 1
        set PRICEValue $value
    }
    variable REGISTERValue {}
    variable REGISTERSet 0
    proc staticGet_REGISTER {} {
        variable REGISTERValue
        variable REGISTERSet
        if {!$REGISTERSet} {
            set REGISTERSet 1
            set REGISTERValue "Register"
        }
        return $REGISTERValue
    }
    proc staticSet_REGISTER {value} {
        variable REGISTERValue
        variable REGISTERSet
        set REGISTERSet 1
        set REGISTERValue $value
    }
    variable CHECKOUTValue {}
    variable CHECKOUTSet 0
    proc staticGet_CHECKOUT {} {
        variable CHECKOUTValue
        variable CHECKOUTSet
        if {!$CHECKOUTSet} {
            set CHECKOUTSet 1
            set CHECKOUTValue "Checkout"
        }
        return $CHECKOUTValue
    }
    proc staticSet_CHECKOUT {value} {
        variable CHECKOUTValue
        variable CHECKOUTSet
        set CHECKOUTSet 1
        set CHECKOUTValue $value
    }
    variable ADMINCOMMANDValue {}
    variable ADMINCOMMANDSet 0
    proc staticGet_ADMINCOMMAND {} {
        variable ADMINCOMMANDValue
        variable ADMINCOMMANDSet
        if {!$ADMINCOMMANDSet} {
            set ADMINCOMMANDSet 1
            set ADMINCOMMANDValue "AdminCommand"
        }
        return $ADMINCOMMANDValue
    }
    proc staticSet_ADMINCOMMAND {value} {
        variable ADMINCOMMANDValue
        variable ADMINCOMMANDSet
        set ADMINCOMMANDSet 1
        set ADMINCOMMANDValue $value
    }
    variable PROCESSBODYIFNOTAUTHENTICATEDValue {}
    variable PROCESSBODYIFNOTAUTHENTICATEDSet 0
    proc staticGet_PROCESSBODYIFNOTAUTHENTICATED {} {
        variable PROCESSBODYIFNOTAUTHENTICATEDValue
        variable PROCESSBODYIFNOTAUTHENTICATEDSet
        if {!$PROCESSBODYIFNOTAUTHENTICATEDSet} {
            set PROCESSBODYIFNOTAUTHENTICATEDSet 1
            set PROCESSBODYIFNOTAUTHENTICATEDValue "Not Authenticated"
        }
        return $PROCESSBODYIFNOTAUTHENTICATEDValue
    }
    proc staticSet_PROCESSBODYIFNOTAUTHENTICATED {value} {
        variable PROCESSBODYIFNOTAUTHENTICATEDValue
        variable PROCESSBODYIFNOTAUTHENTICATEDSet
        set PROCESSBODYIFNOTAUTHENTICATEDSet 1
        set PROCESSBODYIFNOTAUTHENTICATEDValue $value
    }
    variable PROCESSBODYIFAUTHENTICATEDValue {}
    variable PROCESSBODYIFAUTHENTICATEDSet 0
    proc staticGet_PROCESSBODYIFAUTHENTICATED {} {
        variable PROCESSBODYIFAUTHENTICATEDValue
        variable PROCESSBODYIFAUTHENTICATEDSet
        if {!$PROCESSBODYIFAUTHENTICATEDSet} {
            set PROCESSBODYIFAUTHENTICATEDSet 1
            set PROCESSBODYIFAUTHENTICATEDValue "Authenticated"
        }
        return $PROCESSBODYIFAUTHENTICATEDValue
    }
    proc staticSet_PROCESSBODYIFAUTHENTICATED {value} {
        variable PROCESSBODYIFAUTHENTICATEDValue
        variable PROCESSBODYIFAUTHENTICATEDSet
        set PROCESSBODYIFAUTHENTICATEDSet 1
        set PROCESSBODYIFAUTHENTICATEDValue $value
    }
    variable PROCESSTRANSACTIONValue {}
    variable PROCESSTRANSACTIONSet 0
    proc staticGet_PROCESSTRANSACTION {} {
        variable PROCESSTRANSACTIONValue
        variable PROCESSTRANSACTIONSet
        if {!$PROCESSTRANSACTIONSet} {
            set PROCESSTRANSACTIONSet 1
            set PROCESSTRANSACTIONValue "Process Transaction"
        }
        return $PROCESSTRANSACTIONValue
    }
    proc staticSet_PROCESSTRANSACTION {value} {
        variable PROCESSTRANSACTIONValue
        variable PROCESSTRANSACTIONSet
        set PROCESSTRANSACTIONSet 1
        set PROCESSTRANSACTIONValue $value
    }
    variable NEWPASSWORDValue {}
    variable NEWPASSWORDSet 0
    proc staticGet_NEWPASSWORD {} {
        variable NEWPASSWORDValue
        variable NEWPASSWORDSet
        if {!$NEWPASSWORDSet} {
            set NEWPASSWORDSet 1
            set NEWPASSWORDValue "New Password"
        }
        return $NEWPASSWORDValue
    }
    proc staticSet_NEWPASSWORD {value} {
        variable NEWPASSWORDValue
        variable NEWPASSWORDSet
        set NEWPASSWORDSet 1
        set NEWPASSWORDValue $value
    }
    variable CHANGEPASSWORDValue {}
    variable CHANGEPASSWORDSet 0
    proc staticGet_CHANGEPASSWORD {} {
        variable CHANGEPASSWORDValue
        variable CHANGEPASSWORDSet
        if {!$CHANGEPASSWORDSet} {
            set CHANGEPASSWORDSet 1
            set CHANGEPASSWORDValue "Change Password"
        }
        return $CHANGEPASSWORDValue
    }
    proc staticSet_CHANGEPASSWORD {value} {
        variable CHANGEPASSWORDValue
        variable CHANGEPASSWORDSet
        set CHANGEPASSWORDSet 1
        set CHANGEPASSWORDValue $value
    }
    variable JDBCDRIVERValue {}
    variable JDBCDRIVERSet 0
    proc staticGet_JDBCDRIVER {} {
        variable JDBCDRIVERValue
        variable JDBCDRIVERSet
        if {!$JDBCDRIVERSet} {
            set JDBCDRIVERSet 1
            set JDBCDRIVERValue "Jdbc Driver"
        }
        return $JDBCDRIVERValue
    }
    proc staticSet_JDBCDRIVER {value} {
        variable JDBCDRIVERValue
        variable JDBCDRIVERSet
        set JDBCDRIVERSet 1
        set JDBCDRIVERValue $value
    }
    variable WEBAPPPATHValue {}
    variable WEBAPPPATHSet 0
    proc staticGet_WEBAPPPATH {} {
        variable WEBAPPPATHValue
        variable WEBAPPPATHSet
        if {!$WEBAPPPATHSet} {
            set WEBAPPPATHSet 1
            set WEBAPPPATHValue "Webapp Path"
        }
        return $WEBAPPPATHValue
    }
    proc staticSet_WEBAPPPATH {value} {
        variable WEBAPPPATHValue
        variable WEBAPPPATHSet
        set WEBAPPPATHSet 1
        set WEBAPPPATHValue $value
    }
    variable AMOUNTVALUEValue {}
    variable AMOUNTVALUESet 0
    proc staticGet_AMOUNTVALUE {} {
        variable AMOUNTVALUEValue
        variable AMOUNTVALUESet
        if {!$AMOUNTVALUESet} {
            set AMOUNTVALUESet 1
            set AMOUNTVALUEValue "Amount Value"
        }
        return $AMOUNTVALUEValue
    }
    proc staticSet_AMOUNTVALUE {value} {
        variable AMOUNTVALUEValue
        variable AMOUNTVALUESet
        set AMOUNTVALUESet 1
        set AMOUNTVALUEValue $value
    }
    variable GETORDERIDFROMSESSIONValue {}
    variable GETORDERIDFROMSESSIONSet 0
    proc staticGet_GETORDERIDFROMSESSION {} {
        variable GETORDERIDFROMSESSIONValue
        variable GETORDERIDFROMSESSIONSet
        if {!$GETORDERIDFROMSESSIONSet} {
            set GETORDERIDFROMSESSIONSet 1
            set GETORDERIDFROMSESSIONValue "Get Order Id From Session"
        }
        return $GETORDERIDFROMSESSIONValue
    }
    proc staticSet_GETORDERIDFROMSESSION {value} {
        variable GETORDERIDFROMSESSIONValue
        variable GETORDERIDFROMSESSIONSet
        set GETORDERIDFROMSESSIONSet 1
        set GETORDERIDFROMSESSIONValue $value
    }
    variable SETUPPAYMENTMETHODSValue {}
    variable SETUPPAYMENTMETHODSSet 0
    proc staticGet_SETUPPAYMENTMETHODS {} {
        variable SETUPPAYMENTMETHODSValue
        variable SETUPPAYMENTMETHODSSet
        if {!$SETUPPAYMENTMETHODSSet} {
            set SETUPPAYMENTMETHODSSet 1
            set SETUPPAYMENTMETHODSValue "Setup Payment Methods"
        }
        return $SETUPPAYMENTMETHODSValue
    }
    proc staticSet_SETUPPAYMENTMETHODS {value} {
        variable SETUPPAYMENTMETHODSValue
        variable SETUPPAYMENTMETHODSSet
        set SETUPPAYMENTMETHODSSet 1
        set SETUPPAYMENTMETHODSValue $value
    }
    variable CANCELSTOREFRONTValue {}
    variable CANCELSTOREFRONTSet 0
    proc staticGet_CANCELSTOREFRONT {} {
        variable CANCELSTOREFRONTValue
        variable CANCELSTOREFRONTSet
        if {!$CANCELSTOREFRONTSet} {
            set CANCELSTOREFRONTSet 1
            set CANCELSTOREFRONTValue "Cancel Store Front"
        }
        return $CANCELSTOREFRONTValue
    }
    proc staticSet_CANCELSTOREFRONT {value} {
        variable CANCELSTOREFRONTValue
        variable CANCELSTOREFRONTSet
        set CANCELSTOREFRONTSet 1
        set CANCELSTOREFRONTValue $value
    }
    variable ADJUSTValue {}
    variable ADJUSTSet 0
    proc staticGet_ADJUST {} {
        variable ADJUSTValue
        variable ADJUSTSet
        if {!$ADJUSTSet} {
            set ADJUSTSet 1
            set ADJUSTValue "Adjust"
        }
        return $ADJUSTValue
    }
    proc staticSet_ADJUST {value} {
        variable ADJUSTValue
        variable ADJUSTSet
        set ADJUSTSet 1
        set ADJUSTValue $value
    }
    variable ISASUBSETValue {}
    variable ISASUBSETSet 0
    proc staticGet_ISASUBSET {} {
        variable ISASUBSETValue
        variable ISASUBSETSet
        if {!$ISASUBSETSet} {
            set ISASUBSETSet 1
            set ISASUBSETValue "Is a Subset"
        }
        return $ISASUBSETValue
    }
    proc staticSet_ISASUBSET {value} {
        variable ISASUBSETValue
        variable ISASUBSETSet
        set ISASUBSETSet 1
        set ISASUBSETValue $value
    }
    variable NOTASUBSETValue {}
    variable NOTASUBSETSet 0
    proc staticGet_NOTASUBSET {} {
        variable NOTASUBSETValue
        variable NOTASUBSETSet
        if {!$NOTASUBSETSet} {
            set NOTASUBSETSet 1
            set NOTASUBSETValue "Not a Subset"
        }
        return $NOTASUBSETValue
    }
    proc staticSet_NOTASUBSET {value} {
        variable NOTASUBSETValue
        variable NOTASUBSETSet
        set NOTASUBSETSet 1
        set NOTASUBSETValue $value
    }
    variable GENERATEValue {}
    variable GENERATESet 0
    proc staticGet_GENERATE {} {
        variable GENERATEValue
        variable GENERATESet
        if {!$GENERATESet} {
            set GENERATESet 1
            set GENERATEValue "Generate"
        }
        return $GENERATEValue
    }
    proc staticSet_GENERATE {value} {
        variable GENERATEValue
        variable GENERATESet
        set GENERATESet 1
        set GENERATEValue $value
    }
    variable VIEWValue {}
    variable VIEWSet 0
    proc staticGet_VIEW {} {
        variable VIEWValue
        variable VIEWSet
        if {!$VIEWSet} {
            set VIEWSet 1
            set VIEWValue "View"
        }
        return $VIEWValue
    }
    proc staticSet_VIEW {value} {
        variable VIEWValue
        variable VIEWSet
        set VIEWSet 1
        set VIEWValue $value
    }
    variable EDITValue {}
    variable EDITSet 0
    proc staticGet_EDIT {} {
        variable EDITValue
        variable EDITSet
        if {!$EDITSet} {
            set EDITSet 1
            set EDITValue "Edit"
        }
        return $EDITValue
    }
    proc staticSet_EDIT {value} {
        variable EDITValue
        variable EDITSet
        set EDITSet 1
        set EDITValue $value
    }
    variable NEWValue {}
    variable NEWSet 0
    proc staticGet_NEW {} {
        variable NEWValue
        variable NEWSet
        if {!$NEWSet} {
            set NEWSet 1
            set NEWValue "New"
        }
        return $NEWValue
    }
    proc staticSet_NEW {value} {
        variable NEWValue
        variable NEWSet
        set NEWSet 1
        set NEWValue $value
    }
    variable SEARCHValue {}
    variable SEARCHSet 0
    proc staticGet_SEARCH {} {
        variable SEARCHValue
        variable SEARCHSet
        if {!$SEARCHSet} {
            set SEARCHSet 1
            set SEARCHValue "Search"
        }
        return $SEARCHValue
    }
    proc staticSet_SEARCH {value} {
        variable SEARCHValue
        variable SEARCHSet
        set SEARCHSet 1
        set SEARCHValue $value
    }
}


