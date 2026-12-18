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
# package org.allbinary.input.automation.module.game
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MeteredGameObject}

if {[info object isa class ::MagicGameObject]} {
    oo::define ::MagicGameObject superclass ::MeteredGameObject
} else {
oo::class create ::MagicGameObject {
    superclass ::MeteredGameObject
}
}

oo::define ::MagicGameObject {
    method initDefaults_MagicGameObject {} {
        my variable MP_LABEL
        set MP_LABEL {}
    }
    method initFields_MagicGameObject {} {
        my jset MP_LABEL "MP:"
        return
    }
    
    constructor {bufferedImage minX maxX y} {
        my initDefaults_MagicGameObject
        next $bufferedImage $minX $maxX $y
        my initFields_MagicGameObject
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append [my jget MP_LABEL]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.MagicGameObject} ::MagicGameObject {::MagicGameObjectInterface}

namespace eval ::MagicGameObject {
}


