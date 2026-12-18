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
# package org.allbinary.game.input

if {[info object isa class ::InputProcessorFactory]} {
    oo::define ::InputProcessorFactory superclass ::JObject
} else {
oo::class create ::InputProcessorFactory {
    superclass ::JObject
}
}

oo::define ::InputProcessorFactory {
    method initDefaults_InputProcessorFactory {} {
        my variable inputProcessor
        set inputProcessor {}
    }
    method initFields_InputProcessorFactory {} {
        my jset inputProcessor [::InputProcessor new]
        return
    }

    constructor {} {
        my initDefaults_InputProcessorFactory
        next
        my initFields_InputProcessorFactory
    }
    
    

    method getInputProcessor {} {
        return [my jget inputProcessor]
    }
}
jregisterclass {org.allbinary.game.input.InputProcessorFactory} ::InputProcessorFactory

namespace eval ::InputProcessorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InputProcessorFactory new]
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
        return [::InputProcessorFactory::staticGet_instance]
    }
}


