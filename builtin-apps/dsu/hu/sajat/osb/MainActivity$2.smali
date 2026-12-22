.class Lhu/sajat/osb/MainActivity$2;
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
    .line 208
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$2;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 209
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$2;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x1

    # setter for: Lhu/sajat/osb/MainActivity;->cancel:Z
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$302(Lhu/sajat/osb/MainActivity;Z)Z

    return-void
.end method
