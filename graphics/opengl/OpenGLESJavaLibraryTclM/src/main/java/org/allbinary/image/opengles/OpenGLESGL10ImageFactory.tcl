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
# package org.allbinary.image.opengles
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OpenGLImageFactory}

if {[info object isa class ::OpenGLESGL10ImageFactory]} {
    oo::define ::OpenGLESGL10ImageFactory superclass ::OpenGLImageFactory
} else {
oo::class create ::OpenGLESGL10ImageFactory {
    superclass ::OpenGLImageFactory
}
}

oo::define ::OpenGLESGL10ImageFactory {
    method initDefaults_OpenGLESGL10ImageFactory {} {
    }
    method initFields_OpenGLESGL10ImageFactory {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLESGL10ImageFactory
        next
        my initFields_OpenGLESGL10ImageFactory
    }
    

    method getInstance {image bitmapFactory textureFactory} {
        return [::OpenGLESGL10Image new $image $bitmapFactory $textureFactory]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESGL10ImageFactory} ::OpenGLESGL10ImageFactory

namespace eval ::OpenGLESGL10ImageFactory {
}


