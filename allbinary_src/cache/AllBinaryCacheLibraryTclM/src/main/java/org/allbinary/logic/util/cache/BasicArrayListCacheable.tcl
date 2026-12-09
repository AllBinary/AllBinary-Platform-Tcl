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
# package org.allbinary.logic.util.cache
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicArrayListD}

if {[info object isa class ::BasicArrayListCacheable]} {
    oo::define ::BasicArrayListCacheable superclass ::BasicArrayListD
} else {
oo::class create ::BasicArrayListCacheable {
    superclass ::BasicArrayListD
}
}

oo::define ::BasicArrayListCacheable {
    method initDefaults_BasicArrayListCacheable {} {
    }
    method initFields_BasicArrayListCacheable {} {
        return
    }

    constructor {} {
        my initDefaults_BasicArrayListCacheable
        next
        my initFields_BasicArrayListCacheable
    }
    

    method getKey {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}
jregisterclass {org.allbinary.logic.util.cache.BasicArrayListCacheable} ::BasicArrayListCacheable {::CacheableInterface}

namespace eval ::BasicArrayListCacheable {
}


