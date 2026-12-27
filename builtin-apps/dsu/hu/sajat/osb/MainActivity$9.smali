.class Lhu/sajat/osb/MainActivity$9;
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

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 385
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$9;->this$0:Lhu/sajat/osb/MainActivity;

    iput p2, p0, Lhu/sajat/osb/MainActivity$9;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 386
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$9;->this$0:Lhu/sajat/osb/MainActivity;

    iget v1, p0, Lhu/sajat/osb/MainActivity$9;->val$idx:I

    # invokes: Lhu/sajat/osb/MainActivity;->setAccent(I)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1200(Lhu/sajat/osb/MainActivity;I)V

    return-void
.end method
