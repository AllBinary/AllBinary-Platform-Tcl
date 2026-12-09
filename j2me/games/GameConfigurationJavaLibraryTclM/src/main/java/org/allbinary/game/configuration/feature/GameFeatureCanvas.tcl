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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Canvas}

if {[info object isa class ::GameFeatureCanvas]} {
    oo::define ::GameFeatureCanvas superclass ::Canvas
} else {
oo::class create ::GameFeatureCanvas {
    superclass ::Canvas
}
}

oo::define ::GameFeatureCanvas {
    method initDefaults_GameFeatureCanvas {} {
    }
    method initFields_GameFeatureCanvas {} {
        return
    }
    
    constructor {} {
        my initDefaults_GameFeatureCanvas
        next
        my initFields_GameFeatureCanvas
    }
    

    method paint {graphics} {
    }
}
jregisterclass {org.allbinary.game.configuration.feature.GameFeatureCanvas} ::GameFeatureCanvas

namespace eval ::GameFeatureCanvas {
}


