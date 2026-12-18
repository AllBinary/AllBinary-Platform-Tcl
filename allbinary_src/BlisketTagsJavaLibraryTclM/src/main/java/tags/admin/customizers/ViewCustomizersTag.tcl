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
# package tags.admin.customizers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::ViewCustomizersTag]} {
    oo::define ::ViewCustomizersTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::ViewCustomizersTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::ViewCustomizersTag {
    method initDefaults_ViewCustomizersTag {} {
    }
    method initFields_ViewCustomizersTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            my setName "Add Validation Customizers View"
            my setObjectFile "views.admin.customizers.CustomizersValidationView"
            return [my [jsupermethod [self class] doStartTag]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::StoreValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.admin.customizers.ViewCustomizersTag} ::ViewCustomizersTag

namespace eval ::ViewCustomizersTag {
}


