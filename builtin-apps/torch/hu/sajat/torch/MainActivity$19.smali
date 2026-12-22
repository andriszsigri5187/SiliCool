.class Lhu/sajat/torch/MainActivity$19;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->runProbe(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;

.field final synthetic val$allowHot:Z

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;ZLjava/lang/String;)V
    .registers 4

    .prologue
    .line 543
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    iput-boolean p2, p0, Lhu/sajat/torch/MainActivity$19;->val$allowHot:Z

    iput-object p3, p0, Lhu/sajat/torch/MainActivity$19;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 545
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity$19;->val$allowHot:Z

    invoke-static {v0}, Lhu/sajat/torch/Torch;->probe(Z)Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    move-result-object v0

    .line 546
    iget-object v1, v0, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    invoke-static {v1}, Lhu/sajat/torch/Torch;->parseMax(Ljava/lang/String;)I

    move-result v1

    .line 547
    iget-object v2, p0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    new-instance v3, Lhu/sajat/torch/MainActivity$19$1;

    invoke-direct {v3, p0, v1, v0}, Lhu/sajat/torch/MainActivity$19$1;-><init>(Lhu/sajat/torch/MainActivity$19;ILhu/sajat/torch/MainActivity$Res;)V

    invoke-virtual {v2, v3}, Lhu/sajat/torch/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 565
    return-void
.end method
