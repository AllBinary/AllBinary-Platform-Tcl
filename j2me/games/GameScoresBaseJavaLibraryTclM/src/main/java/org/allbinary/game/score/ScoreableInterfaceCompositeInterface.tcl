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
# package org.allbinary.game.score

if {[info object isa class ::ScoreableInterfaceCompositeInterface]} {
    oo::define ::ScoreableInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::ScoreableInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::ScoreableInterfaceCompositeInterface {
    method initDefaults_ScoreableInterfaceCompositeInterface {} {
    }
    method initFields_ScoreableInterfaceCompositeInterface {} {
        return
    }
    

    method getScoreableInterface {} {
        ::error [jexception AbstractMethodError getScoreableInterface]
    }
}
jregisterclass {org.allbinary.game.score.ScoreableInterfaceCompositeInterface} ::ScoreableInterfaceCompositeInterface

namespace eval ::ScoreableInterfaceCompositeInterface {
}


