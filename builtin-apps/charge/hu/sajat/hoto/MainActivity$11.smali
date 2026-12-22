.class Lhu/sajat/hoto/MainActivity$11;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->save()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;

.field final synthetic val$data:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 242
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$11;->this$0:Lhu/sajat/hoto/MainActivity;

    iput-object p2, p0, Lhu/sajat/hoto/MainActivity$11;->val$data:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cat > /data/adb/modules/thermal_charge_tweak/config.conf <<\'EOF\'\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$11;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "EOF\nchmod 644 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/thermal_charge_tweak"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/config.conf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lhu/sajat/hoto/MainActivity$11$1;

    invoke-direct {v1, p0}, Lhu/sajat/hoto/MainActivity$11$1;-><init>(Lhu/sajat/hoto/MainActivity$11;)V

    # invokes: Lhu/sajat/hoto/MainActivity;->su(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I
    invoke-static {v0, v1}, Lhu/sajat/hoto/MainActivity;->access$1100(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I

    move-result v2

    .line 245
    iget-object v3, p0, Lhu/sajat/hoto/MainActivity$11;->this$0:Lhu/sajat/hoto/MainActivity;

    if-nez v2, :cond_3f

    const-string v0, "Mentve"

    move-object v1, v0

    :goto_37
    if-nez v2, :cond_43

    .line 246
    const-string v0, "A be\u00e1ll\u00edt\u00e1s elmentve. \u00dajraind\u00edt\u00e1s ut\u00e1n l\u00e9p \u00e9letbe (a \u201e\u00dajraind\u00edt\u00e1s\u201d gombbal)."

    .line 245
    :goto_3b
    # invokes: Lhu/sajat/hoto/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v3, v1, v0}, Lhu/sajat/hoto/MainActivity;->access$800(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    return-void

    .line 245
    :cond_3f
    const-string v0, "Nem siker\u00fclt"

    move-object v1, v0

    goto :goto_37

    .line 247
    :cond_43
    const-string v0, "Nem siker\u00fclt \u00edrni a be\u00e1ll\u00edt\u00e1sf\u00e1jlt."

    goto :goto_3b
.end method
