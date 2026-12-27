.class Lhu/sajat/torch/MainActivity$10$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/torch/MainActivity$10;

.field final synthetic val$t:I


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity$10;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 225
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$10$1;->this$1:Lhu/sajat/torch/MainActivity$10;

    iput p2, p0, Lhu/sajat/torch/MainActivity$10$1;->val$t:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 226
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$10$1;->this$1:Lhu/sajat/torch/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/torch/MainActivity$10;->this$0:Lhu/sajat/torch/MainActivity;

    iget v1, p0, Lhu/sajat/torch/MainActivity$10$1;->val$t:I

    # invokes: Lhu/sajat/torch/MainActivity;->showTemp(I)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$2200(Lhu/sajat/torch/MainActivity;I)V

    return-void
.end method
