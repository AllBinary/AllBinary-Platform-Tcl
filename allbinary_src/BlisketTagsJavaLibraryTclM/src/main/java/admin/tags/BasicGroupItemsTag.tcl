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

if {[info object isa class ::BasicGroupItemsTag]} {
    oo::define ::BasicGroupItemsTag superclass ::TableTag
} else {
oo::class create ::BasicGroupItemsTag {
    superclass ::TableTag
}
}

oo::define ::BasicGroupItemsTag {
    method initDefaults_BasicGroupItemsTag {} {
        my variable propertiesHashMap
        set propertiesHashMap {}
    }
    method initFields_BasicGroupItemsTag {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_BasicGroupItemsTag
        next
        my setTagHelperFactory [::BasicGroupItemsHelperFactory new]
        my setTagRequestHelperFactory [::BasicGroupItemsRequestHelperFactory new]
    }
}
jregisterclass {admin.tags.BasicGroupItemsTag} ::BasicGroupItemsTag

namespace eval ::BasicGroupItemsTag {
}


