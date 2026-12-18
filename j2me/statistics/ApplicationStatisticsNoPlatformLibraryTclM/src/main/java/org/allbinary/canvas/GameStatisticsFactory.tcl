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
# package org.allbinary.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseGameStatistics}

#NoPlatform
if {[info object isa class ::GameStatisticsFactory]} {
    oo::define ::GameStatisticsFactory superclass ::BaseGameStatistics
} else {
oo::class create ::GameStatisticsFactory {
    superclass ::BaseGameStatistics
}
}

oo::define ::GameStatisticsFactory {
    method initDefaults_GameStatisticsFactory {} {
    }
    method initFields_GameStatisticsFactory {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method add {string} {
    }
    

    method toString {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.canvas.GameStatisticsFactory} ::GameStatisticsFactory

namespace eval ::GameStatisticsFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameStatisticsFactory new]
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
        return [::GameStatisticsFactory::staticGet_instance]
    }
}


