.class Lhu/sajat/osb/MainActivity$20;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->removeFile(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 746
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$20;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$20;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 748
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->busy:Z
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1600(Lhu/sajat/osb/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->toast()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1700(Lhu/sajat/osb/MainActivity;)V

    .line 760
    :goto_d
    return-void

    .line 749
    :cond_e
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x1

    # setter for: Lhu/sajat/osb/MainActivity;->busy:Z
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1602(Lhu/sajat/osb/MainActivity;Z)Z

    .line 750
    new-instance v0, Lhu/sajat/osb/MainActivity$20$1;

    invoke-direct {v0, p0}, Lhu/sajat/osb/MainActivity$20$1;-><init>(Lhu/sajat/osb/MainActivity$20;)V

    .line 759
    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity$20$1;->start()V

    goto :goto_d
.end method
