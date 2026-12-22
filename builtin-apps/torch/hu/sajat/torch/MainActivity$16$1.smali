.class Lhu/sajat/torch/MainActivity$16$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/torch/MainActivity$16;

.field final synthetic val$r:Lhu/sajat/torch/MainActivity$Res;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity$16;Lhu/sajat/torch/MainActivity$Res;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 435
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$16$1;->this$1:Lhu/sajat/torch/MainActivity$16;

    iput-object p2, p0, Lhu/sajat/torch/MainActivity$16$1;->val$r:Lhu/sajat/torch/MainActivity$Res;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 437
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$16$1;->this$1:Lhu/sajat/torch/MainActivity$16;

    iget-object v1, v0, Lhu/sajat/torch/MainActivity$16;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$16$1;->val$r:Lhu/sajat/torch/MainActivity$Res;

    iget v0, v0, Lhu/sajat/torch/MainActivity$Res;->code:I

    if-nez v0, :cond_10

    const-string v0, "L\u00e1mpa kikapcsolva."

    :goto_c
    # invokes: Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lhu/sajat/torch/MainActivity;->access$400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 438
    return-void

    .line 437
    :cond_10
    const-string v0, "Nem siker\u00fclt kikapcsolni. Van root hozz\u00e1f\u00e9r\u00e9s?"

    goto :goto_c
.end method
