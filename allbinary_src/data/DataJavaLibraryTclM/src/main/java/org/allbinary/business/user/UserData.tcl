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
# package org.allbinary.business.user

if {[info object isa class ::UserData]} {
    oo::define ::UserData superclass ::JObject
} else {
oo::class create ::UserData {
    superclass ::JObject
}
}

oo::define ::UserData {
    method initDefaults_UserData {} {
    }
    method initFields_UserData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.UserData} ::UserData

namespace eval ::UserData {
    variable MAXLENValue {}
    variable MAXLENSet 0
    proc staticGet_MAXLEN {} {
        variable MAXLENValue
        variable MAXLENSet
        if {!$MAXLENSet} {
            set MAXLENSet 1
            set MAXLENValue 250
        }
        return $MAXLENValue
    }
    proc staticSet_MAXLEN {value} {
        variable MAXLENValue
        variable MAXLENSet
        set MAXLENSet 1
        set MAXLENValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "USER_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable USERNAMEValue {}
    variable USERNAMESet 0
    proc staticGet_USERNAME {} {
        variable USERNAMEValue
        variable USERNAMESet
        if {!$USERNAMESet} {
            set USERNAMESet 1
            set USERNAMEValue "CUSTOMER_USER_NAME"
        }
        return $USERNAMEValue
    }
    proc staticSet_USERNAME {value} {
        variable USERNAMEValue
        variable USERNAMESet
        set USERNAMESet 1
        set USERNAMEValue $value
    }
    variable PASSWORDValue {}
    variable PASSWORDSet 0
    proc staticGet_PASSWORD {} {
        variable PASSWORDValue
        variable PASSWORDSet
        if {!$PASSWORDSet} {
            set PASSWORDSet 1
            set PASSWORDValue "CUSTOMER_PASSWORD"
        }
        return $PASSWORDValue
    }
    proc staticSet_PASSWORD {value} {
        variable PASSWORDValue
        variable PASSWORDSet
        set PASSWORDSet 1
        set PASSWORDValue $value
    }
    variable PREFIXNAMEValue {}
    variable PREFIXNAMESet 0
    proc staticGet_PREFIXNAME {} {
        variable PREFIXNAMEValue
        variable PREFIXNAMESet
        if {!$PREFIXNAMESet} {
            set PREFIXNAMESet 1
            set PREFIXNAMEValue "CUSTOMER_PREFIX_NAME"
        }
        return $PREFIXNAMEValue
    }
    proc staticSet_PREFIXNAME {value} {
        variable PREFIXNAMEValue
        variable PREFIXNAMESet
        set PREFIXNAMESet 1
        set PREFIXNAMEValue $value
    }
    variable FIRSTNAMEValue {}
    variable FIRSTNAMESet 0
    proc staticGet_FIRSTNAME {} {
        variable FIRSTNAMEValue
        variable FIRSTNAMESet
        if {!$FIRSTNAMESet} {
            set FIRSTNAMESet 1
            set FIRSTNAMEValue "CUSTOMER_FIRST_NAME"
        }
        return $FIRSTNAMEValue
    }
    proc staticSet_FIRSTNAME {value} {
        variable FIRSTNAMEValue
        variable FIRSTNAMESet
        set FIRSTNAMESet 1
        set FIRSTNAMEValue $value
    }
    variable LASTNAMEValue {}
    variable LASTNAMESet 0
    proc staticGet_LASTNAME {} {
        variable LASTNAMEValue
        variable LASTNAMESet
        if {!$LASTNAMESet} {
            set LASTNAMESet 1
            set LASTNAMEValue "CUSTOMER_LAST_NAME"
        }
        return $LASTNAMEValue
    }
    proc staticSet_LASTNAME {value} {
        variable LASTNAMEValue
        variable LASTNAMESet
        set LASTNAMESet 1
        set LASTNAMEValue $value
    }
    variable MIDDLENAMEValue {}
    variable MIDDLENAMESet 0
    proc staticGet_MIDDLENAME {} {
        variable MIDDLENAMEValue
        variable MIDDLENAMESet
        if {!$MIDDLENAMESet} {
            set MIDDLENAMESet 1
            set MIDDLENAMEValue "CUSTOMER_MIDDLE_NAME"
        }
        return $MIDDLENAMEValue
    }
    proc staticSet_MIDDLENAME {value} {
        variable MIDDLENAMEValue
        variable MIDDLENAMESet
        set MIDDLENAMESet 1
        set MIDDLENAMEValue $value
    }
    variable SUFFIXNAMEValue {}
    variable SUFFIXNAMESet 0
    proc staticGet_SUFFIXNAME {} {
        variable SUFFIXNAMEValue
        variable SUFFIXNAMESet
        if {!$SUFFIXNAMESet} {
            set SUFFIXNAMESet 1
            set SUFFIXNAMEValue "CUSTOMER_SUFFIX_NAME"
        }
        return $SUFFIXNAMEValue
    }
    proc staticSet_SUFFIXNAME {value} {
        variable SUFFIXNAMEValue
        variable SUFFIXNAMESet
        set SUFFIXNAMESet 1
        set SUFFIXNAMEValue $value
    }
    variable COMPANYValue {}
    variable COMPANYSet 0
    proc staticGet_COMPANY {} {
        variable COMPANYValue
        variable COMPANYSet
        if {!$COMPANYSet} {
            set COMPANYSet 1
            set COMPANYValue "CUSTOMER_COMPANY"
        }
        return $COMPANYValue
    }
    proc staticSet_COMPANY {value} {
        variable COMPANYValue
        variable COMPANYSet
        set COMPANYSet 1
        set COMPANYValue $value
    }
    variable POSITIONATCOMPANYValue {}
    variable POSITIONATCOMPANYSet 0
    proc staticGet_POSITIONATCOMPANY {} {
        variable POSITIONATCOMPANYValue
        variable POSITIONATCOMPANYSet
        if {!$POSITIONATCOMPANYSet} {
            set POSITIONATCOMPANYSet 1
            set POSITIONATCOMPANYValue "CUSTOMER_POSITION_AT_COMPANY"
        }
        return $POSITIONATCOMPANYValue
    }
    proc staticSet_POSITIONATCOMPANY {value} {
        variable POSITIONATCOMPANYValue
        variable POSITIONATCOMPANYSet
        set POSITIONATCOMPANYSet 1
        set POSITIONATCOMPANYValue $value
    }
    variable MAINEMAILValue {}
    variable MAINEMAILSet 0
    proc staticGet_MAINEMAIL {} {
        variable MAINEMAILValue
        variable MAINEMAILSet
        if {!$MAINEMAILSet} {
            set MAINEMAILSet 1
            set MAINEMAILValue "CUSTOMER_MAIN_EMAIL"
        }
        return $MAINEMAILValue
    }
    proc staticSet_MAINEMAIL {value} {
        variable MAINEMAILValue
        variable MAINEMAILSet
        set MAINEMAILSet 1
        set MAINEMAILValue $value
    }
    variable SECONDARYEMAILValue {}
    variable SECONDARYEMAILSet 0
    proc staticGet_SECONDARYEMAIL {} {
        variable SECONDARYEMAILValue
        variable SECONDARYEMAILSet
        if {!$SECONDARYEMAILSet} {
            set SECONDARYEMAILSet 1
            set SECONDARYEMAILValue "CUSTOMER_SECONDARY_EMAIL"
        }
        return $SECONDARYEMAILValue
    }
    proc staticSet_SECONDARYEMAIL {value} {
        variable SECONDARYEMAILValue
        variable SECONDARYEMAILSet
        set SECONDARYEMAILSet 1
        set SECONDARYEMAILValue $value
    }
    variable HOMEPHONEValue {}
    variable HOMEPHONESet 0
    proc staticGet_HOMEPHONE {} {
        variable HOMEPHONEValue
        variable HOMEPHONESet
        if {!$HOMEPHONESet} {
            set HOMEPHONESet 1
            set HOMEPHONEValue "CUSTOMER_HOME_PHONE"
        }
        return $HOMEPHONEValue
    }
    proc staticSet_HOMEPHONE {value} {
        variable HOMEPHONEValue
        variable HOMEPHONESet
        set HOMEPHONESet 1
        set HOMEPHONEValue $value
    }
    variable CELLPHONEValue {}
    variable CELLPHONESet 0
    proc staticGet_CELLPHONE {} {
        variable CELLPHONEValue
        variable CELLPHONESet
        if {!$CELLPHONESet} {
            set CELLPHONESet 1
            set CELLPHONEValue "CUSTOMER_CELL_PHONE"
        }
        return $CELLPHONEValue
    }
    proc staticSet_CELLPHONE {value} {
        variable CELLPHONEValue
        variable CELLPHONESet
        set CELLPHONESet 1
        set CELLPHONEValue $value
    }
    variable WORKPHONEValue {}
    variable WORKPHONESet 0
    proc staticGet_WORKPHONE {} {
        variable WORKPHONEValue
        variable WORKPHONESet
        if {!$WORKPHONESet} {
            set WORKPHONESet 1
            set WORKPHONEValue "CUSTOMER_WORK_PHONE"
        }
        return $WORKPHONEValue
    }
    proc staticSet_WORKPHONE {value} {
        variable WORKPHONEValue
        variable WORKPHONESet
        set WORKPHONESet 1
        set WORKPHONEValue $value
    }
    variable OTHERCONTACTValue {}
    variable OTHERCONTACTSet 0
    proc staticGet_OTHERCONTACT {} {
        variable OTHERCONTACTValue
        variable OTHERCONTACTSet
        if {!$OTHERCONTACTSet} {
            set OTHERCONTACTSet 1
            set OTHERCONTACTValue "CUSTOMER_OTHER_CONTACT"
        }
        return $OTHERCONTACTValue
    }
    proc staticSet_OTHERCONTACT {value} {
        variable OTHERCONTACTValue
        variable OTHERCONTACTSet
        set OTHERCONTACTSet 1
        set OTHERCONTACTValue $value
    }
    variable ELECTRONICDEVICEValue {}
    variable ELECTRONICDEVICESet 0
    proc staticGet_ELECTRONICDEVICE {} {
        variable ELECTRONICDEVICEValue
        variable ELECTRONICDEVICESet
        if {!$ELECTRONICDEVICESet} {
            set ELECTRONICDEVICESet 1
            set ELECTRONICDEVICEValue "CUSTOMER_ELECTRONIC_DEVICE"
        }
        return $ELECTRONICDEVICEValue
    }
    proc staticSet_ELECTRONICDEVICE {value} {
        variable ELECTRONICDEVICEValue
        variable ELECTRONICDEVICESet
        set ELECTRONICDEVICESet 1
        set ELECTRONICDEVICEValue $value
    }
    variable FAXValue {}
    variable FAXSet 0
    proc staticGet_FAX {} {
        variable FAXValue
        variable FAXSet
        if {!$FAXSet} {
            set FAXSet 1
            set FAXValue "CUSTOMER_FAX"
        }
        return $FAXValue
    }
    proc staticSet_FAX {value} {
        variable FAXValue
        variable FAXSet
        set FAXSet 1
        set FAXValue $value
    }
    variable SECRETValue {}
    variable SECRETSet 0
    proc staticGet_SECRET {} {
        variable SECRETValue
        variable SECRETSet
        if {!$SECRETSet} {
            set SECRETSet 1
            set SECRETValue "CUSTOMER_SECRET"
        }
        return $SECRETValue
    }
    proc staticSet_SECRET {value} {
        variable SECRETValue
        variable SECRETSet
        set SECRETSet 1
        set SECRETValue $value
    }
    variable PERMISSIONSValue {}
    variable PERMISSIONSSet 0
    proc staticGet_PERMISSIONS {} {
        variable PERMISSIONSValue
        variable PERMISSIONSSet
        if {!$PERMISSIONSSet} {
            set PERMISSIONSSet 1
            set PERMISSIONSValue "CUSTOMER_PERMISSIONS"
        }
        return $PERMISSIONSValue
    }
    proc staticSet_PERMISSIONS {value} {
        variable PERMISSIONSValue
        variable PERMISSIONSSet
        set PERMISSIONSSet 1
        set PERMISSIONSValue $value
    }
    variable CONFIGURATIONValue {}
    variable CONFIGURATIONSet 0
    proc staticGet_CONFIGURATION {} {
        variable CONFIGURATIONValue
        variable CONFIGURATIONSet
        if {!$CONFIGURATIONSet} {
            set CONFIGURATIONSet 1
            set CONFIGURATIONValue "CUSTOMER_CONFIGURATION"
        }
        return $CONFIGURATIONValue
    }
    proc staticSet_CONFIGURATION {value} {
        variable CONFIGURATIONValue
        variable CONFIGURATIONSet
        set CONFIGURATIONSet 1
        set CONFIGURATIONValue $value
    }
}


