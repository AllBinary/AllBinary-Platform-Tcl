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
# package org.allbinary.business.user.commerce.shipping

if {[info object isa class ::ShippingMethodData]} {
    oo::define ::ShippingMethodData superclass ::JObject
} else {
oo::class create ::ShippingMethodData {
    superclass ::JObject
}
}

oo::define ::ShippingMethodData {
    method initDefaults_ShippingMethodData {} {
    }
    method initFields_ShippingMethodData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.ShippingMethodData} ::ShippingMethodData

namespace eval ::ShippingMethodData {
    variable DESCRIPTIONValue {}
    variable DESCRIPTIONSet 0
    proc staticGet_DESCRIPTION {} {
        variable DESCRIPTIONValue
        variable DESCRIPTIONSet
        if {!$DESCRIPTIONSet} {
            set DESCRIPTIONSet 1
            set DESCRIPTIONValue "SHIPPINGMETHOD_DESCRIPTION"
        }
        return $DESCRIPTIONValue
    }
    proc staticSet_DESCRIPTION {value} {
        variable DESCRIPTIONValue
        variable DESCRIPTIONSet
        set DESCRIPTIONSet 1
        set DESCRIPTIONValue $value
    }
    variable DEFAULTValue {}
    variable DEFAULTSet 0
    proc staticGet_DEFAULT {} {
        variable DEFAULTValue
        variable DEFAULTSet
        if {!$DEFAULTSet} {
            set DEFAULTSet 1
            set DEFAULTValue "SHIPPINGMETHOD_DEFAULT"
        }
        return $DEFAULTValue
    }
    proc staticSet_DEFAULT {value} {
        variable DEFAULTValue
        variable DEFAULTSet
        set DEFAULTSet 1
        set DEFAULTValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "SHIPPINGMETHOD_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable GROUPValue {}
    variable GROUPSet 0
    proc staticGet_GROUP {} {
        variable GROUPValue
        variable GROUPSet
        if {!$GROUPSet} {
            set GROUPSet 1
            set GROUPValue "SHIPPINGMETHOD_GROUP"
        }
        return $GROUPValue
    }
    proc staticSet_GROUP {value} {
        variable GROUPValue
        variable GROUPSet
        set GROUPSet 1
        set GROUPValue $value
    }
    variable COSTValue {}
    variable COSTSet 0
    proc staticGet_COST {} {
        variable COSTValue
        variable COSTSet
        if {!$COSTSet} {
            set COSTSet 1
            set COSTValue "SHIPPINGMETHOD_COST"
        }
        return $COSTValue
    }
    proc staticSet_COST {value} {
        variable COSTValue
        variable COSTSet
        set COSTSet 1
        set COSTValue $value
    }
}


