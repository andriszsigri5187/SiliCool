.class Lhu/sajat/torch/MainActivity$19$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/torch/MainActivity$19;

.field final synthetic val$m:I

.field final synthetic val$r:Lhu/sajat/torch/MainActivity$Res;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity$19;ILhu/sajat/torch/MainActivity$Res;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 547
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iput p2, p0, Lhu/sajat/torch/MainActivity$19$1;->val$m:I

    iput-object p3, p0, Lhu/sajat/torch/MainActivity$19$1;->val$r:Lhu/sajat/torch/MainActivity$Res;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 549
    iget v0, p0, Lhu/sajat/torch/MainActivity$19$1;->val$m:I

    if-gtz v0, :cond_23

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-boolean v0, v0, Lhu/sajat/torch/MainActivity$19;->val$allowHot:Z

    if-nez v0, :cond_23

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->val$r:Lhu/sajat/torch/MainActivity$Res;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    const-string v1, "PROBE_HOT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 550
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v1, v1, Lhu/sajat/torch/MainActivity$19;->val$key:Ljava/lang/String;

    # invokes: Lhu/sajat/torch/MainActivity;->askHotProbe(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$4100(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 563
    :goto_22
    return-void

    .line 553
    :cond_23
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    # setter for: Lhu/sajat/torch/MainActivity;->probing:Z
    invoke-static {v0, v2}, Lhu/sajat/torch/MainActivity;->access$3802(Lhu/sajat/torch/MainActivity;Z)Z

    .line 554
    iget v0, p0, Lhu/sajat/torch/MainActivity$19$1;->val$m:I

    if-lez v0, :cond_84

    .line 555
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    const-string v1, "torch"

    invoke-virtual {v0, v1, v2}, Lhu/sajat/torch/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "probe_key"

    iget-object v2, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v2, v2, Lhu/sajat/torch/MainActivity$19;->val$key:Ljava/lang/String;

    .line 556
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "probe_max"

    iget v2, p0, Lhu/sajat/torch/MainActivity$19$1;->val$m:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 557
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    iget v1, p0, Lhu/sajat/torch/MainActivity$19$1;->val$m:I

    # invokes: Lhu/sajat/torch/MainActivity;->applyMax(I)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$3700(Lhu/sajat/torch/MainActivity;I)V

    .line 558
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "A maximum m\u00e9rve: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lhu/sajat/torch/MainActivity$19$1;->val$m:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 562
    :goto_7c
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->updateControls()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$4000(Lhu/sajat/torch/MainActivity;)V

    goto :goto_22

    .line 560
    :cond_84
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$19$1;->this$1:Lhu/sajat/torch/MainActivity$19;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$19;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$19$1;->val$r:Lhu/sajat/torch/MainActivity$Res;

    iget-object v1, v1, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    # invokes: Lhu/sajat/torch/MainActivity;->probeMessage(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$4200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    # invokes: Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    goto :goto_7c
.end method
