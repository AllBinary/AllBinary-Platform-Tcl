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
# package org.allbinary.media

if {[info object isa class ::DisplaysUtil]} {
    oo::define ::DisplaysUtil superclass ::JObject
} else {
oo::class create ::DisplaysUtil {
    superclass ::JObject
}
}

oo::define ::DisplaysUtil {
    method initDefaults_DisplaysUtil {} {
    }
    method initFields_DisplaysUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method getPrimaryScreenSize {} {
        set dimension [[::Toolkit::getDefaultToolkit] getScreenSize]
        return [::Rectangle new [[::PointFactory::getInstance] jget ZERO_ZERO] [$dimension jget width] [$dimension jget height]]
    }
    

    method getScreenSizesAsRectangleArray {} {
        set graphicsEnvironment [::GraphicsEnvironment::getLocalGraphicsEnvironment]
        set graphicsDeviceArray [$graphicsEnvironment getScreenDevices]
        set graphicsDevice {}
        set displayMode {}
        set rectangle {}
        set size [$graphicsDeviceArray length]
        set rectangleArray [jarray $size {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set graphicsDevice [$graphicsDeviceArray get $index]
            set displayMode [$graphicsDevice getDisplayMode]
            set rectangle [::Rectangle new [[::PointFactory::getInstance] jget ZERO_ZERO] [$displayMode getWidth] [$displayMode getHeight]]
            $rectangleArray set $index $rectangle
        }
        return $rectangleArray
    }
}
jregisterclass {org.allbinary.media.DisplaysUtil} ::DisplaysUtil

namespace eval ::DisplaysUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DisplaysUtil new]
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
        return [::DisplaysUtil::staticGet_instance]
    }
}


