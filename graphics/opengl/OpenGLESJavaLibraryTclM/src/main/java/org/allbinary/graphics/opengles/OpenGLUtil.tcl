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
    method initDefaults_OpenGLUtil {} {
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
    }
    method initFields_OpenGLUtil {} {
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
        my initDefaults_OpenGLUtil
        next
        my initFields_OpenGLUtil
    }
    
    
    method onSurfaceCreated {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        try {
            if {[expr {![my jget created]}]} {
                my jset created true
                ::PreLogUtil::put [string cat [[::CommonLabels::getInstance] jget START_LABEL] [jstr [::OpenGLCapabilities::getInstance]]] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED] $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args gl loadTextures
        try {
            $loadTextures load $gl
            [::OpenGLLogUtil::getInstance] logError $gl
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget renderStrings] jget ON_SURFACE_CREATED] $e
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method onSurfaceChanged {gl graphics} {
        if {[expr {![my jget surfaceCreatedAndInitialized]}]} {
            $graphics init
            my jset surfaceCreatedAndInitialized true
        }
        $graphics update
        set progressCanvas [::ProgressCanvasFactory::getInstance]
        $progressCanvas update $graphics
        [::OpenGLImageCacheFactory::getInstance] update $gl
        my processRunnables
        my set $gl
    }
    

    method addImage {image} {
        set encapsulateImage [[my jget preResourceImageUtil] encapsulate $image]
        if {[expr {$encapsulateImage ne $image}]} {
            set jmonitorN88305 [my jget anyType]
            ::JThreads::enter $jmonitorN88305
            try {
                [my jget list] add $encapsulateImage
            } finally {::JThreads::leave $jmonitorN88305}
            return $encapsulateImage
        }
        return $image
    }
    

    method clear {} {
        set jmonitorN88453 [my jget anyType]
        ::JThreads::enter $jmonitorN88453
        try {
            [my jget list] clear
        } finally {::JThreads::leave $jmonitorN88453}
    }
    

    method addRunnable {runnable} {
        set jmonitorN88527 [my jget lockObject]
        ::JThreads::enter $jmonitorN88527
        try {
            if {[expr {![[my jget runnableList] contains $runnable]}]} {
                [my jget runnableList] add $runnable
                [my jget displayInfoSingleton] add [[my jget canvasStrings] jget SCALED_IMAGES]
            }
        } finally {::JThreads::leave $jmonitorN88527}
    }
    

    method processRunnables {} {
        set jmonitorN88734 [my jget lockObject]
        ::JThreads::enter $jmonitorN88734
        try {
            set runnable {}
            set size [[my jget runnableList] size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set runnable [[my jget runnableList] get $index]
                $runnable run
            }
            [my jget runnableList] clear
        } finally {::JThreads::leave $jmonitorN88734}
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
jregisterclass {org.allbinary.graphics.opengles.OpenGLUtil} ::OpenGLUtil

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


