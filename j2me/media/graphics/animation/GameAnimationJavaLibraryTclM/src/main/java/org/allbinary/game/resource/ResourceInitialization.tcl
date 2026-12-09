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
# package org.allbinary.game.resource
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Init}

if {[info object isa class ::ResourceInitialization]} {
    oo::define ::ResourceInitialization superclass ::Init
} else {
oo::class create ::ResourceInitialization {
    superclass ::Init
}
}

oo::define ::ResourceInitialization {
    method initDefaults_ResourceInitialization {} {
    }
    method initFields_ResourceInitialization {} {
        return
    }

    constructor {} {
        my initDefaults_ResourceInitialization
        next
        my initFields_ResourceInitialization
    }
}
jregisterclass {org.allbinary.game.resource.ResourceInitialization} ::ResourceInitialization

namespace eval ::ResourceInitialization {
}


