# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

if {[info object isa class ::ImageIOUtil]} {
    oo::define ::ImageIOUtil superclass ::JObject
} else {
oo::class create ::ImageIOUtil {
    superclass ::JObject
}
}

oo::define ::ImageIOUtil {
    method initDefaults_ImageIOUtil {} {
    }
    method initFields_ImageIOUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.media.ImageIOUtil} ::ImageIOUtil

namespace eval ::ImageIOUtil {
    proc read {file} {
        return [::ImageIO::read [::AbFileNativeUtil::get $file]]
    }
    proc write {renderedImage name file} {
        return [::ImageIO::write $renderedImage $name [::AbFileNativeUtil::get $file]]
    }
}


