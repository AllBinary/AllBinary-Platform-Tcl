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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TableTag}

if {[info object isa class ::BasicOptionItemsTag]} {
    oo::define ::BasicOptionItemsTag superclass ::TableTag
} else {
oo::class create ::BasicOptionItemsTag {
    superclass ::TableTag
}
}

oo::define ::BasicOptionItemsTag {
    method initDefaults_BasicOptionItemsTag {} {
        my variable propertiesHashMap
        set propertiesHashMap {}
    }
    method initFields_BasicOptionItemsTag {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_BasicOptionItemsTag
        next
        my setTagHelperFactory [::BasicOptionItemsHelperFactory new]
        my setTagRequestHelperFactory [::BasicOptionItemsRequestHelperFactory new]
    }
}
jregisterclass {admin.tags.BasicOptionItemsTag} ::BasicOptionItemsTag

namespace eval ::BasicOptionItemsTag {
}


