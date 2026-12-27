.class Lhu/sajat/osb/MainActivity$28;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$color:I

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1066
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$28;->this$0:Lhu/sajat/osb/MainActivity;

    iput p2, p0, Lhu/sajat/osb/MainActivity$28;->val$color:I

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$28;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1068
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$28;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2700(Lhu/sajat/osb/MainActivity;)Lhu/sajat/osb/MainActivity$StatusText;

    move-result-object v0

    iget v1, p0, Lhu/sajat/osb/MainActivity$28;->val$color:I

    invoke-virtual {v0, v1}, Lhu/sajat/osb/MainActivity$StatusText;->setTextColor(I)V

    .line 1069
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$28;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2700(Lhu/sajat/osb/MainActivity;)Lhu/sajat/osb/MainActivity$StatusText;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$28;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lhu/sajat/osb/MainActivity$StatusText;->setText(Ljava/lang/CharSequence;)V

    .line 1070
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$28;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->syncBar()V
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2800(Lhu/sajat/osb/MainActivity;)V

    .line 1071
    return-void
.end method
