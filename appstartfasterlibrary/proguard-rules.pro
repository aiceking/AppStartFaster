# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile
# 仅保护实际被引用的 AppStartTask 子类不被合并，同时允许裁剪与改名混淆：
# 1. allowshrinking：未使用的 AppStartTask 子类仍可被 R8 正常移除
# 2. 未加 allowoptimization：阻止 R8 将不同 AppStartTask 子类横向合并为同一个 Class，避免触发 Duplicate task 异常
# 3. allowobfuscation：允许 R8 混淆任务类名，避免在宿主 Release DEX 中明文暴露业务任务类名；内部成员仍正常混淆与内联
-keep,allowshrinking,allowobfuscation class * extends com.aice.appstartfaster.task.AppStartTask
