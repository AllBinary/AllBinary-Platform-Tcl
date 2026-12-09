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

if {[info object isa class ::StoreAppClientInformation]} {
    oo::define ::StoreAppClientInformation superclass ::AbeClientInformation
} else {
oo::class create ::StoreAppClientInformation {
    superclass ::AbeClientInformation
}
}

oo::define ::StoreAppClientInformation {
    method initDefaults_StoreAppClientInformation {} {
        my jset longArrayIdentifier {}
    }
    method initFields_StoreAppClientInformation {} {
        
        return
    }
    
    constructor {name version specialName shortName longArrayIdentifier} {
        my initDefaults_StoreAppClientInformation
        next $name $version $specialName $shortName
        my initFields_StoreAppClientInformation
        my jset longArrayIdentifier $longArrayIdentifier
    }
    

    method getLongArrayIdentifier {} {
        return [my jget longArrayIdentifier]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.StoreAppClientInformation} ::StoreAppClientInformation {::LongArrayIdentifierInterface}

namespace eval ::StoreAppClientInformation {
}


