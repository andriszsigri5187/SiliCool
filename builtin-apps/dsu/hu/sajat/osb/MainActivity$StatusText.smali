.class Lhu/sajat/osb/MainActivity$StatusText;
.super Landroid/widget/TextView;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StatusText"
.end annotation


# instance fields
.field dot:Landroid/view/View;

.field final synthetic this$0:Lhu/sajat/osb/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 110
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$StatusText;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setTextColor(I)V
    .registers 5

    .prologue
    const v2, -0xa0c01

    .line 114
    invoke-super {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$StatusText;->dot:Landroid/view/View;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$StatusText;->dot:Landroid/view/View;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$StatusText;->this$0:Lhu/sajat/osb/MainActivity;

    if-ne p1, v2, :cond_14

    # getter for: Lhu/sajat/osb/MainActivity;->ACC:I
    invoke-static {}, Lhu/sajat/osb/MainActivity;->access$000()I

    move-result p1

    :cond_14
    # invokes: Lhu/sajat/osb/MainActivity;->oval(I)Landroid/graphics/drawable/GradientDrawable;
    invoke-static {v1, p1}, Lhu/sajat/osb/MainActivity;->access$100(Lhu/sajat/osb/MainActivity;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 116
    :cond_1b
    return-void
.end method
