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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AndroidGameStatistics}

#ActualPlatform
if {[info object isa class ::GameStatisticsFactory]} {
    oo::define ::GameStatisticsFactory superclass ::AndroidGameStatistics
} else {
oo::class create ::GameStatisticsFactory {
    superclass ::AndroidGameStatistics
}
}

oo::define ::GameStatisticsFactory {
    method initDefaults_GameStatisticsFactory {} {
        my variable stringBuffer
        set stringBuffer {}
    }
    method initFields_GameStatisticsFactory {} {
        my jset stringBuffer [::StringMaker new]
        return
    }

    constructor {} {
        my initDefaults_GameStatisticsFactory
        next
        my initFields_GameStatisticsFactory
    }
    
    

    method add {string} {
        my variable stringBuffer
        if {[expr {[$stringBuffer length] > 12000}]} {
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append "Old Stats Cleared"
        }
        $stringBuffer append $string
    }
    

    method toString {} {
        return [jstr [[[::StringMaker new] append [my [jsupermethod [self class] toString]]] append [jstr [my jget stringBuffer]]]]
    }
}
jregisterclass {org.allbinary.canvas.GameStatisticsFactory} ::GameStatisticsFactory

namespace eval ::GameStatisticsFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::GameStatisticsFactory new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::GameStatisticsFactory::staticGet_SINGLETON]
    }
}


