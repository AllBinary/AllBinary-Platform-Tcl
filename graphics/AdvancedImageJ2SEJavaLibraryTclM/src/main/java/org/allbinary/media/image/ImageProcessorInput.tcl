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

if {[info object isa class ::ImageProcessorInput]} {
    oo::define ::ImageProcessorInput superclass ::JObject
} else {
oo::class create ::ImageProcessorInput {
    superclass ::JObject
}
}

oo::define ::ImageProcessorInput {
    method initDefaults_ImageProcessorInput {} {
        my variable bufferedImageArray files
        set bufferedImageArray {}
        set files {}
    }
    method initFields_ImageProcessorInput {} {
        
        
        return
    }
    
    constructor {files bufferedImageArray} {
        my initDefaults_ImageProcessorInput
        next
        my jset bufferedImageArray $bufferedImageArray
        my jset files $files
    }
    

    method getBufferedImageArray {} {
        return [my jget bufferedImageArray]
    }
    

    method getFiles {} {
        return [my jget files]
    }
}
jregisterclass {org.allbinary.media.image.ImageProcessorInput} ::ImageProcessorInput

namespace eval ::ImageProcessorInput {
}


