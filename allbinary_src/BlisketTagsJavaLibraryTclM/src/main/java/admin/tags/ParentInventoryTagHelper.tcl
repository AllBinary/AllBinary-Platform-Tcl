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

if {[info object isa class ::ParentInventoryTagHelper]} {
    oo::define ::ParentInventoryTagHelper superclass ::JObject
} else {
oo::class create ::ParentInventoryTagHelper {
    superclass ::JObject
}
}

oo::define ::ParentInventoryTagHelper {
    method initDefaults_ParentInventoryTagHelper {} {
    }
    method initFields_ParentInventoryTagHelper {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method isValid {tagClass parentTag} {
        if {[expr {$parentTag eq {}}]} {
            ::error [jexception Exception "Must have parent tag."]
        } elseif {[expr {![jinstanceof $parentTag ::HelperTag]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Must have at least a "
            $stringBuffer append "tags.HelperTag"
            $stringBuffer append " as parent"
            $stringBuffer append "and not: "
            $stringBuffer append [jclassname $parentTag]
            ::error [jexception Exception [jstr $stringBuffer]]
        }
    }
}
jregisterclass {admin.tags.ParentInventoryTagHelper} ::ParentInventoryTagHelper

namespace eval ::ParentInventoryTagHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ParentInventoryTagHelper new]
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
        return [::ParentInventoryTagHelper::staticGet_instance]
    }
}


