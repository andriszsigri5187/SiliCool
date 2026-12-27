.class Lhu/sajat/hoto/MainActivity$14;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->bg(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;

.field final synthetic val$cmd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 309
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$14;->this$0:Lhu/sajat/hoto/MainActivity;

    iput-object p2, p0, Lhu/sajat/hoto/MainActivity$14;->val$cmd:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 309
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$14;->val$cmd:Ljava/lang/String;

    const/4 v1, 0x0

    # invokes: Lhu/sajat/hoto/MainActivity;->su(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I
    invoke-static {v0, v1}, Lhu/sajat/hoto/MainActivity;->access$1100(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I

    return-void
.end method
