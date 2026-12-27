.class Lhu/sajat/osb/MainActivity$16;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->themeRow()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 607
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$16;->this$0:Lhu/sajat/osb/MainActivity;

    iput p2, p0, Lhu/sajat/osb/MainActivity$16;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 608
    iget v0, p0, Lhu/sajat/osb/MainActivity$16;->val$idx:I

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$16;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v2, "osb"

    invoke-virtual {v1, v2, v3}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "theme"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eq v0, v1, :cond_1a

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$16;->this$0:Lhu/sajat/osb/MainActivity;

    iget v1, p0, Lhu/sajat/osb/MainActivity$16;->val$idx:I

    # invokes: Lhu/sajat/osb/MainActivity;->applyTheme(I)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1500(Lhu/sajat/osb/MainActivity;I)V

    :cond_1a
    return-void
.end method
