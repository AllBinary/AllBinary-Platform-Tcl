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
# package org.allbinary.game.midlet

if {[info object isa class ::LicenseLoadingType]} {
    oo::define ::LicenseLoadingType superclass ::JObject
} else {
oo::class create ::LicenseLoadingType {
    superclass ::JObject
}
}

oo::define ::LicenseLoadingType {
    method initDefaults_LicenseLoadingType {} {
    }
    method initFields_LicenseLoadingType {} {
        return
    }
    
    constructor {name} {
        my initDefaults_LicenseLoadingType
        next
        my initFields_LicenseLoadingType
    }
}
jregisterclass {org.allbinary.game.midlet.LicenseLoadingType} ::LicenseLoadingType

namespace eval ::LicenseLoadingType {
}


