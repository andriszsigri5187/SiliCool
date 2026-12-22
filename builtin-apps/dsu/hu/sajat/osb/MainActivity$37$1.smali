.class Lhu/sajat/osb/MainActivity$37$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$37;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$37;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$37;)V
    .registers 2

    .prologue
    .line 1559
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$37$1;->this$1:Lhu/sajat/osb/MainActivity$37;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1561
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$37$1;->this$1:Lhu/sajat/osb/MainActivity$37;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$37;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$4500(Lhu/sajat/osb/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$37$1;->this$1:Lhu/sajat/osb/MainActivity$37;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$37;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;
    invoke-static {v1}, Lhu/sajat/osb/MainActivity;->access$4400(Lhu/sajat/osb/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1562
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$37$1;->this$1:Lhu/sajat/osb/MainActivity$37;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$37;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x0

    # setter for: Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$4402(Lhu/sajat/osb/MainActivity;Landroid/widget/FrameLayout;)Landroid/widget/FrameLayout;

    .line 1563
    return-void
.end method
