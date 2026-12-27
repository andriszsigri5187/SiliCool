.class Lhu/sajat/osb/MainActivity$37;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->fillIntro(ZIZZ)V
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
    .line 1555
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$37;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 1557
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$37;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v1, "osb"

    invoke-virtual {v0, v1, v3}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "seen"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1558
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$37;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->tabItems:[Landroid/widget/LinearLayout;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$4300(Lhu/sajat/osb/MainActivity;)[Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1559
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$37;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$4400(Lhu/sajat/osb/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x104

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lhu/sajat/osb/MainActivity$37$1;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$37$1;-><init>(Lhu/sajat/osb/MainActivity$37;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1564
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1565
    return-void
.end method
