# Generated Code Do Not Modify
# package org.allbinary.layer

if {[info object isa class ::LayerManager]} {
    oo::define ::LayerManager superclass ::JObject
} else {
oo::class create ::LayerManager {
    superclass ::JObject
}
}

oo::define ::LayerManager {
    method initDefaults_LayerManager {} {
        my jset logUtil {}
        my jset commonStrings {}
        my jset systemWrapper {}
        my jset tsUtil {}
        my jset layerManagerLogging {}
        my jset list {}
        my jset anyType {}
    }
    method initFields_LayerManager {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset systemWrapper [::ABSystemWrapper::getInstance]
        my jset tsUtil [::TsUtil::getInstance]
        
        my jset list [::BasicArrayListD new]
        my jset anyType [::SynchObject new]
        return
    }
    
    constructor {layerManagerLogging} {
        my initDefaults_LayerManager
        next
        my initFields_LayerManager
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset layerManagerLogging $layerManagerLogging
    }
    

    method contains {layerInterface} {
        return [[my jget list] contains $layerInterface]
    }
    

    method update {layerInterface} {
        set had [[my jget list] remove $layerInterface]
        if {$had} {
            set nextLayerInterface {}
            set size [[my jget list] size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set nextLayerInterface [[my jget list] get $index]
                if {[expr {[$layerInterface getZP] > [$nextLayerInterface getZP]}]} {
                    [my jget list] addAt $index $layerInterface
                    return
                }
            }
            [my jget list] add $layerInterface
        }
    }
    

    method insert {layerInterface} {
        set nextLayerInterface {}
        set size [[my jget list] size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextLayerInterface [[my jget list] get $index]
            if {[expr {[$layerInterface getZP] > [$nextLayerInterface getZP]}]} {
                my appendAt $layerInterface $index
                return
            }
        }
        my append $layerInterface
    }
    

    method append {layerInterface} {
        [my jget layerManagerLogging] append $layerInterface
        [my jget list] add $layerInterface
    }
    

    method appendAt {layerInterface index} {
        [my jget layerManagerLogging] appendAt $layerInterface $index
        [my jget list] addAt $index $layerInterface
    }
    

    method remove {layerInterface} {
        set jmonitorN72520 [my jget anyType]
        ::JThreads::enter $jmonitorN72520
        try {
            [my jget layerManagerLogging] remove $layerInterface
            set result [[my jget list] remove $layerInterface]
            [my jget layerManagerLogging] removeResult [self] $layerInterface $result
        } finally {::JThreads::leave $jmonitorN72520}
    }
    

    method getLayerAt {index} {
        return [[[my jget list] jget objectArray] get $index]
    }
    

    method getSize {} {
        return [[my jget list] size]
    }
    

    method cleanup {} {
        set jmonitorN72893 [my jget anyType]
        ::JThreads::enter $jmonitorN72893
        try {
            [my jget list] clear
            [my jget layerManagerLogging] clear
            [my jget tsUtil] gc
            [my jget tsUtil] gc
        } finally {::JThreads::leave $jmonitorN72893}
    }
    

    method paint {g x y} {
        set jmonitorN73047 [my jget anyType]
        ::JThreads::enter $jmonitorN73047
        try {
            set comp {}
            for {set index [[my jget list] size]} {[expr {[jpreincr index -1] >= 0}]} {} {
                set comp [[[my jget list] jget objectArray] get $index]
                if {[expr {[expr {$comp ne {}}] && [$comp isVisible]}]} {
                    $comp paint $g
                }
            }
        } finally {::JThreads::leave $jmonitorN73047}
    }
}
jregisterclass {org.allbinary.layer.LayerManager} ::LayerManager

namespace eval ::LayerManager {
}


