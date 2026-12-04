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
    method initFields_ConcurrentImageLoadingProcessor {} {
        my jset logUtil {}
        my jset runnable {}
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    

    constructor {imageCache} {
        next
        my initFields_ConcurrentImageLoadingProcessor
        my jset runnable [::ConcurrentImageLoadingProcessor_ImageCacheRunnable new $imageCache]
    }
    

    method runTask {} {
        if {[expr {![[my jget runnable] isRunning]}]} {
            [::ImageThreadPool::getInstance] runTask [my jget runnable]
        }
    }
}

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
    method initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable {} {
        my jset imageCache {}
            
        return
    }
        

        constructor {imageCache} {
        next
        my initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable
            my jset imageCache $imageCache
        }
        

        method run {} {
            set logUtil [::LogUtil::getInstance]
            try {
                my setRunning true
                [my jget imageCache] waitForLoadNow
                [my jget imageCache] loadImages
                [my jget imageCache] loadRemainingAnimations
                my setRunning false
                set progressCanvas [::ProgressCanvasFactory::getInstance]
                if {[expr {![$progressCanvas jget inProgress]}]} {
                    $progressCanvas endFromInitialLazyLoadingComplete
                }
            } on error {e} {
                my setRunning false
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}

namespace eval ::ConcurrentImageLoadingProcessor_ImageCacheRunnable {
}


