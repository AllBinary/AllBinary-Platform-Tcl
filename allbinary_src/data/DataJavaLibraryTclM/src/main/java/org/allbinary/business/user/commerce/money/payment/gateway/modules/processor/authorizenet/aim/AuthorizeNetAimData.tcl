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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim

if {[info object isa class ::AuthorizeNetAimData]} {
    oo::define ::AuthorizeNetAimData superclass ::JObject
} else {
oo::class create ::AuthorizeNetAimData {
    superclass ::JObject
}
}

oo::define ::AuthorizeNetAimData {
    method initDefaults_AuthorizeNetAimData {} {
    }
    method initFields_AuthorizeNetAimData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim.AuthorizeNetAimData} ::AuthorizeNetAimData

namespace eval ::AuthorizeNetAimData {
    variable X_DELIM_DATAValue {}
    variable X_DELIM_DATASet 0
    proc staticGet_X_DELIM_DATA {} {
        variable X_DELIM_DATAValue
        variable X_DELIM_DATASet
        if {!$X_DELIM_DATASet} {
            set X_DELIM_DATASet 1
            set X_DELIM_DATAValue "x_delim_data"
        }
        return $X_DELIM_DATAValue
    }
    proc staticSet_X_DELIM_DATA {value} {
        variable X_DELIM_DATAValue
        variable X_DELIM_DATASet
        set X_DELIM_DATASet 1
        set X_DELIM_DATAValue $value
    }
    variable X_DELIM_CHARValue {}
    variable X_DELIM_CHARSet 0
    proc staticGet_X_DELIM_CHAR {} {
        variable X_DELIM_CHARValue
        variable X_DELIM_CHARSet
        if {!$X_DELIM_CHARSet} {
            set X_DELIM_CHARSet 1
            set X_DELIM_CHARValue "x_delim_char"
        }
        return $X_DELIM_CHARValue
    }
    proc staticSet_X_DELIM_CHAR {value} {
        variable X_DELIM_CHARValue
        variable X_DELIM_CHARSet
        set X_DELIM_CHARSet 1
        set X_DELIM_CHARValue $value
    }
    variable X_ENCAP_CHARValue {}
    variable X_ENCAP_CHARSet 0
    proc staticGet_X_ENCAP_CHAR {} {
        variable X_ENCAP_CHARValue
        variable X_ENCAP_CHARSet
        if {!$X_ENCAP_CHARSet} {
            set X_ENCAP_CHARSet 1
            set X_ENCAP_CHARValue "x_encap_char"
        }
        return $X_ENCAP_CHARValue
    }
    proc staticSet_X_ENCAP_CHAR {value} {
        variable X_ENCAP_CHARValue
        variable X_ENCAP_CHARSet
        set X_ENCAP_CHARSet 1
        set X_ENCAP_CHARValue $value
    }
    variable X_AUTHENTICATION_INDICATORValue {}
    variable X_AUTHENTICATION_INDICATORSet 0
    proc staticGet_X_AUTHENTICATION_INDICATOR {} {
        variable X_AUTHENTICATION_INDICATORValue
        variable X_AUTHENTICATION_INDICATORSet
        if {!$X_AUTHENTICATION_INDICATORSet} {
            set X_AUTHENTICATION_INDICATORSet 1
            set X_AUTHENTICATION_INDICATORValue "x_authentication_indicator"
        }
        return $X_AUTHENTICATION_INDICATORValue
    }
    proc staticSet_X_AUTHENTICATION_INDICATOR {value} {
        variable X_AUTHENTICATION_INDICATORValue
        variable X_AUTHENTICATION_INDICATORSet
        set X_AUTHENTICATION_INDICATORSet 1
        set X_AUTHENTICATION_INDICATORValue $value
    }
    variable X_CARDHOLDER_AUTHENTICATION_VALUEValue {}
    variable X_CARDHOLDER_AUTHENTICATION_VALUESet 0
    proc staticGet_X_CARDHOLDER_AUTHENTICATION_VALUE {} {
        variable X_CARDHOLDER_AUTHENTICATION_VALUEValue
        variable X_CARDHOLDER_AUTHENTICATION_VALUESet
        if {!$X_CARDHOLDER_AUTHENTICATION_VALUESet} {
            set X_CARDHOLDER_AUTHENTICATION_VALUESet 1
            set X_CARDHOLDER_AUTHENTICATION_VALUEValue "x_cardholder_authentication_value"
        }
        return $X_CARDHOLDER_AUTHENTICATION_VALUEValue
    }
    proc staticSet_X_CARDHOLDER_AUTHENTICATION_VALUE {value} {
        variable X_CARDHOLDER_AUTHENTICATION_VALUEValue
        variable X_CARDHOLDER_AUTHENTICATION_VALUESet
        set X_CARDHOLDER_AUTHENTICATION_VALUESet 1
        set X_CARDHOLDER_AUTHENTICATION_VALUEValue $value
    }
    variable X_DRIVERS_LICENSE_NUMValue {}
    variable X_DRIVERS_LICENSE_NUMSet 0
    proc staticGet_X_DRIVERS_LICENSE_NUM {} {
        variable X_DRIVERS_LICENSE_NUMValue
        variable X_DRIVERS_LICENSE_NUMSet
        if {!$X_DRIVERS_LICENSE_NUMSet} {
            set X_DRIVERS_LICENSE_NUMSet 1
            set X_DRIVERS_LICENSE_NUMValue "x_drivers_license_num"
        }
        return $X_DRIVERS_LICENSE_NUMValue
    }
    proc staticSet_X_DRIVERS_LICENSE_NUM {value} {
        variable X_DRIVERS_LICENSE_NUMValue
        variable X_DRIVERS_LICENSE_NUMSet
        set X_DRIVERS_LICENSE_NUMSet 1
        set X_DRIVERS_LICENSE_NUMValue $value
    }
    variable X_DRIVERS_LICENSE_STATEValue {}
    variable X_DRIVERS_LICENSE_STATESet 0
    proc staticGet_X_DRIVERS_LICENSE_STATE {} {
        variable X_DRIVERS_LICENSE_STATEValue
        variable X_DRIVERS_LICENSE_STATESet
        if {!$X_DRIVERS_LICENSE_STATESet} {
            set X_DRIVERS_LICENSE_STATESet 1
            set X_DRIVERS_LICENSE_STATEValue "x_drivers_license_state"
        }
        return $X_DRIVERS_LICENSE_STATEValue
    }
    proc staticSet_X_DRIVERS_LICENSE_STATE {value} {
        variable X_DRIVERS_LICENSE_STATEValue
        variable X_DRIVERS_LICENSE_STATESet
        set X_DRIVERS_LICENSE_STATESet 1
        set X_DRIVERS_LICENSE_STATEValue $value
    }
    variable X_DRIVERS_LICENSE_DOBValue {}
    variable X_DRIVERS_LICENSE_DOBSet 0
    proc staticGet_X_DRIVERS_LICENSE_DOB {} {
        variable X_DRIVERS_LICENSE_DOBValue
        variable X_DRIVERS_LICENSE_DOBSet
        if {!$X_DRIVERS_LICENSE_DOBSet} {
            set X_DRIVERS_LICENSE_DOBSet 1
            set X_DRIVERS_LICENSE_DOBValue "x_drivers_license_dob"
        }
        return $X_DRIVERS_LICENSE_DOBValue
    }
    proc staticSet_X_DRIVERS_LICENSE_DOB {value} {
        variable X_DRIVERS_LICENSE_DOBValue
        variable X_DRIVERS_LICENSE_DOBSet
        set X_DRIVERS_LICENSE_DOBSet 1
        set X_DRIVERS_LICENSE_DOBValue $value
    }
}


