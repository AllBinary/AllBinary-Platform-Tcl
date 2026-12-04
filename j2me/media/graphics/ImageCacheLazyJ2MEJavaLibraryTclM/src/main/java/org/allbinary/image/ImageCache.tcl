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
    method initFields_ImageCache {} {
        my jset tsUtil {}
        my jset concurrentImageLoadingProcessor {}
        my jset commonStrings {}
        my jset commonSeps {}
        my jset resourceUtil {}
        my jset gameGlobalsFactory {}
        my jset gdResources {}
        my jset loadNowList {}
        my jset loadSoonList {}
        my jset loadList {}
        my jset loadAfterList {}
        my jset lock {}
        my jset firstTime false
        my jset totalLoaded 0
        my jset progressEnded false
        my jset hasAnyLazyAnimationFactories false
        my jset processor {}
        my jset endProcessor {}
        my jset LOAD_IMAGE_FOR_ANIMATION {}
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
        my jset processor [::ImageCache_FirstProcessor new]
        my jset endProcessor [::Processor::getInstance]
        my jset LOAD_IMAGE_FOR_ANIMATION "Load Image Animation"
        return
    }
    

    constructor {} {
        next
        my initFields_ImageCache
    }
    

    method firstProcess {} {
        set logUtil [::LogUtil::getInstance]
        set isHTML [::J2MEUtil::isHTML]
        if {$isHTML} {
            my jset processor [::Processor::getInstance]
            my jset endProcessor [::ImageCache_HTMLEndProcessor new]
        } else {
            my jset processor [::ImageCache_NotHTMLProcessor new]
            my jset endProcessor [::ImageCache_NotHTMLEndProcessor new]
            try {
                my runTask
            } on error {e} {
                $logUtil putF [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget END_METHOD_NAME]
            }
        }
    }
    

    method addListener {renderer} {
    }
    

    method waitForLoadNow {} {
        if {[my jget firstTime]} {
            set abToGBUtil [::ABToGBUtil::getInstance]
            set abCanvas [$abToGBUtil jget abCanvas]
            while {[expr {[expr {[[my jget loadNowList] isEmpty] && ([expr {[expr {![$abCanvas isInitialized]}] || ([expr {[$abCanvas isInitialized] && [my jget hasAnyLazyAnimationFactories]}])}])}] && [expr {![my jget progressEnded]}]}]} {
                ::Thread::sleep 120
            }
            my jset firstTime false
        }
    }
    

    method loadImageForAnimation {} {
        set lazyImageRotationAnimation {}
        if {1} {
            if {[[my jget loadNowList] isEmpty]} {
                [my jget endProcessor] process
                if {[[my jget loadSoonList] isEmpty]} {
                    if {[[my jget loadAfterList] isEmpty]} {
                        if {[my jget firstTime]} {
                        } elseif {[[my jget gameGlobalsFactory] jget newCanvas]} {
                        } else {
                            my loadNextImage
                        }
                        return
                    } else {
                        set lazyImageRotationAnimation [[my jget loadAfterList] get 0]
                        if {[my loadImageForLazyAnimation $lazyImageRotationAnimation]} {
                            [my jget loadAfterList] remove $lazyImageRotationAnimation
                        }
                    }
                } else {
                    set lazyImageRotationAnimation [[my jget loadSoonList] get 0]
                    if {[my loadImageForLazyAnimation $lazyImageRotationAnimation]} {
                        [my jget loadSoonList] remove $lazyImageRotationAnimation
                    }
                }
                return
            }
            set lazyImageRotationAnimation [[my jget loadNowList] get 0]
        }
        if {[my loadImageForLazyAnimation $lazyImageRotationAnimation]} {
            if {1} {
                [my jget loadNowList] remove $lazyImageRotationAnimation
            }
            if {[expr {[$lazyImageRotationAnimation jget layoutIndex] != 0}]} {
                set list [my getAssociated $lazyImageRotationAnimation]
                if {1} {
                    set size [$list size]
                    if {[expr {$size > 0}]} {
                        [my jget loadSoonList] addAllList $list
                    }
                }
            }
            set progressCanvas [::ProgressCanvasFactory::getInstance]
            set isHTML [::J2MEUtil::isHTML]
            if {[expr {[[my jget loadNowList] isEmpty] && ([expr {[expr {!$isHTML}] || [my jget firstTime]}])}]} {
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
        while {[expr {[expr {![[my jget loadAfterList] isEmpty]}] || [expr {![[my jget loadNowList] isEmpty]}]}]} {
            while {[expr {![[my jget loadNowList] isEmpty]}]} {
                my loadImageForAnimation
            }
            set lazyImageRotationAnimation {}
            if {1} {
                if {[expr {![[my jget loadAfterList] isEmpty]}]} {
                    set lazyImageRotationAnimation [[my jget loadAfterList] removeAt 0]
                }
            }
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
        set image {}
        if {1} {
            if {[expr {[[my jget loadList] size] == 0}]} {
                return
            }
            set image [[my jget loadList] removeAt 0]
        }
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
    

    method init {image image2} {
        $image init [$image2 getImage]
    }
    

    method creatImage {key} {
        set inputStream [[my jget resourceUtil] getResourceAsStream $key]
        set image [[::ImageFactory::getInstance] createImageFromInputStream $inputStream]
        $image setName $key
        return $image
    }
    

    method get {caller width height} {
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
    }
    

    method getWithKey {key} {
        set image [my getImage $key]
        if {[expr {$image eq [::NullImage::staticGet_NULL_IMAGE]}]} {
            set inputStream {}
            try {
                set image [my createImageFromInputStream $key $inputStream]
            } on error {e} {
                [my jget logUtil] put "Exception: Trying Again After GC" [self] [[my jget commonStrings] jget GET] $e
                [my jget logUtil] putF [[[[::StringMaker new] append "InputStream: "] append [[::StringUtil::getInstance] toString1 $inputStream]] toString] [self] [[my jget commonStrings] jget GET]
                [my jget tsUtil] gc
                [my jget tsUtil] gc
                [my jget logUtil] putF [::Memory::getInfo] [self] [[my jget commonStrings] jget GET]
                ::Thread::sleep 100
                set image [my createImageFromInputStream $key $inputStream]
            }
            [my jget hashtable] put $key $image
        }
        return $image
    }
    

    method getIndex {key} {
        set gdResources [::GDResources::getInstance]
        set resourceStringArray [$gdResources jget resourceStringArray]
        set size [$resourceStringArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[$resourceStringArray get $index] eq $key}]} {
                return $index
            }
        }
        [my jget logUtil] putF [[[[::StringMaker new] append "unable to find key: "] append [[::StringUtil::getInstance] toString1 $key]] toString] [self] [[my jget commonStrings] jget RUN]
        error [jexception RuntimeException {}]
    }
    

    method createImageFromInputStream {key inputStream} {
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
        if {1} {
            [my jget loadList] add $image
        }
        return $image
    }
    

    method createImageLater {key width height} {
        return [::Image::createImageLater $key $width $height]
    }
    

    method getAssociated {lazyImageRotationAnimation} {
        set list [::BasicArrayListD new]
        if {1} {
            set lazyImageRotationAnimation2 {}
            set size [[my jget loadAfterList] size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set lazyImageRotationAnimation2 [[my jget loadAfterList] get $index]
                if {[expr {[$lazyImageRotationAnimation2 jget instanceId] == [$lazyImageRotationAnimation jget instanceId]}]} {
                    $list add $lazyImageRotationAnimation2
                }
            }
            set size2 [$list size]
            for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
                [my jget loadAfterList] remove [$list get $index]
            }
        }
        return $list
    }
    

    method add {lazyImageRotationAnimation} {
        if {1} {
            [my jget loadAfterList] add $lazyImageRotationAnimation
        }
    }
    

    method insertFirst {lazyImageRotationAnimation} {
        if {[[my jget loadNowList] contains $lazyImageRotationAnimation]} {
        } else {
            if {1} {
                [my jget loadNowList] add $lazyImageRotationAnimation
                [my jget loadAfterList] remove $lazyImageRotationAnimation
            }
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
        if {[my jget firstTime]} {
            my jset firstTime false
        }
    }
    

    method isLazy {} {
        return true
    }
}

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
    method initFields_ImageCache_NotHTMLProcessor {} {
        return
    }

    constructor {} {
        next
        my initFields_ImageCache_NotHTMLProcessor
    }
        

        method process {} {
            [my jget concurrentImageLoadingProcessor] runTask
        }
}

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
    method initFields_ImageCache_NotHTMLEndProcessor {} {
        return
    }

    constructor {} {
        next
        my initFields_ImageCache_NotHTMLEndProcessor
    }
        

        method process {} {
            set progressCanvas [::ProgressCanvasFactory::getInstance]
            $progressCanvas endIfPaintedSinceStart
        }
}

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
    method initFields_ImageCache_HTMLEndProcessor {} {
        return
    }

    constructor {} {
        next
        my initFields_ImageCache_HTMLEndProcessor
    }
        

        method process {} {
            set size [[my jget gdResources] jget currentLayoutRequiredTotal]
            if {[expr {$size == 0}]} {
                set progressCanvas [::ProgressCanvasFactory::getInstance]
                $progressCanvas endIfPaintedSinceStart
            } elseif {[expr {[my jget totalLoaded] > [jdiv $size 12]}]} {
                set progressCanvas [::ProgressCanvasFactory::getInstance]
                $progressCanvas endIfPaintedSinceStart
                my jset endProcessor [::ImageCache_NotHTMLEndProcessor new]
            }
        }
}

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
    method initFields_ImageCache_FirstProcessor {} {
        return
    }

    constructor {} {
        next
        my initFields_ImageCache_FirstProcessor
    }
        

        method process {} {
            my firstProcess
        }
}

namespace eval ::ImageCache_FirstProcessor {
}


