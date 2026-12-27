.class Lhu/sajat/osb/MainActivity$29;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->check()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;)V
    .registers 2

    .prologue
    .line 1088
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$29;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 1090
    const-string v0, "id -u; getprop ro.boot.flash.locked; getprop ro.boot.verifiedbootstate; getprop ro.boot.dynamic_partitions; pm path com.android.dynsystem >/dev/null && echo yes || echo no; uname -m"

    # invokes: Lhu/sajat/osb/MainActivity;->lines(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2300(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 1092
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1093
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x6

    if-lt v0, v1, :cond_a8

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a8

    const/4 v0, 0x1

    move v1, v0

    .line 1094
    :goto_27
    if-eqz v1, :cond_61

    .line 1095
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$29;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v5, "list.sh"

    # invokes: Lhu/sajat/osb/MainActivity;->copyAsset(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v5}, Lhu/sajat/osb/MainActivity;->access$2900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1096
    if-eqz v0, :cond_61

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "sh "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v0}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "/storage/emulated/0/Download"

    invoke-static {v5}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/osb/MainActivity;->lines(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2300(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1099
    :cond_61
    if-eqz v1, :cond_9d

    .line 1100
    const-string v0, "gsi_tool status 2>&1 | tail -n 1"

    # invokes: Lhu/sajat/osb/MainActivity;->lines(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2300(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1101
    iget-object v5, p0, Lhu/sajat/osb/MainActivity$29;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_ab

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    :goto_7f
    # setter for: Lhu/sajat/osb/MainActivity;->gsiStatus:Ljava/lang/String;
    invoke-static {v5, v0}, Lhu/sajat/osb/MainActivity;->access$3002(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1102
    const-string v0, "du -sh /data/gsi 2>/dev/null | cut -f1"

    # invokes: Lhu/sajat/osb/MainActivity;->lines(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2300(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1103
    iget-object v5, p0, Lhu/sajat/osb/MainActivity$29;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_ae

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_9a
    # setter for: Lhu/sajat/osb/MainActivity;->gsiSize:Ljava/lang/String;
    invoke-static {v5, v0}, Lhu/sajat/osb/MainActivity;->access$3102(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1105
    :cond_9d
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$29;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v2, Lhu/sajat/osb/MainActivity$29$1;

    invoke-direct {v2, p0, v1, v3, v4}, Lhu/sajat/osb/MainActivity$29$1;-><init>(Lhu/sajat/osb/MainActivity$29;ZLjava/util/List;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1108
    return-void

    :cond_a8
    move v1, v2

    .line 1093
    goto/16 :goto_27

    .line 1101
    :cond_ab
    const-string v0, ""

    goto :goto_7f

    .line 1103
    :cond_ae
    const-string v0, ""

    goto :goto_9a
.end method
