# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseBasicArrayListCache}

if {[info object isa class ::BasicGeographicMapExtractedPathCacheFactory]} {
    oo::define ::BasicGeographicMapExtractedPathCacheFactory superclass ::BaseBasicArrayListCache
} else {
oo::class create ::BasicGeographicMapExtractedPathCacheFactory {
    superclass ::BaseBasicArrayListCache
}
}

oo::define ::BasicGeographicMapExtractedPathCacheFactory {
    method initDefaults_BasicGeographicMapExtractedPathCacheFactory {} {
        my jset maxConcurrentPaths 0
        my jset maxPaths 0
    }
    method initFields_BasicGeographicMapExtractedPathCacheFactory {} {
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicGeographicMapExtractedPathCacheFactory
        next
        my initFields_BasicGeographicMapExtractedPathCacheFactory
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
    

    method getPath {} {
        if {[expr {[[my jget list] size] > 0}]} {
            return [[my jget list] removeAt 0]
        } else {
            return [::BasicArrayListS new [my jget maxPaths]]
        }
    }
    

    method release {list} {
        $list clear
        [my jget list] add $list
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathCacheFactory} ::BasicGeographicMapExtractedPathCacheFactory

namespace eval ::BasicGeographicMapExtractedPathCacheFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicGeographicMapExtractedPathCacheFactory new]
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
        return [::BasicGeographicMapExtractedPathCacheFactory::staticGet_instance]
    }
}


