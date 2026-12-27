.class Lhu/sajat/osb/MainActivity$44$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lhu/sajat/osb/MainActivity$Line;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$44;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$44;

.field final synthetic val$output:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$44;Ljava/lang/StringBuilder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 2026
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$44$1;->this$1:Lhu/sajat/osb/MainActivity$44;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$44$1;->val$output:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public got(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 2027
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$44$1;->val$output:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method
