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
# package org.allbinary.game.layer.geological.resources

if {[info object isa class ::GeologicalResourceInfoHudPaintableSingleton]} {
    oo::define ::GeologicalResourceInfoHudPaintableSingleton superclass ::JObject
} else {
oo::class create ::GeologicalResourceInfoHudPaintableSingleton {
    superclass ::JObject
}
}

oo::define ::GeologicalResourceInfoHudPaintableSingleton {
    method initDefaults_GeologicalResourceInfoHudPaintableSingleton {} {
    }
    method initFields_GeologicalResourceInfoHudPaintableSingleton {} {
        return
    }

    constructor {} {
        my initDefaults_GeologicalResourceInfoHudPaintableSingleton
        next
        my initFields_GeologicalResourceInfoHudPaintableSingleton
    }
    
}
jregisterclass {org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton} ::GeologicalResourceInfoHudPaintableSingleton

namespace eval ::GeologicalResourceInfoHudPaintableSingleton {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GeologicalResourceInfoHudPaintable new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::GeologicalResourceInfoHudPaintableSingleton::staticGet_instance]
    }
}


