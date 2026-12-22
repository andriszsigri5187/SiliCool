.class Lhu/sajat/osb/MainActivity$22;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->askSize()V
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
    .line 796
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$22;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$22;->val$f:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .prologue
    .line 799
    :try_start_0
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$22;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x2

    const/16 v2, 0x80

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$22;->val$f:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    # setter for: Lhu/sajat/osb/MainActivity;->userdata:I
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$502(Lhu/sajat/osb/MainActivity;I)I
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_22} :catch_28

    .line 801
    :goto_22
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$22;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->refreshChips()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$700(Lhu/sajat/osb/MainActivity;)V

    .line 802
    return-void

    .line 800
    :catch_28
    move-exception v0

    goto :goto_22
.end method
