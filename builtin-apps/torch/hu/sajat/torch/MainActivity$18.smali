.class Lhu/sajat/torch/MainActivity$18;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->applyMax(I)V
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
    .line 499
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$18;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 501
    invoke-static {}, Lhu/sajat/torch/Torch;->keepCmd()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    .line 502
    return-void
.end method
