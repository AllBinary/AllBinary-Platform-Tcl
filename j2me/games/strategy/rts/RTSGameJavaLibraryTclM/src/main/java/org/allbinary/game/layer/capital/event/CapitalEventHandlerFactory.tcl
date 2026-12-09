# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.capital.event

if {[info object isa class ::CapitalEventHandlerFactory]} {
    oo::define ::CapitalEventHandlerFactory superclass ::JObject
} else {
oo::class create ::CapitalEventHandlerFactory {
    superclass ::JObject
}
}

oo::define ::CapitalEventHandlerFactory {
    method initDefaults_CapitalEventHandlerFactory {} {
    }
    method initFields_CapitalEventHandlerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_CapitalEventHandlerFactory
        next
        my initFields_CapitalEventHandlerFactory
    }
    
    
    
}
jregisterclass {org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory} ::CapitalEventHandlerFactory

namespace eval ::CapitalEventHandlerFactory {
    variable capitalEventHandlerArrayValue {}
    variable capitalEventHandlerArraySet 0
    proc staticGet_capitalEventHandlerArray {} {
        jclinit
        variable capitalEventHandlerArrayValue
        variable capitalEventHandlerArraySet
        if {!$capitalEventHandlerArraySet} {
            set capitalEventHandlerArraySet 1
            set capitalEventHandlerArrayValue [jarray 10 {} {ClassOrInterfaceType}]
        }
        return $capitalEventHandlerArrayValue
    }
    proc staticSet_capitalEventHandlerArray {value} {
        jclinit
        variable capitalEventHandlerArrayValue
        variable capitalEventHandlerArraySet
        set capitalEventHandlerArraySet 1
        set capitalEventHandlerArrayValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        for {set index [jint [expr {[[::CapitalEventHandlerFactory::staticGet_capitalEventHandlerArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [::CapitalEventHandlerFactory::staticGet_capitalEventHandlerArray] set $index [::CapitalEventHandler new]
        }
        return
    }
    proc getInstance {groupInterface} {
        set groupId [jint [$groupInterface getGroupId]]
        return [[::CapitalEventHandlerFactory::staticGet_capitalEventHandlerArray] get $groupId]
    }
    proc removeAll {} {
        for {set index [jint [expr {[[::CapitalEventHandlerFactory::staticGet_capitalEventHandlerArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [[::CapitalEventHandlerFactory::staticGet_capitalEventHandlerArray] get $index] removeAllListeners
        }
    }
}


