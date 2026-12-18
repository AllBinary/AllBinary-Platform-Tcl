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
# package org.allbinary.logic.system.security.licensing

if {[info object isa class ::LicenseTypeFactory]} {
    oo::define ::LicenseTypeFactory superclass ::JObject
} else {
oo::class create ::LicenseTypeFactory {
    superclass ::JObject
}
}

oo::define ::LicenseTypeFactory {
    method initDefaults_LicenseTypeFactory {} {
        my variable UNKNOWN DEMO NORMAL
        set UNKNOWN {}
        set DEMO {}
        set NORMAL {}
    }
    method initFields_LicenseTypeFactory {} {
        my jset UNKNOWN [::LicenseType new [[::CommonStrings::getInstance] jget UNKNOWN]]
        my jset DEMO [::LicenseType new "Demo"]
        my jset NORMAL [::LicenseType new "Normal"]
        return
    }

    constructor {} {
        my initDefaults_LicenseTypeFactory
        next
        my initFields_LicenseTypeFactory
    }
    
    

    method getInstance {name} {
        my variable DEMO NORMAL
        if {[expr {[[$DEMO getName] compareTo $name] == 0}]} {
            return $DEMO
        } elseif {[expr {[[$NORMAL getName] compareTo $name] == 0}]} {
            return $NORMAL
        }
        return [my jget UNKNOWN]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.LicenseTypeFactory} ::LicenseTypeFactory

namespace eval ::LicenseTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LicenseTypeFactory new]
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
        return [::LicenseTypeFactory::staticGet_instance]
    }
}


