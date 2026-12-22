.class Lhu/sajat/hoto/MainActivity$16;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;

.field final synthetic val$go:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 354
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$16;->this$0:Lhu/sajat/hoto/MainActivity;

    iput-object p2, p0, Lhu/sajat/hoto/MainActivity$16;->val$go:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .prologue
    .line 355
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$16;->val$go:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
