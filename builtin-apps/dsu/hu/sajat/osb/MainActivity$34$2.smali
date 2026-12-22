.class Lhu/sajat/osb/MainActivity$34$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$34;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$34;

.field final synthetic val$image:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$34;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1362
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$34$2;->this$1:Lhu/sajat/osb/MainActivity$34;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$34$2;->val$image:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1364
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34$2;->this$1:Lhu/sajat/osb/MainActivity$34;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x0

    # setter for: Lhu/sajat/osb/MainActivity;->busy:Z
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1602(Lhu/sajat/osb/MainActivity;Z)Z

    .line 1365
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34$2;->this$1:Lhu/sajat/osb/MainActivity$34;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34$2;->val$image:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->load(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$2500(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    .line 1366
    return-void
.end method
