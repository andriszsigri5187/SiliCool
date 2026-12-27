.class Lhu/sajat/torch/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;)V
    .registers 2

    .prologue
    .line 129
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .prologue
    .line 131
    if-eqz p3, :cond_7

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->showWarm(I)V
    invoke-static {v0, p2}, Lhu/sajat/torch/MainActivity;->access$500(Lhu/sajat/torch/MainActivity;I)V

    .line 132
    :cond_7
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .prologue
    .line 133
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 4

    .prologue
    .line 135
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    # setter for: Lhu/sajat/torch/MainActivity;->warm:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$602(Lhu/sajat/torch/MainActivity;I)I

    .line 136
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->level:I
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$200(Lhu/sajat/torch/MainActivity;)I

    move-result v0

    if-lez v0, :cond_1d

    iget-object v0, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->level:I
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$200(Lhu/sajat/torch/MainActivity;)I

    move-result v1

    # invokes: Lhu/sajat/torch/MainActivity;->requestLevel(I)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$700(Lhu/sajat/torch/MainActivity;I)V

    .line 138
    :goto_1c
    return-void

    .line 137
    :cond_1d
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$2;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->warm:I
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$600(Lhu/sajat/torch/MainActivity;)I

    move-result v1

    # invokes: Lhu/sajat/torch/MainActivity;->showWarm(I)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$500(Lhu/sajat/torch/MainActivity;I)V

    goto :goto_1c
.end method
