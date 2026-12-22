.class Lhu/sajat/torch/MainActivity$15;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->applyPair(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;

.field final synthetic val$cmd:Ljava/lang/String;

.field final synthetic val$timer:I

.field final synthetic val$token:I

.field final synthetic val$what:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 6

    .prologue
    .line 406
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    iput-object p2, p0, Lhu/sajat/torch/MainActivity$15;->val$cmd:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/torch/MainActivity$15;->val$what:Ljava/lang/String;

    iput p4, p0, Lhu/sajat/torch/MainActivity$15;->val$timer:I

    iput p5, p0, Lhu/sajat/torch/MainActivity$15;->val$token:I

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 408
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15;->val$cmd:Ljava/lang/String;

    # invokes: Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    move-result-object v0

    .line 409
    iget-object v1, p0, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    new-instance v2, Lhu/sajat/torch/MainActivity$15$1;

    invoke-direct {v2, p0, v0}, Lhu/sajat/torch/MainActivity$15$1;-><init>(Lhu/sajat/torch/MainActivity$15;Lhu/sajat/torch/MainActivity$Res;)V

    invoke-virtual {v1, v2}, Lhu/sajat/torch/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 420
    return-void
.end method
