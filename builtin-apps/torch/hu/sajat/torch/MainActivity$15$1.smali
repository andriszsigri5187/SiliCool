.class Lhu/sajat/torch/MainActivity$15$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/torch/MainActivity$15;

.field final synthetic val$r:Lhu/sajat/torch/MainActivity$Res;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity$15;Lhu/sajat/torch/MainActivity$Res;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 409
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iput-object p2, p0, Lhu/sajat/torch/MainActivity$15$1;->val$r:Lhu/sajat/torch/MainActivity$Res;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 411
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->val$r:Lhu/sajat/torch/MainActivity$Res;

    iget v0, v0, Lhu/sajat/torch/MainActivity$Res;->code:I

    if-eqz v0, :cond_17

    .line 412
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    const-string v1, "A l\u00e1mpa nem kapcsolt be. Ha a telefon t\u00falmelegedett, v\u00e1rj, am\u00edg leh\u0171l, \u00e9s pr\u00f3b\u00e1ld \u00fajra. Root n\u00e9lk\u00fcl sem megy."

    # invokes: Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 413
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->refresh()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2900(Lhu/sajat/torch/MainActivity;)V

    .line 418
    :cond_16
    :goto_16
    return-void

    .line 416
    :cond_17
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget-object v1, v0, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "L\u00e1mpa: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget-object v2, v2, Lhu/sajat/torch/MainActivity$15;->val$what:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget v0, v0, Lhu/sajat/torch/MainActivity$15;->val$timer:I

    if-lez v0, :cond_8f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget v3, v3, Lhu/sajat/torch/MainActivity$15;->val$timer:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " mp m\u00falva kikapcsol"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_51
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lhu/sajat/torch/MainActivity;->access$400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 417
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget v0, v0, Lhu/sajat/torch/MainActivity$15;->val$timer:I

    if-lez v0, :cond_16

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget v0, v0, Lhu/sajat/torch/MainActivity$15;->val$token:I

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget-object v1, v1, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->applyToken:I
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$3000(Lhu/sajat/torch/MainActivity;)I

    move-result v1

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$2000(Lhu/sajat/torch/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget-object v1, v1, Lhu/sajat/torch/MainActivity$15;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->timerDone:Ljava/lang/Runnable;
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$3100(Lhu/sajat/torch/MainActivity;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lhu/sajat/torch/MainActivity$15$1;->this$1:Lhu/sajat/torch/MainActivity$15;

    iget v2, v2, Lhu/sajat/torch/MainActivity$15;->val$timer:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x1f4

    add-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_16

    .line 416
    :cond_8f
    const-string v0, ""

    goto :goto_51
.end method
