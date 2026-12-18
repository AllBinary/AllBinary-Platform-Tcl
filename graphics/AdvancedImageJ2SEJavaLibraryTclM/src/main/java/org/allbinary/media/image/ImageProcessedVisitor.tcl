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
# package org.allbinary.media.image

if {[info object isa class ::ImageProcessedVisitor]} {
    oo::define ::ImageProcessedVisitor superclass ::JObject
} else {
oo::class create ::ImageProcessedVisitor {
    superclass ::JObject
}
}

oo::define ::ImageProcessedVisitor {
    method initDefaults_ImageProcessedVisitor {} {
    }
    method initFields_ImageProcessedVisitor {} {
        return
    }
    

    method visit {generatedBufferedImage nameEnding index} {
        ::error [jexception AbstractMethodError visit]
    }
}
jregisterclass {org.allbinary.media.image.ImageProcessedVisitor} ::ImageProcessedVisitor {::ImageProcessorInputCompositeInterface}

namespace eval ::ImageProcessedVisitor {
}


