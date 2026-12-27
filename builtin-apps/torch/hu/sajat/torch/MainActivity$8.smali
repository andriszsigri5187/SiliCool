.class Lhu/sajat/torch/MainActivity$8;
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
    .line 181
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$8;->this$0:Lhu/sajat/torch/MainActivity;

    iput p2, p0, Lhu/sajat/torch/MainActivity$8;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 183
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$8;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$8;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->timerValues:[I
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$1700(Lhu/sajat/torch/MainActivity;)[I

    move-result-object v1

    iget v2, p0, Lhu/sajat/torch/MainActivity$8;->val$idx:I

    aget v1, v1, v2

    # setter for: Lhu/sajat/torch/MainActivity;->secs:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$1602(Lhu/sajat/torch/MainActivity;I)I

    .line 184
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$8;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$8;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->timerChips:[Landroid/widget/TextView;
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$1800(Lhu/sajat/torch/MainActivity;)[Landroid/widget/TextView;

    move-result-object v1

    iget v2, p0, Lhu/sajat/torch/MainActivity$8;->val$idx:I

    # invokes: Lhu/sajat/torch/MainActivity;->paintChips([Landroid/widget/TextView;I)V
    invoke-static {v0, v1, v2}, Lhu/sajat/torch/MainActivity;->access$1300(Lhu/sajat/torch/MainActivity;[Landroid/widget/TextView;I)V

    .line 185
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$8;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->reapply()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$1500(Lhu/sajat/torch/MainActivity;)V

    .line 186
    return-void
.end method
