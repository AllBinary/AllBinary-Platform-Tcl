# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

if {[info object isa class ::InApplicationPurchaseFactory]} {
    oo::define ::InApplicationPurchaseFactory superclass ::JObject
} else {
oo::class create ::InApplicationPurchaseFactory {
    superclass ::JObject
}
}

oo::define ::InApplicationPurchaseFactory {
    method initDefaults_InApplicationPurchaseFactory {} {
    }
    method initFields_InApplicationPurchaseFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_InApplicationPurchaseFactory
        next
        my initFields_InApplicationPurchaseFactory
    }
    

    method init {anyType stateObject} {
    }
    

    method onCreate {anyType stateObject} {
    }
    

    method onStart {} {
    }
    

    method onResult {requestCode resultCode data} {
    }
    

    method onSaveState {anyType} {
    }
    

    method onStop {} {
    }
    

    method onDestroy {} {
    }
    

    method purchase {lockableFeature} {
    }
    

    method isPurchased {lockableFeature} {
        return false
    }
    

    method add {lockableFeature} {
    }
    

    method getUserName {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method isEnabled {} {
        return false
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory} ::InApplicationPurchaseFactory

namespace eval ::InApplicationPurchaseFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InApplicationPurchaseFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::InApplicationPurchaseFactory::staticGet_instance]
    }
}


