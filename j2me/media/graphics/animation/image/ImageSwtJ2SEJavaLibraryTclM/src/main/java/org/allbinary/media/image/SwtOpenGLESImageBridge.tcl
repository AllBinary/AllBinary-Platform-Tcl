# Generated Code Do Not Modify
# package org.allbinary.media.image

# Shares image operations between the SWT and OpenGL implementations. 
if {[info object isa class ::SwtOpenGLESImageBridge]} {
    oo::define ::SwtOpenGLESImageBridge superclass ::JObject
} else {
oo::class create ::SwtOpenGLESImageBridge {
    superclass ::JObject
}
}

oo::define ::SwtOpenGLESImageBridge {
    method initDefaults_SwtOpenGLESImageBridge {} {
    }
    method initFields_SwtOpenGLESImageBridge {} {
        return
    }
    
    constructor {} {
        my initDefaults_SwtOpenGLESImageBridge
        next
        my initFields_SwtOpenGLESImageBridge
    }
    
    
    
    
    
}
jregisterclass {org.allbinary.media.image.SwtOpenGLESImageBridge} ::SwtOpenGLESImageBridge

namespace eval ::SwtOpenGLESImageBridge {
    proc addImage {util image} {
        return [$util addImage $image]
    }
    proc isCustomScaling {util image} {
        return [$util isCustomScaling $image]
    }
    proc getOpenGLESImage {image} {
        return $image
    }
    proc getBitmapImage {image} {
        return [[$image jget openGLBitmap] getImage]
    }
    proc asImage {image} {
        return $image
    }
}


