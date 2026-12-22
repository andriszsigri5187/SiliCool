.class Lhu/sajat/hoto/MainActivity$4;
.super Lhu/sajat/hoto/MainActivity$Watch;
.source "MainActivity.java"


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
    .line 101
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$4;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0, p1}, Lhu/sajat/hoto/MainActivity$Watch;-><init>(Lhu/sajat/hoto/MainActivity;)V

    return-void
.end method


# virtual methods
.method public changed(I)V
    .registers 5

    .prologue
    .line 103
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$4;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$100(Lhu/sajat/hoto/MainActivity;)Lhu/sajat/hoto/Conf;

    move-result-object v0

    const v1, 0x9470

    mul-int/lit16 v2, p1, 0x1f4

    add-int/2addr v1, v2

    iput v1, v0, Lhu/sajat/hoto/Conf;->ceiling:I

    .line 104
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$4;->this$0:Lhu/sajat/hoto/MainActivity;

    # invokes: Lhu/sajat/hoto/MainActivity;->refreshTexts()V
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$200(Lhu/sajat/hoto/MainActivity;)V

    .line 105
    return-void
.end method
