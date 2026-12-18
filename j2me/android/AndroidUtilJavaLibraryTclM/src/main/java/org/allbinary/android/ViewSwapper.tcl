# Generated Code Do Not Modify
# package org.allbinary.android

if {[info object isa class ::ViewSwapper]} {
    oo::define ::ViewSwapper superclass ::JObject
} else {
oo::class create ::ViewSwapper {
    superclass ::JObject
}
}

oo::define ::ViewSwapper {
    method initDefaults_ViewSwapper {} {
        my variable rootViewId activity currentMainViewId mainViewArray topViewArray
        set rootViewId 0
        set activity {}
        set currentMainViewId 0
        set mainViewArray {}
        set topViewArray {}
    }
    method initFields_ViewSwapper {} {
        
        
        my jset currentMainViewId [expr {-1}]
        my jset mainViewArray [::ViewSwapper::staticGet_NULL_VIEW_ARRAY]
        my jset topViewArray [::ViewSwapper::staticGet_NULL_VIEW_ARRAY]
        return
    }
    
    constructor {activity rootViewId} {
        my initDefaults_ViewSwapper
        next
        my initFields_ViewSwapper
        my jset activity $activity
        my jset rootViewId $rootViewId
    }
    

    method setMainViews {viewArray} {
        my jset mainViewArray $viewArray
    }
    

    method setTopViewArray {topViewArray} {
        my jset topViewArray $topViewArray
    }
    

    method setMainView {id} {
        my variable currentMainViewId mainViewArray topViewArray
        set viewGroup [[my jget activity] findViewById [my jget rootViewId]]
        if {[expr {$id != $currentMainViewId}]} {
            for {set index 0} {[expr {$index < [$topViewArray length]}]} {jpostincr index 1} {
                $viewGroup removeView [$topViewArray get $index]
            }
            for {set index 0} {[expr {$index < [$mainViewArray length]}]} {jpostincr index 1} {
                if {[expr {$id != [[$mainViewArray get $index] getId]}]} {
                    $viewGroup removeView [$mainViewArray get $index]
                }
            }
            for {set index 0} {[expr {$index < [$mainViewArray length]}]} {jpostincr index 1} {
                if {[expr {$id == [[$mainViewArray get $index] getId]}]} {
                    $viewGroup addView [$mainViewArray get $index]
                    my jset currentMainViewId $id
                }
            }
            for {set index 0} {[expr {$index < [$topViewArray length]}]} {jpostincr index 1} {
                $viewGroup addView [$topViewArray get $index]
            }
        }
    }
}
jregisterclass {org.allbinary.android.ViewSwapper} ::ViewSwapper

namespace eval ::ViewSwapper {
    variable NULL_VIEW_ARRAYValue {}
    variable NULL_VIEW_ARRAYSet 0
    proc staticGet_NULL_VIEW_ARRAY {} {
        variable NULL_VIEW_ARRAYValue
        variable NULL_VIEW_ARRAYSet
        if {!$NULL_VIEW_ARRAYSet} {
            set NULL_VIEW_ARRAYSet 1
            set NULL_VIEW_ARRAYValue [jarray 0 {} {ClassOrInterfaceType}]
        }
        return $NULL_VIEW_ARRAYValue
    }
    proc staticSet_NULL_VIEW_ARRAY {value} {
        variable NULL_VIEW_ARRAYValue
        variable NULL_VIEW_ARRAYSet
        set NULL_VIEW_ARRAYSet 1
        set NULL_VIEW_ARRAYValue $value
    }
}


