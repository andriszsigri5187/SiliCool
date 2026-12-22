.class Lhu/sajat/torch/MainActivity$3;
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
    .line 145
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$3;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 145
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$3;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->off()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$800(Lhu/sajat/torch/MainActivity;)V

    return-void
.end method
