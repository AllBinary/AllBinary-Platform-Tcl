# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::SpriteFactoryInterface]} {
    oo::define ::SpriteFactoryInterface superclass ::JObject
} else {
oo::class create ::SpriteFactoryInterface {
    superclass ::JObject
}
}

oo::define ::SpriteFactoryInterface {
    method initDefaults_SpriteFactoryInterface {} {
    }
    method initFields_SpriteFactoryInterface {} {
        return
    }
    

    method createSprite {image frameWidth frameHeight} {
        ::error [jexception AbstractMethodError createSprite]
    }
}
jregisterclass {org.allbinary.game.layer.SpriteFactoryInterface} ::SpriteFactoryInterface

namespace eval ::SpriteFactoryInterface {
}


