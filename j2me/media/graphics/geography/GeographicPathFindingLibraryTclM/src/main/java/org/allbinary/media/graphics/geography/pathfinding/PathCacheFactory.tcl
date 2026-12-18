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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::PathCacheFactory]} {
    oo::define ::PathCacheFactory superclass ::JObject
} else {
oo::class create ::PathCacheFactory {
    superclass ::JObject
}
}

oo::define ::PathCacheFactory {
    method initDefaults_PathCacheFactory {} {
        my variable basicArrayListUtil hashtable
        set basicArrayListUtil {}
        set hashtable {}
    }
    method initFields_PathCacheFactory {} {
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        return
    }
    
    constructor {} {
        my initDefaults_PathCacheFactory
        next
        my initFields_PathCacheFactory
    }
    
    

    method getSize {} {
        return [[my jget hashtable] size]
    }
    

    method add {pathId list} {
        [my jget hashtable] put $pathId $list
    }
    

    method remove {pathId} {
        [my jget hashtable] remove $pathId
    }
    

    method removeAll {} {
        my variable hashtable
        $hashtable clear
        if {[expr {[$hashtable size] > 0}]} {
            ::error [jexception Exception "Did not clear"]
        }
    }
    

    method getOrCreate {pathIdInteger} {
        set listCanBeNull [[my jget hashtable] get $pathIdInteger]
        if {[expr {$listCanBeNull eq {}}]} {
            set listCanBeNull [[my jget basicArrayListUtil] getImmutableInstance]
        }
        return $listCanBeNull
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory} ::PathCacheFactory

namespace eval ::PathCacheFactory {
    variable pathFactoryValue {}
    variable pathFactorySet 0
    proc staticGet_pathFactory {} {
        variable pathFactoryValue
        variable pathFactorySet
        if {!$pathFactorySet} {
            set pathFactorySet 1
            set pathFactoryValue [::PathCacheFactory new]
        }
        return $pathFactoryValue
    }
    proc staticSet_pathFactory {value} {
        variable pathFactoryValue
        variable pathFactorySet
        set pathFactorySet 1
        set pathFactoryValue $value
    }
    proc getInstance {} {
        return [::PathCacheFactory::staticGet_pathFactory]
    }
}


