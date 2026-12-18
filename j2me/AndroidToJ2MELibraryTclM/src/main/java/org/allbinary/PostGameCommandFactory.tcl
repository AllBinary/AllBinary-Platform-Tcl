# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary

if {[info object isa class ::PostGameCommandFactory]} {
    oo::define ::PostGameCommandFactory superclass ::JObject
} else {
oo::class create ::PostGameCommandFactory {
    superclass ::JObject
}
}

oo::define ::PostGameCommandFactory {
    method initDefaults_PostGameCommandFactory {} {
    }
    method initFields_PostGameCommandFactory {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method addCommands {canvas} {
        set operatingSystemInterface [[::OperatingSystemFactory::getInstance] getOperatingSystemInstance]
        set gameCommandsFactory [::GameCommandsFactory::getInstance]
        if {[expr {![$operatingSystemInterface isOverScan]}]} {
            $canvas addCommand [$gameCommandsFactory jget TOGGLE_KEYBOARD]
        }
        [::MultiPlayerGameFeatureFactory::getInstance] addCommands $canvas
    }
}
jregisterclass {org.allbinary.PostGameCommandFactory} ::PostGameCommandFactory

namespace eval ::PostGameCommandFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PostGameCommandFactory new]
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
        return [::PostGameCommandFactory::staticGet_instance]
    }
}


