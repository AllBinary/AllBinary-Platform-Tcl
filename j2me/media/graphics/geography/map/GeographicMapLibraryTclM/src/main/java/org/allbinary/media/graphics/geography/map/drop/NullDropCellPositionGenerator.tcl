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
# package org.allbinary.media.graphics.geography.map.drop
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseDropCellPositionGenerator}

if {[info object isa class ::NullDropCellPositionGenerator]} {
    oo::define ::NullDropCellPositionGenerator superclass ::BaseDropCellPositionGenerator
} else {
oo::class create ::NullDropCellPositionGenerator {
    superclass ::BaseDropCellPositionGenerator
}
}

oo::define ::NullDropCellPositionGenerator {
    method initDefaults_NullDropCellPositionGenerator {} {
    }
    method initFields_NullDropCellPositionGenerator {} {
        return
    }

    constructor {} {
        my initDefaults_NullDropCellPositionGenerator
        next
        my initFields_NullDropCellPositionGenerator
    }
    
}
jregisterclass {org.allbinary.media.graphics.geography.map.drop.NullDropCellPositionGenerator} ::NullDropCellPositionGenerator

namespace eval ::NullDropCellPositionGenerator {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NullDropCellPositionGenerator new]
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
        return [::NullDropCellPositionGenerator::staticGet_instance]
    }
}


