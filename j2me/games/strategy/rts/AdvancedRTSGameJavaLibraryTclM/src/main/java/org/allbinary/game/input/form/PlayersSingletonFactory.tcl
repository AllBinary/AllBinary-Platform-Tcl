# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

if {[info object isa class ::PlayersSingletonFactory]} {
    oo::define ::PlayersSingletonFactory superclass ::JObject
} else {
oo::class create ::PlayersSingletonFactory {
    superclass ::JObject
}
}

oo::define ::PlayersSingletonFactory {
    method initDefaults_PlayersSingletonFactory {} {
    }
    method initFields_PlayersSingletonFactory {} {
        return
    }

    constructor {} {
        my initDefaults_PlayersSingletonFactory
        next
        my initFields_PlayersSingletonFactory
    }
}
jregisterclass {org.allbinary.game.input.form.PlayersSingletonFactory} ::PlayersSingletonFactory

namespace eval ::PlayersSingletonFactory {
    variable totalValue {}
    variable totalSet 0
    proc staticGet_total {} {
        variable totalValue
        variable totalSet
        if {!$totalSet} {
            set totalSet 1
            set totalValue 0
        }
        return $totalValue
    }
    proc staticSet_total {value} {
        variable totalValue
        variable totalSet
        set totalSet 1
        set totalValue $value
    }
}


