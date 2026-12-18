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
# package tags.transform.info
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TableTag}

if {[info object isa class ::TransformInfoTableTag]} {
    oo::define ::TransformInfoTableTag superclass ::TableTag
} else {
oo::class create ::TransformInfoTableTag {
    superclass ::TableTag
}
}

oo::define ::TransformInfoTableTag {
    method initDefaults_TransformInfoTableTag {} {
    }
    method initFields_TransformInfoTableTag {} {
        return
    }
    
    constructor {} {
        next
        my setTagHelperFactory [::TransformInfoHelperFactory new]
    }
}
jregisterclass {tags.transform.info.TransformInfoTableTag} ::TransformInfoTableTag

namespace eval ::TransformInfoTableTag {
}


