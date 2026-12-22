.class Lhu/sajat/hoto/MainActivity$7;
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
    .line 123
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$7;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 125
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$7;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v1, "\u00dajraind\u00edtod most a telefont? A m\u00f3dos\u00edt\u00e1s csak \u00fajraind\u00edt\u00e1s ut\u00e1n l\u00e9p \u00e9letbe."

    const-string v2, "\u00dajraind\u00edt\u00e1s"

    new-instance v3, Lhu/sajat/hoto/MainActivity$7$1;

    invoke-direct {v3, p0}, Lhu/sajat/hoto/MainActivity$7$1;-><init>(Lhu/sajat/hoto/MainActivity$7;)V

    # invokes: Lhu/sajat/hoto/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    invoke-static {v0, v1, v2, v3}, Lhu/sajat/hoto/MainActivity;->access$600(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 128
    return-void
.end method
