#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.media.image

if {[info object isa class ::AndroidImageUtil]} {
    oo::define ::AndroidImageUtil superclass ::JObject
} else {
oo::class create ::AndroidImageUtil {
    superclass ::JObject
}
}

oo::define ::AndroidImageUtil {
    method initDefaults_AndroidImageUtil {} {
    }
    method initFields_AndroidImageUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method paintBitmap {bitmap originalBitmap paint} {
        $bitmap eraseColor [::Color::staticGet_TRANSPARENT]
        set canvas [::Canvas new]
        $canvas setBitmap $bitmap
        $canvas drawBitmap $originalBitmap 0.0 0.0 $paint
    }
    

    method paint {image originalImage paint} {
        set androidImage $image
        [$androidImage getBitmap] eraseColor [::Color::staticGet_TRANSPARENT]
        set canvas [$androidImage getCanvas]
        set originalAndroidImage $originalImage
        $canvas drawBitmap [$originalAndroidImage getBitmap] 0.0 0.0 $paint
    }
    

    method rotate {image originalImage matrix paint} {
        set androidImage $image
        [$androidImage getBitmap] eraseColor [::Color::staticGet_TRANSPARENT]
        set canvas [$androidImage getCanvas]
        $canvas concat $matrix
        set originalAndroidImage $originalImage
        $canvas drawBitmap [$originalAndroidImage getBitmap] 0.0 0.0 $paint
    }
}
jregisterclass {org.allbinary.media.image.AndroidImageUtil} ::AndroidImageUtil

namespace eval ::AndroidImageUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AndroidImageUtil new]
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
        return [::AndroidImageUtil::staticGet_instance]
    }
}


