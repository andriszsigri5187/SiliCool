.class Lhu/sajat/hoto/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;)V
    .registers 2

    .prologue
    .line 79
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$2;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 81
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$2;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$100(Lhu/sajat/hoto/MainActivity;)Lhu/sajat/hoto/Conf;

    move-result-object v1

    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$2;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$100(Lhu/sajat/hoto/MainActivity;)Lhu/sajat/hoto/Conf;

    move-result-object v0

    iget-boolean v0, v0, Lhu/sajat/hoto/Conf;->enabled:Z

    if-nez v0, :cond_19

    const/4 v0, 0x1

    :goto_11
    iput-boolean v0, v1, Lhu/sajat/hoto/Conf;->enabled:Z

    .line 82
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$2;->this$0:Lhu/sajat/hoto/MainActivity;

    # invokes: Lhu/sajat/hoto/MainActivity;->refreshTexts()V
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$200(Lhu/sajat/hoto/MainActivity;)V

    .line 83
    return-void

    .line 81
    :cond_19
    const/4 v0, 0x0

    goto :goto_11
.end method
