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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Capital}

if {[info object isa class ::HudCapital]} {
    oo::define ::HudCapital superclass ::Capital
} else {
oo::class create ::HudCapital {
    superclass ::Capital
}
}

oo::define ::HudCapital {
    method initDefaults_HudCapital {} {
        my jset capitalGraphic {}
    }
    method initFields_HudCapital {} {
        
        return
    }
    
    constructor {moneyGraphic} {
        my initDefaults_HudCapital
        next
        my initFields_HudCapital
        my jset capitalGraphic $moneyGraphic
    }
    

    method removeMoney {points} {
        my [jsupermethod [self class] removeMoney] $points
        [my jget capitalGraphic] reduce $points
    }
    

    method getTotalMoney {} {
        return [[my jget capitalGraphic] get]
    }
    

    method addMoney {points} {
        my [jsupermethod [self class] addMoney] $points
        [my jget capitalGraphic] add $points
    }
}
jregisterclass {org.allbinary.game.layer.capital.HudCapital} ::HudCapital

namespace eval ::HudCapital {
}


