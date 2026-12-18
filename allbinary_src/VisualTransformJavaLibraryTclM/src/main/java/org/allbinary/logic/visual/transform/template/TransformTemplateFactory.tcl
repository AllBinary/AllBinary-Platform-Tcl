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
# package org.allbinary.logic.visual.transform.template

if {[info object isa class ::TransformTemplateFactory]} {
    oo::define ::TransformTemplateFactory superclass ::JObject
} else {
oo::class create ::TransformTemplateFactory {
    superclass ::JObject
}
}

oo::define ::TransformTemplateFactory {
    method initDefaults_TransformTemplateFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformTemplateFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformTemplateFactory
        next
        my initFields_TransformTemplateFactory
    }
    

    method getInstance {abeClientInformation templateName propertiesHashMap pageContext} {
        try {
            set transformInfoEntity [::TransformInfoEntityBuilder::getInstance]
            set transformInfoInterface [$transformInfoEntity get $templateName $propertiesHashMap $pageContext]
            return [[::TransformInfoObjectFactory::getInstance] getInstance $abeClientInformation $transformInfoInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed To Get Instance"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                [my jget logUtil] put [string cat [string cat $error $templateName] "->TemplateFactory"] [self] "getInstance(viewName, HashMap, PageContext)" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.TransformTemplateFactory} ::TransformTemplateFactory

namespace eval ::TransformTemplateFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformTemplateFactory new]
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
        return [::TransformTemplateFactory::staticGet_instance]
    }
}


