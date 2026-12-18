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
# package org.allbinary.game.layer

if {[info object isa class ::LayerCaptionResources]} {
    oo::define ::LayerCaptionResources superclass ::JObject
} else {
oo::class create ::LayerCaptionResources {
    superclass ::JObject
}
}

oo::define ::LayerCaptionResources {
    method initDefaults_LayerCaptionResources {} {
        my variable RESOURCE
        set RESOURCE {}
    }
    method initFields_LayerCaptionResources {} {
        my jset RESOURCE "/unit_message_bubbled_box.png"
        return
    }
    
    
    constructor {} {
        my initDefaults_LayerCaptionResources
        next
        my initFields_LayerCaptionResources
    }
}
jregisterclass {org.allbinary.game.layer.LayerCaptionResources} ::LayerCaptionResources

namespace eval ::LayerCaptionResources {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LayerCaptionResources new]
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
        return [::LayerCaptionResources::staticGet_instance]
    }
}


