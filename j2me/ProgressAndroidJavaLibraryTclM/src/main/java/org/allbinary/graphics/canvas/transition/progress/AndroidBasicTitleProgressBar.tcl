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
# package org.allbinary.graphics.canvas.transition.progress
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProgressCanvas}

if {[info object isa class ::AndroidBasicTitleProgressBar]} {
    oo::define ::AndroidBasicTitleProgressBar superclass ::ProgressCanvas
} else {
oo::class create ::AndroidBasicTitleProgressBar {
    superclass ::ProgressCanvas
}
}

oo::define ::AndroidBasicTitleProgressBar {
    method initDefaults_AndroidBasicTitleProgressBar {} {
        my variable showTitleProgressBarRunnable dismissTitleProgressBarRunnable titleProgressDialogPortionSetProgressRunnable titleProgressDialogSetProgressRunnable midletActivity portion IMAGE image animation
        set showTitleProgressBarRunnable {}
        set dismissTitleProgressBarRunnable {}
        set titleProgressDialogPortionSetProgressRunnable {}
        set titleProgressDialogSetProgressRunnable {}
        set midletActivity {}
        set portion 0
        set IMAGE {}
        set image {}
        set animation {}
    }
    method initFields_AndroidBasicTitleProgressBar {} {
        my jset showTitleProgressBarRunnable [::NullRunnable::getInstance]
        my jset dismissTitleProgressBarRunnable [::NullRunnable::getInstance]
        my jset titleProgressDialogPortionSetProgressRunnable [::NullRunnable::getInstance]
        my jset titleProgressDialogSetProgressRunnable [::NullRunnable::getInstance]
        my jset midletActivity [::AndroidUtil::staticGet_NULL_ACTIVITY]
        my jset portion 0
        my jset IMAGE [jarray 4 {} {ClassOrInterfaceType}]
        my jset image [::NullImage::staticGet_NULL_IMAGE]
        my jset animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        return
    }
    
    constructor {title backgroundBasicColor foregroundBasicColor} {
        my initDefaults_AndroidBasicTitleProgressBar
        next $title $backgroundBasicColor $foregroundBasicColor
        my initFields_AndroidBasicTitleProgressBar
        my init
        [::DisplayChangeEventHandler::getInstance] addListenerInterface [self]
        set size [[my jget IMAGE] length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget IMAGE] set $index [::NullImage::staticGet_NULL_IMAGE]
        }
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        try {
            if {[expr {[::AndroidBasicTitleProgressBar::staticGet_background] != 0}]} {
                [::ResourceUtil::getInstance] addResource [::AndroidBasicTitleProgressBar::staticGet_RESOURCE] [::AndroidBasicTitleProgressBar::staticGet_background]
                ::GameFeatureImageCacheFactory::init
                my jset image [[::ImageCacheFactory::getInstance] getWithKey [::AndroidBasicTitleProgressBar::staticGet_RESOURCE]]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget INIT] $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method initActivity {activity} {
        my variable midletActivity
        try {
            if {[expr {$midletActivity ne $activity}]} {
                my jset midletActivity $activity
                my jset showTitleProgressBarRunnable [::ShowTitleProgressBarRunnable new $midletActivity [self]]
                my jset dismissTitleProgressBarRunnable [::DismissTitleProgressBarRunnable new $midletActivity [self]]
                my jset titleProgressDialogSetProgressRunnable [::TitleProgressBarSetProgressRunnable new $midletActivity [self]]
                my jset titleProgressDialogPortionSetProgressRunnable [::TitleProgressBarPortionSetProgressRunnable new $midletActivity [self]]
                my loadProgressImages
            }
            my updateCurrent
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget INIT] $e
        }
    }
    

    method updateCurrent {} {
        my variable animation
        try {
            if {[expr {![my isBackground]}]} {
                my jset animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
            } elseif {[expr {[::AndroidBasicTitleProgressBar::staticGet_background] != 0}]} {
                set displayInfo [::DisplayInfoSingleton::getInstance]
                set currentImage {}
                if {[$displayInfo isPortrait]} {
                    set currentImage [my getImage 0]
                } else {
                    set currentImage [my getImage 2]
                }
                if {[expr {$currentImage eq {}}]} {
                    my jset animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
                } else {
                    my jset animation [::ImageAnimation new $currentImage [::AnimationBehavior::getInstance]]
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget UPDATE] $e
        }
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onDisplayChangeEvent {displayChangeEvent} {
        try {
            my loadProgressImages
            my updateCurrent
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] putF [string cat [[my jget commonStrings] jget EXCEPTION_LABEL] [[::ExceptionUtil::getInstance] getStackTrace $e]] [self] [[my jget canvasStrings] jget ON_DISPLAY_CHANGE_EVENT]
            my jset animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        }
    }
    

    method loadProgressImages {} {
        my variable animation
        try {
            set displayInfo [::DisplayInfoSingleton::getInstance]
            set lastWidth [$displayInfo getLastWidth]
            set lastHeight [$displayInfo getLastHeight]
            if {[$displayInfo isPortraitWH $lastWidth $lastHeight]} {
                my setImages 0 $lastWidth $lastHeight
            } else {
                my setImages 2 $lastWidth $lastHeight
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] putF [string cat "IllegalArgumentException " [[::ExceptionUtil::getInstance] getStackTrace $e]] [self] "loadProgressImages"
            my jset animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        }
    }
    

    method isInitialized {} {
        if {[expr {[my jget midletActivity] ne [::AndroidUtil::staticGet_NULL_ACTIVITY]}]} {
            return true
        } else {
            return false
        }
    }
    

    method start {} {
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget START_METHOD_NAME]
            my [jsupermethod [self class] start]
            [my jget midletActivity] runOnUiThread [my jget showTitleProgressBarRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget START_METHOD_NAME] $e
        }
    }
    

    method end {} {
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget END_METHOD_NAME]
            [my jget midletActivity] runOnUiThread [my jget dismissTitleProgressBarRunnable]
            my [jsupermethod [self class] end]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget END_METHOD_NAME] $e
        }
    }
    

    method addEarlyPortion {value text index} {
        my variable midletActivity
        try {
            my jset portion $value
            my [jsupermethod [self class] addEarlyPortion] $value $text $index
            if {[expr {$midletActivity ne [::AndroidUtil::staticGet_NULL_ACTIVITY]}]} {
                $midletActivity runOnUiThread [my jget titleProgressDialogPortionSetProgressRunnable]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [my jget ADD_PORTION] $e
        }
    }
    

    method addPortion {value text index} {
        try {
            my jset portion $value
            my [jsupermethod [self class] addPortion] $value $text $index
            [my jget midletActivity] runOnUiThread [my jget titleProgressDialogPortionSetProgressRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [my jget ADD_PORTION] $e
        }
    }
    

    method addNormalPortion {value text} {
        try {
            my jset portion $value
            my [jsupermethod [self class] addNormalPortion] $value $text
            [my jget midletActivity] runOnUiThread [my jget titleProgressDialogPortionSetProgressRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [my jget ADD_PORTION] $e
        }
    }
    

    method setValue {value} {
        try {
            my [jsupermethod [self class] setValue] $value
            [my jget midletActivity] runOnUiThread [my jget titleProgressDialogSetProgressRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "setValue" $e
        }
    }
    

    method waitUntilDisplayed {} {
    }
    

    method setImages {index lastWidth lastHeight} {
        my variable IMAGE
        set image [my jget image]
        if {[expr {$image ne [::NullImage::staticGet_NULL_IMAGE]}]} {
            if {[[::Features::getInstance] isFeature [[::MainFeatureFactory::getInstance] jget FULL_SCREEN]]} {
                if {[expr {[$IMAGE get $index] eq [::NullImage::staticGet_NULL_IMAGE]}]} {
                    $IMAGE set $index [[::ImageScaleUtil::getInstance] createImage2 [::ImageCacheFactory::getInstance] $image [expr {double($lastWidth)}] [expr {double([$image getWidth])}] [expr {[expr {double($lastHeight)}] - 20.0}] [expr {double([$image getHeight])}] false]
                }
            } else {
                set nextIndex [jint [expr {$index + 1}]]
                if {[expr {[$IMAGE get $nextIndex] eq [::NullImage::staticGet_NULL_IMAGE]}]} {
                    $IMAGE set $nextIndex [[::ImageScaleUtil::getInstance] createImage2 [::ImageCacheFactory::getInstance] $image [expr {double($lastWidth)}] [expr {double([$image getWidth])}] [expr {[expr {double($lastHeight)}] - 28.0}] [expr {double([$image getHeight])}] false]
                }
            }
        }
    }
    

    method initOpenGL {graphics} {
        my variable IMAGE
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget INIT]
        my jset image [[::GameFeatureImageCacheFactory::getInstance] getWithKey [::AndroidBasicTitleProgressBar::staticGet_RESOURCE]]
        set preResourceImageUtil [::PreResourceImageUtil::getInstance]
        set size [$IMAGE length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[$IMAGE get $index] ne [::NullImage::staticGet_NULL_IMAGE]}]} {
                $IMAGE set $index [$preResourceImageUtil encapsulate [$IMAGE get $index]]
            }
        }
        my updateCurrent
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable IMAGE
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget UPDATE]
        my initOpenGL $graphics
        my jset image [[::GameFeatureImageCacheFactory::getInstance] getWithKey [::AndroidBasicTitleProgressBar::staticGet_RESOURCE]]
        set preResourceImageUtil [::PreResourceImageUtil::getInstance]
        set size [$IMAGE length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[$IMAGE get $index] ne [::NullImage::staticGet_NULL_IMAGE]}]} {
                $preResourceImageUtil update $graphics [$IMAGE get $index]
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method getImage {args} {
        if {[llength $args] == 1} {
            lassign $args index
        my variable IMAGE
        set image [::NullImage::staticGet_NULL_IMAGE]
        if {[[::Features::getInstance] isFeature [[::MainFeatureFactory::getInstance] jget FULL_SCREEN]]} {
            set image [$IMAGE get $index]
        } else {
            set image [$IMAGE get [jint [expr {$index + 1}]]]
        }
        return $image
            return
        }
        return [next {*}$args]
    }
    

    method paint2 {graphics} {
        try {
            [my jget animation] paintXY $graphics 0 20
            my [jsupermethod [self class] paint2] $graphics
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget canvasStrings] jget PAINT] $e
        }
    }
    
    

    method setBackground {background} {
        my [jsupermethod [self class] setBackground] $background
        my updateCurrent
    }
    

    method setPortion {portion} {
        my jset portion $portion
    }
    

    method getPortion {} {
        return [my jget portion]
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar} ::AndroidBasicTitleProgressBar {::DisplayChangeEventListener}

namespace eval ::AndroidBasicTitleProgressBar {
    variable RESOURCEValue {}
    variable RESOURCESet 0
    proc staticGet_RESOURCE {} {
        variable RESOURCEValue
        variable RESOURCESet
        if {!$RESOURCESet} {
            set RESOURCESet 1
            set RESOURCEValue "ProgressImage"
        }
        return $RESOURCEValue
    }
    proc staticSet_RESOURCE {value} {
        variable RESOURCEValue
        variable RESOURCESet
        set RESOURCESet 1
        set RESOURCEValue $value
    }
    variable backgroundValue {}
    variable backgroundSet 0
    proc staticGet_background {} {
        variable backgroundValue
        variable backgroundSet
        if {!$backgroundSet} {
            set backgroundSet 1
            set backgroundValue 0
        }
        return $backgroundValue
    }
    proc staticSet_background {value} {
        variable backgroundValue
        variable backgroundSet
        set backgroundSet 1
        set backgroundValue $value
    }
    proc setBackgroundResource {background} {
        ::AndroidBasicTitleProgressBar::staticSet_background $background
    }
}


