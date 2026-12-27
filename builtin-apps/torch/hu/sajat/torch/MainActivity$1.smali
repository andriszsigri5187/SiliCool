.class Lhu/sajat/torch/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/torch/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/torch/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/torch/MainActivity;)V
    .registers 2

    .prologue
    .line 31
    iput-object p1, p0, Lhu/sajat/torch/MainActivity$1;->this$0:Lhu/sajat/torch/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 33
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$1;->this$0:Lhu/sajat/torch/MainActivity;

    # setter for: Lhu/sajat/torch/MainActivity;->lv0:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$002(Lhu/sajat/torch/MainActivity;I)I

    .line 34
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$1;->this$0:Lhu/sajat/torch/MainActivity;

    # setter for: Lhu/sajat/torch/MainActivity;->lv1:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$102(Lhu/sajat/torch/MainActivity;I)I

    .line 35
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$1;->this$0:Lhu/sajat/torch/MainActivity;

    # setter for: Lhu/sajat/torch/MainActivity;->level:I
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$202(Lhu/sajat/torch/MainActivity;I)I

    .line 36
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$1;->this$0:Lhu/sajat/torch/MainActivity;

    # invokes: Lhu/sajat/torch/MainActivity;->showValues()V
    invoke-static {v0}, Lhu/sajat/torch/MainActivity;->access$300(Lhu/sajat/torch/MainActivity;)V

    .line 37
    iget-object v0, p0, Lhu/sajat/torch/MainActivity$1;->this$0:Lhu/sajat/torch/MainActivity;

    const-string v1, "Az id\u0151z\u00edt\u0151 lej\u00e1rt, a l\u00e1mpa kikapcsolt."

    # invokes: Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/torch/MainActivity;->access$400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 38
    return-void
.end method
