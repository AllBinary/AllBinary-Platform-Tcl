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
# package org.allbinary.logic.communication.smtp.event

if {[info object isa class ::UserEmailEventNameData]} {
    oo::define ::UserEmailEventNameData superclass ::JObject
} else {
oo::class create ::UserEmailEventNameData {
    superclass ::JObject
}
}

oo::define ::UserEmailEventNameData {
    method initDefaults_UserEmailEventNameData {} {
        my variable eventNameId eventHandlerName
        set eventNameId 0
        set eventHandlerName {}
    }
    method initFields_UserEmailEventNameData {} {
        
        
        return
    }
    
    constructor {eventHandlerName} {
        my initDefaults_UserEmailEventNameData
        next
        my jset eventHandlerName $eventHandlerName
        my initNextId
        [::UserEmailEventNameData::staticGet_userNameEvenNameHashMap] put [my jget eventHandlerName] [self]
    }
    

    method initNextId {} {
        my jset eventNameId [::UserEmailEventNameData::staticGet_nextId]
        jstaticinc ::UserEmailEventNameData nextId 1 true
    }
    

    method isEvent {userEmailEventNameString} {
        return [[::UserEmailEventNameData::staticGet_userNameEvenNameHashMap] containsKey $userEmailEventNameString]
    }
    
    

    method toString {} {
        return [my jget eventHandlerName]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.event.UserEmailEventNameData} ::UserEmailEventNameData

namespace eval ::UserEmailEventNameData {
    variable userNameEvenNameHashMapValue {}
    variable userNameEvenNameHashMapSet 0
    proc staticGet_userNameEvenNameHashMap {} {
        variable userNameEvenNameHashMapValue
        variable userNameEvenNameHashMapSet
        if {!$userNameEvenNameHashMapSet} {
            set userNameEvenNameHashMapSet 1
            set userNameEvenNameHashMapValue [[::StdUtil::getInstance] createHashMap]
        }
        return $userNameEvenNameHashMapValue
    }
    proc staticSet_userNameEvenNameHashMap {value} {
        variable userNameEvenNameHashMapValue
        variable userNameEvenNameHashMapSet
        set userNameEvenNameHashMapSet 1
        set userNameEvenNameHashMapValue $value
    }
    variable nextIdValue {}
    variable nextIdSet 0
    proc staticGet_nextId {} {
        variable nextIdValue
        variable nextIdSet
        if {!$nextIdSet} {
            set nextIdSet 1
            set nextIdValue 0
        }
        return $nextIdValue
    }
    proc staticSet_nextId {value} {
        variable nextIdValue
        variable nextIdSet
        set nextIdSet 1
        set nextIdValue $value
    }
    variable INSTALLERValue {}
    variable INSTALLERSet 0
    proc staticGet_INSTALLER {} {
        variable INSTALLERValue
        variable INSTALLERSet
        if {!$INSTALLERSet} {
            set INSTALLERSet 1
            set INSTALLERValue [::UserEmailEventNameData new "Installer"]
        }
        return $INSTALLERValue
    }
    proc staticSet_INSTALLER {value} {
        variable INSTALLERValue
        variable INSTALLERSet
        set INSTALLERSet 1
        set INSTALLERValue $value
    }
    variable EXCEPTIONValue {}
    variable EXCEPTIONSet 0
    proc staticGet_EXCEPTION {} {
        variable EXCEPTIONValue
        variable EXCEPTIONSet
        if {!$EXCEPTIONSet} {
            set EXCEPTIONSet 1
            set EXCEPTIONValue [::UserEmailEventNameData new "Exception"]
        }
        return $EXCEPTIONValue
    }
    proc staticSet_EXCEPTION {value} {
        variable EXCEPTIONValue
        variable EXCEPTIONSet
        set EXCEPTIONSet 1
        set EXCEPTIONValue $value
    }
    variable LOGGEDEXCEPTIONValue {}
    variable LOGGEDEXCEPTIONSet 0
    proc staticGet_LOGGEDEXCEPTION {} {
        variable LOGGEDEXCEPTIONValue
        variable LOGGEDEXCEPTIONSet
        if {!$LOGGEDEXCEPTIONSet} {
            set LOGGEDEXCEPTIONSet 1
            set LOGGEDEXCEPTIONValue [::UserEmailEventNameData new "Logged Exception"]
        }
        return $LOGGEDEXCEPTIONValue
    }
    proc staticSet_LOGGEDEXCEPTION {value} {
        variable LOGGEDEXCEPTIONValue
        variable LOGGEDEXCEPTIONSet
        set LOGGEDEXCEPTIONSet 1
        set LOGGEDEXCEPTIONValue $value
    }
    variable ERRORValue {}
    variable ERRORSet 0
    proc staticGet_ERROR {} {
        variable ERRORValue
        variable ERRORSet
        if {!$ERRORSet} {
            set ERRORSet 1
            set ERRORValue [::UserEmailEventNameData new "Error"]
        }
        return $ERRORValue
    }
    proc staticSet_ERROR {value} {
        variable ERRORValue
        variable ERRORSet
        set ERRORSet 1
        set ERRORValue $value
    }
    variable OUTOFMEMORYValue {}
    variable OUTOFMEMORYSet 0
    proc staticGet_OUTOFMEMORY {} {
        variable OUTOFMEMORYValue
        variable OUTOFMEMORYSet
        if {!$OUTOFMEMORYSet} {
            set OUTOFMEMORYSet 1
            set OUTOFMEMORYValue [::UserEmailEventNameData new "Out Of Memory Error"]
        }
        return $OUTOFMEMORYValue
    }
    proc staticSet_OUTOFMEMORY {value} {
        variable OUTOFMEMORYValue
        variable OUTOFMEMORYSet
        set OUTOFMEMORYSet 1
        set OUTOFMEMORYValue $value
    }
    variable ADMINGENERATINGSTATICPAGESValue {}
    variable ADMINGENERATINGSTATICPAGESSet 0
    proc staticGet_ADMINGENERATINGSTATICPAGES {} {
        variable ADMINGENERATINGSTATICPAGESValue
        variable ADMINGENERATINGSTATICPAGESSet
        if {!$ADMINGENERATINGSTATICPAGESSet} {
            set ADMINGENERATINGSTATICPAGESSet 1
            set ADMINGENERATINGSTATICPAGESValue [::UserEmailEventNameData new "Admin Generating Static Pages"]
        }
        return $ADMINGENERATINGSTATICPAGESValue
    }
    proc staticSet_ADMINGENERATINGSTATICPAGES {value} {
        variable ADMINGENERATINGSTATICPAGESValue
        variable ADMINGENERATINGSTATICPAGESSet
        set ADMINGENERATINGSTATICPAGESSet 1
        set ADMINGENERATINGSTATICPAGESValue $value
    }
    variable STOREERROROCCURREDValue {}
    variable STOREERROROCCURREDSet 0
    proc staticGet_STOREERROROCCURRED {} {
        variable STOREERROROCCURREDValue
        variable STOREERROROCCURREDSet
        if {!$STOREERROROCCURREDSet} {
            set STOREERROROCCURREDSet 1
            set STOREERROROCCURREDValue [::UserEmailEventNameData new "Store Error Occurred"]
        }
        return $STOREERROROCCURREDValue
    }
    proc staticSet_STOREERROROCCURRED {value} {
        variable STOREERROROCCURREDValue
        variable STOREERROROCCURREDSet
        set STOREERROROCCURREDSet 1
        set STOREERROROCCURREDValue $value
    }
    variable STOREOUTOFMEMORYValue {}
    variable STOREOUTOFMEMORYSet 0
    proc staticGet_STOREOUTOFMEMORY {} {
        variable STOREOUTOFMEMORYValue
        variable STOREOUTOFMEMORYSet
        if {!$STOREOUTOFMEMORYSet} {
            set STOREOUTOFMEMORYSet 1
            set STOREOUTOFMEMORYValue [::UserEmailEventNameData new "Store Out Of Memory Error"]
        }
        return $STOREOUTOFMEMORYValue
    }
    proc staticSet_STOREOUTOFMEMORY {value} {
        variable STOREOUTOFMEMORYValue
        variable STOREOUTOFMEMORYSet
        set STOREOUTOFMEMORYSet 1
        set STOREOUTOFMEMORYValue $value
    }
    variable STORECREATEDValue {}
    variable STORECREATEDSet 0
    proc staticGet_STORECREATED {} {
        variable STORECREATEDValue
        variable STORECREATEDSet
        if {!$STORECREATEDSet} {
            set STORECREATEDSet 1
            set STORECREATEDValue [::UserEmailEventNameData new "Store Created"]
        }
        return $STORECREATEDValue
    }
    proc staticSet_STORECREATED {value} {
        variable STORECREATEDValue
        variable STORECREATEDSet
        set STORECREATEDSet 1
        set STORECREATEDValue $value
    }
    variable STOREOPENEDValue {}
    variable STOREOPENEDSet 0
    proc staticGet_STOREOPENED {} {
        variable STOREOPENEDValue
        variable STOREOPENEDSet
        if {!$STOREOPENEDSet} {
            set STOREOPENEDSet 1
            set STOREOPENEDValue [::UserEmailEventNameData new "Store Opened"]
        }
        return $STOREOPENEDValue
    }
    proc staticSet_STOREOPENED {value} {
        variable STOREOPENEDValue
        variable STOREOPENEDSet
        set STOREOPENEDSet 1
        set STOREOPENEDValue $value
    }
    variable STORECLOSEDValue {}
    variable STORECLOSEDSet 0
    proc staticGet_STORECLOSED {} {
        variable STORECLOSEDValue
        variable STORECLOSEDSet
        if {!$STORECLOSEDSet} {
            set STORECLOSEDSet 1
            set STORECLOSEDValue [::UserEmailEventNameData new "Store Closed"]
        }
        return $STORECLOSEDValue
    }
    proc staticSet_STORECLOSED {value} {
        variable STORECLOSEDValue
        variable STORECLOSEDSet
        set STORECLOSEDSet 1
        set STORECLOSEDValue $value
    }
    variable STOREGENERATINGSTATICPAGESValue {}
    variable STOREGENERATINGSTATICPAGESSet 0
    proc staticGet_STOREGENERATINGSTATICPAGES {} {
        variable STOREGENERATINGSTATICPAGESValue
        variable STOREGENERATINGSTATICPAGESSet
        if {!$STOREGENERATINGSTATICPAGESSet} {
            set STOREGENERATINGSTATICPAGESSet 1
            set STOREGENERATINGSTATICPAGESValue [::UserEmailEventNameData new "Store Generating Static Pages"]
        }
        return $STOREGENERATINGSTATICPAGESValue
    }
    proc staticSet_STOREGENERATINGSTATICPAGES {value} {
        variable STOREGENERATINGSTATICPAGESValue
        variable STOREGENERATINGSTATICPAGESSet
        set STOREGENERATINGSTATICPAGESSet 1
        set STOREGENERATINGSTATICPAGESValue $value
    }
    variable PRODUCTISOUTValue {}
    variable PRODUCTISOUTSet 0
    proc staticGet_PRODUCTISOUT {} {
        variable PRODUCTISOUTValue
        variable PRODUCTISOUTSet
        if {!$PRODUCTISOUTSet} {
            set PRODUCTISOUTSet 1
            set PRODUCTISOUTValue [::UserEmailEventNameData new "Product Is Out"]
        }
        return $PRODUCTISOUTValue
    }
    proc staticSet_PRODUCTISOUT {value} {
        variable PRODUCTISOUTValue
        variable PRODUCTISOUTSet
        set PRODUCTISOUTSet 1
        set PRODUCTISOUTValue $value
    }
    variable PRODUCTISAVAILABLEValue {}
    variable PRODUCTISAVAILABLESet 0
    proc staticGet_PRODUCTISAVAILABLE {} {
        variable PRODUCTISAVAILABLEValue
        variable PRODUCTISAVAILABLESet
        if {!$PRODUCTISAVAILABLESet} {
            set PRODUCTISAVAILABLESet 1
            set PRODUCTISAVAILABLEValue [::UserEmailEventNameData new "Product Is Available"]
        }
        return $PRODUCTISAVAILABLEValue
    }
    proc staticSet_PRODUCTISAVAILABLE {value} {
        variable PRODUCTISAVAILABLEValue
        variable PRODUCTISAVAILABLESet
        set PRODUCTISAVAILABLESet 1
        set PRODUCTISAVAILABLEValue $value
    }
    variable PRODUCTISOLDValue {}
    variable PRODUCTISOLDSet 0
    proc staticGet_PRODUCTISOLD {} {
        variable PRODUCTISOLDValue
        variable PRODUCTISOLDSet
        if {!$PRODUCTISOLDSet} {
            set PRODUCTISOLDSet 1
            set PRODUCTISOLDValue [::UserEmailEventNameData new "Product Is Old"]
        }
        return $PRODUCTISOLDValue
    }
    proc staticSet_PRODUCTISOLD {value} {
        variable PRODUCTISOLDValue
        variable PRODUCTISOLDSet
        set PRODUCTISOLDSet 1
        set PRODUCTISOLDValue $value
    }
    variable PRODUCTISONSALEValue {}
    variable PRODUCTISONSALESet 0
    proc staticGet_PRODUCTISONSALE {} {
        variable PRODUCTISONSALEValue
        variable PRODUCTISONSALESet
        if {!$PRODUCTISONSALESet} {
            set PRODUCTISONSALESet 1
            set PRODUCTISONSALEValue [::UserEmailEventNameData new "Product Is On Sale"]
        }
        return $PRODUCTISONSALEValue
    }
    proc staticSet_PRODUCTISONSALE {value} {
        variable PRODUCTISONSALEValue
        variable PRODUCTISONSALESet
        set PRODUCTISONSALESet 1
        set PRODUCTISONSALEValue $value
    }
    variable PRODUCTSALEISOVERValue {}
    variable PRODUCTSALEISOVERSet 0
    proc staticGet_PRODUCTSALEISOVER {} {
        variable PRODUCTSALEISOVERValue
        variable PRODUCTSALEISOVERSet
        if {!$PRODUCTSALEISOVERSet} {
            set PRODUCTSALEISOVERSet 1
            set PRODUCTSALEISOVERValue [::UserEmailEventNameData new "Product Sale Is Over"]
        }
        return $PRODUCTSALEISOVERValue
    }
    proc staticSet_PRODUCTSALEISOVER {value} {
        variable PRODUCTSALEISOVERValue
        variable PRODUCTSALEISOVERSet
        set PRODUCTSALEISOVERSet 1
        set PRODUCTSALEISOVERValue $value
    }
    variable ORDERPREPROCESSINGValue {}
    variable ORDERPREPROCESSINGSet 0
    proc staticGet_ORDERPREPROCESSING {} {
        variable ORDERPREPROCESSINGValue
        variable ORDERPREPROCESSINGSet
        if {!$ORDERPREPROCESSINGSet} {
            set ORDERPREPROCESSINGSet 1
            set ORDERPREPROCESSINGValue [::UserEmailEventNameData new [::OrderHistoryData::staticGet_PREPROCESSING]]
        }
        return $ORDERPREPROCESSINGValue
    }
    proc staticSet_ORDERPREPROCESSING {value} {
        variable ORDERPREPROCESSINGValue
        variable ORDERPREPROCESSINGSet
        set ORDERPREPROCESSINGSet 1
        set ORDERPREPROCESSINGValue $value
    }
    variable ORDERPROCESSINGValue {}
    variable ORDERPROCESSINGSet 0
    proc staticGet_ORDERPROCESSING {} {
        variable ORDERPROCESSINGValue
        variable ORDERPROCESSINGSet
        if {!$ORDERPROCESSINGSet} {
            set ORDERPROCESSINGSet 1
            set ORDERPROCESSINGValue [::UserEmailEventNameData new [::OrderHistoryData::staticGet_PROCESSING]]
        }
        return $ORDERPROCESSINGValue
    }
    proc staticSet_ORDERPROCESSING {value} {
        variable ORDERPROCESSINGValue
        variable ORDERPROCESSINGSet
        set ORDERPROCESSINGSet 1
        set ORDERPROCESSINGValue $value
    }
    variable ORDERCANCELLEDValue {}
    variable ORDERCANCELLEDSet 0
    proc staticGet_ORDERCANCELLED {} {
        variable ORDERCANCELLEDValue
        variable ORDERCANCELLEDSet
        if {!$ORDERCANCELLEDSet} {
            set ORDERCANCELLEDSet 1
            set ORDERCANCELLEDValue [::UserEmailEventNameData new [::OrderHistoryData::staticGet_CANCELLED]]
        }
        return $ORDERCANCELLEDValue
    }
    proc staticSet_ORDERCANCELLED {value} {
        variable ORDERCANCELLEDValue
        variable ORDERCANCELLEDSet
        set ORDERCANCELLEDSet 1
        set ORDERCANCELLEDValue $value
    }
    variable ORDERPARTIALLYSHIPPEDValue {}
    variable ORDERPARTIALLYSHIPPEDSet 0
    proc staticGet_ORDERPARTIALLYSHIPPED {} {
        variable ORDERPARTIALLYSHIPPEDValue
        variable ORDERPARTIALLYSHIPPEDSet
        if {!$ORDERPARTIALLYSHIPPEDSet} {
            set ORDERPARTIALLYSHIPPEDSet 1
            set ORDERPARTIALLYSHIPPEDValue [::UserEmailEventNameData new [::OrderHistoryData::staticGet_PARTIALLYSHIPPED]]
        }
        return $ORDERPARTIALLYSHIPPEDValue
    }
    proc staticSet_ORDERPARTIALLYSHIPPED {value} {
        variable ORDERPARTIALLYSHIPPEDValue
        variable ORDERPARTIALLYSHIPPEDSet
        set ORDERPARTIALLYSHIPPEDSet 1
        set ORDERPARTIALLYSHIPPEDValue $value
    }
    variable ORDERSHIPPEDValue {}
    variable ORDERSHIPPEDSet 0
    proc staticGet_ORDERSHIPPED {} {
        variable ORDERSHIPPEDValue
        variable ORDERSHIPPEDSet
        if {!$ORDERSHIPPEDSet} {
            set ORDERSHIPPEDSet 1
            set ORDERSHIPPEDValue [::UserEmailEventNameData new [::OrderHistoryData::staticGet_SHIPPED]]
        }
        return $ORDERSHIPPEDValue
    }
    proc staticSet_ORDERSHIPPED {value} {
        variable ORDERSHIPPEDValue
        variable ORDERSHIPPEDSet
        set ORDERSHIPPEDSet 1
        set ORDERSHIPPEDValue $value
    }
    variable QUOTEREQUESTValue {}
    variable QUOTEREQUESTSet 0
    proc staticGet_QUOTEREQUEST {} {
        variable QUOTEREQUESTValue
        variable QUOTEREQUESTSet
        if {!$QUOTEREQUESTSet} {
            set QUOTEREQUESTSet 1
            set QUOTEREQUESTValue [::UserEmailEventNameData new "Quote Request"]
        }
        return $QUOTEREQUESTValue
    }
    proc staticSet_QUOTEREQUEST {value} {
        variable QUOTEREQUESTValue
        variable QUOTEREQUESTSet
        set QUOTEREQUESTSet 1
        set QUOTEREQUESTValue $value
    }
    variable NEWPASSWORDValue {}
    variable NEWPASSWORDSet 0
    proc staticGet_NEWPASSWORD {} {
        variable NEWPASSWORDValue
        variable NEWPASSWORDSet
        if {!$NEWPASSWORDSet} {
            set NEWPASSWORDSet 1
            set NEWPASSWORDValue [::UserEmailEventNameData new "New Password"]
        }
        return $NEWPASSWORDValue
    }
    proc staticSet_NEWPASSWORD {value} {
        variable NEWPASSWORDValue
        variable NEWPASSWORDSet
        set NEWPASSWORDSet 1
        set NEWPASSWORDValue $value
    }
    proc getInstance {userEmailEventNameString} {
        set userEmailEventNameData [[::UserEmailEventNameData::staticGet_userNameEvenNameHashMap] get $userEmailEventNameString]
        if {[expr {$userEmailEventNameData eq {}}]} {
            ::error [jexception Exception {}]
        } else {
            return $userEmailEventNameData
        }
    }
}


