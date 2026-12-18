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
# package org.allbinary.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageCacheBase ::Processor ::Processor ::Processor ::Processor}

if {[info object isa class ::ImageCache]} {
    oo::define ::ImageCache superclass ::ImageCacheBase
} else {
oo::class create ::ImageCache {
    superclass ::ImageCacheBase
}
}

oo::define ::ImageCache {
    method initDefaults_ImageCache {} {
        my variable tsUtil concurrentImageLoadingProcessor commonStrings commonSeps resourceUtil gameGlobalsFactory gdResources loadNowList loadSoonList loadList loadAfterList lock firstTime totalLoaded progressEnded hasAnyLazyAnimationFactories processor endProcessor LOAD_IMAGE_FOR_ANIMATION
        set tsUtil {}
        set concurrentImageLoadingProcessor {}
        set commonStrings {}
        set commonSeps {}
        set resourceUtil {}
        set gameGlobalsFactory {}
        set gdResources {}
        set loadNowList {}
        set loadSoonList {}
        set loadList {}
        set loadAfterList {}
        set lock {}
        set firstTime false
        set totalLoaded 0
        set progressEnded false
        set hasAnyLazyAnimationFactories false
        set processor {}
        set endProcessor {}
        set LOAD_IMAGE_FOR_ANIMATION {}
    }
    method initFields_ImageCache {} {
        my jset tsUtil [::TsUtil::getInstance]
        my jset concurrentImageLoadingProcessor [::ConcurrentImageLoadingProcessor new [self]]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset resourceUtil [::ResourceUtil::getInstance]
        my jset gameGlobalsFactory [::GameGlobalsFactory::getInstance]
        my jset gdResources [::GDResources::getInstance]
        my jset loadNowList [::BasicArrayListD new]
        my jset loadSoonList [::BasicArrayListD new]
        my jset loadList [::BasicArrayListD new]
        my jset loadAfterList [::BasicArrayListD new]
        my jset lock [::SynchObject new]
        my jset firstTime true
        my jset totalLoaded 0
        my jset progressEnded false
        my jset hasAnyLazyAnimationFactories false
        my jset processor [::ImageCache_FirstProcessor new [self]]
        my jset endProcessor [::Processor::getInstance]
        my jset LOAD_IMAGE_FOR_ANIMATION "Load Image Animation"
        return
    }
    
    constructor {} {
        my initDefaults_ImageCache
        next
        my initFields_ImageCache
    }
    

    method firstProcess {} {
        my variable commonStrings processor endProcessor
        set logUtil [::LogUtil::getInstance]
        set isHTML [::J2MEUtil::isHTML]
        if {$isHTML} {
            my jset processor [::Processor::getInstance]
            my jset endProcessor [::ImageCache_HTMLEndProcessor new [self]]
        } else {
            my jset processor [::ImageCache_NotHTMLProcessor new [self]]
            my jset endProcessor [::ImageCache_NotHTMLEndProcessor new [self]]
            try {
                my runTask
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil putF [$commonStrings jget EXCEPTION] [self] [$commonStrings jget END_METHOD_NAME]
            }
        }
    }
    
    method addListener {args} {
        if {[llength $args] == 1} {
            lassign $args renderer
            return
        }
        return [next {*}$args]
    }
    

    method waitForLoadNow {} {
        my variable firstTime
        if {$firstTime} {
            set abToGBUtil [::ABToGBUtil::getInstance]
            set abCanvas [$abToGBUtil jget abCanvas]
            while {[expr {[expr {[[my jget loadNowList] isEmpty] && [expr {[expr {![$abCanvas isInitialized]}] || [expr {[$abCanvas isInitialized] && [my jget hasAnyLazyAnimationFactories]}]}]}] && [expr {![my jget progressEnded]}]}]} {
                ::Thread::sleep 120
            }
            my jset firstTime false
        }
    }
    

    method loadImageForAnimation {} {
        my variable loadNowList loadSoonList loadAfterList lock firstTime
        set lazyImageRotationAnimation {}
        set jmonitorN95053 $lock
        ::JThreads::enter $jmonitorN95053
        try {
            if {[$loadNowList isEmpty]} {
                [my jget endProcessor] process
                if {[$loadSoonList isEmpty]} {
                    if {[$loadAfterList isEmpty]} {
                        if {$firstTime} {
                        } elseif {[[my jget gameGlobalsFactory] jget newCanvas]} {
                        } else {
                            my loadNextImage
                        }
                        return
                    } else {
                        set lazyImageRotationAnimation [$loadAfterList get 0]
                        if {[my loadImageForLazyAnimation $lazyImageRotationAnimation]} {
                            $loadAfterList remove $lazyImageRotationAnimation
                        }
                    }
                } else {
                    set lazyImageRotationAnimation [$loadSoonList get 0]
                    if {[my loadImageForLazyAnimation $lazyImageRotationAnimation]} {
                        $loadSoonList remove $lazyImageRotationAnimation
                    }
                }
                return
            }
            set lazyImageRotationAnimation [$loadNowList get 0]
        } finally {::JThreads::leave $jmonitorN95053}
        if {[my loadImageForLazyAnimation $lazyImageRotationAnimation]} {
            set jmonitorN95623 $lock
            ::JThreads::enter $jmonitorN95623
            try {
                $loadNowList remove $lazyImageRotationAnimation
            } finally {::JThreads::leave $jmonitorN95623}
            if {[expr {[$lazyImageRotationAnimation jget layoutIndex] != 0}]} {
                set list [my getAssociated $lazyImageRotationAnimation]
                set jmonitorN95772 $lock
                ::JThreads::enter $jmonitorN95772
                try {
                    set size [$list size]
                    if {[expr {$size > 0}]} {
                        $loadSoonList addAllList $list
                    }
                } finally {::JThreads::leave $jmonitorN95772}
            }
            set progressCanvas [::ProgressCanvasFactory::getInstance]
            set isHTML [::J2MEUtil::isHTML]
            if {[expr {[$loadNowList isEmpty] && [expr {[expr {!$isHTML}] || $firstTime}]}]} {
                $progressCanvas endFromInitialLazyLoadingComplete
            } else {
                if {[expr {[jrem [my jget totalLoaded] 10] == 0}]} {
                    $progressCanvas addNormalPortion 1 [my jget LOAD_IMAGE_FOR_ANIMATION]
                }
            }
        }
    }
    

    method loadImages {} {
        while {[expr {[expr {![[my jget loadList] isEmpty]}] || [expr {![[my jget loadNowList] isEmpty]}]}]} {
            my loadImageForAnimations
            my loadNextImage
        }
    }
    

    method loadImageForAnimations {} {
        while {[expr {![[my jget loadNowList] isEmpty]}]} {
            my loadImageForAnimation
        }
    }
    

    method loadRemainingAnimations {} {
        my variable loadNowList loadAfterList
        while {[expr {[expr {![$loadAfterList isEmpty]}] || [expr {![$loadNowList isEmpty]}]}]} {
            while {[expr {![$loadNowList isEmpty]}]} {
                my loadImageForAnimation
            }
            set lazyImageRotationAnimation {}
            set jmonitorN96549 [my jget lock]
            ::JThreads::enter $jmonitorN96549
            try {
                if {[expr {![$loadAfterList isEmpty]}]} {
                    set lazyImageRotationAnimation [$loadAfterList removeAt 0]
                }
            } finally {::JThreads::leave $jmonitorN96549}
            if {[expr {$lazyImageRotationAnimation ne {}}]} {
                my loadImageForLazyAnimation $lazyImageRotationAnimation
            }
        }
    }
    

    method loadImageForLazyAnimation {lazyImageRotationAnimation} {
        set image [[$lazyImageRotationAnimation jget animationInterfaceFactoryInterface] getImage]
        if {[my loadImage $image]} {
            $lazyImageRotationAnimation setRealAnimation
            return true
        }
        return false
    }
    

    method loadNextImage {} {
        my variable loadList
        set image {}
        set jmonitorN97032 [my jget lock]
        ::JThreads::enter $jmonitorN97032
        try {
            if {[expr {[$loadList size] == 0}]} {
                return
            }
            set image [$loadList removeAt 0]
        } finally {::JThreads::leave $jmonitorN97032}
        my loadImage $image
    }
    

    method loadImage {image} {
        if {[$image isReady]} {
            return true
        } else {
            if {[expr {[$image getImage] ne {}}]} {
                if {[$image setReady]} {
                    if {[$image isReady]} {
                        my jpostinc totalLoaded 1
                        return true
                    }
                }
            } else {
                set key [$image getName]
                set image2 [my creatImage $key]
                if {[$image2 isReady]} {
                    my init $image $image2
                    return true
                } else {
                    $image setImage [$image2 getImage]
                }
            }
        }
        return false
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args image image2
        $image init [$image2 getImage]
            return
        }
        return [next {*}$args]
    }
    

    method creatImage {key} {
        set inputStream [[my jget resourceUtil] getResourceAsStream $key]
        set image [[::ImageFactory::getInstance] createImageFromInputStream $inputStream]
        $image setName $key
        return $image
    }
    
    method get {args} {
        if {[llength $args] == 3} {
            lassign $args caller width height
        set foundIndex [my getIndexWH $width $height]
        set image [my getFromAvailable $foundIndex $width $height]
        if {[expr {$image eq [::NullImage::staticGet_NULL_IMAGE]}]} {
            my jset volume [expr {[my jget volume] + [jint [expr {$width * $height}]]}]
            if {[expr {[my jget volume] > 32000}]} {
                [my jget tsUtil] gc
                my jset volume 0
            }
            set image [my createImage $caller $width $height]
            if {[expr {[my jget nextIndex] > [jint [expr {[[my jget widths] length] - 1}]]}]} {
                if {[expr {$foundIndex == [expr {-1}]}]} {
                    set foundIndex [my jget nextIndex]
                    [my jget widths] set [my jget nextIndex] $width
                    [my jget heights] set [my jget nextIndex] $height
                    my jpostinc nextIndex 1
                }
                [[my jget listOfList] get $foundIndex] add $image
            }
        }
        return $image
            return
        }
        return [next {*}$args]
    }
    

    method getWithKey {key} {
        my variable tsUtil commonStrings
        set image [my getImage $key]
        if {[expr {$image eq [::NullImage::staticGet_NULL_IMAGE]}]} {
            set inputStream {}
            try {
                set image [my createImageFromInputStream $key $inputStream]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put "Exception: Trying Again After GC" [self] [$commonStrings jget GET] $e
                [my jget logUtil] putF [jstr [[[::StringMaker new] append "InputStream: "] append [[::StringUtil::getInstance] toString1 $inputStream]]] [self] [$commonStrings jget GET]
                $tsUtil gc
                $tsUtil gc
                [my jget logUtil] putF [::Memory::getInfo] [self] [$commonStrings jget GET]
                ::Thread::sleep 100
                set image [my createImageFromInputStream $key $inputStream]
            }
            [my jget hashtable] put $key $image
        }
        return $image
    }
    
    method getIndex {args} {
        if {[llength $args] == 1} {
            lassign $args key
        set gdResources [::GDResources::getInstance]
        set resourceStringArray [$gdResources jget resourceStringArray]
        set size [$resourceStringArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[$resourceStringArray get $index] eq $key}]} {
                return $index
            }
        }
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "unable to find key: "] append [[::StringUtil::getInstance] toString1 $key]]] [self] [[my jget commonStrings] jget RUN]
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    
    method createImageFromInputStream {args} {
        if {[llength $args] == 2} {
            lassign $args key inputStream
        set gdLazyResources [::GDLazyResources::getInstance]
        set resourceStringArray [$gdLazyResources jget requiredResourcesBeforeLoadingArray]
        set size [$resourceStringArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {$key eq [$resourceStringArray get $index]}]} {
                return [my creatImage $key]
            }
        }
        my runTask
        set index [my getIndex $key]
        set width [[$gdLazyResources jget imageResourceWidthArray] get $index]
        set height [[$gdLazyResources jget imageResourceHeightArray] get $index]
        set image [my createImageLater $key $width $height]
        set jmonitorN100608 [my jget lock]
        ::JThreads::enter $jmonitorN100608
        try {
            [my jget loadList] add $image
        } finally {::JThreads::leave $jmonitorN100608}
        return $image
            return
        }
        return [next {*}$args]
    }
    

    method createImageLater {key width height} {
        return [::Image::createImageLater $key $width $height]
    }
    

    method getAssociated {lazyImageRotationAnimation} {
        my variable loadAfterList
        set list [::BasicArrayListD new]
        set jmonitorN100984 [my jget lock]
        ::JThreads::enter $jmonitorN100984
        try {
            set lazyImageRotationAnimation2 {}
            set size [$loadAfterList size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set lazyImageRotationAnimation2 [$loadAfterList get $index]
                if {[expr {[$lazyImageRotationAnimation2 jget instanceId] == [$lazyImageRotationAnimation jget instanceId]}]} {
                    $list add $lazyImageRotationAnimation2
                }
            }
            set size2 [$list size]
            for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
                $loadAfterList remove [$list get $index]
            }
        } finally {::JThreads::leave $jmonitorN100984}
        return $list
    }
    
    method add {args} {
        if {[llength $args] == 1} {
            lassign $args lazyImageRotationAnimation
        set jmonitorN101539 [my jget lock]
        ::JThreads::enter $jmonitorN101539
        try {
            [my jget loadAfterList] add $lazyImageRotationAnimation
        } finally {::JThreads::leave $jmonitorN101539}
            return
        }
        return [next {*}$args]
    }
    

    method insertFirst {lazyImageRotationAnimation} {
        my variable loadNowList
        if {[$loadNowList contains $lazyImageRotationAnimation]} {
        } else {
            set jmonitorN101689 [my jget lock]
            ::JThreads::enter $jmonitorN101689
            try {
                $loadNowList add $lazyImageRotationAnimation
                [my jget loadAfterList] remove $lazyImageRotationAnimation
            } finally {::JThreads::leave $jmonitorN101689}
        }
        my runTask
    }
    

    method progressEnded {} {
        my jset progressEnded true
    }
    

    method runTask {} {
        [my jget processor] process
    }
    

    method initProgress {} {
        my variable firstTime
        if {$firstTime} {
            my jset firstTime false
        }
    }
    

    method isLazy {} {
        return true
    }
}
jregisterclass {org.allbinary.image.ImageCache} ::ImageCache

