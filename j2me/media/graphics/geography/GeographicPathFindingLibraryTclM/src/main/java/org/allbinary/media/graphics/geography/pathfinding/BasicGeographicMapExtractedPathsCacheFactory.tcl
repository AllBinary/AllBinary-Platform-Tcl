# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseBasicArrayListCache}

if {[info object isa class ::BasicGeographicMapExtractedPathsCacheFactory]} {
    oo::define ::BasicGeographicMapExtractedPathsCacheFactory superclass ::BaseBasicArrayListCache
} else {
oo::class create ::BasicGeographicMapExtractedPathsCacheFactory {
    superclass ::BaseBasicArrayListCache
}
}

oo::define ::BasicGeographicMapExtractedPathsCacheFactory {
    method initDefaults_BasicGeographicMapExtractedPathsCacheFactory {} {
        my jset maxConcurrentPaths 0
        my jset maxPaths 0
    }
    method initFields_BasicGeographicMapExtractedPathsCacheFactory {} {
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicGeographicMapExtractedPathsCacheFactory
        next
        my initFields_BasicGeographicMapExtractedPathsCacheFactory
    }
    

    method init {maxConcurrentPaths maxPaths} {
        if {[expr {$maxConcurrentPaths != [my jget maxConcurrentPaths]}]} {
            for {set index $maxConcurrentPaths} {[expr {$index >= [my jget maxConcurrentPaths]}]} {jpostincr index -1} {
                [my jget list] add [::BasicArrayListS new $maxPaths]
            }
            my jset maxConcurrentPaths $maxConcurrentPaths
        }
        my jset maxPaths $maxPaths
    }
    

    method getPaths {} {
        if {[expr {[[my jget list] size] > 0}]} {
            return [[my jget list] removeAt 0]
        } else {
            return [::BasicArrayListS new [my jget maxPaths]]
        }
    }
    

    method release {list} {
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [::BasicGeographicMapExtractedPathCacheFactory::getInstance] release [$list get $index]
        }
        $list clear
        [my jget list] add $list
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory} ::BasicGeographicMapExtractedPathsCacheFactory

namespace eval ::BasicGeographicMapExtractedPathsCacheFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicGeographicMapExtractedPathsCacheFactory new]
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
        return [::BasicGeographicMapExtractedPathsCacheFactory::staticGet_instance]
    }
}


