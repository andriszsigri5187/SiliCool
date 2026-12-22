.class Lhu/sajat/torch/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->makeSlider(I)Landroid/widget/SeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 247
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$11;->this$0:Lhu/sajat/torch/MainActivity;

    iput p2, p0, Lhu/sajat/torch/MainActivity$11;->val$which:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 6

    .prologue
    .line 249
    if-nez p3, :cond_3

    .line 252
    :goto_2
    return-void

    .line 250
    :cond_3
    iget v0, p0, Lhu/sajat/torch/MainActivity$11;->val$which:I

    if-nez v0, :cond_d

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$11;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->showSingle(I)V
    invoke-static {v0, p2}, Lhu/sajat/torch/MainActivity;->access$2300(Lhu/sajat/torch/MainActivity;I)V

    goto :goto_2

    .line 251
    :cond_d
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$11;->this$0:Lhu/sajat/torch/MainActivity;

    iget v1, p0, Lhu/sajat/torch/MainActivity$11;->val$which:I

    # invokes: Lhu/sajat/torch/MainActivity;->showSep(II)V
    invoke-static {v0, v1, p2}, Lhu/sajat/torch/MainActivity;->access$2400(Lhu/sajat/torch/MainActivity;II)V

    goto :goto_2
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .prologue
    .line 253
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 5

    .prologue
    .line 255
    iget v0, p0, Lhu/sajat/torch/MainActivity$11;->val$which:I

    if-nez v0, :cond_e

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$11;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    # invokes: Lhu/sajat/torch/MainActivity;->requestLevel(I)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$700(Lhu/sajat/torch/MainActivity;I)V

    .line 257
    :goto_d
    return-void

    .line 256
    :cond_e
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$11;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$11;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$2500(Lhu/sajat/torch/MainActivity;)Landroid/widget/SeekBar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    iget-object v2, p0, Lhu/sajat/torch/MainActivity$11;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;
    invoke-static {v2}, Lhu/sajat/torch/MainActivity;->access$2600(Lhu/sajat/torch/MainActivity;)Landroid/widget/SeekBar;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    # invokes: Lhu/sajat/torch/MainActivity;->requestPair(II)V
    invoke-static {v0, v1, v2}, Lhu/sajat/torch/MainActivity;->access$2700(Lhu/sajat/torch/MainActivity;II)V

    goto :goto_d
.end method