namespace eval ::ImageCache {
    variable NULL_IMAGE_CACHEValue {}
    variable NULL_IMAGE_CACHESet 0
    proc staticGet_NULL_IMAGE_CACHE {} {
        variable NULL_IMAGE_CACHEValue
        variable NULL_IMAGE_CACHESet
        if {!$NULL_IMAGE_CACHESet} {
            set NULL_IMAGE_CACHESet 1
            set NULL_IMAGE_CACHEValue [::ImageCache new]
        }
        return $NULL_IMAGE_CACHEValue
    }
    proc staticSet_NULL_IMAGE_CACHE {value} {
        variable NULL_IMAGE_CACHEValue
        variable NULL_IMAGE_CACHESet
        set NULL_IMAGE_CACHESet 1
        set NULL_IMAGE_CACHEValue $value
    }
}

if {[info object isa class ::ImageCache_NotHTMLProcessor]} {
    oo::define ::ImageCache_NotHTMLProcessor superclass ::Processor
} else {
oo::class create ::ImageCache_NotHTMLProcessor {
    superclass ::Processor
}
}

oo::define ::ImageCache_NotHTMLProcessor {
    method initDefaults_ImageCache_NotHTMLProcessor {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageCache_NotHTMLProcessor {} {
            
        return
    }
        
        method process {args} {
        if {[llength $args] == 0} {
            [[my jget jouter] jget concurrentImageLoadingProcessor] runTask
            return
        }
        return [next {*}$args]
    }
        
    constructor {jouter} {
        my initDefaults_ImageCache_NotHTMLProcessor
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.image.ImageCache_NotHTMLProcessor} ::ImageCache_NotHTMLProcessor

namespace eval ::ImageCache_NotHTMLProcessor {
}

if {[info object isa class ::ImageCache_NotHTMLEndProcessor]} {
    oo::define ::ImageCache_NotHTMLEndProcessor superclass ::Processor
} else {
oo::class create ::ImageCache_NotHTMLEndProcessor {
    superclass ::Processor
}
}

oo::define ::ImageCache_NotHTMLEndProcessor {
    method initDefaults_ImageCache_NotHTMLEndProcessor {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageCache_NotHTMLEndProcessor {} {
            
        return
    }
        
        method process {args} {
        if {[llength $args] == 0} {
            set progressCanvas [::ProgressCanvasFactory::getInstance]
            $progressCanvas endIfPaintedSinceStart
            return
        }
        return [next {*}$args]
    }
        
    constructor {jouter} {
        my initDefaults_ImageCache_NotHTMLEndProcessor
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.image.ImageCache_NotHTMLEndProcessor} ::ImageCache_NotHTMLEndProcessor

namespace eval ::ImageCache_NotHTMLEndProcessor {
}

if {[info object isa class ::ImageCache_HTMLEndProcessor]} {
    oo::define ::ImageCache_HTMLEndProcessor superclass ::Processor
} else {
oo::class create ::ImageCache_HTMLEndProcessor {
    superclass ::Processor
}
}

oo::define ::ImageCache_HTMLEndProcessor {
    method initDefaults_ImageCache_HTMLEndProcessor {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageCache_HTMLEndProcessor {} {
            
        return
    }
        
        method process {args} {
        if {[llength $args] == 0} {
        my variable jouter
            set size [[$jouter jget gdResources] jget currentLayoutRequiredTotal]
            if {[expr {$size == 0}]} {
                set progressCanvas [::ProgressCanvasFactory::getInstance]
                $progressCanvas endIfPaintedSinceStart
            } elseif {[expr {[$jouter jget totalLoaded] > [jdiv $size 12]}]} {
                set progressCanvas [::ProgressCanvasFactory::getInstance]
                $progressCanvas endIfPaintedSinceStart
                $jouter jset endProcessor [::ImageCache_NotHTMLEndProcessor new $jouter]
            }
            return
        }
        return [next {*}$args]
    }
        
    constructor {jouter} {
        my initDefaults_ImageCache_HTMLEndProcessor
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.image.ImageCache_HTMLEndProcessor} ::ImageCache_HTMLEndProcessor

namespace eval ::ImageCache_HTMLEndProcessor {
}

if {[info object isa class ::ImageCache_FirstProcessor]} {
    oo::define ::ImageCache_FirstProcessor superclass ::Processor
} else {
oo::class create ::ImageCache_FirstProcessor {
    superclass ::Processor
}
}

oo::define ::ImageCache_FirstProcessor {
    method initDefaults_ImageCache_FirstProcessor {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageCache_FirstProcessor {} {
            
        return
    }
        
        method process {args} {
        if {[llength $args] == 0} {
            [my jget jouter] firstProcess
            return
        }
        return [next {*}$args]
    }
        
    constructor {jouter} {
        my initDefaults_ImageCache_FirstProcessor
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.image.ImageCache_FirstProcessor} ::ImageCache_FirstProcessor

namespace eval ::ImageCache_FirstProcessor {
}


