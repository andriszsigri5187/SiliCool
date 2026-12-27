.class Lhu/sajat/torch/MainActivity$14;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->requestPair(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;

.field final synthetic val$ca:I

.field final synthetic val$cb:I


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 381
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$14;->this$0:Lhu/sajat/torch/MainActivity;

    iput p2, p0, Lhu/sajat/torch/MainActivity$14;->val$ca:I

    iput p3, p0, Lhu/sajat/torch/MainActivity$14;->val$cb:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 383
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$14;->this$0:Lhu/sajat/torch/MainActivity;

    iget v1, p0, Lhu/sajat/torch/MainActivity$14;->val$ca:I

    iget v2, p0, Lhu/sajat/torch/MainActivity$14;->val$cb:I

    # invokes: Lhu/sajat/torch/MainActivity;->applyPair(II)V
    invoke-static {v0, v1, v2}, Lhu/sajat/torch/MainActivity;->access$2800(Lhu/sajat/torch/MainActivity;II)V

    .line 384
    return-void
.end method
