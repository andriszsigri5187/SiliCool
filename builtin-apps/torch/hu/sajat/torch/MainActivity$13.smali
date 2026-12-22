.class Lhu/sajat/torch/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->requestLevel(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;

.field final synthetic val$a:I

.field final synthetic val$b:I

.field final synthetic val$want:I


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;III)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 365
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$13;->this$0:Lhu/sajat/torch/MainActivity;

    iput p2, p0, Lhu/sajat/torch/MainActivity$13;->val$want:I

    iput p3, p0, Lhu/sajat/torch/MainActivity$13;->val$a:I

    iput p4, p0, Lhu/sajat/torch/MainActivity$13;->val$b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 367
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$13;->this$0:Lhu/sajat/torch/MainActivity;

    iget v1, p0, Lhu/sajat/torch/MainActivity$13;->val$want:I

    # setter for: Lhu/sajat/torch/MainActivity;->level:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$202(Lhu/sajat/torch/MainActivity;I)I

    .line 368
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$13;->this$0:Lhu/sajat/torch/MainActivity;

    iget v1, p0, Lhu/sajat/torch/MainActivity$13;->val$a:I

    iget v2, p0, Lhu/sajat/torch/MainActivity$13;->val$b:I

    # invokes: Lhu/sajat/torch/MainActivity;->applyPair(II)V
    invoke-static {v0, v1, v2}, Lhu/sajat/torch/MainActivity;->access$2800(Lhu/sajat/torch/MainActivity;II)V

    .line 369
    return-void
.end method
