.class Lhu/sajat/hoto/MainActivity$8;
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
    .line 133
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$8;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 135
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$8;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v1, "Elt\u00e1vol\u00edtod a modult? \u00dajraind\u00edt\u00e1s ut\u00e1n a gy\u00e1ri k\u00fcsz\u00f6b\u00f6k t\u00e9rnek vissza."

    const-string v2, "Elt\u00e1vol\u00edt\u00e1s"

    new-instance v3, Lhu/sajat/hoto/MainActivity$8$1;

    invoke-direct {v3, p0}, Lhu/sajat/hoto/MainActivity$8$1;-><init>(Lhu/sajat/hoto/MainActivity$8;)V

    # invokes: Lhu/sajat/hoto/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    invoke-static {v0, v1, v2, v3}, Lhu/sajat/hoto/MainActivity;->access$600(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 142
    return-void
.end method
