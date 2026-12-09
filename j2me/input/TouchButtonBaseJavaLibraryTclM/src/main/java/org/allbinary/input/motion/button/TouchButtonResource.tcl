# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

if {[info object isa class ::TouchButtonResource]} {
    oo::define ::TouchButtonResource superclass ::JObject
} else {
oo::class create ::TouchButtonResource {
    superclass ::JObject
}
}

oo::define ::TouchButtonResource {
    method initDefaults_TouchButtonResource {} {
        my jset RESOURCE {}
        my jset HINT {}
    }
    method initFields_TouchButtonResource {} {
        
        
        return
    }
    
    constructor {resource hint} {
        my initDefaults_TouchButtonResource
        next
        my initFields_TouchButtonResource
        my jset RESOURCE $resource
        my jset HINT $hint
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonResource} ::TouchButtonResource

namespace eval ::TouchButtonResource {
}


