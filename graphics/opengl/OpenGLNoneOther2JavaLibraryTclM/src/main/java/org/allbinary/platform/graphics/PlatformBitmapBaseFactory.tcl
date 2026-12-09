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
# package org.allbinary.platform.graphics

if {[info object isa class ::PlatformBitmapBaseFactory]} {
    oo::define ::PlatformBitmapBaseFactory superclass ::JObject
} else {
oo::class create ::PlatformBitmapBaseFactory {
    superclass ::JObject
}
}

oo::define ::PlatformBitmapBaseFactory {
    method initDefaults_PlatformBitmapBaseFactory {} {
    }
    method initFields_PlatformBitmapBaseFactory {} {
        return
    }

    constructor {} {
        my initDefaults_PlatformBitmapBaseFactory
        next
        my initFields_PlatformBitmapBaseFactory
    }
    

    method createBitmap {image} {
        return [::PlatformBitmapBase::staticGet_NULL_PLATFORM_BITMAP_BASE]
    }
}
jregisterclass {org.allbinary.platform.graphics.PlatformBitmapBaseFactory} ::PlatformBitmapBaseFactory

namespace eval ::PlatformBitmapBaseFactory {
    variable NULL_PLATFORM_BITMAP_BASE_FACTORYValue {}
    variable NULL_PLATFORM_BITMAP_BASE_FACTORYSet 0
    proc staticGet_NULL_PLATFORM_BITMAP_BASE_FACTORY {} {
        variable NULL_PLATFORM_BITMAP_BASE_FACTORYValue
        variable NULL_PLATFORM_BITMAP_BASE_FACTORYSet
        if {!$NULL_PLATFORM_BITMAP_BASE_FACTORYSet} {
            set NULL_PLATFORM_BITMAP_BASE_FACTORYSet 1
            set NULL_PLATFORM_BITMAP_BASE_FACTORYValue [::PlatformBitmapBaseFactory new]
        }
        return $NULL_PLATFORM_BITMAP_BASE_FACTORYValue
    }
    proc staticSet_NULL_PLATFORM_BITMAP_BASE_FACTORY {value} {
        variable NULL_PLATFORM_BITMAP_BASE_FACTORYValue
        variable NULL_PLATFORM_BITMAP_BASE_FACTORYSet
        set NULL_PLATFORM_BITMAP_BASE_FACTORYSet 1
        set NULL_PLATFORM_BITMAP_BASE_FACTORYValue $value
    }
}


