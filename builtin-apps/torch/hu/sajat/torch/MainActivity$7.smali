.class Lhu/sajat/torch/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 159
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    iput p2, p0, Lhu/sajat/torch/MainActivity$7;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    const/4 v1, 0x3

    .line 161
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->led:I
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$1100(Lhu/sajat/torch/MainActivity;)I

    move-result v0

    if-ne v0, v1, :cond_22

    iget v0, p0, Lhu/sajat/torch/MainActivity$7;->val$idx:I

    if-eq v0, v1, :cond_22

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->lv0:I
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$000(Lhu/sajat/torch/MainActivity;)I

    move-result v1

    iget-object v2, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->lv1:I
    invoke-static {v2}, Lhu/sajat/torch/MainActivity;->access$100(Lhu/sajat/torch/MainActivity;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    # setter for: Lhu/sajat/torch/MainActivity;->level:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$202(Lhu/sajat/torch/MainActivity;I)I

    .line 162
    :cond_22
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    iget v1, p0, Lhu/sajat/torch/MainActivity$7;->val$idx:I

    # setter for: Lhu/sajat/torch/MainActivity;->led:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$1102(Lhu/sajat/torch/MainActivity;I)I

    .line 163
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->ledChips:[Landroid/widget/TextView;
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$1200(Lhu/sajat/torch/MainActivity;)[Landroid/widget/TextView;

    move-result-object v1

    iget v2, p0, Lhu/sajat/torch/MainActivity$7;->val$idx:I

    # invokes: Lhu/sajat/torch/MainActivity;->paintChips([Landroid/widget/TextView;I)V
    invoke-static {v0, v1, v2}, Lhu/sajat/torch/MainActivity;->access$1300(Lhu/sajat/torch/MainActivity;[Landroid/widget/TextView;I)V

    .line 164
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->showMode()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$1400(Lhu/sajat/torch/MainActivity;)V

    .line 165
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$7;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->reapply()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$1500(Lhu/sajat/torch/MainActivity;)V

    .line 166
    return-void
.end method
