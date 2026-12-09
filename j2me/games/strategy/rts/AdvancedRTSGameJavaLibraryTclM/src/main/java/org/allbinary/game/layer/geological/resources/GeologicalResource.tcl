# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

if {[info object isa class ::GeologicalResource]} {
    oo::define ::GeologicalResource superclass ::JObject
} else {
oo::class create ::GeologicalResource {
    superclass ::JObject
}
}

oo::define ::GeologicalResource {
    method initDefaults_GeologicalResource {} {
        my jset total 0
        my jset initTotal 0
    }
    method initFields_GeologicalResource {} {
        
        
        return
    }
    
    constructor {initTotal} {
        my initDefaults_GeologicalResource
        next
        my initFields_GeologicalResource
        my jset initTotal $initTotal
        my init
    }
    

    method init {} {
        my setTotal [my jget initTotal]
    }
    

    method add {value} {
        set max [::Integer::staticGet_MAX_VALUE]
        if {[expr {[jint [expr {[my getTotal] + $value}]] > $max}]} {
            my setTotal $max
        } else {
            my setTotal [jint [expr {[my getTotal] + $value}]]
        }
    }
    

    method remove {value} {
        if {[expr {[jint [expr {[my getTotal] - $value}]] < 0}]} {
            my setTotal 0
        } else {
            my setTotal [jint [expr {[my getTotal] - $value}]]
        }
    }
    

    method getTotal {} {
        return [my jget total]
    }
    

    method setTotal {total} {
        my jset total $total
    }
}
jregisterclass {org.allbinary.game.layer.geological.resources.GeologicalResource} ::GeologicalResource

namespace eval ::GeologicalResource {
}


