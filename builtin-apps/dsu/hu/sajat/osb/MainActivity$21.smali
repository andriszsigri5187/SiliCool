.class Lhu/sajat/osb/MainActivity$21;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->action(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$command:Ljava/lang/String;

.field final synthetic val$warning:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 772
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$21;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$21;->val$command:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$21;->val$warning:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 774
    new-instance v0, Lhu/sajat/osb/MainActivity$21$1;

    invoke-direct {v0, p0}, Lhu/sajat/osb/MainActivity$21$1;-><init>(Lhu/sajat/osb/MainActivity$21;)V

    .line 777
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$21;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->busy:Z
    invoke-static {v1}, Lhu/sajat/osb/MainActivity;->access$1600(Lhu/sajat/osb/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_13

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$21;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->toast()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1700(Lhu/sajat/osb/MainActivity;)V

    .line 780
    :goto_12
    return-void

    .line 778
    :cond_13
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$21;->val$warning:Ljava/lang/String;

    if-nez v1, :cond_1b

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_12

    .line 779
    :cond_1b
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$21;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$21;->val$warning:Ljava/lang/String;

    const-string v3, "Igen"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    # invokes: Lhu/sajat/osb/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    invoke-static {v1, v2, v3, v0}, Lhu/sajat/osb/MainActivity;->access$2200(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_12
.end method
