.class Lhu/sajat/osb/MainActivity$40$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$40;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$40;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$40;)V
    .registers 2

    .prologue
    .line 1855
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$40$2;->this$1:Lhu/sajat/osb/MainActivity$40;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1856
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$40$2;->this$1:Lhu/sajat/osb/MainActivity$40;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x0

    # invokes: Lhu/sajat/osb/MainActivity;->keepOn(Z)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$4000(Lhu/sajat/osb/MainActivity;Z)V

    return-void
.end method
