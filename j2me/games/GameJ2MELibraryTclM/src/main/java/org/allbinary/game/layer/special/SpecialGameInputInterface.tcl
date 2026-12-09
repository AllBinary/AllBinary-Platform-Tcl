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
# package org.allbinary.game.layer.special

if {[info object isa class ::SpecialGameInputInterface]} {
    oo::define ::SpecialGameInputInterface superclass ::JObject
} else {
oo::class create ::SpecialGameInputInterface {
    superclass ::JObject
}
}

oo::define ::SpecialGameInputInterface {
    method initDefaults_SpecialGameInputInterface {} {
    }
    method initFields_SpecialGameInputInterface {} {
        return
    }
    

    method up {} {
        ::error [jexception AbstractMethodError up]
    }
    

    method down {} {
        ::error [jexception AbstractMethodError down]
    }
    

    method right {} {
        ::error [jexception AbstractMethodError right]
    }
    

    method left {} {
        ::error [jexception AbstractMethodError left]
    }
    

    method strafeLeft {} {
        ::error [jexception AbstractMethodError strafeLeft]
    }
    

    method strafeRight {} {
        ::error [jexception AbstractMethodError strafeRight]
    }
    

    method fire {layerManager gameKeyEvent} {
        ::error [jexception AbstractMethodError fire]
    }
    

    method special1 {layerManager gameKeyEvent} {
        ::error [jexception AbstractMethodError special1]
    }
    

    method special2 {layerManager gameKeyEvent} {
        ::error [jexception AbstractMethodError special2]
    }
    

    method special3 {layerManager gameKeyEvent} {
        ::error [jexception AbstractMethodError special3]
    }
    

    method special4 {layerManager gameKeyEvent} {
        ::error [jexception AbstractMethodError special4]
    }
    

    method special5 {layerManager gameKeyEvent} {
        ::error [jexception AbstractMethodError special5]
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialGameInputInterface} ::SpecialGameInputInterface {::PaintableInterface}

namespace eval ::SpecialGameInputInterface {
}


