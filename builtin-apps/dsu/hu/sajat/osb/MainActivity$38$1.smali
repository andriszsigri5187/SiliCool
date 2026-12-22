.class Lhu/sajat/osb/MainActivity$38$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$38;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$38;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$38;)V
    .registers 2

    .prologue
    .line 1663
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$38$1;->this$1:Lhu/sajat/osb/MainActivity$38;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 1664
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$38$1;->this$1:Lhu/sajat/osb/MainActivity$38;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$38;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v1, "R\u00e9gi el\u0151k\u00e9sz\u00edtett k\u00e9p t\u00f6r\u00f6lve"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
