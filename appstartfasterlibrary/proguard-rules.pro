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
# 仅对实际被引用的启动任务保留类名：
# 1. 未使用的 AppStartTask 子类仍可被 R8 正常移除（allowshrinking）
# 2. 阻止 R8 将不同 AppStartTask 子类合并为同一个 Class，避免触发 Duplicate task 异常
# 3. 保留任务类名可读性，便于排查启动耗时与异常日志；内部成员仍允许正常混淆与内联优化
-keepnames class * extends com.aice.appstartfaster.task.AppStartTask
