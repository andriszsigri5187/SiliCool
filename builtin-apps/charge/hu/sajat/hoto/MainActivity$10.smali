.class Lhu/sajat/hoto/MainActivity$10;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->check()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;)V
    .registers 2

    .prologue
    .line 204
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 207
    const-string v1, "[ -d /data/adb/modules/thermal_charge_tweak ] && echo INST; [ -f /data/adb/modules/thermal_charge_tweak/remove ] && echo REMOVING; [ -f /data/adb/modules/thermal_charge_tweak/disable ] && echo DISABLED; cat /data/adb/modules/thermal_charge_tweak/config.conf 2>/dev/null; echo END"

    new-instance v2, Lhu/sajat/hoto/MainActivity$10$1;

    invoke-direct {v2, p0, v0}, Lhu/sajat/hoto/MainActivity$10$1;-><init>(Lhu/sajat/hoto/MainActivity$10;Ljava/lang/StringBuilder;)V

    # invokes: Lhu/sajat/hoto/MainActivity;->su(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I
    invoke-static {v1, v2}, Lhu/sajat/hoto/MainActivity;->access$1100(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I

    move-result v1

    .line 210
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 211
    iget-object v3, p0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    if-ltz v1, :cond_52

    const-string v0, "END"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_52

    const/4 v0, 0x1

    :goto_21
    # setter for: Lhu/sajat/hoto/MainActivity;->rootOk:Z
    invoke-static {v3, v0}, Lhu/sajat/hoto/MainActivity;->access$1202(Lhu/sajat/hoto/MainActivity;Z)Z

    .line 212
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v1, "INST"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    # setter for: Lhu/sajat/hoto/MainActivity;->installed:Z
    invoke-static {v0, v1}, Lhu/sajat/hoto/MainActivity;->access$1302(Lhu/sajat/hoto/MainActivity;Z)Z

    .line 213
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->installed:Z
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1300(Lhu/sajat/hoto/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-static {v2}, Lhu/sajat/hoto/Conf;->parse(Ljava/lang/String;)Lhu/sajat/hoto/Conf;

    move-result-object v0

    .line 214
    :goto_3b
    const-string v1, "REMOVING"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "DISABLED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 215
    iget-object v3, p0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    new-instance v4, Lhu/sajat/hoto/MainActivity$10$2;

    invoke-direct {v4, p0, v1, v2, v0}, Lhu/sajat/hoto/MainActivity$10$2;-><init>(Lhu/sajat/hoto/MainActivity$10;ZZLhu/sajat/hoto/Conf;)V

    invoke-virtual {v3, v4}, Lhu/sajat/hoto/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 232
    return-void

    .line 211
    :cond_52
    const/4 v0, 0x0

    goto :goto_21

    .line 213
    :cond_54
    const/4 v0, 0x0

    goto :goto_3b
.end method
