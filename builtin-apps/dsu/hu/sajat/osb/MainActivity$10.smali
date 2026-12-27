.class Lhu/sajat/osb/MainActivity$10;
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


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;)V
    .registers 2

    .prologue
    .line 399
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$10;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 401
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$10;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->buildIntro()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1300(Lhu/sajat/osb/MainActivity;)V

    .line 402
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$10;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->check()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1000(Lhu/sajat/osb/MainActivity;)V

    .line 403
    return-void
.end method
