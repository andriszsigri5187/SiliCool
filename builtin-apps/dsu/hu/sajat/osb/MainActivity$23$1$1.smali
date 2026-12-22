.class Lhu/sajat/osb/MainActivity$23$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$23$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lhu/sajat/osb/MainActivity$23$1;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$23$1;)V
    .registers 2

    .prologue
    .line 854
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$23$1$1;->this$2:Lhu/sajat/osb/MainActivity$23$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 855
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$23$1$1;->this$2:Lhu/sajat/osb/MainActivity$23$1;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$23$1;->this$1:Lhu/sajat/osb/MainActivity$23;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$23;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$23$1$1;->this$2:Lhu/sajat/osb/MainActivity$23$1;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$23$1;->this$1:Lhu/sajat/osb/MainActivity$23;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$23;->val$path:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->load(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$2500(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    return-void
.end method
