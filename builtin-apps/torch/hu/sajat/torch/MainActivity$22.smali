.class Lhu/sajat/torch/MainActivity$22;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 575
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$22;->this$0:Lhu/sajat/torch/MainActivity;

    iput-object p2, p0, Lhu/sajat/torch/MainActivity$22;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 577
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$22;->this$0:Lhu/sajat/torch/MainActivity;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity$22;->val$key:Ljava/lang/String;

    const/4 v2, 0x1

    # invokes: Lhu/sajat/torch/MainActivity;->runProbe(Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2}, Lhu/sajat/torch/MainActivity;->access$4400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;Z)V

    .line 578
    return-void
.end method
