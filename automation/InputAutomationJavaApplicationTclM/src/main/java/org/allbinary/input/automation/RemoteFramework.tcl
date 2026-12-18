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
# package org.allbinary.input.automation

if {[info object isa class ::RemoteFramework]} {
    oo::define ::RemoteFramework superclass ::JObject
} else {
oo::class create ::RemoteFramework {
    superclass ::JObject
}
}

oo::define ::RemoteFramework {
    method initDefaults_RemoteFramework {} {
    }
    method initFields_RemoteFramework {} {
        return
    }
    

    method connect {host} {
        ::error [jexception AbstractMethodError connect]
    }
    

    method disconnect {bc} {
        ::error [jexception AbstractMethodError disconnect]
    }
    

    method getSystemProperties {bc} {
        ::error [jexception AbstractMethodError getSystemProperties]
    }
}
jregisterclass {org.allbinary.input.automation.RemoteFramework} ::RemoteFramework

namespace eval ::RemoteFramework {
}


