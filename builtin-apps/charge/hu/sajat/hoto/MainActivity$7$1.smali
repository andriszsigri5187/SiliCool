.class Lhu/sajat/hoto/MainActivity$7$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity$7;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/hoto/MainActivity$7;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity$7;)V
    .registers 2

    .prologue
    .line 125
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$7$1;->this$1:Lhu/sajat/hoto/MainActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 126
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$7$1;->this$1:Lhu/sajat/hoto/MainActivity$7;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$7;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v1, "svc power reboot || reboot"

    # invokes: Lhu/sajat/hoto/MainActivity;->bg(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/hoto/MainActivity;->access$500(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;)V

    return-void
.end method
