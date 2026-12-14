# Proguard rules for Nothing Dialer
-keep class com.nothing.** { *; }

# Shizuku UserService and AIDL interfaces (instantiated via reflection in remote process)
-keep class com.rkkvishva.nothing_dialer.shizuku.** { *; }
-keep public class * extends android.os.Binder implements android.os.IInterface {
    public <init>();
    public <init>(android.content.Context);
}
-keep class * implements android.os.IInterface {
    public static class Stub { *; }
}
-keepattributes *Annotation*, InnerClasses, Signature
