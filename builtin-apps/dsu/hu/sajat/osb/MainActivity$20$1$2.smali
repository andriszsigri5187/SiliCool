.class Lhu/sajat/osb/MainActivity$20$1$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$20$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lhu/sajat/osb/MainActivity$20$1;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$20$1;)V
    .registers 2

    .prologue
    .line 755
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$20$1$2;->this$2:Lhu/sajat/osb/MainActivity$20$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 756
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$20$1$2;->this$2:Lhu/sajat/osb/MainActivity$20$1;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$20$1;->this$1:Lhu/sajat/osb/MainActivity$20;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$20;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->check()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1000(Lhu/sajat/osb/MainActivity;)V

    return-void
.end method
