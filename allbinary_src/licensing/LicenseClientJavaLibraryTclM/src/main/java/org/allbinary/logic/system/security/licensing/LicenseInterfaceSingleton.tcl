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

if {[info object isa class ::LicenseInterfaceSingleton]} {
    oo::define ::LicenseInterfaceSingleton superclass ::JObject
} else {
oo::class create ::LicenseInterfaceSingleton {
    superclass ::JObject
}
}

oo::define ::LicenseInterfaceSingleton {
    method initDefaults_LicenseInterfaceSingleton {} {
    }
    method initFields_LicenseInterfaceSingleton {} {
        return
    }

    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.system.security.licensing.LicenseInterfaceSingleton} ::LicenseInterfaceSingleton

namespace eval ::LicenseInterfaceSingleton {
    variable licenseInterfaceValue {}
    variable licenseInterfaceSet 0
    proc staticGet_licenseInterface {} {
        variable licenseInterfaceValue
        variable licenseInterfaceSet
        if {!$licenseInterfaceSet} {
            set licenseInterfaceSet 1
            set licenseInterfaceValue [::AbeNoLicense::getInstance]
        }
        return $licenseInterfaceValue
    }
    proc staticSet_licenseInterface {value} {
        variable licenseInterfaceValue
        variable licenseInterfaceSet
        set licenseInterfaceSet 1
        set licenseInterfaceValue $value
    }
    proc getInstance {} {
        return [::LicenseInterfaceSingleton::staticGet_licenseInterface]
    }
    proc init {licenseInterface} {
        if {[expr {$licenseInterface ne {}}]} {
            ::LicenseInterfaceSingleton::staticSet_licenseInterface $licenseInterface
        }
    }
}


