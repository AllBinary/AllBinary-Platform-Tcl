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
# package org.allbinary.game.layer

if {[info object isa class ::SpriteFactory]} {
    oo::define ::SpriteFactory superclass ::JObject
} else {
oo::class create ::SpriteFactory {
    superclass ::JObject
}
}

oo::define ::SpriteFactory {
    method initDefaults_SpriteFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_SpriteFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_SpriteFactory
        next
        my initFields_SpriteFactory
    }
    
    

    method createSprite {image frameWidth frameHeight} {
        return [::Sprite new $image $frameWidth $frameHeight [jdiv [$image getWidth] $frameWidth] [jdiv [$image getHeight] $frameHeight]]
    }
}
jregisterclass {org.allbinary.game.layer.SpriteFactory} ::SpriteFactory {::SpriteFactoryInterface}

namespace eval ::SpriteFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SpriteFactory new]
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
        return [::SpriteFactory::staticGet_instance]
    }
}


