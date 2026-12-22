.class Lhu/sajat/osb/MainActivity$33;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->pickedNoRoot(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1263
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$33;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$33;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$33;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 1264
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$33;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$33;->val$uri:Landroid/net/Uri;

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$33;->val$name:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->prepare(Landroid/net/Uri;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lhu/sajat/osb/MainActivity;->access$3500(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method
