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

if {[info object isa class ::LicenseServerInitFileUtil]} {
    oo::define ::LicenseServerInitFileUtil superclass ::JObject
} else {
oo::class create ::LicenseServerInitFileUtil {
    superclass ::JObject
}
}

oo::define ::LicenseServerInitFileUtil {
    method initDefaults_LicenseServerInitFileUtil {} {
    }
    method initFields_LicenseServerInitFileUtil {} {
        return
    }

    constructor {} {
        my initDefaults_LicenseServerInitFileUtil
        next
        my initFields_LicenseServerInitFileUtil
    }
    

    method init {} {
    }
    

    method write {} {
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil} ::LicenseServerInitFileUtil

namespace eval ::LicenseServerInitFileUtil {
}


