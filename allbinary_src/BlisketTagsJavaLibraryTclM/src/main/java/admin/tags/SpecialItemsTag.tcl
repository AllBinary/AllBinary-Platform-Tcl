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

if {[info object isa class ::SpecialItemsTag]} {
    oo::define ::SpecialItemsTag superclass ::TableTag
} else {
oo::class create ::SpecialItemsTag {
    superclass ::TableTag
}
}

oo::define ::SpecialItemsTag {
    method initDefaults_SpecialItemsTag {} {
    }
    method initFields_SpecialItemsTag {} {
        return
    }
    
    constructor {} {
        next
        my setTagHelperFactory [::SpecialItemsHelperFactory new]
        my setTagRequestHelperFactory [::SpecialItemsRequestHelperFactory new]
    }
}
jregisterclass {admin.tags.SpecialItemsTag} ::SpecialItemsTag

namespace eval ::SpecialItemsTag {
}


