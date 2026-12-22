.class Lhu/sajat/torch/MainActivity$10;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->readTemp()V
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
    .line 222
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$10;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 224
    invoke-static {}, Lhu/sajat/torch/Torch;->tempCmd()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    move-result-object v0

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    invoke-static {v0}, Lhu/sajat/torch/Torch;->parseTemp(Ljava/lang/String;)I

    move-result v0

    .line 225
    iget-object v1, p0, Lhu/sajat/torch/MainActivity$10;->this$0:Lhu/sajat/torch/MainActivity;

    new-instance v2, Lhu/sajat/torch/MainActivity$10$1;

    invoke-direct {v2, p0, v0}, Lhu/sajat/torch/MainActivity$10$1;-><init>(Lhu/sajat/torch/MainActivity$10;I)V

    invoke-virtual {v1, v2}, Lhu/sajat/torch/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 228
    return-void
.end method
