# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.emulator.swt
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SWTProcessor}

if {[info object isa class ::SWTRunnableProcessor]} {
    oo::define ::SWTRunnableProcessor superclass ::SWTProcessor
} else {
oo::class create ::SWTRunnableProcessor {
    superclass ::SWTProcessor
}
}

oo::define ::SWTRunnableProcessor {
    method initDefaults_SWTRunnableProcessor {} {
    }
    method initFields_SWTRunnableProcessor {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_SWTRunnableProcessor
        next
        my initFields_SWTRunnableProcessor
    }
    
    method process {args} {
        if {[llength $args] == 1 && [joverload $args {EclipseDisplay}]} {
            lassign $args display
        [my jget runnable] run
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.emulator.swt.SWTRunnableProcessor} ::SWTRunnableProcessor

namespace eval ::SWTRunnableProcessor {
    variable instanceRValue {}
    variable instanceRSet 0
    proc staticGet_instanceR {} {
        variable instanceRValue
        variable instanceRSet
        if {!$instanceRSet} {
            set instanceRSet 1
            set instanceRValue [::SWTRunnableProcessor new]
        }
        return $instanceRValue
    }
    proc staticSet_instanceR {value} {
        variable instanceRValue
        variable instanceRSet
        set instanceRSet 1
        set instanceRValue $value
    }
    proc getInstance {} {
        return [::SWTRunnableProcessor::staticGet_instanceR]
    }
}


