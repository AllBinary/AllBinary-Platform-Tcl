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
# package org.allbinary.game.ag.ai
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ArtificialIntelligence}

if {[info object isa class ::NullAI]} {
    oo::define ::NullAI superclass ::ArtificialIntelligence
} else {
oo::class create ::NullAI {
    superclass ::ArtificialIntelligence
}
}

oo::define ::NullAI {
    method initDefaults_NullAI {} {
    }
    method initFields_NullAI {} {
        return
    }
    
    constructor {} {
        my initDefaults_NullAI
        next
        my initFields_NullAI
    }
    

    method processAI {allBinaryLayerManager} {
    }
}
jregisterclass {org.allbinary.game.ag.ai.NullAI} ::NullAI

namespace eval ::NullAI {
}


