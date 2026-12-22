.class Lhu/sajat/osb/MainActivity$8;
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

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 355
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$8;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$8;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 356
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$8;->val$code:Ljava/lang/String;

    sget-object v1, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$8;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$8;->val$code:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->setLang(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1100(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    :cond_11
    return-void
.end method
