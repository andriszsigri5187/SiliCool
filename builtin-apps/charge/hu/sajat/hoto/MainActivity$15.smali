.class Lhu/sajat/hoto/MainActivity$15;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 345
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$15;->this$0:Lhu/sajat/hoto/MainActivity;

    iput-object p2, p0, Lhu/sajat/hoto/MainActivity$15;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/hoto/MainActivity$15;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 347
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$15;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/hoto/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_25

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$15;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$15;->val$title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$15;->val$message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Rendben"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 348
    :cond_25
    return-void
.end method
