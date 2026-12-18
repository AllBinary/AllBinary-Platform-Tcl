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
# package views.admin.inventory.download
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DownloadableInventoryItemView}

if {[info object isa class ::NewValidationView]} {
    oo::define ::NewValidationView superclass ::DownloadableInventoryItemView
} else {
oo::class create ::NewValidationView {
    superclass ::DownloadableInventoryItemView
}
}

oo::define ::NewValidationView {
    method initDefaults_NewValidationView {} {
    }
    method initFields_NewValidationView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset itemInterface [::BasicItem new]
        my jset downloadableItem [::DownloadableItem new [[my jget itemInterface] getId]]
    }
    

    method isValid {} {
        try {
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return "Error Creating New Downloadable Item"
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.inventory.download.NewValidationView} ::NewValidationView {::ValidationComponentInterface}

namespace eval ::NewValidationView {
}


