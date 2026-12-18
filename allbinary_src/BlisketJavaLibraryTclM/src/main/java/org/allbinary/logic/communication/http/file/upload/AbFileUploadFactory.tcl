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
# package org.allbinary.logic.communication.http.file.upload

if {[info object isa class ::AbFileUploadFactory]} {
    oo::define ::AbFileUploadFactory superclass ::JObject
} else {
oo::class create ::AbFileUploadFactory {
    superclass ::JObject
}
}

oo::define ::AbFileUploadFactory {
    method initDefaults_AbFileUploadFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AbFileUploadFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_AbFileUploadFactory
        next
        my initFields_AbFileUploadFactory
    }
    

    method getFileItemStreamList {httpServletRequest} {
        try {
            set fileUpload [::AbFileUpload new [::AbFileItemFactory new]]
            set iterator [$fileUpload getItemIterator $httpServletRequest]
            set items [::ArrayList new]
            while {[$iterator hasNext]} {
                set fileItemStream [$iterator next]
                ::HttpFileUploadUtil::log $fileItemStream
                set fileItem [::AbFileItem new [$fileItemStream getName] [$fileItemStream getFieldName] [[::FileItemUtil::getInstance] getBytes $fileItemStream]]
                $items add $fileItem
            }
            return $items
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "get()" $e
            }
            ::error $e
        }
    }
    

    method getFileItemList {httpServletRequest} {
        try {
            set abFileUpload [::AbFileUpload new [::AbFileItemFactory new]]
            return [$abFileUpload parseRequest $httpServletRequest]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "get()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory} ::AbFileUploadFactory

namespace eval ::AbFileUploadFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbFileUploadFactory new]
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
        return [::AbFileUploadFactory::staticGet_instance]
    }
}


