.class Lhu/sajat/osb/MainActivity$4;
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
    .line 267
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$4;->this$0:Lhu/sajat/osb/MainActivity;

    iput p2, p0, Lhu/sajat/osb/MainActivity$4;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 269
    iget v0, p0, Lhu/sajat/osb/MainActivity$4;->val$n:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_18

    .line 270
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$4;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->PRESETS:[I
    invoke-static {}, Lhu/sajat/osb/MainActivity;->access$600()[I

    move-result-object v1

    iget v2, p0, Lhu/sajat/osb/MainActivity$4;->val$n:I

    aget v1, v1, v2

    # setter for: Lhu/sajat/osb/MainActivity;->userdata:I
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$502(Lhu/sajat/osb/MainActivity;I)I

    .line 271
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$4;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->refreshChips()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$700(Lhu/sajat/osb/MainActivity;)V

    .line 273
    :goto_17
    return-void

    .line 272
    :cond_18
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$4;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->askSize()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$800(Lhu/sajat/osb/MainActivity;)V

    goto :goto_17
.end method
