# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.special

if {[info object isa class ::SpecialGameInput]} {
    oo::define ::SpecialGameInput superclass ::JObject
} else {
oo::class create ::SpecialGameInput {
    superclass ::JObject
}
}

oo::define ::SpecialGameInput {
    method initDefaults_SpecialGameInput {} {
    }
    method initFields_SpecialGameInput {} {
        return
    }

    constructor {} {
        my initDefaults_SpecialGameInput
        next
        my initFields_SpecialGameInput
    }
    

    method up {} {
    }
    

    method down {} {
    }
    

    method right {} {
    }
    

    method left {} {
    }
    

    method strafeLeft {} {
    }
    

    method strafeRight {} {
    }
    

    method fire {layerManager gameKeyEvent} {
    }
    

    method special1 {layerManager gameKeyEvent} {
    }
    

    method special2 {layerManager gameKeyEvent} {
    }
    

    method special3 {layerManager gameKeyEvent} {
    }
    

    method special4 {layerManager gameKeyEvent} {
    }
    

    method special5 {layerManager gameKeyEvent} {
    }
    

    method paint {graphics} {
    }
    

    method paintThreed {graphics} {
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialGameInput} ::SpecialGameInput {::SpecialGameInputInterface}

namespace eval ::SpecialGameInput {
}


