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

if {[info object isa class ::ImageProcessorInputCompositeInterface]} {
    oo::define ::ImageProcessorInputCompositeInterface superclass ::JObject
} else {
oo::class create ::ImageProcessorInputCompositeInterface {
    superclass ::JObject
}
}

oo::define ::ImageProcessorInputCompositeInterface {
    method initDefaults_ImageProcessorInputCompositeInterface {} {
    }
    method initFields_ImageProcessorInputCompositeInterface {} {
        return
    }
    

    method getImageProcessorInput {} {
        ::error [jexception AbstractMethodError getImageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        ::error [jexception AbstractMethodError setImageProcessorInput]
    }
}
jregisterclass {org.allbinary.media.image.ImageProcessorInputCompositeInterface} ::ImageProcessorInputCompositeInterface

namespace eval ::ImageProcessorInputCompositeInterface {
}


