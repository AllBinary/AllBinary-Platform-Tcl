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
# package org.allbinary.game.ag.ai

if {[info object isa class ::LastKeyAIVisitorFactory]} {
    oo::define ::LastKeyAIVisitorFactory superclass ::JObject
} else {
oo::class create ::LastKeyAIVisitorFactory {
    superclass ::JObject
}
}

oo::define ::LastKeyAIVisitorFactory {
    method initDefaults_LastKeyAIVisitorFactory {} {
    }
    method initFields_LastKeyAIVisitorFactory {} {
        return
    }

    constructor {} {
        my initDefaults_LastKeyAIVisitorFactory
        next
        my initFields_LastKeyAIVisitorFactory
    }
    
}
jregisterclass {org.allbinary.game.ag.ai.LastKeyAIVisitorFactory} ::LastKeyAIVisitorFactory

namespace eval ::LastKeyAIVisitorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LastKeyAIVisitor new]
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
        return [::LastKeyAIVisitorFactory::staticGet_instance]
    }
}


