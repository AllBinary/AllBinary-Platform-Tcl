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

if {[info object isa class ::LicenseType]} {
    oo::define ::LicenseType superclass ::JObject
} else {
oo::class create ::LicenseType {
    superclass ::JObject
}
}

oo::define ::LicenseType {
    method initDefaults_LicenseType {} {
        my variable name
        set name {}
    }
    method initFields_LicenseType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_LicenseType
        next
        my setName $name
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method getName {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.LicenseType} ::LicenseType

namespace eval ::LicenseType {
}


