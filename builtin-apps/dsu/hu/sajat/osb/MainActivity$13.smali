.class Lhu/sajat/osb/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->buildThemeStep()V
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
    .line 498
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$13;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 500
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$13;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v1, "osb"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "theme_done"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 501
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$13;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->recreate()V

    .line 502
    return-void
.end method
