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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::GeographicMapCellHistoryProgressBase]} {
    oo::define ::GeographicMapCellHistoryProgressBase superclass ::JObject
} else {
oo::class create ::GeographicMapCellHistoryProgressBase {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellHistoryProgressBase {
    method initDefaults_GeographicMapCellHistoryProgressBase {} {
    }
    method initFields_GeographicMapCellHistoryProgressBase {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_GeographicMapCellHistoryProgressBase
        next
        my initFields_GeographicMapCellHistoryProgressBase
    }
    

    method init {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isAnyProgress {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase} ::GeographicMapCellHistoryProgressBase

namespace eval ::GeographicMapCellHistoryProgressBase {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GeographicMapCellHistoryProgressBase new]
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
        return [::GeographicMapCellHistoryProgressBase::staticGet_instance]
    }
}


