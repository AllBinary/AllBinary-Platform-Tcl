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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbeClientInformation}

if {[info object isa class ::TestClientInformation]} {
    oo::define ::TestClientInformation superclass ::AbeClientInformation
} else {
oo::class create ::TestClientInformation {
    superclass ::AbeClientInformation
}
}

oo::define ::TestClientInformation {
    method initDefaults_TestClientInformation {} {
    }
    method initFields_TestClientInformation {} {
        return
    }
    
    constructor {} {
        next "Test App Name" "0.0.1" "Test App Name 0.0.1" "TA"
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.TestClientInformation} ::TestClientInformation

namespace eval ::TestClientInformation {
}


