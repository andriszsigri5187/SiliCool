.class Lhu/sajat/torch/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/torch/MainActivity;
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
    .line 214
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$9;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 216
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$9;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->readTemp()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$1900(Lhu/sajat/torch/MainActivity;)V

    .line 217
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$9;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2000(Lhu/sajat/torch/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 218
    return-void
.end method
