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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTagSupport}

if {[info object isa class ::MultipartRequestParamForwardTag]} {
    oo::define ::MultipartRequestParamForwardTag superclass ::CustomTagSupport
} else {
oo::class create ::MultipartRequestParamForwardTag {
    superclass ::CustomTagSupport
}
}

oo::define ::MultipartRequestParamForwardTag {
    method initDefaults_MultipartRequestParamForwardTag {} {
        my variable page command paramVector
        set page {}
        set command {}
        set paramVector {}
    }
    method initFields_MultipartRequestParamForwardTag {} {
        
        
        
        return
    }

    constructor {} {
        my initDefaults_MultipartRequestParamForwardTag
        next
    }
    

    method setPage {page} {
        my jset page $page
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method setParamVector {paramVector} {
        my jset paramVector $paramVector
    }
    

    method doStartTag {} {
        try {
            set parentTag [my getParent]
            [::ParentInventoryTagHelper::getInstance] isValid [self] $parentTag
            set hashMap [[::StdUtil::getInstance] createHashMap]
            $hashMap put [::AbTagData::staticGet_PARENT] $parentTag
            set multipartRequestParamForwardHelper [::MultipartRequestParamForwardHelper new $parentTag [my jget page] [my jget command] [my jget paramVector] [my jget pageContext]]
            $multipartRequestParamForwardHelper forward
            return [::Tag::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::Tag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.MultipartRequestParamForwardTag} ::MultipartRequestParamForwardTag

namespace eval ::MultipartRequestParamForwardTag {
}


