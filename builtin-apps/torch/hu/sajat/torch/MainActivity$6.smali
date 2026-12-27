.class Lhu/sajat/torch/MainActivity$6;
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


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;)V
    .registers 2

    .prologue
    .line 148
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$6;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 148
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$6;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$6;->this$0:Lhu/sajat/torch/MainActivity;

    # getter for: Lhu/sajat/torch/MainActivity;->maxLamp:I
    invoke-static {v1}, Lhu/sajat/torch/MainActivity;->access$1000(Lhu/sajat/torch/MainActivity;)I

    move-result v1

    # invokes: Lhu/sajat/torch/MainActivity;->presetLevel(I)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$900(Lhu/sajat/torch/MainActivity;I)V

    return-void
.end method
