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
# package org.allbinary.logic.communication.http.request.session

if {[info object isa class ::WeblisketSessionData]} {
    oo::define ::WeblisketSessionData superclass ::JObject
} else {
oo::class create ::WeblisketSessionData {
    superclass ::JObject
}
}

oo::define ::WeblisketSessionData {
    method initDefaults_WeblisketSessionData {} {
    }
    method initFields_WeblisketSessionData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.session.WeblisketSessionData} ::WeblisketSessionData

namespace eval ::WeblisketSessionData {
    variable INVALIDATESESSIONValue {}
    variable INVALIDATESESSIONSet 0
    proc staticGet_INVALIDATESESSION {} {
        variable INVALIDATESESSIONValue
        variable INVALIDATESESSIONSet
        if {!$INVALIDATESESSIONSet} {
            set INVALIDATESESSIONSet 1
            set INVALIDATESESSIONValue "SESSION_INVALIDATE_SESSION"
        }
        return $INVALIDATESESSIONValue
    }
    proc staticSet_INVALIDATESESSION {value} {
        variable INVALIDATESESSIONValue
        variable INVALIDATESESSIONSet
        set INVALIDATESESSIONSet 1
        set INVALIDATESESSIONValue $value
    }
    variable ATTEMPTSValue {}
    variable ATTEMPTSSet 0
    proc staticGet_ATTEMPTS {} {
        variable ATTEMPTSValue
        variable ATTEMPTSSet
        if {!$ATTEMPTSSet} {
            set ATTEMPTSSet 1
            set ATTEMPTSValue "SESSION_ATTEMPTS"
        }
        return $ATTEMPTSValue
    }
    proc staticSet_ATTEMPTS {value} {
        variable ATTEMPTSValue
        variable ATTEMPTSSet
        set ATTEMPTSSet 1
        set ATTEMPTSValue $value
    }
    variable TIMEOUTValue {}
    variable TIMEOUTSet 0
    proc staticGet_TIMEOUT {} {
        variable TIMEOUTValue
        variable TIMEOUTSet
        if {!$TIMEOUTSet} {
            set TIMEOUTSet 1
            set TIMEOUTValue "SESSION_TIMEOUT"
        }
        return $TIMEOUTValue
    }
    proc staticSet_TIMEOUT {value} {
        variable TIMEOUTValue
        variable TIMEOUTSet
        set TIMEOUTSet 1
        set TIMEOUTValue $value
    }
    variable REMOVABLEUSERNAMEValue {}
    variable REMOVABLEUSERNAMESet 0
    proc staticGet_REMOVABLEUSERNAME {} {
        variable REMOVABLEUSERNAMEValue
        variable REMOVABLEUSERNAMESet
        if {!$REMOVABLEUSERNAMESet} {
            set REMOVABLEUSERNAMESet 1
            set REMOVABLEUSERNAMEValue "SESSION_REMOVABLE_USER_NAME"
        }
        return $REMOVABLEUSERNAMEValue
    }
    proc staticSet_REMOVABLEUSERNAME {value} {
        variable REMOVABLEUSERNAMEValue
        variable REMOVABLEUSERNAMESet
        set REMOVABLEUSERNAMESet 1
        set REMOVABLEUSERNAMEValue $value
    }
    variable REMOVABLEPASSWORDValue {}
    variable REMOVABLEPASSWORDSet 0
    proc staticGet_REMOVABLEPASSWORD {} {
        variable REMOVABLEPASSWORDValue
        variable REMOVABLEPASSWORDSet
        if {!$REMOVABLEPASSWORDSet} {
            set REMOVABLEPASSWORDSet 1
            set REMOVABLEPASSWORDValue "SESSION_REMOVABLE_PASSWORD"
        }
        return $REMOVABLEPASSWORDValue
    }
    proc staticSet_REMOVABLEPASSWORD {value} {
        variable REMOVABLEPASSWORDValue
        variable REMOVABLEPASSWORDSet
        set REMOVABLEPASSWORDSet 1
        set REMOVABLEPASSWORDValue $value
    }
    variable REMOVABLENEWPASSWORDValue {}
    variable REMOVABLENEWPASSWORDSet 0
    proc staticGet_REMOVABLENEWPASSWORD {} {
        variable REMOVABLENEWPASSWORDValue
        variable REMOVABLENEWPASSWORDSet
        if {!$REMOVABLENEWPASSWORDSet} {
            set REMOVABLENEWPASSWORDSet 1
            set REMOVABLENEWPASSWORDValue "SESSION_REMOVABLE_NEW_PASSWORD"
        }
        return $REMOVABLENEWPASSWORDValue
    }
    proc staticSet_REMOVABLENEWPASSWORD {value} {
        variable REMOVABLENEWPASSWORDValue
        variable REMOVABLENEWPASSWORDSet
        set REMOVABLENEWPASSWORDSet 1
        set REMOVABLENEWPASSWORDValue $value
    }
    variable REMOVABLEREENTERNEWPASSWORDValue {}
    variable REMOVABLEREENTERNEWPASSWORDSet 0
    proc staticGet_REMOVABLEREENTERNEWPASSWORD {} {
        variable REMOVABLEREENTERNEWPASSWORDValue
        variable REMOVABLEREENTERNEWPASSWORDSet
        if {!$REMOVABLEREENTERNEWPASSWORDSet} {
            set REMOVABLEREENTERNEWPASSWORDSet 1
            set REMOVABLEREENTERNEWPASSWORDValue "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"
        }
        return $REMOVABLEREENTERNEWPASSWORDValue
    }
    proc staticSet_REMOVABLEREENTERNEWPASSWORD {value} {
        variable REMOVABLEREENTERNEWPASSWORDValue
        variable REMOVABLEREENTERNEWPASSWORDSet
        set REMOVABLEREENTERNEWPASSWORDSet 1
        set REMOVABLEREENTERNEWPASSWORDValue $value
    }
    variable AUTHENTICATEDValue {}
    variable AUTHENTICATEDSet 0
    proc staticGet_AUTHENTICATED {} {
        variable AUTHENTICATEDValue
        variable AUTHENTICATEDSet
        if {!$AUTHENTICATEDSet} {
            set AUTHENTICATEDSet 1
            set AUTHENTICATEDValue "SESSION_AUTHENTICATED"
        }
        return $AUTHENTICATEDValue
    }
    proc staticSet_AUTHENTICATED {value} {
        variable AUTHENTICATEDValue
        variable AUTHENTICATEDSet
        set AUTHENTICATEDSet 1
        set AUTHENTICATEDValue $value
    }
}


