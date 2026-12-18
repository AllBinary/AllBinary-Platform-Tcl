# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

if {[info object isa class ::JTreeInterfaceFactory]} {
    oo::define ::JTreeInterfaceFactory superclass ::JObject
} else {
oo::class create ::JTreeInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::JTreeInterfaceFactory {
    method initDefaults_JTreeInterfaceFactory {} {
        my variable jTreeInterface
        set jTreeInterface {}
    }
    method initFields_JTreeInterfaceFactory {} {
        
        return
    }

    constructor {} {
        my initDefaults_JTreeInterfaceFactory
        next
    }
    
    

    method set {jTreeInterface} {
        my jset jTreeInterface $jTreeInterface
    }
    

    method getJTreeInterface {} {
        return [my jget jTreeInterface]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.JTreeInterfaceFactory} ::JTreeInterfaceFactory

namespace eval ::JTreeInterfaceFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::JTreeInterfaceFactory new]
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
        return [::JTreeInterfaceFactory::staticGet_instance]
    }
}


