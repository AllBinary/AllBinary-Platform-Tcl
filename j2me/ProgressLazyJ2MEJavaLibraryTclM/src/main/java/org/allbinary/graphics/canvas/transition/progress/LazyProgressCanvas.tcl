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
# package org.allbinary.graphics.canvas.transition.progress
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProgressCanvas}

if {[info object isa class ::LazyProgressCanvas]} {
    oo::define ::LazyProgressCanvas superclass ::ProgressCanvas
} else {
oo::class create ::LazyProgressCanvas {
    superclass ::ProgressCanvas
}
}

oo::define ::LazyProgressCanvas {
    method initDefaults_LazyProgressCanvas {} {
    }
    method initFields_LazyProgressCanvas {} {
        return
    }
    
    constructor {title backgroundBasicColor foregroundBasicColor} {
        my initDefaults_LazyProgressCanvas
        next $title $backgroundBasicColor $foregroundBasicColor
        my initFields_LazyProgressCanvas
    }
    

    method start {} {
        my [jsupermethod [self class] start]
        my jset hasPainted false
    }
    

    method end {} {
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget END_METHOD_NAME]
            my endActual
            my jset paintable [my jget GAUGE_PAINTABLE]
            [::ImageCacheFactory::getInstance] runTask
            [::ImageCacheFactory::getInstance] progressEnded
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] putF [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget END_METHOD_NAME]
        }
    }
    

    method inGame {} {
        my jset inGameProcessor [::Processor::getInstance]
    }
    

    method endFromInitialLazyLoadingComplete {} {
        my [jsupermethod [self class] endFromInitialLazyLoadingComplete]
        my jset paintable [::NullPaintable::getInstance]
    }
    

    method endIfPaintedSinceStart {} {
        if {[expr {[expr {[my jget paintable] == [my jget GAUGE_PAINTABLE]}] && [my jget hasPainted]}]} {
            my endFromInitialLazyLoadingComplete
        }
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.LazyProgressCanvas} ::LazyProgressCanvas

namespace eval ::LazyProgressCanvas {
}


