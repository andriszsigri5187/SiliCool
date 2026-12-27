.class Lhu/sajat/osb/MainActivity$11;
.super Landroid/view/ViewOutlineProvider;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;)V
    .registers 2

    .prologue
    .line 412
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$11;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 413
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$11;->this$0:Lhu/sajat/osb/MainActivity;

    const/16 v2, 0xc

    # invokes: Lhu/sajat/osb/MainActivity;->dp(I)I
    invoke-static {v0, v2}, Lhu/sajat/osb/MainActivity;->access$200(Lhu/sajat/osb/MainActivity;I)I

    move-result v0

    int-to-float v5, v0

    move-object v0, p2

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
