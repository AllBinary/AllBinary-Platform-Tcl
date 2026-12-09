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
# package org.allbinary.game.combat.destroy

if {[info object isa class ::DestroyableInterface]} {
    oo::define ::DestroyableInterface superclass ::JObject
} else {
oo::class create ::DestroyableInterface {
    superclass ::JObject
}
}

oo::define ::DestroyableInterface {
    method initDefaults_DestroyableInterface {} {
    }
    method initFields_DestroyableInterface {} {
        return
    }
    

    method isDestroyed {} {
        ::error [jexception AbstractMethodError isDestroyed]
    }
}
jregisterclass {org.allbinary.game.combat.destroy.DestroyableInterface} ::DestroyableInterface {::NamedInterface}

namespace eval ::DestroyableInterface {
}


