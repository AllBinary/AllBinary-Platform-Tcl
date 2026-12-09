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

if {[info object isa class ::OpenGLESGL11ExtImageFactory]} {
    oo::define ::OpenGLESGL11ExtImageFactory superclass ::OpenGLImageFactory
} else {
oo::class create ::OpenGLESGL11ExtImageFactory {
    superclass ::OpenGLImageFactory
}
}

oo::define ::OpenGLESGL11ExtImageFactory {
    method initDefaults_OpenGLESGL11ExtImageFactory {} {
    }
    method initFields_OpenGLESGL11ExtImageFactory {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLESGL11ExtImageFactory
        next
        my initFields_OpenGLESGL11ExtImageFactory
    }
    

    method getInstance {image bitmapFactory textureFactory} {
        return [::OpenGLESGL11ExtImage new $image $bitmapFactory $textureFactory]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESGL11ExtImageFactory} ::OpenGLESGL11ExtImageFactory

namespace eval ::OpenGLESGL11ExtImageFactory {
}


