.class Lhu/sajat/osb/MainActivity$39;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->askLink()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$f:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Landroid/widget/EditText;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1693
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$39;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$39;->val$f:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .prologue
    .line 1694
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$39;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$39;->val$f:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    # invokes: Lhu/sajat/osb/MainActivity;->download(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$4600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    return-void
.end method
