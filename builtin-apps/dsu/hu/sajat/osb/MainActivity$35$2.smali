.class Lhu/sajat/osb/MainActivity$35$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$35;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$35;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$35;)V
    .registers 2

    .prologue
    .line 1395
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$35$2;->this$1:Lhu/sajat/osb/MainActivity$35;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 1397
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$35$2;->this$1:Lhu/sajat/osb/MainActivity$35;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adb shell setprop persist.sys.fflag.override.settings_dynamic_system 1\nadb shell \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$35$2;->this$1:Lhu/sajat/osb/MainActivity$35;

    iget-object v2, v2, Lhu/sajat/osb/MainActivity$35;->val$command:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lhu/sajat/osb/MainActivity;->copy(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$4200(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    .line 1398
    return-void
.end method
