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
# package org.allbinary.business.user.address

if {[info object isa class ::StreetAddressData]} {
    oo::define ::StreetAddressData superclass ::JObject
} else {
oo::class create ::StreetAddressData {
    superclass ::JObject
}
}

oo::define ::StreetAddressData {
    method initDefaults_StreetAddressData {} {
    }
    method initFields_StreetAddressData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.address.StreetAddressData} ::StreetAddressData

namespace eval ::StreetAddressData {
    variable MAXValue {}
    variable MAXSet 0
    proc staticGet_MAX {} {
        variable MAXValue
        variable MAXSet
        if {!$MAXSet} {
            set MAXSet 1
            set MAXValue 255
        }
        return $MAXValue
    }
    proc staticSet_MAX {value} {
        variable MAXValue
        variable MAXSet
        set MAXSet 1
        set MAXValue $value
    }
    variable MINValue {}
    variable MINSet 0
    proc staticGet_MIN {} {
        variable MINValue
        variable MINSet
        if {!$MINSet} {
            set MINSet 1
            set MINValue 0
        }
        return $MINValue
    }
    proc staticSet_MIN {value} {
        variable MINValue
        variable MINSet
        set MINSet 1
        set MINValue $value
    }
    variable FORMValue {}
    variable FORMSet 0
    proc staticGet_FORM {} {
        variable FORMValue
        variable FORMSet
        if {!$FORMSet} {
            set FORMSet 1
            set FORMValue "FORM"
        }
        return $FORMValue
    }
    proc staticSet_FORM {value} {
        variable FORMValue
        variable FORMSet
        set FORMSet 1
        set FORMValue $value
    }
    variable STATESValue {}
    variable STATESSet 0
    proc staticGet_STATES {} {
        variable STATESValue
        variable STATESSet
        if {!$STATESSet} {
            set STATESSet 1
            set STATESValue "STATES"
        }
        return $STATESValue
    }
    proc staticSet_STATES {value} {
        variable STATESValue
        variable STATESSet
        set STATESSet 1
        set STATESValue $value
    }
    variable NUMBEROFADDRESSESValue {}
    variable NUMBEROFADDRESSESSet 0
    proc staticGet_NUMBEROFADDRESSES {} {
        variable NUMBEROFADDRESSESValue
        variable NUMBEROFADDRESSESSet
        if {!$NUMBEROFADDRESSESSet} {
            set NUMBEROFADDRESSESSet 1
            set NUMBEROFADDRESSESValue "STREETADDRESS_NUMBEROFADDRESSES"
        }
        return $NUMBEROFADDRESSESValue
    }
    proc staticSet_NUMBEROFADDRESSES {value} {
        variable NUMBEROFADDRESSESValue
        variable NUMBEROFADDRESSESSet
        set NUMBEROFADDRESSESSet 1
        set NUMBEROFADDRESSESValue $value
    }
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue "STREETADDRESS_ID"
        }
        return $IDValue
    }
    proc staticSet_ID {value} {
        variable IDValue
        variable IDSet
        set IDSet 1
        set IDValue $value
    }
    variable DEFAULTValue {}
    variable DEFAULTSet 0
    proc staticGet_DEFAULT {} {
        variable DEFAULTValue
        variable DEFAULTSet
        if {!$DEFAULTSet} {
            set DEFAULTSet 1
            set DEFAULTValue "STREETADDRESS_DEFAULT_ADDRESS"
        }
        return $DEFAULTValue
    }
    proc staticSet_DEFAULT {value} {
        variable DEFAULTValue
        variable DEFAULTSet
        set DEFAULTSet 1
        set DEFAULTValue $value
    }
    variable ADDRESSValue {}
    variable ADDRESSSet 0
    proc staticGet_ADDRESS {} {
        variable ADDRESSValue
        variable ADDRESSSet
        if {!$ADDRESSSet} {
            set ADDRESSSet 1
            set ADDRESSValue "STREETADDRESS_ADDRESS"
        }
        return $ADDRESSValue
    }
    proc staticSet_ADDRESS {value} {
        variable ADDRESSValue
        variable ADDRESSSet
        set ADDRESSSet 1
        set ADDRESSValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "STREETADDRESS_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable STREETValue {}
    variable STREETSet 0
    proc staticGet_STREET {} {
        variable STREETValue
        variable STREETSet
        if {!$STREETSet} {
            set STREETSet 1
            set STREETValue "STREETADDRESS_STREET"
        }
        return $STREETValue
    }
    proc staticSet_STREET {value} {
        variable STREETValue
        variable STREETSet
        set STREETSet 1
        set STREETValue $value
    }
    variable CITYValue {}
    variable CITYSet 0
    proc staticGet_CITY {} {
        variable CITYValue
        variable CITYSet
        if {!$CITYSet} {
            set CITYSet 1
            set CITYValue "STREETADDRESS_CITY"
        }
        return $CITYValue
    }
    proc staticSet_CITY {value} {
        variable CITYValue
        variable CITYSet
        set CITYSet 1
        set CITYValue $value
    }
    variable STATEValue {}
    variable STATESet 0
    proc staticGet_STATE {} {
        variable STATEValue
        variable STATESet
        if {!$STATESet} {
            set STATESet 1
            set STATEValue "STREETADDRESS_STATE"
        }
        return $STATEValue
    }
    proc staticSet_STATE {value} {
        variable STATEValue
        variable STATESet
        set STATESet 1
        set STATEValue $value
    }
    variable CODEValue {}
    variable CODESet 0
    proc staticGet_CODE {} {
        variable CODEValue
        variable CODESet
        if {!$CODESet} {
            set CODESet 1
            set CODEValue "STREETADDRESS_CODE"
        }
        return $CODEValue
    }
    proc staticSet_CODE {value} {
        variable CODEValue
        variable CODESet
        set CODESet 1
        set CODEValue $value
    }
    variable COUNTRYValue {}
    variable COUNTRYSet 0
    proc staticGet_COUNTRY {} {
        variable COUNTRYValue
        variable COUNTRYSet
        if {!$COUNTRYSet} {
            set COUNTRYSet 1
            set COUNTRYValue "STREETADDRESS_COUNTRY"
        }
        return $COUNTRYValue
    }
    proc staticSet_COUNTRY {value} {
        variable COUNTRYValue
        variable COUNTRYSet
        set COUNTRYSet 1
        set COUNTRYValue $value
    }
}


