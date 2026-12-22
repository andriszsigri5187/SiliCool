.class Lhu/sajat/torch/MainActivity$23;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/torch/MainActivity;->chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;

.field final synthetic val$tap:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 682
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$23;->this$0:Lhu/sajat/torch/MainActivity;

    iput-object p2, p0, Lhu/sajat/torch/MainActivity$23;->val$tap:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 683
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$23;->val$tap:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
