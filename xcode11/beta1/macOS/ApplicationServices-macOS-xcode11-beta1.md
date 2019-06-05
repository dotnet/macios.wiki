#ApplicationServices.framework

``` diff
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Headers/ApplicationServices.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.r
--- /tmp/59329-18111/ApplicationServices.framework/Headers/ApplicationServices.r	2019-03-07 20:24:44.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.r	2019-05-28 17:39:19.000000000 -0700
@@ -23,10 +23,6 @@
 #include <HIServices/HIServices.r>
 #endif
 
-#ifndef __PRINTCORE_R__
-#include <PrintCore/PrintCore.r>
-#endif
-
 #ifndef __QD_R__
 #include <QD/QD.r>
 #endif
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Headers/module.map /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/module.map
--- /tmp/59329-18111/ApplicationServices.framework/Headers/module.map	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/module.map	2019-05-28 17:39:19.000000000 -0700
@@ -0,0 +1,104 @@
+framework module ApplicationServices [system] [extern_c] {
+  umbrella header "ApplicationServices.h"
+
+  export *
+  module * { 
+    export *
+  }
+
+	framework module Availability {
+		umbrella header "Availability.h"
+		export *
+		module * {
+			export *
+		}
+	}
+
+	framework module CoreServices {
+		umbrella header "CoreServices.h"
+		export *
+		module * {
+			export *
+		}
+	}
+
+  framework module ATS {
+    umbrella header "ATS.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module ColorSync {
+    umbrella header "ColorSync.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module CoreGraphics {
+    umbrella header "CoreGraphics.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module CoreText {
+    umbrella header "CoreText.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module HIServices {
+    umbrella header "HIServices.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module ImageIO {
+    umbrella header "ImageIO.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module LangAnalysis {
+    umbrella header "LangAnalysis.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module PrintCore.h {
+    umbrella header "PrintCore.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+  framework module QD {
+    umbrella header "QD.h"
+    export *
+    module * {
+      export *
+    }
+  }
+
+	framework module SpeechSynthesis.h {
+		umbrella header "SpeechSynthesis.h"
+		export *
+		module * {
+			export *
+		}
+	}
+}

```