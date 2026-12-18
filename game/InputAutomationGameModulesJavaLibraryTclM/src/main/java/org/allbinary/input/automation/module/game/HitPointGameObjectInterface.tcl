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

if {[info object isa class ::HitPointGameObjectInterface]} {
    oo::define ::HitPointGameObjectInterface superclass ::JObject
} else {
oo::class create ::HitPointGameObjectInterface {
    superclass ::JObject
}
}

oo::define ::HitPointGameObjectInterface {
    method initDefaults_HitPointGameObjectInterface {} {
    }
    method initFields_HitPointGameObjectInterface {} {
        return
    }
    

    method isMoreThan {aFloat} {
        ::error [jexception AbstractMethodError isMoreThan]
    }
    

    method isCloseDeath {} {
        ::error [jexception AbstractMethodError isCloseDeath]
    }
    

    method isDamaged {} {
        ::error [jexception AbstractMethodError isDamaged]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.HitPointGameObjectInterface} ::HitPointGameObjectInterface {::MeteredGameObjectInterface}

namespace eval ::HitPointGameObjectInterface {
}


