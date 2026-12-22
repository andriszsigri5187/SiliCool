.class Lhu/sajat/osb/MainActivity$32$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$32;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$32;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$32;)V
    .registers 2

    .prologue
    .line 1223
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$32$1;->this$1:Lhu/sajat/osb/MainActivity$32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 1225
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$32$1;->this$1:Lhu/sajat/osb/MainActivity$32;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$32;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://media/external/downloads"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "_display_name LIKE ?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "osb-dsu%"

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 1227
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$32$1;->this$1:Lhu/sajat/osb/MainActivity$32;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$32;->this$0:Lhu/sajat/osb/MainActivity;

    if-lez v0, :cond_30

    const-string v0, "T\u00f6r\u00f6lve"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_28
    invoke-static {v1, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1228
    return-void

    .line 1227
    :cond_30
    const-string v0, "Nincs mit t\u00f6r\u00f6lni"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_28
.end method
