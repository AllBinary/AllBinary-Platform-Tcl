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
# package org.allbinary.game.layer

if {[info object isa class ::RTSInterface]} {
    oo::define ::RTSInterface superclass ::JObject
} else {
oo::class create ::RTSInterface {
    superclass ::JObject
}
}

oo::define ::RTSInterface {
    method initDefaults_RTSInterface {} {
    }
    method initFields_RTSInterface {} {
        return
    }
    

    method isSelfUpgradeable {} {
        ::error [jexception AbstractMethodError isSelfUpgradeable]
    }
    

    method isCompleted {} {
        ::error [jexception AbstractMethodError isCompleted]
    }
    

    method getPercentComplete {} {
        ::error [jexception AbstractMethodError getPercentComplete]
    }
    

    method getLevel {} {
        ::error [jexception AbstractMethodError getLevel]
    }
    

    method getMaxLevel {} {
        ::error [jexception AbstractMethodError getMaxLevel]
    }
    

    method getCost {} {
        ::error [jexception AbstractMethodError getCost]
    }
    

    method downgrade {} {
        ::error [jexception AbstractMethodError downgrade]
    }
    

    method getDowngradeCost {} {
        ::error [jexception AbstractMethodError getDowngradeCost]
    }
    

    method isDowngradeable {} {
        ::error [jexception AbstractMethodError isDowngradeable]
    }
    

    method getUpgradeCost {} {
        ::error [jexception AbstractMethodError getUpgradeCost]
    }
    

    method isUpgradeable {} {
        ::error [jexception AbstractMethodError isUpgradeable]
    }
    

    method upgrade {} {
        ::error [jexception AbstractMethodError upgrade]
    }
}
jregisterclass {org.allbinary.game.layer.RTSInterface} ::RTSInterface

namespace eval ::RTSInterface {
}


