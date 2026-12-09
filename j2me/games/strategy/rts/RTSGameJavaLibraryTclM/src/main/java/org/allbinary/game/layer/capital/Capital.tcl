# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.capital

if {[info object isa class ::Capital]} {
    oo::define ::Capital superclass ::JObject
} else {
oo::class create ::Capital {
    superclass ::JObject
}
}

oo::define ::Capital {
    method initDefaults_Capital {} {
        my jset value 0
    }
    method initFields_Capital {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_Capital
        next
        my initFields_Capital
    }
    

    method getTotalMoney {} {
        return [my jget value]
    }
    

    method removeMoney {points} {
        my jset value [jint [expr {[my jget value] - $points}]]
    }
    

    method addMoney {points} {
        my jset value [jint [expr {[my jget value] + $points}]]
    }
}
jregisterclass {org.allbinary.game.layer.capital.Capital} ::Capital

namespace eval ::Capital {
}


