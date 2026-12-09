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
# package org.allbinary.graphics.paint

if {[info object isa class ::StatePaintableFactory]} {
    oo::define ::StatePaintableFactory superclass ::JObject
} else {
oo::class create ::StatePaintableFactory {
    superclass ::JObject
}
}

oo::define ::StatePaintableFactory {
    method initDefaults_StatePaintableFactory {} {
    }
    method initFields_StatePaintableFactory {} {
        return
    }

    constructor {} {
        my initDefaults_StatePaintableFactory
        next
        my initFields_StatePaintableFactory
    }
    
}
jregisterclass {org.allbinary.graphics.paint.StatePaintableFactory} ::StatePaintableFactory

namespace eval ::StatePaintableFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StatePaintable new]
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
        return [::StatePaintableFactory::staticGet_instance]
    }
}


