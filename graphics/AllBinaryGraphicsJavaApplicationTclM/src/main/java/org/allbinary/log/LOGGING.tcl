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
# package org.allbinary.log

if {[info object isa class ::LOGGING]} {
    oo::define ::LOGGING superclass ::JObject
} else {
oo::class create ::LOGGING {
    superclass ::JObject
}
}

oo::define ::LOGGING {
    method initDefaults_LOGGING {} {
        my variable name
        set name {}
    }
    method initFields_LOGGING {} {
        
        return
    }
    
    constructor {value} {
        my initDefaults_LOGGING
        next
        my jset name $value
        [::LOGGING::staticGet_logging] add $value
    }
    
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.log.LOGGING} ::LOGGING

namespace eval ::LOGGING {
    variable loggingValue {}
    variable loggingSet 0
    proc staticGet_logging {} {
        variable loggingValue
        variable loggingSet
        if {!$loggingSet} {
            set loggingSet 1
            set loggingValue [::BasicArrayListD new]
        }
        return $loggingValue
    }
    proc staticSet_logging {value} {
        variable loggingValue
        variable loggingSet
        set loggingSet 1
        set loggingValue $value
    }
    variable GRAPHICSPAINTValue {}
    variable GRAPHICSPAINTSet 0
    proc staticGet_GRAPHICSPAINT {} {
        variable GRAPHICSPAINTValue
        variable GRAPHICSPAINTSet
        if {!$GRAPHICSPAINTSet} {
            set GRAPHICSPAINTSet 1
            set GRAPHICSPAINTValue [::LOGGING new "Graphics Paint"]
        }
        return $GRAPHICSPAINTValue
    }
    proc staticSet_GRAPHICSPAINT {value} {
        variable GRAPHICSPAINTValue
        variable GRAPHICSPAINTSet
        set GRAPHICSPAINTSet 1
        set GRAPHICSPAINTValue $value
    }
    variable GRAPHICSCREATIONValue {}
    variable GRAPHICSCREATIONSet 0
    proc staticGet_GRAPHICSCREATION {} {
        variable GRAPHICSCREATIONValue
        variable GRAPHICSCREATIONSet
        if {!$GRAPHICSCREATIONSet} {
            set GRAPHICSCREATIONSet 1
            set GRAPHICSCREATIONValue [::LOGGING new "Graphics Creation"]
        }
        return $GRAPHICSCREATIONValue
    }
    proc staticSet_GRAPHICSCREATION {value} {
        variable GRAPHICSCREATIONValue
        variable GRAPHICSCREATIONSet
        set GRAPHICSCREATIONSet 1
        set GRAPHICSCREATIONValue $value
    }
    variable GRAPHICSDELETIONValue {}
    variable GRAPHICSDELETIONSet 0
    proc staticGet_GRAPHICSDELETION {} {
        variable GRAPHICSDELETIONValue
        variable GRAPHICSDELETIONSet
        if {!$GRAPHICSDELETIONSet} {
            set GRAPHICSDELETIONSet 1
            set GRAPHICSDELETIONValue [::LOGGING new "Graphics Deletion"]
        }
        return $GRAPHICSDELETIONValue
    }
    proc staticSet_GRAPHICSDELETION {value} {
        variable GRAPHICSDELETIONValue
        variable GRAPHICSDELETIONSet
        set GRAPHICSDELETIONSet 1
        set GRAPHICSDELETIONValue $value
    }
    variable LOADINGERRORValue {}
    variable LOADINGERRORSet 0
    proc staticGet_LOADINGERROR {} {
        variable LOADINGERRORValue
        variable LOADINGERRORSet
        if {!$LOADINGERRORSet} {
            set LOADINGERRORSet 1
            set LOADINGERRORValue [::LOGGING new "Loading Error"]
        }
        return $LOADINGERRORValue
    }
    proc staticSet_LOADINGERROR {value} {
        variable LOADINGERRORValue
        variable LOADINGERRORSet
        set LOADINGERRORSet 1
        set LOADINGERRORValue $value
    }
    variable MENUEVENTValue {}
    variable MENUEVENTSet 0
    proc staticGet_MENUEVENT {} {
        variable MENUEVENTValue
        variable MENUEVENTSet
        if {!$MENUEVENTSet} {
            set MENUEVENTSet 1
            set MENUEVENTValue [::LOGGING new "Menu Action Event"]
        }
        return $MENUEVENTValue
    }
    proc staticSet_MENUEVENT {value} {
        variable MENUEVENTValue
        variable MENUEVENTSet
        set MENUEVENTSet 1
        set MENUEVENTValue $value
    }
    variable MOUSEEVENTValue {}
    variable MOUSEEVENTSet 0
    proc staticGet_MOUSEEVENT {} {
        variable MOUSEEVENTValue
        variable MOUSEEVENTSet
        if {!$MOUSEEVENTSet} {
            set MOUSEEVENTSet 1
            set MOUSEEVENTValue [::LOGGING new "Mouse Action Event"]
        }
        return $MOUSEEVENTValue
    }
    proc staticSet_MOUSEEVENT {value} {
        variable MOUSEEVENTValue
        variable MOUSEEVENTSet
        set MOUSEEVENTSet 1
        set MOUSEEVENTValue $value
    }
    variable KEYEVENTValue {}
    variable KEYEVENTSet 0
    proc staticGet_KEYEVENT {} {
        variable KEYEVENTValue
        variable KEYEVENTSet
        if {!$KEYEVENTSet} {
            set KEYEVENTSet 1
            set KEYEVENTValue [::LOGGING new "Keyboard Action Event"]
        }
        return $KEYEVENTValue
    }
    proc staticSet_KEYEVENT {value} {
        variable KEYEVENTValue
        variable KEYEVENTSet
        set KEYEVENTSet 1
        set KEYEVENTValue $value
    }
    variable ACTIONEVENTValue {}
    variable ACTIONEVENTSet 0
    proc staticGet_ACTIONEVENT {} {
        variable ACTIONEVENTValue
        variable ACTIONEVENTSet
        if {!$ACTIONEVENTSet} {
            set ACTIONEVENTSet 1
            set ACTIONEVENTValue [::LOGGING new "Action Event"]
        }
        return $ACTIONEVENTValue
    }
    proc staticSet_ACTIONEVENT {value} {
        variable ACTIONEVENTValue
        variable ACTIONEVENTSet
        set ACTIONEVENTSet 1
        set ACTIONEVENTValue $value
    }
    variable ADJUSTMENTEVENTValue {}
    variable ADJUSTMENTEVENTSet 0
    proc staticGet_ADJUSTMENTEVENT {} {
        variable ADJUSTMENTEVENTValue
        variable ADJUSTMENTEVENTSet
        if {!$ADJUSTMENTEVENTSet} {
            set ADJUSTMENTEVENTSet 1
            set ADJUSTMENTEVENTValue [::LOGGING new "Adjustment Action Event"]
        }
        return $ADJUSTMENTEVENTValue
    }
    proc staticSet_ADJUSTMENTEVENT {value} {
        variable ADJUSTMENTEVENTValue
        variable ADJUSTMENTEVENTSet
        set ADJUSTMENTEVENTSet 1
        set ADJUSTMENTEVENTValue $value
    }
    variable COMPONENTEVENTValue {}
    variable COMPONENTEVENTSet 0
    proc staticGet_COMPONENTEVENT {} {
        variable COMPONENTEVENTValue
        variable COMPONENTEVENTSet
        if {!$COMPONENTEVENTSet} {
            set COMPONENTEVENTSet 1
            set COMPONENTEVENTValue [::LOGGING new "Component Action Event"]
        }
        return $COMPONENTEVENTValue
    }
    proc staticSet_COMPONENTEVENT {value} {
        variable COMPONENTEVENTValue
        variable COMPONENTEVENTSet
        set COMPONENTEVENTSet 1
        set COMPONENTEVENTValue $value
    }
    variable CONTAINEREVENTValue {}
    variable CONTAINEREVENTSet 0
    proc staticGet_CONTAINEREVENT {} {
        variable CONTAINEREVENTValue
        variable CONTAINEREVENTSet
        if {!$CONTAINEREVENTSet} {
            set CONTAINEREVENTSet 1
            set CONTAINEREVENTValue [::LOGGING new "Container Action Event"]
        }
        return $CONTAINEREVENTValue
    }
    proc staticSet_CONTAINEREVENT {value} {
        variable CONTAINEREVENTValue
        variable CONTAINEREVENTSet
        set CONTAINEREVENTSet 1
        set CONTAINEREVENTValue $value
    }
    variable FOCUSEVENTValue {}
    variable FOCUSEVENTSet 0
    proc staticGet_FOCUSEVENT {} {
        variable FOCUSEVENTValue
        variable FOCUSEVENTSet
        if {!$FOCUSEVENTSet} {
            set FOCUSEVENTSet 1
            set FOCUSEVENTValue [::LOGGING new "Focus Action Event"]
        }
        return $FOCUSEVENTValue
    }
    proc staticSet_FOCUSEVENT {value} {
        variable FOCUSEVENTValue
        variable FOCUSEVENTSet
        set FOCUSEVENTSet 1
        set FOCUSEVENTValue $value
    }
    variable HIERARCHYEVENTValue {}
    variable HIERARCHYEVENTSet 0
    proc staticGet_HIERARCHYEVENT {} {
        variable HIERARCHYEVENTValue
        variable HIERARCHYEVENTSet
        if {!$HIERARCHYEVENTSet} {
            set HIERARCHYEVENTSet 1
            set HIERARCHYEVENTValue [::LOGGING new "Hierarchy Action Event"]
        }
        return $HIERARCHYEVENTValue
    }
    proc staticSet_HIERARCHYEVENT {value} {
        variable HIERARCHYEVENTValue
        variable HIERARCHYEVENTSet
        set HIERARCHYEVENTSet 1
        set HIERARCHYEVENTValue $value
    }
    variable INPUTEVENTValue {}
    variable INPUTEVENTSet 0
    proc staticGet_INPUTEVENT {} {
        variable INPUTEVENTValue
        variable INPUTEVENTSet
        if {!$INPUTEVENTSet} {
            set INPUTEVENTSet 1
            set INPUTEVENTValue [::LOGGING new "Input Action Event"]
        }
        return $INPUTEVENTValue
    }
    proc staticSet_INPUTEVENT {value} {
        variable INPUTEVENTValue
        variable INPUTEVENTSet
        set INPUTEVENTSet 1
        set INPUTEVENTValue $value
    }
    variable INVOCATIONEVENTValue {}
    variable INVOCATIONEVENTSet 0
    proc staticGet_INVOCATIONEVENT {} {
        variable INVOCATIONEVENTValue
        variable INVOCATIONEVENTSet
        if {!$INVOCATIONEVENTSet} {
            set INVOCATIONEVENTSet 1
            set INVOCATIONEVENTValue [::LOGGING new "Invocation Action Event"]
        }
        return $INVOCATIONEVENTValue
    }
    proc staticSet_INVOCATIONEVENT {value} {
        variable INVOCATIONEVENTValue
        variable INVOCATIONEVENTSet
        set INVOCATIONEVENTSet 1
        set INVOCATIONEVENTValue $value
    }
    variable ITEMEVENTValue {}
    variable ITEMEVENTSet 0
    proc staticGet_ITEMEVENT {} {
        variable ITEMEVENTValue
        variable ITEMEVENTSet
        if {!$ITEMEVENTSet} {
            set ITEMEVENTSet 1
            set ITEMEVENTValue [::LOGGING new "Item Action Event"]
        }
        return $ITEMEVENTValue
    }
    proc staticSet_ITEMEVENT {value} {
        variable ITEMEVENTValue
        variable ITEMEVENTSet
        set ITEMEVENTSet 1
        set ITEMEVENTValue $value
    }
    variable PAINTEVENTValue {}
    variable PAINTEVENTSet 0
    proc staticGet_PAINTEVENT {} {
        variable PAINTEVENTValue
        variable PAINTEVENTSet
        if {!$PAINTEVENTSet} {
            set PAINTEVENTSet 1
            set PAINTEVENTValue [::LOGGING new "Paint Action Event"]
        }
        return $PAINTEVENTValue
    }
    proc staticSet_PAINTEVENT {value} {
        variable PAINTEVENTValue
        variable PAINTEVENTSet
        set PAINTEVENTSet 1
        set PAINTEVENTValue $value
    }
    variable TEXTEVENTValue {}
    variable TEXTEVENTSet 0
    proc staticGet_TEXTEVENT {} {
        variable TEXTEVENTValue
        variable TEXTEVENTSet
        if {!$TEXTEVENTSet} {
            set TEXTEVENTSet 1
            set TEXTEVENTValue [::LOGGING new "Text Action Event"]
        }
        return $TEXTEVENTValue
    }
    proc staticSet_TEXTEVENT {value} {
        variable TEXTEVENTValue
        variable TEXTEVENTSet
        set TEXTEVENTSet 1
        set TEXTEVENTValue $value
    }
    variable WINDOWEVENTValue {}
    variable WINDOWEVENTSet 0
    proc staticGet_WINDOWEVENT {} {
        variable WINDOWEVENTValue
        variable WINDOWEVENTSet
        if {!$WINDOWEVENTSet} {
            set WINDOWEVENTSet 1
            set WINDOWEVENTValue [::LOGGING new "Window Action Event"]
        }
        return $WINDOWEVENTValue
    }
    proc staticSet_WINDOWEVENT {value} {
        variable WINDOWEVENTValue
        variable WINDOWEVENTSet
        set WINDOWEVENTSet 1
        set WINDOWEVENTValue $value
    }
    proc contains {logType} {
        return [[::LOGGING::staticGet_logging] contains [jstr $logType]]
    }
}


