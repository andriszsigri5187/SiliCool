.class Lhu/sajat/osb/MainActivity$20$1;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$20;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$20;)V
    .registers 2

    .prologue
    .line 750
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$20$1;->this$1:Lhu/sajat/osb/MainActivity$20;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 752
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$20$1;->this$1:Lhu/sajat/osb/MainActivity$20;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$20;->val$path:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->removeCommand(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1800(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lhu/sajat/osb/MainActivity$20$1$1;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$20$1$1;-><init>(Lhu/sajat/osb/MainActivity$20$1;)V

    # invokes: Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1900(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    move-result v0

    .line 753
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$20$1;->this$1:Lhu/sajat/osb/MainActivity$20;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v2, 0x0

    # setter for: Lhu/sajat/osb/MainActivity;->busy:Z
    invoke-static {v1, v2}, Lhu/sajat/osb/MainActivity;->access$1602(Lhu/sajat/osb/MainActivity;Z)Z

    .line 754
    if-eqz v0, :cond_2c

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$20$1;->this$1:Lhu/sajat/osb/MainActivity$20;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v1, "Nem siker\u00fclt t\u00f6r\u00f6lni"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$20$1;->this$1:Lhu/sajat/osb/MainActivity$20;

    iget-object v2, v2, Lhu/sajat/osb/MainActivity$20;->val$name:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lhu/sajat/osb/MainActivity;->access$2000(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 755
    :cond_2c
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$20$1;->this$1:Lhu/sajat/osb/MainActivity$20;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v1, Lhu/sajat/osb/MainActivity$20$1$2;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$20$1$2;-><init>(Lhu/sajat/osb/MainActivity$20$1;)V

    invoke-virtual {v0, v1}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 758
    return-void
.end method
