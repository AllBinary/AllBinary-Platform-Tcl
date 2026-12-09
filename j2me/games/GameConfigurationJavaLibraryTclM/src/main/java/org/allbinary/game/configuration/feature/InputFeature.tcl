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
# package org.allbinary.game.configuration.feature
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Feature}

if {[info object isa class ::InputFeature]} {
    oo::define ::InputFeature superclass ::Feature
} else {
oo::class create ::InputFeature {
    superclass ::Feature
}
}

oo::define ::InputFeature {
    method initDefaults_InputFeature {} {
    }
    method initFields_InputFeature {} {
        return
    }
    
    constructor {name} {
        my initDefaults_InputFeature
        next $name
        my initFields_InputFeature
    }
}
jregisterclass {org.allbinary.game.configuration.feature.InputFeature} ::InputFeature

namespace eval ::InputFeature {
}


