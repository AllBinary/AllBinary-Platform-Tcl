# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.logic.control.crypt.jcehelper

if {[info object isa class ::KeySpecFactory]} {
    oo::define ::KeySpecFactory superclass ::JObject
} else {
oo::class create ::KeySpecFactory {
    superclass ::JObject
}
}

oo::define ::KeySpecFactory {
    method initDefaults_KeySpecFactory {} {
    }
    method initFields_KeySpecFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory} ::KeySpecFactory

namespace eval ::KeySpecFactory {
    variable DESValue {}
    variable DESSet 0
    proc staticGet_DES {} {
        variable DESValue
        variable DESSet
        if {!$DESSet} {
            set DESSet 1
            set DESValue "DES"
        }
        return $DESValue
    }
    proc staticSet_DES {value} {
        variable DESValue
        variable DESSet
        set DESSet 1
        set DESValue $value
    }
    variable DESEDEValue {}
    variable DESEDESet 0
    proc staticGet_DESEDE {} {
        variable DESEDEValue
        variable DESEDESet
        if {!$DESEDESet} {
            set DESEDESet 1
            set DESEDEValue "DESede"
        }
        return $DESEDEValue
    }
    proc staticSet_DESEDE {value} {
        variable DESEDEValue
        variable DESEDESet
        set DESEDESet 1
        set DESEDEValue $value
    }
    proc getInstance {algorithm keyData} {
        return {}
    }
}


