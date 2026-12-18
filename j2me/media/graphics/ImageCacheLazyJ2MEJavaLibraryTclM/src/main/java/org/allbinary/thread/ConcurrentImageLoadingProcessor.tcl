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
# package org.allbinary.thread
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseImageLoadingProcessor ::ABRunnable}

if {[info object isa class ::ConcurrentImageLoadingProcessor]} {
    oo::define ::ConcurrentImageLoadingProcessor superclass ::BaseImageLoadingProcessor
} else {
oo::class create ::ConcurrentImageLoadingProcessor {
    superclass ::BaseImageLoadingProcessor
}
}

oo::define ::ConcurrentImageLoadingProcessor {
    method initDefaults_ConcurrentImageLoadingProcessor {} {
        my variable logUtil runnable
        set logUtil {}
        set runnable {}
    }
    method initFields_ConcurrentImageLoadingProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {imageCache} {
        my initDefaults_ConcurrentImageLoadingProcessor
        next
        my initFields_ConcurrentImageLoadingProcessor
        my jset runnable [::ConcurrentImageLoadingProcessor_ImageCacheRunnable new [self] $imageCache]
    }
    
    method runTask {args} {
        if {[llength $args] == 0} {
        my variable runnable
        if {[expr {![$runnable isRunning]}]} {
            [::ImageThreadPool::getInstance] runTask $runnable
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.thread.ConcurrentImageLoadingProcessor} ::ConcurrentImageLoadingProcessor

namespace eval ::ConcurrentImageLoadingProcessor {
}

if {[info object isa class ::ConcurrentImageLoadingProcessor_ImageCacheRunnable]} {
    oo::define ::ConcurrentImageLoadingProcessor_ImageCacheRunnable superclass ::ABRunnable
} else {
oo::class create ::ConcurrentImageLoadingProcessor_ImageCacheRunnable {
    superclass ::ABRunnable
}
}

oo::define ::ConcurrentImageLoadingProcessor_ImageCacheRunnable {
    method initDefaults_ConcurrentImageLoadingProcessor_ImageCacheRunnable {} {
        my variable jouter imageCache
        set jouter {}
        set imageCache {}
    }
    method initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable {} {
            
            
        return
    }
        
    constructor {jouter imageCache} {
        my initDefaults_ConcurrentImageLoadingProcessor_ImageCacheRunnable
        next
            my jset jouter $jouter
            my jset imageCache $imageCache
        }
        

        method run {} {
        my variable imageCache
            set logUtil [::LogUtil::getInstance]
            try {
                my setRunning true
                $imageCache waitForLoadNow
                $imageCache loadImages
                $imageCache loadRemainingAnimations
                my setRunning false
                set progressCanvas [::ProgressCanvasFactory::getInstance]
                if {[expr {![$progressCanvas jget inProgress]}]} {
                    $progressCanvas endFromInitialLazyLoadingComplete
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                my setRunning false
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.thread.ConcurrentImageLoadingProcessor_ImageCacheRunnable} ::ConcurrentImageLoadingProcessor_ImageCacheRunnable

namespace eval ::ConcurrentImageLoadingProcessor_ImageCacheRunnable {
}


