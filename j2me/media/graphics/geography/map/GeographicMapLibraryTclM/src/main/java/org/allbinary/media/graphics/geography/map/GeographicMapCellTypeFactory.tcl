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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::GeographicMapCellTypeFactory]} {
    oo::define ::GeographicMapCellTypeFactory superclass ::JObject
} else {
oo::class create ::GeographicMapCellTypeFactory {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellTypeFactory {
    method initDefaults_GeographicMapCellTypeFactory {} {
        my variable logUtil geographicMapCellTypeArray
        set logUtil {}
        set geographicMapCellTypeArray {}
    }
    method initFields_GeographicMapCellTypeFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset geographicMapCellTypeArray [jarray 512 {} {ClassOrInterfaceType}]
        return
    }

    constructor {} {
        my initDefaults_GeographicMapCellTypeFactory
        next
        my initFields_GeographicMapCellTypeFactory
    }
    
    

    method get {type} {
        return [[my jget geographicMapCellTypeArray] get $type]
    }
    

    method getGeographicMapCellTypeArray {} {
        return [my jget geographicMapCellTypeArray]
    }
    

    method getStartType {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getEndType {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getEmptyType {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isPath {cellType} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory} ::GeographicMapCellTypeFactory

namespace eval ::GeographicMapCellTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GeographicMapCellTypeFactory new]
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
        return [::GeographicMapCellTypeFactory::staticGet_instance]
    }
}


