.class Lhu/sajat/torch/MainActivity$17;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;)V
    .registers 2

    .prologue
    .line 446
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/4 v7, 0x2

    const/4 v4, 0x0

    const/4 v1, 0x1

    .line 448
    const-string v0, "id -u"

    # invokes: Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    move-result-object v0

    .line 449
    iget v2, v0, Lhu/sajat/torch/MainActivity$Res;->code:I

    if-nez v2, :cond_a0

    const-string v2, "0"

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0

    move v2, v1

    .line 450
    :goto_18
    if-eqz v2, :cond_a3

    invoke-static {}, Lhu/sajat/torch/Torch;->read()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    move-result-object v0

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    # invokes: Lhu/sajat/torch/MainActivity;->parseCurrent(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$3200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 452
    :goto_28
    const-string v5, "?"

    const-string v6, "?"

    .line 453
    if-eqz v2, :cond_bc

    .line 454
    invoke-static {}, Lhu/sajat/torch/Torch;->support()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    move-result-object v0

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    const-string v5, "\n"

    const/4 v6, -0x1

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 455
    array-length v0, v6

    if-lez v0, :cond_a6

    const-string v0, "NODES_OK"

    aget-object v5, v6, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a6

    move v0, v1

    .line 456
    :goto_51
    array-length v5, v6

    if-le v5, v1, :cond_a8

    aget-object v5, v6, v1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_a8

    aget-object v5, v6, v1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 457
    :goto_66
    array-length v8, v6

    if-le v8, v7, :cond_ab

    aget-object v8, v6, v7

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_ab

    aget-object v6, v6, v7

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 459
    :goto_7b
    if-nez v2, :cond_ae

    .line 460
    :goto_7d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 461
    iget-object v6, p0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    new-instance v0, Lhu/sajat/torch/MainActivity$17$1;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/torch/MainActivity$17$1;-><init>(Lhu/sajat/torch/MainActivity$17;ZLjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v6, v0}, Lhu/sajat/torch/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 478
    return-void

    :cond_a0
    move v2, v4

    .line 449
    goto/16 :goto_18

    .line 450
    :cond_a3
    const-string v3, "\u2013"

    goto :goto_28

    :cond_a6
    move v0, v4

    .line 455
    goto :goto_51

    .line 456
    :cond_a8
    const-string v5, "?"

    goto :goto_66

    .line 457
    :cond_ab
    const-string v6, "?"

    goto :goto_7b

    .line 459
    :cond_ae
    if-nez v0, :cond_b2

    move v4, v1

    goto :goto_7d

    :cond_b2
    invoke-static {v5, v6}, Lhu/sajat/torch/Torch;->tested(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ba

    move v4, v7

    goto :goto_7d

    :cond_ba
    const/4 v4, 0x3

    goto :goto_7d

    :cond_bc
    move v0, v4

    goto :goto_7b
.end method
