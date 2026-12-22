.class Lhu/sajat/torch/MainActivity$17$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/torch/MainActivity$17;

.field final synthetic val$cur:Ljava/lang/String;

.field final synthetic val$info:Ljava/lang/String;

.field final synthetic val$rooted:Z

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity$17;ZLjava/lang/String;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 461
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iput-boolean p2, p0, Lhu/sajat/torch/MainActivity$17$1;->val$rooted:Z

    iput-object p3, p0, Lhu/sajat/torch/MainActivity$17$1;->val$cur:Ljava/lang/String;

    iput p4, p0, Lhu/sajat/torch/MainActivity$17$1;->val$state:I

    iput-object p5, p0, Lhu/sajat/torch/MainActivity$17$1;->val$info:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 463
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->rootText:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$3300(Lhu/sajat/torch/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity$17$1;->val$rooted:Z

    if-eqz v0, :cond_8c

    const-string v0, "Root: rendben"

    :goto_f
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 465
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->rootText:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$3300(Lhu/sajat/torch/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity$17$1;->val$rooted:Z

    if-eqz v0, :cond_8f

    const v0, -0xb52180

    :goto_21
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 466
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->currentText:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$3400(Lhu/sajat/torch/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Jelenlegi: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lhu/sajat/torch/MainActivity$17$1;->val$cur:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 467
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    iget v2, p0, Lhu/sajat/torch/MainActivity$17$1;->val$state:I

    # setter for: Lhu/sajat/torch/MainActivity;->supportState:I
    invoke-static {v0, v2}, Lhu/sajat/torch/MainActivity;->access$3502(Lhu/sajat/torch/MainActivity;I)I

    .line 468
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity$17$1;->val$info:Ljava/lang/String;

    # setter for: Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;
    invoke-static {v0, v2}, Lhu/sajat/torch/MainActivity;->access$3602(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 469
    iget v0, p0, Lhu/sajat/torch/MainActivity$17$1;->val$state:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_84

    .line 470
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    const-string v2, "torch"

    invoke-virtual {v0, v2, v1}, Lhu/sajat/torch/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 471
    iget-object v2, p0, Lhu/sajat/torch/MainActivity$17$1;->val$info:Ljava/lang/String;

    const-string v3, "probe_key"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_93

    const-string v2, "probe_max"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 472
    :goto_7b
    if-lez v0, :cond_95

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v1, v1, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->applyMax(I)V
    invoke-static {v1, v0}, Lhu/sajat/torch/MainActivity;->access$3700(Lhu/sajat/torch/MainActivity;I)V

    .line 475
    :cond_84
    :goto_84
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->updateControls()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$4000(Lhu/sajat/torch/MainActivity;)V

    .line 476
    return-void

    .line 464
    :cond_8c
    const-string v0, "Nincs root hozz\u00e1f\u00e9r\u00e9s. A l\u00e1mpa vez\u00e9rl\u00e9s\u00e9hez root kell (Magisk vagy KernelSU)."

    goto :goto_f

    .line 465
    :cond_8f
    const v0, -0x78e8f

    goto :goto_21

    :cond_93
    move v0, v1

    .line 471
    goto :goto_7b

    .line 473
    :cond_95
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->probing:Z
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$3800(Lhu/sajat/torch/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_84

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$17$1;->this$1:Lhu/sajat/torch/MainActivity$17;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$17;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$17$1;->val$info:Ljava/lang/String;

    # invokes: Lhu/sajat/torch/MainActivity;->startProbe(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$3900(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    goto :goto_84
.end method
