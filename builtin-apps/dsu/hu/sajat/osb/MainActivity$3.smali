.class Lhu/sajat/osb/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 243
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$3;->this$0:Lhu/sajat/osb/MainActivity;

    iput p2, p0, Lhu/sajat/osb/MainActivity$3;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 244
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$3;->this$0:Lhu/sajat/osb/MainActivity;

    iget v1, p0, Lhu/sajat/osb/MainActivity$3;->val$n:I

    const/4 v2, 0x1

    # invokes: Lhu/sajat/osb/MainActivity;->tab(IZ)V
    invoke-static {v0, v1, v2}, Lhu/sajat/osb/MainActivity;->access$400(Lhu/sajat/osb/MainActivity;IZ)V

    return-void
.end method
