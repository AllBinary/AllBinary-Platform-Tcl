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
# package org.allbinary.logic.io.file.visitor

if {[info object isa class ::BooleanFileVisitor]} {
    oo::define ::BooleanFileVisitor superclass ::JObject
} else {
oo::class create ::BooleanFileVisitor {
    superclass ::JObject
}
}

oo::define ::BooleanFileVisitor {
    method initDefaults_BooleanFileVisitor {} {
        my variable commonStrings filterStringBasicArrayList
        set commonStrings {}
        set filterStringBasicArrayList {}
    }
    method initFields_BooleanFileVisitor {} {
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {filterStringBasicArrayList} {
        my initDefaults_BooleanFileVisitor
        next
        my initFields_BooleanFileVisitor
        my setFilterStringBasicArrayList $filterStringBasicArrayList
        ::PreLogUtil::put [string cat "Filter BasicArrayList: " [jstr [my getFilterStringBasicArrayList]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    
    method visit {args} {
        if {[llength $args] == 1 && [joverload $args {Any}]} {
            lassign $args anyType
        return [my visit $anyType]
            return
        }
        if {[llength $args] == 1 && [joverload $args {AbFile}]} {
            lassign $args file
        set list [my getFilterStringBasicArrayList]
        set size [$list size]
        set nextFileFilterString {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextFileFilterString [$list get $index]
            if {[junbox [my visit $file $nextFileFilterString] booleanValue]} {
                return true
            }
        }
        return false
            return
        }
        if {[llength $args] == 2} {
            lassign $args file fileNameString
        return false
            return
        }
        return [next {*}$args]
    }
    
    

    method getFilterStringBasicArrayList {} {
        return [my jget filterStringBasicArrayList]
    }
    

    method setFilterStringBasicArrayList {filterStringBasicArrayList} {
        my jset filterStringBasicArrayList $filterStringBasicArrayList
    }
    
}
jregisterclass {org.allbinary.logic.io.file.visitor.BooleanFileVisitor} ::BooleanFileVisitor {::VisitorInterface}

namespace eval ::BooleanFileVisitor {
}


