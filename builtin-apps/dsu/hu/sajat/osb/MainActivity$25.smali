.class Lhu/sajat/osb/MainActivity$25;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1028
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$25;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$25;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$25;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 1030
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$25;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$25;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$25;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$25;->val$title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$25;->val$message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Rendben"

    .line 1031
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1030
    # invokes: Lhu/sajat/osb/MainActivity;->pop(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$2600(Lhu/sajat/osb/MainActivity;Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 1032
    :cond_2b
    return-void
.end method
