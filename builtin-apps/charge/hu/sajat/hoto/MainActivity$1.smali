.class Lhu/sajat/hoto/MainActivity$1;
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
    .line 69
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$1;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 70
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$1;->this$0:Lhu/sajat/hoto/MainActivity;

    # invokes: Lhu/sajat/hoto/MainActivity;->installModule()V
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$000(Lhu/sajat/hoto/MainActivity;)V

    return-void
.end method
