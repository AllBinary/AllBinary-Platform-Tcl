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
# package org.allbinary.midlet

if {[info object isa class ::MidletExitProcessorFactory]} {
    oo::define ::MidletExitProcessorFactory superclass ::JObject
} else {
oo::class create ::MidletExitProcessorFactory {
    superclass ::JObject
}
}

oo::define ::MidletExitProcessorFactory {
    method initDefaults_MidletExitProcessorFactory {} {
    }
    method initFields_MidletExitProcessorFactory {} {
        return
    }

    constructor {} {
        my initDefaults_MidletExitProcessorFactory
        next
        my initFields_MidletExitProcessorFactory
    }
    
    

    method getExitInstance {midlet} {
        if {[expr {[::AppletUtil::isAppletLoader $midlet] || [::J2MEUtil::isJ2ME]}]} {
            return [::Processor::getInstance]
        } else {
            return [::MidletExitProcessor new $midlet]
        }
    }
}
jregisterclass {org.allbinary.midlet.MidletExitProcessorFactory} ::MidletExitProcessorFactory

namespace eval ::MidletExitProcessorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MidletExitProcessorFactory new]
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
        return [::MidletExitProcessorFactory::staticGet_instance]
    }
}


