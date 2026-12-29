.class public Lhu/sajat/torch/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/torch/MainActivity$Res;
    }
.end annotation


# static fields
.field private static final ACC:I = -0x587406

.field private static final AMBER:I = -0x440dc

.field private static final BAD:I = -0x78e8f

.field private static final BG:I = -0xf5f8ec

.field private static final CARD:I = -0xe8edd5

.field private static final CHIP:I = -0xe0e7c8

.field private static final COLOR:I = 0x4

.field private static final EDGE:I = 0x33a78bfa

.field private static final GOOD:I = -0xb52180

.field private static final GREY:I = -0x656c48

.field private static final INK:I = -0xa0c01

.field private static final ON:I = 0x33a78bfa

.field private static final SEP:I = 0x3


# instance fields
.field private applyToken:I

.field private colorBox:Landroid/widget/LinearLayout;

.field private currentText:Landroid/widget/TextView;

.field private devInfo:Ljava/lang/String;

.field private final handler:Landroid/os/Handler;

.field private lc:Landroid/widget/LinearLayout;

.field private led:I

.field private ledChips:[Landroid/widget/TextView;

.field private final ledLabels:[Ljava/lang/String;

.field private level:I

.field private levelText:Landroid/widget/TextView;

.field private lg:Landroid/widget/LinearLayout;

.field private lv0:I

.field private lv1:I

.field private maxKnown:Z

.field private maxLamp:I

.field private percentText:Landroid/widget/TextView;

.field private probing:Z

.field private resultText:Landroid/widget/TextView;

.field private rootText:Landroid/widget/TextView;

.field private secs:I

.field private seek:Landroid/widget/SeekBar;

.field private sep0:Landroid/widget/SeekBar;

.field private sep0Text:Landroid/widget/TextView;

.field private sep1:Landroid/widget/SeekBar;

.field private sep1Text:Landroid/widget/TextView;

.field private sepBox:Landroid/widget/LinearLayout;

.field private supportState:I

.field private supportText:Landroid/widget/TextView;

.field private supported:Z

.field private tempText:Landroid/widget/TextView;

.field private final tempTick:Ljava/lang/Runnable;

.field private timerChips:[Landroid/widget/TextView;

.field private final timerDone:Ljava/lang/Runnable;

.field private final timerLabels:[Ljava/lang/String;

.field private final timerValues:[I

.field private tm:Landroid/widget/LinearLayout;

.field private warm:I

.field private warmSeek:Landroid/widget/SeekBar;

.field private warmText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 8

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x4

    const/4 v2, 0x0

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;

    .line 31
    new-instance v0, Lhu/sajat/torch/MainActivity$1;

    invoke-direct {v0, p0}, Lhu/sajat/torch/MainActivity$1;-><init>(Lhu/sajat/torch/MainActivity;)V

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->timerDone:Ljava/lang/Runnable;

    .line 41
    iput v2, p0, Lhu/sajat/torch/MainActivity;->level:I

    .line 42
    iput v2, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    iput v2, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    .line 43
    iput v2, p0, Lhu/sajat/torch/MainActivity;->led:I

    .line 44
    iput v2, p0, Lhu/sajat/torch/MainActivity;->secs:I

    .line 45
    const/16 v0, 0x32

    iput v0, p0, Lhu/sajat/torch/MainActivity;->warm:I

    .line 46
    iput v2, p0, Lhu/sajat/torch/MainActivity;->applyToken:I

    .line 52
    iput-boolean v2, p0, Lhu/sajat/torch/MainActivity;->supported:Z

    .line 53
    iput-boolean v2, p0, Lhu/sajat/torch/MainActivity;->maxKnown:Z

    .line 54
    iput-boolean v2, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    .line 55
    const/16 v0, 0x16d

    iput v0, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    .line 56
    iput v2, p0, Lhu/sajat/torch/MainActivity;->supportState:I

    .line 57
    const-string v0, ""

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;

    .line 59
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Mindkett\u0151"

    aput-object v1, v0, v2

    const-string v1, "LED 0"

    aput-object v1, v0, v4

    const-string v1, "LED 1"

    aput-object v1, v0, v5

    const-string v1, "K\u00fcl\u00f6n"

    aput-object v1, v0, v6

    const-string v1, "Sz\u00edn"

    aput-object v1, v0, v3

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->ledLabels:[Ljava/lang/String;

    .line 60
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "Nincs"

    aput-object v1, v0, v2

    const-string v1, "10 mp"

    aput-object v1, v0, v4

    const-string v1, "30 mp"

    aput-object v1, v0, v5

    const-string v1, "1 perc"

    aput-object v1, v0, v6

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->timerLabels:[Ljava/lang/String;

    .line 61
    new-array v0, v3, [I

    fill-array-data v0, :array_72

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->timerValues:[I

    .line 214
    new-instance v0, Lhu/sajat/torch/MainActivity$9;

    invoke-direct {v0, p0}, Lhu/sajat/torch/MainActivity$9;-><init>(Lhu/sajat/torch/MainActivity;)V

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->tempTick:Ljava/lang/Runnable;

    return-void

    .line 61
    :array_72
    .array-data 4
        0x0
        0xa
        0x1e
        0x3c
    .end array-data
.end method

.method static synthetic access$000(Lhu/sajat/torch/MainActivity;)I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    return v0
.end method

.method static synthetic access$002(Lhu/sajat/torch/MainActivity;I)I
    .registers 2

    .prologue
    .line 21
    iput p1, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    return p1
.end method

.method static synthetic access$100(Lhu/sajat/torch/MainActivity;)I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    return v0
.end method

.method static synthetic access$1000(Lhu/sajat/torch/MainActivity;)I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    return v0
.end method

.method static synthetic access$102(Lhu/sajat/torch/MainActivity;I)I
    .registers 2

    .prologue
    .line 21
    iput p1, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    return p1
.end method

.method static synthetic access$1100(Lhu/sajat/torch/MainActivity;)I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    return v0
.end method

.method static synthetic access$1102(Lhu/sajat/torch/MainActivity;I)I
    .registers 2

    .prologue
    .line 21
    iput p1, p0, Lhu/sajat/torch/MainActivity;->led:I

    return p1
.end method

.method static synthetic access$1200(Lhu/sajat/torch/MainActivity;)[Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->ledChips:[Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1300(Lhu/sajat/torch/MainActivity;[Landroid/widget/TextView;I)V
    .registers 3

    .prologue
    .line 21
    invoke-direct {p0, p1, p2}, Lhu/sajat/torch/MainActivity;->paintChips([Landroid/widget/TextView;I)V

    return-void
.end method

.method static synthetic access$1400(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showMode()V

    return-void
.end method

.method static synthetic access$1500(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->reapply()V

    return-void
.end method

.method static synthetic access$1602(Lhu/sajat/torch/MainActivity;I)I
    .registers 2

    .prologue
    .line 21
    iput p1, p0, Lhu/sajat/torch/MainActivity;->secs:I

    return p1
.end method

.method static synthetic access$1700(Lhu/sajat/torch/MainActivity;)[I
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->timerValues:[I

    return-object v0
.end method

.method static synthetic access$1800(Lhu/sajat/torch/MainActivity;)[Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->timerChips:[Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1900(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->readTemp()V

    return-void
.end method

.method static synthetic access$200(Lhu/sajat/torch/MainActivity;)I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    return v0
.end method

.method static synthetic access$2000(Lhu/sajat/torch/MainActivity;)Landroid/os/Handler;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$202(Lhu/sajat/torch/MainActivity;I)I
    .registers 2

    .prologue
    .line 21
    iput p1, p0, Lhu/sajat/torch/MainActivity;->level:I

    return p1
.end method

.method static synthetic access$2100(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    .registers 2

    .prologue
    .line 21
    invoke-static {p0}, Lhu/sajat/torch/MainActivity;->exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2200(Lhu/sajat/torch/MainActivity;I)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->showTemp(I)V

    return-void
.end method

.method static synthetic access$2300(Lhu/sajat/torch/MainActivity;I)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->showSingle(I)V

    return-void
.end method

.method static synthetic access$2400(Lhu/sajat/torch/MainActivity;II)V
    .registers 3

    .prologue
    .line 21
    invoke-direct {p0, p1, p2}, Lhu/sajat/torch/MainActivity;->showSep(II)V

    return-void
.end method

.method static synthetic access$2500(Lhu/sajat/torch/MainActivity;)Landroid/widget/SeekBar;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;

    return-object v0
.end method

.method static synthetic access$2600(Lhu/sajat/torch/MainActivity;)Landroid/widget/SeekBar;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;

    return-object v0
.end method

.method static synthetic access$2700(Lhu/sajat/torch/MainActivity;II)V
    .registers 3

    .prologue
    .line 21
    invoke-direct {p0, p1, p2}, Lhu/sajat/torch/MainActivity;->requestPair(II)V

    return-void
.end method

.method static synthetic access$2800(Lhu/sajat/torch/MainActivity;II)V
    .registers 3

    .prologue
    .line 21
    invoke-direct {p0, p1, p2}, Lhu/sajat/torch/MainActivity;->applyPair(II)V

    return-void
.end method

.method static synthetic access$2900(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->refresh()V

    return-void
.end method

.method static synthetic access$300(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showValues()V

    return-void
.end method

.method static synthetic access$3000(Lhu/sajat/torch/MainActivity;)I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lhu/sajat/torch/MainActivity;->applyToken:I

    return v0
.end method

.method static synthetic access$3100(Lhu/sajat/torch/MainActivity;)Ljava/lang/Runnable;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->timerDone:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$3200(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 21
    invoke-static {p0}, Lhu/sajat/torch/MainActivity;->parseCurrent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3300(Lhu/sajat/torch/MainActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->rootText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$3400(Lhu/sajat/torch/MainActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 21
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->currentText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$3502(Lhu/sajat/torch/MainActivity;I)I
    .registers 2

    .prologue
    .line 21
    iput p1, p0, Lhu/sajat/torch/MainActivity;->supportState:I

    return p1
.end method

.method static synthetic access$3602(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 21
    iput-object p1, p0, Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3700(Lhu/sajat/torch/MainActivity;I)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->applyMax(I)V

    return-void
.end method

.method static synthetic access$3800(Lhu/sajat/torch/MainActivity;)Z
    .registers 2

    .prologue
    .line 21
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    return v0
.end method

.method static synthetic access$3802(Lhu/sajat/torch/MainActivity;Z)Z
    .registers 2

    .prologue
    .line 21
    iput-boolean p1, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    return p1
.end method

.method static synthetic access$3900(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->startProbe(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4000(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->updateControls()V

    return-void
.end method

.method static synthetic access$4100(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->askHotProbe(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4200(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 21
    invoke-static {p0}, Lhu/sajat/torch/MainActivity;->probeMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$4300(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->declineHotProbe()V

    return-void
.end method

.method static synthetic access$4400(Lhu/sajat/torch/MainActivity;Ljava/lang/String;Z)V
    .registers 3

    .prologue
    .line 21
    invoke-direct {p0, p1, p2}, Lhu/sajat/torch/MainActivity;->runProbe(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$500(Lhu/sajat/torch/MainActivity;I)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->showWarm(I)V

    return-void
.end method

.method static synthetic access$600(Lhu/sajat/torch/MainActivity;)I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lhu/sajat/torch/MainActivity;->warm:I

    return v0
.end method

.method static synthetic access$602(Lhu/sajat/torch/MainActivity;I)I
    .registers 2

    .prologue
    .line 21
    iput p1, p0, Lhu/sajat/torch/MainActivity;->warm:I

    return p1
.end method

.method static synthetic access$700(Lhu/sajat/torch/MainActivity;I)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->requestLevel(I)V

    return-void
.end method

.method static synthetic access$800(Lhu/sajat/torch/MainActivity;)V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->off()V

    return-void
.end method

.method static synthetic access$900(Lhu/sajat/torch/MainActivity;I)V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->presetLevel(I)V

    return-void
.end method

.method private applyMax(I)V
    .registers 3

    .prologue
    .line 496
    iput p1, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    .line 497
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/torch/MainActivity;->maxKnown:Z

    .line 499
    new-instance v0, Lhu/sajat/torch/MainActivity$18;

    invoke-direct {v0, p0}, Lhu/sajat/torch/MainActivity$18;-><init>(Lhu/sajat/torch/MainActivity;)V

    .line 503
    invoke-virtual {v0}, Lhu/sajat/torch/MainActivity$18;->start()V

    .line 504
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 505
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 506
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 507
    iget v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v0

    iput v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    .line 508
    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v0

    iput v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    .line 509
    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v0

    iput v0, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    .line 510
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showValues()V

    .line 511
    return-void
.end method

.method private applyPair(II)V
    .registers 9

    .prologue
    .line 394
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v0

    iput v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    .line 395
    invoke-direct {p0, p2}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v0

    iput v0, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    .line 396
    iget v0, p0, Lhu/sajat/torch/MainActivity;->applyToken:I

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lhu/sajat/torch/MainActivity;->applyToken:I

    .line 397
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->timerDone:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 398
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showValues()V

    .line 399
    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    if-nez v0, :cond_28

    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    if-nez v0, :cond_28

    .line 400
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->off()V

    .line 422
    :goto_27
    return-void

    .line 403
    :cond_28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    iget v2, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    invoke-static {v1, v2}, Lhu/sajat/torch/Torch;->remember(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    iget v2, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    iget v3, p0, Lhu/sajat/torch/MainActivity;->secs:I

    const-string v4, "/data/local/tmp/torchlevel.pid"

    invoke-static {v1, v2, v3, v4}, Lhu/sajat/torch/Torch;->setPair(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 404
    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5d

    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_8a

    :cond_5d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LED 0: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", LED 1: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 405
    :goto_7e
    iget v4, p0, Lhu/sajat/torch/MainActivity;->secs:I

    .line 406
    new-instance v0, Lhu/sajat/torch/MainActivity$15;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/torch/MainActivity$15;-><init>(Lhu/sajat/torch/MainActivity;Ljava/lang/String;Ljava/lang/String;II)V

    .line 421
    invoke-virtual {v0}, Lhu/sajat/torch/MainActivity$15;->start()V

    goto :goto_27

    .line 404
    :cond_8a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lhu/sajat/torch/MainActivity;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->ledLabels:[Ljava/lang/String;

    iget v3, p0, Lhu/sajat/torch/MainActivity;->led:I

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_7e
.end method

.method private askHotProbe(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 571
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Meleged\u00e9s"

    .line 572
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "A telefon meleg, ez\u00e9rt a m\u00e9r\u00e9s nem indult el. A m\u00e9r\u00e9s n\u00e9h\u00e1ny m\u00e1sodpercig vil\u00e1g\u00edtja a l\u00e1mp\u00e1t, 43 \u00b0C-n\u00e1l a m\u00e9r\u00e9s mag\u00e1t\u00f3l le\u00e1ll. Tudom\u00e1sul veszem a meleged\u00e9s kock\u00e1zat\u00e1t."

    .line 573
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Elfogadom"

    new-instance v2, Lhu/sajat/torch/MainActivity$22;

    invoke-direct {v2, p0, p1}, Lhu/sajat/torch/MainActivity$22;-><init>(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 575
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "M\u00e9gse"

    new-instance v2, Lhu/sajat/torch/MainActivity$21;

    invoke-direct {v2, p0}, Lhu/sajat/torch/MainActivity$21;-><init>(Lhu/sajat/torch/MainActivity;)V

    .line 580
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lhu/sajat/torch/MainActivity$20;

    invoke-direct {v1, p0}, Lhu/sajat/torch/MainActivity$20;-><init>(Lhu/sajat/torch/MainActivity;)V

    .line 585
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 590
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 591
    return-void
.end method

.method private card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;
    .registers 8

    .prologue
    const/16 v3, 0x10

    const/16 v4, 0xe

    .line 651
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 652
    invoke-direct {p0, v3}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 653
    const v1, -0xe9edec

    const/16 v2, 0x16

    const v3, 0x33a78bfa

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/torch/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 654
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 655
    invoke-direct {p0, p2}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 656
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 657
    return-object v0
.end method

.method private chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/16 v4, 0xc

    const/4 v3, 0x6

    .line 676
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 677
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 678
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 679
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 680
    invoke-direct {p0, v3}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 681
    invoke-direct {p0, v0, p2}, Lhu/sajat/torch/MainActivity;->paint(Landroid/widget/TextView;Z)V

    .line 682
    new-instance v1, Lhu/sajat/torch/MainActivity$23;

    invoke-direct {v1, p0, p3}, Lhu/sajat/torch/MainActivity$23;-><init>(Lhu/sajat/torch/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 685
    return-object v0
.end method

.method private chipParams()Landroid/widget/LinearLayout$LayoutParams;
    .registers 6

    .prologue
    const/4 v4, 0x3

    const/4 v3, 0x0

    .line 718
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 719
    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 720
    return-object v0
.end method

.method private clampTo(I)I
    .registers 3

    .prologue
    .line 491
    if-gez p1, :cond_4

    const/4 p1, 0x0

    :cond_3
    :goto_3
    return p1

    :cond_4
    iget v0, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    if-le p1, v0, :cond_3

    iget p1, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    goto :goto_3
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 3

    .prologue
    .line 638
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 639
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 640
    return-object v0
.end method

.method private declineHotProbe()V
    .registers 2

    .prologue
    .line 594
    const/4 v0, 0x0

    iput-boolean v0, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    .line 595
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->updateControls()V

    .line 596
    const-string v0, "A m\u00e9r\u00e9s nem indult el. Leh\u0171l\u00e9s ut\u00e1n nyisd meg \u00fajra az appot."

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V

    .line 597
    return-void
.end method

.method private dp(I)I
    .registers 4

    .prologue
    .line 634
    int-to-float v0, p1

    invoke-virtual {p0}, Lhu/sajat/torch/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private static exec(Ljava/lang/String;)Lhu/sajat/torch/MainActivity$Res;
    .registers 6

    .prologue
    .line 620
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "su"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "-c"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object p0, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 621
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 622
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 623
    :goto_33
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_42} :catch_43

    goto :goto_33

    .line 626
    :catch_43
    move-exception v0

    .line 627
    new-instance v0, Lhu/sajat/torch/MainActivity$Res;

    const/4 v1, -0x1

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lhu/sajat/torch/MainActivity$Res;-><init>(ILjava/lang/String;)V

    :goto_4c
    return-object v0

    .line 624
    :cond_4d
    :try_start_4d
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v1

    .line 625
    new-instance v0, Lhu/sajat/torch/MainActivity$Res;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lhu/sajat/torch/MainActivity$Res;-><init>(ILjava/lang/String;)V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_5e} :catch_43

    goto :goto_4c
.end method

.method private guardHeat(ILjava/lang/Runnable;)V
    .registers 6

    .prologue
    .line 322
    const/16 v0, 0xb4

    if-le p1, v0, :cond_34

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->heatAccepted()Z

    move-result v0

    if-nez v0, :cond_34

    .line 323
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showValues()V

    .line 324
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Meleged\u00e9s"

    .line 325
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Nagy f\u00e9nyer\u0151n a l\u00e1mpa \u00e9s a telefon jelent\u0151sen melegedhet. Ha a telefon t\u00falmelegszik, a rendszer letiltja a zsebl\u00e1mp\u00e1t, \u00e9s ezt az app nem ker\u00fcli meg. Tudom\u00e1sul veszem a meleged\u00e9s kock\u00e1zat\u00e1t."

    .line 326
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Elfogadom"

    new-instance v2, Lhu/sajat/torch/MainActivity$12;

    invoke-direct {v2, p0, p2}, Lhu/sajat/torch/MainActivity$12;-><init>(Lhu/sajat/torch/MainActivity;Ljava/lang/Runnable;)V

    .line 329
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "M\u00e9gse"

    const/4 v2, 0x0

    .line 335
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 340
    :goto_33
    return-void

    .line 339
    :cond_34
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_33
.end method

.method private hbox()Landroid/widget/LinearLayout;
    .registers 3

    .prologue
    .line 644
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 645
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 646
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 647
    return-object v0
.end method

.method private heatAccepted()Z
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 389
    const-string v0, "torch"

    invoke-virtual {p0, v0, v2}, Lhu/sajat/torch/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "heat_ok"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 669
    const/16 v0, 0xc

    const v1, -0x4b473e

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 670
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 671
    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 672
    return-object v0
.end method

.method private makeSlider(I)Landroid/widget/SeekBar;
    .registers 4

    .prologue
    .line 245
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 246
    iget v1, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 247
    new-instance v1, Lhu/sajat/torch/MainActivity$11;

    invoke-direct {v1, p0, p1}, Lhu/sajat/torch/MainActivity$11;-><init>(Lhu/sajat/torch/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 259
    return-object v0
.end method

.method private matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .prologue
    .line 707
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private off()V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 425
    iput v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    .line 426
    iput v0, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    .line 427
    iput v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    .line 428
    iget v0, p0, Lhu/sajat/torch/MainActivity;->applyToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lhu/sajat/torch/MainActivity;->applyToken:I

    .line 429
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->timerDone:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 430
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showValues()V

    .line 431
    const-string v0, "/data/local/tmp/torchlevel.pid"

    invoke-static {v0}, Lhu/sajat/torch/Torch;->off(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 432
    new-instance v1, Lhu/sajat/torch/MainActivity$16;

    invoke-direct {v1, p0, v0}, Lhu/sajat/torch/MainActivity$16;-><init>(Lhu/sajat/torch/MainActivity;Ljava/lang/String;)V

    .line 441
    invoke-virtual {v1}, Lhu/sajat/torch/MainActivity$16;->start()V

    .line 442
    return-void
.end method

.method private paint(Landroid/widget/TextView;Z)V
    .registers 6

    .prologue
    .line 689
    if-eqz p2, :cond_24

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_4
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 690
    if-eqz p2, :cond_27

    const v0, -0xa0c01

    :goto_c
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 691
    if-eqz p2, :cond_2b

    const v0, 0x33a78bfa

    move v1, v0

    :goto_15
    const/16 v2, 0xe

    if-eqz p2, :cond_30

    const v0, -0x587406

    :goto_1c
    invoke-direct {p0, v1, v2, v0}, Lhu/sajat/torch/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 692
    return-void

    .line 689
    :cond_24
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_4

    .line 690
    :cond_27
    const v0, -0x4b473e

    goto :goto_c

    .line 691
    :cond_2b
    const v0, -0xf3f4f3

    move v1, v0

    goto :goto_15

    :cond_30
    const/4 v0, 0x0

    goto :goto_1c
.end method

.method private paintChips([Landroid/widget/TextView;I)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 695
    move v0, v1

    :goto_2
    array-length v2, p1

    if-ge v0, v2, :cond_12

    aget-object v3, p1, v0

    if-ne v0, p2, :cond_10

    const/4 v2, 0x1

    :goto_a
    invoke-direct {p0, v3, v2}, Lhu/sajat/torch/MainActivity;->paint(Landroid/widget/TextView;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_10
    move v2, v1

    goto :goto_a

    .line 696
    :cond_12
    return-void
.end method

.method private static parseCurrent(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 483
    const-string v0, "\n"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 484
    array-length v0, v1

    if-lez v0, :cond_41

    aget-object v0, v1, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_41

    aget-object v0, v1, v2

    .line 485
    :goto_16
    array-length v2, v1

    if-le v2, v3, :cond_44

    aget-object v2, v1, v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_44

    aget-object v1, v1, v3

    .line 486
    :goto_23
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LED 0: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 LED 1: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 484
    :cond_41
    const-string v0, "?"

    goto :goto_16

    .line 485
    :cond_44
    const-string v1, "?"

    goto :goto_23
.end method

.method private presetLevel(I)V
    .registers 4

    .prologue
    .line 264
    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    invoke-direct {p0, p1, p1}, Lhu/sajat/torch/MainActivity;->requestPair(II)V

    .line 266
    :goto_8
    return-void

    .line 265
    :cond_9
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->requestLevel(I)V

    goto :goto_8
.end method

.method private static probeMessage(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 600
    const-string v0, "PROBE_HOT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "A telefon 43 \u00b0C f\u00f6l\u00e9 melegedett, a m\u00e9r\u00e9s le\u00e1llt. V\u00e1rj, am\u00edg leh\u0171l, \u00e9s ind\u00edtsd \u00fajra az appot."

    .line 610
    :goto_a
    return-object v0

    .line 601
    :cond_b
    const-string v0, "PROBE_ON"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "A l\u00e1mpa \u00e9gett, a m\u00e9r\u00e9s nem indult el. Kapcsold ki, \u00e9s ind\u00edtsd \u00fajra az appot."

    goto :goto_a

    .line 602
    :cond_16
    const-string v0, "PROBE_FAIL_NOREAD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_63

    .line 603
    const-string v0, "raw="

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 604
    if-ltz v0, :cond_4c

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 605
    :goto_30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "A l\u00e1mpa nem mutatja vissza az aktu\u00e1lis f\u00e9nyerej\u00e9t ezen a telefonon, ez\u00e9rt a maximumot nem tudom megm\u00e9rni."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 606
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4f

    const-string v0, ""

    :goto_43
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 604
    :cond_4c
    const-string v0, ""

    goto :goto_30

    .line 606
    :cond_4f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " A rendszer v\u00e1lasza: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_43

    .line 608
    :cond_63
    const-string v0, "PROBE_FAIL_NOPLATEAU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6e

    const-string v0, "A f\u00e9nyer\u0151 a m\u00e9r\u00e9s alatt v\u00e9gig n\u0151tt, nem tal\u00e1ltam fels\u0151 hat\u00e1rt."

    goto :goto_a

    .line 609
    :cond_6e
    const-string v0, "PROBE_FAIL_LOW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_79

    const-string v0, "A m\u00e9rt f\u00e9nyer\u0151 50 alatt maradt, ez\u00e9rt nem engedem a vez\u00e9rl\u00e9st."

    goto :goto_a

    .line 610
    :cond_79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A maximum m\u00e9r\u00e9se nem siker\u00fclt. R\u00e9szletek n\u00e9lk\u00fcl ennyi der\u00fclt ki: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a
.end method

.method private readTemp()V
    .registers 2

    .prologue
    .line 222
    new-instance v0, Lhu/sajat/torch/MainActivity$10;

    invoke-direct {v0, p0}, Lhu/sajat/torch/MainActivity$10;-><init>(Lhu/sajat/torch/MainActivity;)V

    .line 229
    invoke-virtual {v0}, Lhu/sajat/torch/MainActivity$10;->start()V

    .line 230
    return-void
.end method

.method private reapply()V
    .registers 3

    .prologue
    .line 310
    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_15

    .line 311
    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    if-gtz v0, :cond_d

    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    if-lez v0, :cond_14

    :cond_d
    iget v0, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    invoke-direct {p0, v0, v1}, Lhu/sajat/torch/MainActivity;->requestPair(II)V

    .line 315
    :cond_14
    :goto_14
    return-void

    .line 312
    :cond_15
    iget v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    if-lez v0, :cond_14

    .line 313
    iget v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->requestLevel(I)V

    goto :goto_14
.end method

.method private refresh()V
    .registers 2

    .prologue
    .line 446
    new-instance v0, Lhu/sajat/torch/MainActivity$17;

    invoke-direct {v0, p0}, Lhu/sajat/torch/MainActivity$17;-><init>(Lhu/sajat/torch/MainActivity;)V

    .line 479
    invoke-virtual {v0}, Lhu/sajat/torch/MainActivity$17;->start()V

    .line 480
    return-void
.end method

.method private refuse()V
    .registers 2

    .prologue
    .line 344
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showValues()V

    .line 345
    const-string v0, "Ezen a telefonon a vez\u00e9rl\u00e9s le van tiltva. L\u00e1sd a T\u00e1mogat\u00e1s sort."

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->result(Ljava/lang/String;)V

    .line 346
    return-void
.end method

.method private requestLevel(I)V
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 350
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->supported:Z

    if-nez v0, :cond_a

    .line 351
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->refuse()V

    .line 371
    :goto_9
    return-void

    .line 354
    :cond_a
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v2

    .line 356
    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_26

    .line 358
    iget v0, p0, Lhu/sajat/torch/MainActivity;->warm:I

    invoke-static {v2, v0}, Lhu/sajat/torch/Torch;->mix(II)[I

    move-result-object v3

    .line 359
    aget v0, v3, v1

    .line 360
    aget v1, v3, v4

    .line 365
    :cond_1d
    :goto_1d
    new-instance v3, Lhu/sajat/torch/MainActivity$13;

    invoke-direct {v3, p0, v2, v0, v1}, Lhu/sajat/torch/MainActivity$13;-><init>(Lhu/sajat/torch/MainActivity;III)V

    invoke-direct {p0, v2, v3}, Lhu/sajat/torch/MainActivity;->guardHeat(ILjava/lang/Runnable;)V

    goto :goto_9

    .line 362
    :cond_26
    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_32

    move v0, v1

    .line 363
    :goto_2c
    iget v3, p0, Lhu/sajat/torch/MainActivity;->led:I

    if-eq v3, v4, :cond_1d

    move v1, v2

    goto :goto_1d

    :cond_32
    move v0, v2

    .line 362
    goto :goto_2c
.end method

.method private requestPair(II)V
    .registers 7

    .prologue
    .line 375
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->supported:Z

    if-nez v0, :cond_8

    .line 376
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->refuse()V

    .line 386
    :goto_7
    return-void

    .line 379
    :cond_8
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v0

    .line 380
    invoke-direct {p0, p2}, Lhu/sajat/torch/MainActivity;->clampTo(I)I

    move-result v1

    .line 381
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-instance v3, Lhu/sajat/torch/MainActivity$14;

    invoke-direct {v3, p0, v0, v1}, Lhu/sajat/torch/MainActivity$14;-><init>(Lhu/sajat/torch/MainActivity;II)V

    invoke-direct {p0, v2, v3}, Lhu/sajat/torch/MainActivity;->guardHeat(ILjava/lang/Runnable;)V

    goto :goto_7
.end method

.method private result(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 614
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->resultText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 615
    return-void
.end method

.method private runProbe(Ljava/lang/String;Z)V
    .registers 4

    .prologue
    .line 541
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    .line 542
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->updateControls()V

    .line 543
    new-instance v0, Lhu/sajat/torch/MainActivity$19;

    invoke-direct {v0, p0, p2, p1}, Lhu/sajat/torch/MainActivity$19;-><init>(Lhu/sajat/torch/MainActivity;ZLjava/lang/String;)V

    .line 566
    invoke-virtual {v0}, Lhu/sajat/torch/MainActivity$19;->start()V

    .line 567
    return-void
.end method

.method private shape(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .prologue
    .line 699
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 700
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 701
    invoke-direct {p0, p2}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 702
    if-eqz p3, :cond_1a

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 703
    :cond_1a
    return-object v0
.end method

.method private showMode()V
    .registers 6

    .prologue
    const/16 v1, 0x8

    const/4 v2, 0x0

    .line 270
    iget v0, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_32

    const/4 v0, 0x1

    move v3, v0

    .line 271
    :goto_a
    if-eqz v3, :cond_34

    move v0, v1

    .line 272
    :goto_d
    iget-object v4, p0, Lhu/sajat/torch/MainActivity;->levelText:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 273
    iget-object v4, p0, Lhu/sajat/torch/MainActivity;->percentText:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 274
    iget-object v4, p0, Lhu/sajat/torch/MainActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v4, v0}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 275
    iget-object v4, p0, Lhu/sajat/torch/MainActivity;->sepBox:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_36

    move v0, v2

    :goto_21
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 276
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->colorBox:Landroid/widget/LinearLayout;

    iget v3, p0, Lhu/sajat/torch/MainActivity;->led:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_38

    :goto_2b
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 277
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showValues()V

    .line 278
    return-void

    :cond_32
    move v3, v2

    .line 270
    goto :goto_a

    :cond_34
    move v0, v2

    .line 271
    goto :goto_d

    :cond_36
    move v0, v1

    .line 275
    goto :goto_21

    :cond_38
    move v2, v1

    .line 276
    goto :goto_2b
.end method

.method private showSep(II)V
    .registers 6

    .prologue
    .line 298
    const/4 v0, 0x1

    if-ne p1, v0, :cond_34

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0Text:Landroid/widget/TextView;

    .line 299
    :goto_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LED "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, p1, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    return-void

    .line 298
    :cond_34
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1Text:Landroid/widget/TextView;

    goto :goto_5
.end method

.method private showSingle(I)V
    .registers 6

    .prologue
    .line 293
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->levelText:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 294
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->percentText:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v0, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    if-lez v0, :cond_41

    mul-int/lit8 v0, p1, 0x64

    iget v3, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    div-int/2addr v0, v3

    :goto_2f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "%"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    return-void

    .line 294
    :cond_41
    const/4 v0, 0x0

    goto :goto_2f
.end method

.method private showTemp(I)V
    .registers 5

    .prologue
    .line 234
    if-gez p1, :cond_12

    .line 235
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->tempText:Landroid/widget/TextView;

    const-string v1, "Telefon h\u0151m\u00e9rs\u00e9klet: \u2013"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->tempText:Landroid/widget/TextView;

    const v1, -0x4b473e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 241
    :goto_11
    return-void

    .line 239
    :cond_12
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->tempText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Telefon h\u0151m\u00e9rs\u00e9klet (akku): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    div-int/lit8 v2, p1, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    rem-int/lit8 v2, p1, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b0C"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->tempText:Landroid/widget/TextView;

    const/16 v0, 0x1ae

    if-lt p1, v0, :cond_4b

    const v0, -0x78e8f

    :goto_47
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_11

    :cond_4b
    const/16 v0, 0x190

    if-lt p1, v0, :cond_53

    const v0, -0x440dc

    goto :goto_47

    :cond_53
    const v0, -0xb52180

    goto :goto_47
.end method

.method private showValues()V
    .registers 3

    .prologue
    .line 282
    iget v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->showSingle(I)V

    .line 283
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->seek:Landroid/widget/SeekBar;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->level:I

    if-eq v0, v1, :cond_1a

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->seek:Landroid/widget/SeekBar;

    iget v1, p0, Lhu/sajat/torch/MainActivity;->level:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 284
    :cond_1a
    const/4 v0, 0x1

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    invoke-direct {p0, v0, v1}, Lhu/sajat/torch/MainActivity;->showSep(II)V

    .line 285
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    if-eq v0, v1, :cond_35

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv0:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 286
    :cond_35
    const/4 v0, 0x2

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    invoke-direct {p0, v0, v1}, Lhu/sajat/torch/MainActivity;->showSep(II)V

    .line 287
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;

    if-eqz v0, :cond_50

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    if-eq v0, v1, :cond_50

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;

    iget v1, p0, Lhu/sajat/torch/MainActivity;->lv1:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 288
    :cond_50
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    if-eqz v0, :cond_65

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->warm:I

    if-eq v0, v1, :cond_65

    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    iget v1, p0, Lhu/sajat/torch/MainActivity;->warm:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 289
    :cond_65
    iget v0, p0, Lhu/sajat/torch/MainActivity;->warm:I

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->showWarm(I)V

    .line 290
    return-void
.end method

.method private showWarm(I)V
    .registers 6

    .prologue
    .line 304
    iget v0, p0, Lhu/sajat/torch/MainActivity;->level:I

    invoke-static {v0, p1}, Lhu/sajat/torch/Torch;->mix(II)[I

    move-result-object v0

    .line 305
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->warmText:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Feh\u00e9r (LED 0) \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget v3, v0, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "   S\u00e1rg\u00e1s (LED 1) \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    return-void
.end method

.method private startProbe(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 537
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lhu/sajat/torch/MainActivity;->runProbe(Ljava/lang/String;Z)V

    .line 538
    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 661
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 662
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 663
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 664
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 665
    return-object v0
.end method

.method private topMargin(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .prologue
    .line 711
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 712
    invoke-direct {p0, p1}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 713
    return-object v0
.end method

.method private updateControls()V
    .registers 3

    .prologue
    .line 515
    iget v0, p0, Lhu/sajat/torch/MainActivity;->supportState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_29

    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->maxKnown:Z

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    if-nez v0, :cond_29

    const/4 v0, 0x1

    :goto_e
    iput-boolean v0, p0, Lhu/sajat/torch/MainActivity;->supported:Z

    .line 516
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->supported:Z

    if-eqz v0, :cond_2b

    const/high16 v0, 0x3f800000    # 1.0f

    .line 517
    :goto_16
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 518
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->lg:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 519
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->tm:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 520
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->updateSupportText()V

    .line 521
    return-void

    .line 515
    :cond_29
    const/4 v0, 0x0

    goto :goto_e

    .line 516
    :cond_2b
    const v0, 0x3ecccccd    # 0.4f

    goto :goto_16
.end method

.method private updateSupportText()V
    .registers 3

    .prologue
    .line 525
    iget v0, p0, Lhu/sajat/torch/MainActivity;->supportState:I

    if-nez v0, :cond_18

    const-string v0, "T\u00e1mogat\u00e1s: nincs root"

    .line 531
    :goto_6
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->supportText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->supportText:Landroid/widget/TextView;

    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->supported:Z

    if-eqz v0, :cond_c4

    const v0, -0xb52180

    :goto_14
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 533
    return-void

    .line 526
    :cond_18
    iget v0, p0, Lhu/sajat/torch/MainActivity;->supportState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_39

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "T\u00e1mogat\u00e1s: a l\u00e1mpa f\u00e1jljai hi\u00e1nyoznak ezen a telefonon ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 527
    :cond_39
    iget v0, p0, Lhu/sajat/torch/MainActivity;->supportState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "T\u00e1mogat\u00e1s: nem tesztelt telefon ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 528
    :cond_5a
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    if-eqz v0, :cond_7a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "T\u00e1mogat\u00e1s: a maximum m\u00e9r\u00e9se folyamatban ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 529
    :cond_7a
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->maxKnown:Z

    if-eqz v0, :cond_a7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "T\u00e1mogat\u00e1s: rendben ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", m\u00e9rt max: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lhu/sajat/torch/MainActivity;->maxLamp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    .line 530
    :cond_a7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "T\u00e1mogat\u00e1s: nincs m\u00e9rt maximum ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->devInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    .line 532
    :cond_c4
    iget-boolean v0, p0, Lhu/sajat/torch/MainActivity;->probing:Z

    if-eqz v0, :cond_cd

    const v0, -0x4b473e

    goto/16 :goto_14

    :cond_cd
    const v0, -0x78e8f

    goto/16 :goto_14
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 14

    .prologue
    const/4 v3, 0x1

    const v8, -0xa0c01

    const v11, -0x4b473e

    const/16 v10, 0xe

    const/4 v1, 0x0

    .line 72
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 73
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 74
    const v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 75
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 76
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v2

    const/16 v4, 0x24

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x14

    invoke-direct {p0, v5}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v5

    const/16 v7, 0x1c

    invoke-direct {p0, v7}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v6, v2, v4, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    invoke-virtual {v0, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 78
    invoke-virtual {p0, v0}, Lhu/sajat/torch/MainActivity;->setContentView(Landroid/view/View;)V

    .line 80
    const-string v0, "Torch Level"

    const/16 v2, 0x1c

    invoke-direct {p0, v0, v2, v8}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 81
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 82
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    const-string v0, "Zsebl\u00e1mpa f\u00e9nyer\u0151 \u00b7 MediaTek l\u00e1mpa"

    invoke-direct {p0, v0, v10, v11}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    const/16 v0, 0x12

    invoke-direct {p0, v6, v0}, Lhu/sajat/torch/MainActivity;->card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 87
    const-string v2, "Root ellen\u0151rz\u00e9se..."

    invoke-direct {p0, v2, v10, v11}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/torch/MainActivity;->rootText:Landroid/widget/TextView;

    .line 88
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->rootText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    const-string v2, "Jelenlegi: \u2013"

    invoke-direct {p0, v2, v10, v11}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/torch/MainActivity;->currentText:Landroid/widget/TextView;

    .line 90
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->currentText:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v1, v4, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 91
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->currentText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    const-string v2, "Telefon h\u0151m\u00e9rs\u00e9klet: \u2013"

    invoke-direct {p0, v2, v10, v11}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/torch/MainActivity;->tempText:Landroid/widget/TextView;

    .line 94
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->tempText:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v1, v4, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 95
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->tempText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    const-string v2, "T\u00e1mogat\u00e1s: ellen\u0151rz\u00e9s..."

    invoke-direct {p0, v2, v10, v11}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/torch/MainActivity;->supportText:Landroid/widget/TextView;

    .line 97
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->supportText:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v1, v4, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 98
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->supportText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    invoke-direct {p0, v6, v10}, Lhu/sajat/torch/MainActivity;->card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    .line 102
    const-string v0, "0"

    const/16 v2, 0x40

    invoke-direct {p0, v0, v2, v8}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->levelText:Landroid/widget/TextView;

    .line 103
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->levelText:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 104
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->levelText:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 105
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->levelText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    const-string v0, ""

    invoke-direct {p0, v0, v10, v11}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->percentText:Landroid/widget/TextView;

    .line 107
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->percentText:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 108
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->percentText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    invoke-direct {p0, v1}, Lhu/sajat/torch/MainActivity;->makeSlider(I)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->seek:Landroid/widget/SeekBar;

    .line 110
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->seek:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->sepBox:Landroid/widget/LinearLayout;

    .line 113
    const-string v0, ""

    invoke-direct {p0, v0, v10, v8}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0Text:Landroid/widget/TextView;

    .line 114
    invoke-direct {p0, v3}, Lhu/sajat/torch/MainActivity;->makeSlider(I)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;

    .line 115
    const-string v0, ""

    invoke-direct {p0, v0, v10, v8}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1Text:Landroid/widget/TextView;

    .line 116
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lhu/sajat/torch/MainActivity;->makeSlider(I)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;

    .line 117
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sepBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->sep0Text:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sepBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->sep0:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sepBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->sep1Text:Landroid/widget/TextView;

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->topMargin(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->sepBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->sep1:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->sepBox:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->colorBox:Landroid/widget/LinearLayout;

    .line 125
    const-string v0, ""

    invoke-direct {p0, v0, v10, v8}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->warmText:Landroid/widget/TextView;

    .line 126
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    .line 127
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 128
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    iget v2, p0, Lhu/sajat/torch/MainActivity;->warm:I

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 129
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    new-instance v2, Lhu/sajat/torch/MainActivity$2;

    invoke-direct {v2, p0}, Lhu/sajat/torch/MainActivity$2;-><init>(Lhu/sajat/torch/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 140
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->colorBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->warmText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->colorBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->warmSeek:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->colorBox:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->hbox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 145
    const-string v2, "Ki"

    new-instance v4, Lhu/sajat/torch/MainActivity$3;

    invoke-direct {v4, p0}, Lhu/sajat/torch/MainActivity$3;-><init>(Lhu/sajat/torch/MainActivity;)V

    invoke-direct {p0, v2, v1, v4}, Lhu/sajat/torch/MainActivity;->chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->chipParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    const-string v2, "Alacsony"

    new-instance v4, Lhu/sajat/torch/MainActivity$4;

    invoke-direct {v4, p0}, Lhu/sajat/torch/MainActivity$4;-><init>(Lhu/sajat/torch/MainActivity;)V

    invoke-direct {p0, v2, v1, v4}, Lhu/sajat/torch/MainActivity;->chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->chipParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    const-string v2, "K\u00f6zepes"

    new-instance v4, Lhu/sajat/torch/MainActivity$5;

    invoke-direct {v4, p0}, Lhu/sajat/torch/MainActivity$5;-><init>(Lhu/sajat/torch/MainActivity;)V

    invoke-direct {p0, v2, v1, v4}, Lhu/sajat/torch/MainActivity;->chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->chipParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    const-string v2, "Max"

    new-instance v4, Lhu/sajat/torch/MainActivity$6;

    invoke-direct {v4, p0}, Lhu/sajat/torch/MainActivity$6;-><init>(Lhu/sajat/torch/MainActivity;)V

    invoke-direct {p0, v2, v1, v4}, Lhu/sajat/torch/MainActivity;->chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->chipParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->lc:Landroid/widget/LinearLayout;

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->topMargin(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    invoke-direct {p0, v6, v10}, Lhu/sajat/torch/MainActivity;->card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->lg:Landroid/widget/LinearLayout;

    .line 153
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lg:Landroid/widget/LinearLayout;

    const-string v2, "Melyik LED"

    invoke-direct {p0, v2}, Lhu/sajat/torch/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->hbox()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 155
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->hbox()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 156
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->ledLabels:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->ledChips:[Landroid/widget/TextView;

    move v0, v1

    .line 157
    :goto_240
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->ledLabels:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_27a

    .line 159
    iget-object v7, p0, Lhu/sajat/torch/MainActivity;->ledChips:[Landroid/widget/TextView;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->ledLabels:[Ljava/lang/String;

    aget-object v8, v2, v0

    iget v2, p0, Lhu/sajat/torch/MainActivity;->led:I

    if-ne v0, v2, :cond_276

    move v2, v3

    :goto_250
    new-instance v9, Lhu/sajat/torch/MainActivity$7;

    invoke-direct {v9, p0, v0}, Lhu/sajat/torch/MainActivity$7;-><init>(Lhu/sajat/torch/MainActivity;I)V

    invoke-direct {p0, v8, v2, v9}, Lhu/sajat/torch/MainActivity;->chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v7, v0

    .line 168
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->ledChips:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 169
    const/4 v2, 0x3

    if-ge v0, v2, :cond_278

    move-object v2, v4

    :goto_268
    iget-object v7, p0, Lhu/sajat/torch/MainActivity;->ledChips:[Landroid/widget/TextView;

    aget-object v7, v7, v0

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->chipParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    add-int/lit8 v0, v0, 0x1

    goto :goto_240

    :cond_276
    move v2, v1

    .line 159
    goto :goto_250

    :cond_278
    move-object v2, v5

    .line 169
    goto :goto_268

    .line 171
    :cond_27a
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lg:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->lg:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lhu/sajat/torch/MainActivity;->topMargin(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    invoke-direct {p0, v6, v10}, Lhu/sajat/torch/MainActivity;->card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->tm:Landroid/widget/LinearLayout;

    .line 176
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->tm:Landroid/widget/LinearLayout;

    const-string v2, "Automatikus kikapcsol\u00e1s"

    invoke-direct {p0, v2}, Lhu/sajat/torch/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->hbox()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 178
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->timerLabels:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->timerChips:[Landroid/widget/TextView;

    move v0, v1

    .line 179
    :goto_2af
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->timerLabels:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_2de

    .line 181
    iget-object v5, p0, Lhu/sajat/torch/MainActivity;->timerChips:[Landroid/widget/TextView;

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->timerLabels:[Ljava/lang/String;

    aget-object v7, v2, v0

    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->timerValues:[I

    aget v2, v2, v0

    iget v8, p0, Lhu/sajat/torch/MainActivity;->secs:I

    if-ne v2, v8, :cond_2dc

    move v2, v3

    :goto_2c3
    new-instance v8, Lhu/sajat/torch/MainActivity$8;

    invoke-direct {v8, p0, v0}, Lhu/sajat/torch/MainActivity$8;-><init>(Lhu/sajat/torch/MainActivity;I)V

    invoke-direct {p0, v7, v2, v8}, Lhu/sajat/torch/MainActivity;->chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v5, v0

    .line 188
    iget-object v2, p0, Lhu/sajat/torch/MainActivity;->timerChips:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->chipParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    add-int/lit8 v0, v0, 0x1

    goto :goto_2af

    :cond_2dc
    move v2, v1

    .line 181
    goto :goto_2c3

    .line 190
    :cond_2de
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->tm:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    const-string v0, ""

    const/16 v2, 0xd

    invoke-direct {p0, v0, v2, v11}, Lhu/sajat/torch/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/torch/MainActivity;->resultText:Landroid/widget/TextView;

    .line 193
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->resultText:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lhu/sajat/torch/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 194
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->resultText:Landroid/widget/TextView;

    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->showMode()V

    .line 197
    return-void
.end method

.method protected onPause()V
    .registers 3

    .prologue
    .line 209
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 210
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->tempTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 211
    return-void
.end method

.method protected onResume()V
    .registers 3

    .prologue
    .line 201
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 202
    invoke-direct {p0}, Lhu/sajat/torch/MainActivity;->refresh()V

    .line 203
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->tempTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 204
    iget-object v0, p0, Lhu/sajat/torch/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lhu/sajat/torch/MainActivity;->tempTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 205
    return-void
.end method
