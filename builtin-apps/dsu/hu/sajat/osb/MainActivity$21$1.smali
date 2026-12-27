.class Lhu/sajat/osb/MainActivity$21$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$21;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$21;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$21;)V
    .registers 2

    .prologue
    .line 774
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$21$1;->this$1:Lhu/sajat/osb/MainActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 775
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$21$1;->this$1:Lhu/sajat/osb/MainActivity$21;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$21;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$21$1;->this$1:Lhu/sajat/osb/MainActivity$21;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$21;->val$command:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->work(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$2100(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    return-void
.end method
