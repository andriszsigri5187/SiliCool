.class Lhu/sajat/torch/MainActivity$20;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->askHotProbe(Ljava/lang/String;)V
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
    .line 585
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$20;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    .prologue
    .line 587
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$20;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->declineHotProbe()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$4300(Lhu/sajat/torch/MainActivity;)V

    .line 588
    return-void
.end method
