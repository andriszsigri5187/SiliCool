.class Lhu/sajat/osb/MainActivity$23;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->confirm(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 843
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$23;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$23;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$23;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 845
    const-wide/16 v2, 0x0

    .line 846
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wc -c < "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$23;->val$path:Ljava/lang/String;

    invoke-static {v1}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/osb/MainActivity;->lines(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2300(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 848
    :try_start_1f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_4a

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_33
    .catch Ljava/lang/NumberFormatException; {:try_start_1f .. :try_end_33} :catch_47

    move-result-wide v0

    .line 850
    :goto_34
    iget-object v2, p0, Lhu/sajat/osb/MainActivity$23;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$23;->val$name:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->preflight(Ljava/lang/String;J)Ljava/lang/String;
    invoke-static {v2, v3, v0, v1}, Lhu/sajat/osb/MainActivity;->access$2400(Lhu/sajat/osb/MainActivity;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    .line 851
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$23;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v2, Lhu/sajat/osb/MainActivity$23$1;

    invoke-direct {v2, p0, v0}, Lhu/sajat/osb/MainActivity$23$1;-><init>(Lhu/sajat/osb/MainActivity$23;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 859
    return-void

    .line 849
    :catch_47
    move-exception v0

    move-wide v0, v2

    goto :goto_34

    :cond_4a
    move-wide v0, v2

    goto :goto_34
.end method
