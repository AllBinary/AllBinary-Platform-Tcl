# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLUtil]} {
    oo::define ::OpenGLUtil superclass ::JObject
} else {
oo::class create ::OpenGLUtil {
    superclass ::JObject
}
}

oo::define ::OpenGLUtil {
    method initFields_OpenGLUtil {} {
        my jset logUtil {}
        my jset commonStrings {}
        my jset renderStrings {}
        my jset canvasStrings {}
        my jset displayInfoSingleton {}
        my jset preResourceImageUtil {}
        my jset lockObject {}
        my jset anyType {}
        my jset list {}
        my jset runnableList {}
        my jset created false
        my jset surfaceCreatedAndInitialized false
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset renderStrings [::RendererStrings::getInstance]
        my jset canvasStrings [::CanvasStrings::getInstance]
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset preResourceImageUtil [::PreResourceImageUtil::getInstance]
        my jset lockObject [::SynchObject new]
        my jset anyType [::SynchObject new]
        my jset list [::BasicArrayListD new]
        my jset runnableList [::BasicArrayListD new]
        my jset created false
        my jset surfaceCreatedAndInitialized false
        return
    }

    constructor {} {
        next
        my initFields_OpenGLUtil
    }
    
    

    method onSurfaceCreated {gl} {
        try {
            if {[expr {![my jget created]}]} {
                my jset created true
                ::PreLogUtil::put [string cat [jstr [[::CommonLabels::getInstance] jget START_LABEL]] [[::OpenGLCapabilities::getInstance] toString]] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED]
            }
        } on error {e} {
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED] $e
        }
    }
    

    method onSurfaceCreated {gl loadTextures} {
        try {
            $loadTextures load $gl
            [::OpenGLLogUtil::getInstance] logError $gl
        } on error {e} {
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED] $e
        }
    }
    

    method onSurfaceChanged {gl graphics} {
        if {[expr {![my jget surfaceCreatedAndInitialized]}]} {
            $graphics init
            my jset surfaceCreatedAndInitialized true
        }
        $graphics update
        set progressCanvas [::ProgressCanvasFactory::getInstance]
        $progressCanvas update $graphics
        ([::OpenGLImageCacheFactory::getInstance]) update $gl
        my processRunnables
        my set $gl
    }
    

    method addImage {image} {
        set encapsulateImage [[my jget preResourceImageUtil] encapsulate $image]
        if {[expr {$encapsulateImage ne $image}]} {
            if {1} {
                [my jget list] add $encapsulateImage
            }
            return $encapsulateImage
        }
        return $image
    }
    

    method clear {} {
        if {1} {
            [my jget list] clear
        }
    }
    

    method addRunnable {runnable} {
        if {1} {
            if {[expr {![[my jget runnableList] contains $runnable]}]} {
                [my jget runnableList] add $runnable
                [my jget displayInfoSingleton] add [[my jget canvasStrings] jget SCALED_IMAGES]
            }
        }
    }
    

    method processRunnables {} {
        if {1} {
            set runnable {}
            set size [[my jget runnableList] size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set runnable [[my jget runnableList] get $index]
                $runnable run
            }
            [my jget runnableList] clear
        }
    }
    

    method set {gl} {
        set size [[my jget list] size]
        set image {}
        for {set index2 0} {[expr {$index2 < $size}]} {jpostincr index2 1} {
            set image [[my jget list] get $index2]
            $image set $gl
        }
    }
}

namespace eval ::OpenGLUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLUtil new]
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
        return [::OpenGLUtil::staticGet_instance]
    }
}


