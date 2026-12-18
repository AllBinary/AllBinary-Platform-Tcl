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

if {[info object isa class ::AbeLicenseInterface]} {
    oo::define ::AbeLicenseInterface superclass ::JObject
} else {
oo::class create ::AbeLicenseInterface {
    superclass ::JObject
}
}

oo::define ::AbeLicenseInterface {
    method initDefaults_AbeLicenseInterface {} {
    }
    method initFields_AbeLicenseInterface {} {
        return
    }
    

    method hasKey {} {
        ::error [jexception AbstractMethodError hasKey]
    }
    

    method getKey {keyName} {
        ::error [jexception AbstractMethodError getKey]
    }
    

    method getLicenseId {} {
        ::error [jexception AbstractMethodError getLicenseId]
    }
    

    method getServers {} {
        ::error [jexception AbstractMethodError getServers]
    }
    

    method getSpecial {} {
        ::error [jexception AbstractMethodError getSpecial]
    }
    

    method getLicenseType {} {
        ::error [jexception AbstractMethodError getLicenseType]
    }
    

    method isValid {} {
        ::error [jexception AbstractMethodError isValid]
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.AbeLicenseInterface} ::AbeLicenseInterface

namespace eval ::AbeLicenseInterface {
}


