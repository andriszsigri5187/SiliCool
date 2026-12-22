.class Lhu/sajat/osb/Keeper$1;
.super Ljava/lang/Object;
.source "Keeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/Keeper;->stop(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 94
    iput-object p1, p0, Lhu/sajat/osb/Keeper$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 96
    iget-object v0, p0, Lhu/sajat/osb/Keeper$1;->val$c:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lhu/sajat/osb/Keeper$1;->val$c:Landroid/content/Context;

    const-class v3, Lhu/sajat/osb/Keeper;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 97
    const/4 v0, 0x0

    sput-boolean v0, Lhu/sajat/osb/Keeper;->running:Z

    .line 98
    iget-object v0, p0, Lhu/sajat/osb/Keeper$1;->val$c:Landroid/content/Context;

    invoke-static {v0}, Lhu/sajat/osb/Keeper;->clear(Landroid/content/Context;)V

    .line 99
    return-void
.end method
