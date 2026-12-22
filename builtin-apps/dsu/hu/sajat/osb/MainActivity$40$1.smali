.class Lhu/sajat/osb/MainActivity$40$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$40;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$40;

.field final synthetic val$file:Landroid/net/Uri;

.field final synthetic val$saved:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$40;Ljava/lang/String;Landroid/net/Uri;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1840
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$40$1;->this$1:Lhu/sajat/osb/MainActivity$40;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$40$1;->val$saved:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$40$1;->val$file:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 1842
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$40$1;->this$1:Lhu/sajat/osb/MainActivity$40;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x0

    # invokes: Lhu/sajat/osb/MainActivity;->keepOn(Z)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$4000(Lhu/sajat/osb/MainActivity;Z)V

    .line 1843
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$40$1;->val$saved:Ljava/lang/String;

    invoke-static {v0}, Lhu/sajat/osb/Core;->usable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 1844
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$40$1;->this$1:Lhu/sajat/osb/MainActivity$40;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v1, "Let\u00f6ltve, de nem ismerem fel"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$40$1;->val$saved:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\nEz nem .img, .img.gz, .img.xz, .zip vagy .7z f\u00e1jl, ez\u00e9rt nem tudom bet\u00f6lteni."

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lhu/sajat/osb/MainActivity;->access$2000(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1847
    :goto_36
    return-void

    .line 1845
    :cond_37
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$40$1;->this$1:Lhu/sajat/osb/MainActivity$40;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->noRoot:Z
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$5100(Lhu/sajat/osb/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$40$1;->this$1:Lhu/sajat/osb/MainActivity$40;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$40$1;->val$file:Landroid/net/Uri;

    # invokes: Lhu/sajat/osb/MainActivity;->pickedNoRoot(Landroid/net/Uri;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$5200(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;)V

    goto :goto_36

    .line 1846
    :cond_4b
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$40$1;->this$1:Lhu/sajat/osb/MainActivity$40;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->check()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1000(Lhu/sajat/osb/MainActivity;)V

    goto :goto_36
.end method
