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
        my variable logUtil commonStrings systemWrapper tsUtil layerManagerLogging list anyType
        set logUtil {}
        set commonStrings {}
        set systemWrapper {}
        set tsUtil {}
        set layerManagerLogging {}
        set list {}
        set anyType {}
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
        my variable list
        set had [$list remove $layerInterface]
        if {$had} {
            set nextLayerInterface {}
            set size [$list size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set nextLayerInterface [$list get $index]
                if {[expr {[$layerInterface getZP] > [$nextLayerInterface getZP]}]} {
                    $list addAt $index $layerInterface
                    return
                }
            }
            $list add $layerInterface
        }
    }
    

    method insert {layerInterface} {
        my variable list
        set nextLayerInterface {}
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextLayerInterface [$list get $index]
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
        my variable layerManagerLogging
        set jmonitorN72535 [my jget anyType]
        ::JThreads::enter $jmonitorN72535
        try {
            $layerManagerLogging remove $layerInterface
            set result [[my jget list] remove $layerInterface]
            $layerManagerLogging removeResult [self] $layerInterface $result
        } finally {::JThreads::leave $jmonitorN72535}
    }
    

    method getLayerAt {index} {
        return [[[my jget list] jget objectArray] get $index]
    }
    

    method getSize {} {
        return [[my jget list] size]
    }
    

    method cleanup {} {
        my variable tsUtil
        set jmonitorN72908 [my jget anyType]
        ::JThreads::enter $jmonitorN72908
        try {
            [my jget list] clear
            [my jget layerManagerLogging] clear
            $tsUtil gc
            $tsUtil gc
        } finally {::JThreads::leave $jmonitorN72908}
    }
    

    method paint {g x y} {
        my variable list
        set jmonitorN73062 [my jget anyType]
        ::JThreads::enter $jmonitorN73062
        try {
            set comp {}
            for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
                set comp [[$list jget objectArray] get $index]
                if {[expr {[expr {$comp ne {}}] && [$comp isVisible]}]} {
                    $comp paint $g
                }
            }
        } finally {::JThreads::leave $jmonitorN73062}
    }
}
jregisterclass {org.allbinary.layer.LayerManager} ::LayerManager

namespace eval ::LayerManager {
}


