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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTag}

if {[info object isa class ::TransformInfoTag]} {
    oo::define ::TransformInfoTag superclass ::ModifyTag
} else {
oo::class create ::TransformInfoTag {
    superclass ::ModifyTag
}
}

oo::define ::TransformInfoTag {
    method initDefaults_TransformInfoTag {} {
        my variable logUtil name storeName objectFile anyType objectConfigFile objectConfig templateFile template dataFile data type
        set logUtil {}
        set name {}
        set storeName {}
        set objectFile {}
        set anyType {}
        set objectConfigFile {}
        set objectConfig {}
        set templateFile {}
        set template {}
        set dataFile {}
        set data {}
        set type {}
    }
    method initFields_TransformInfoTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_TransformInfoTag
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TransformInfoTag_1 {*}$jctorArgs]
                next [::TransformInfoRequestHelperFactory new]
                my initFields_TransformInfoTag
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs tagHelperFactoryInterface
                lappend jctorCalls [list jctor_TransformInfoTag_2 {*}$jctorArgs]
                next $tagHelperFactoryInterface
                my initFields_TransformInfoTag
                break
            }
            ::error "No matching TransformInfoTag constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfoTag_1 {} {
        
    }
    
    method jctor_TransformInfoTag_2 {tagHelperFactoryInterface} {
        
    }
    

    method setName {value} {
        my variable name
        my jset name $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget NAME] $name
    }
    

    method setStoreName {value} {
        my variable storeName
        my jset storeName $value
        [my getPropertiesHashMap] put [[::StoreFrontData::getInstance] jget NAME] $storeName
    }
    

    method setObjectFile {value} {
        my variable objectFile
        my jset objectFile $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget OBJECTFILENAME] $objectFile
    }
    

    method setObject {value} {
        my variable anyType
        my jset anyType $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget OBJECT] $anyType
    }
    

    method setTemplateFile {value} {
        my variable templateFile
        my jset templateFile $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget TEMPLATEFILENAME] $templateFile
    }
    

    method setTemplate {value} {
        my variable template
        my jset template $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget TEMPLATE] $template
    }
    

    method setDataFile {value} {
        my variable dataFile
        my jset dataFile $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget DATAFILENAME] $dataFile
    }
    

    method setData {value} {
        my variable data
        my jset data $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget DATA] $data
    }
    

    method setObjectConfigFile {value} {
        my variable objectConfigFile
        my jset objectConfigFile $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget OBJECTCONFIGFILENAME] $objectConfigFile
    }
    

    method setObjectConfig {value} {
        my variable objectConfig
        my jset objectConfig $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget OBJECTCONFIG] $objectConfig
    }
    

    method setType {value} {
        my variable type
        my jset type $value
        [my getPropertiesHashMap] put [[::OutputTypeData::getInstance] jget NAME] $type
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [string cat "TransformInfoTag type set: " $type] [self] "setType"
        }
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getObjectFile {} {
        return [my jget objectFile]
    }
    

    method doStartTag {} {
        try {
            return [my [jsupermethod [self class] doStartTag]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::ModifyTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.transform.info.TransformInfoTag} ::TransformInfoTag

namespace eval ::TransformInfoTag {
}


