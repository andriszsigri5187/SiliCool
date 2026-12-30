.class public Lhu/sajat/osb/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/osb/MainActivity$StatusText;,
        Lhu/sajat/osb/MainActivity$Line;,
        Lhu/sajat/osb/MainActivity$CountingInputStream;
    }
.end annotation


# static fields
.field private static ACC:I = 0x0

.field private static ACC2:I = 0x0

.field private static final ACCENTS:[[I

.field private static final BAD:I = -0x48e7b

.field private static BG:I = 0x0

.field private static BGMID:I = 0x0

.field private static CARD:I = 0x0

.field private static CARD2:I = 0x0

.field private static final DIR:Ljava/lang/String; = "/storage/emulated/0/Download"

.field private static final EDGE:I = 0x1fffffff

.field private static final GOOD:I = -0xcb2c67

.field private static final GREY:I = -0x656c43

.field private static final INK:I = -0xa0c01

.field private static final PINK:I = -0xb8d4a

.field private static final PRESETS:[I

.field private static final TAB_COUNT:I = 0x4

.field private static final THEMES:[[I


# instance fields
.field private again:Landroid/widget/TextView;

.field private bar:Lhu/sajat/osb/Ui$Shimmer;

.field private volatile busy:Z

.field private volatile cancel:Z

.field private cancelBtn:Landroid/widget/TextView;

.field private checks:Landroid/widget/LinearLayout;

.field private chips:[Landroid/widget/TextView;

.field private downloading:Z

.field private files:Landroid/widget/LinearLayout;

.field private frame:Landroid/widget/FrameLayout;

.field private volatile gsiSize:Ljava/lang/String;

.field private volatile gsiStatus:Ljava/lang/String;

.field private intro:Landroid/widget/FrameLayout;

.field private introBtn:Landroid/widget/LinearLayout;

.field private introRows:Landroid/widget/LinearLayout;

.field private introVerdict:Landroid/widget/LinearLayout;

.field private listTitle:Landroid/widget/TextView;

.field private locked:Z

.field private noRoot:Z

.field private noRootNote:Landroid/view/View;

.field private ready:Z

.field private rootOnly:Landroid/widget/LinearLayout;

.field private scroll:Landroid/widget/ScrollView;

.field private status:Lhu/sajat/osb/MainActivity$StatusText;

.field private sysCard:Landroid/widget/LinearLayout;

.field private tabIcons:[Lhu/sajat/osb/Ui$Icon;

.field private tabInstall:Landroid/widget/LinearLayout;

.field private tabItems:[Landroid/widget/LinearLayout;

.field private tabLabels:[Landroid/widget/TextView;

.field private tabSettings:Landroid/widget/LinearLayout;

.field private tabState:Landroid/widget/LinearLayout;

.field private tabSystem:Landroid/widget/LinearLayout;

.field private userdata:I

.field private visible:Z


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .prologue
    const/4 v5, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x4

    const/4 v3, 0x2

    .line 67
    const v0, -0xf5f8ec

    sput v0, Lhu/sajat/osb/MainActivity;->BG:I

    const v0, -0xe8edd5

    sput v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const v0, -0xe0e7c8

    sput v0, Lhu/sajat/osb/MainActivity;->CARD2:I

    const v0, -0xf0f5e0

    sput v0, Lhu/sajat/osb/MainActivity;->BGMID:I

    .line 68
    const v0, -0x587406

    sput v0, Lhu/sajat/osb/MainActivity;->ACC:I

    const v0, -0x83a301

    sput v0, Lhu/sajat/osb/MainActivity;->ACC2:I

    .line 69
    new-array v0, v3, [[I

    new-array v1, v4, [I

    fill-array-data v1, :array_66

    aput-object v1, v0, v2

    new-array v1, v4, [I

    fill-array-data v1, :array_72

    aput-object v1, v0, v5

    sput-object v0, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    .line 73
    const/4 v0, 0x5

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_7e

    aput-object v1, v0, v2

    new-array v1, v3, [I

    fill-array-data v1, :array_86

    aput-object v1, v0, v5

    new-array v1, v3, [I

    fill-array-data v1, :array_8e

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [I

    fill-array-data v2, :array_96

    aput-object v2, v0, v1

    new-array v1, v3, [I

    fill-array-data v1, :array_9e

    aput-object v1, v0, v4

    sput-object v0, Lhu/sajat/osb/MainActivity;->ACCENTS:[[I

    .line 80
    new-array v0, v4, [I

    fill-array-data v0, :array_a6

    sput-object v0, Lhu/sajat/osb/MainActivity;->PRESETS:[I

    return-void

    .line 69
    nop

    :array_66
    .array-data 4
        -0xf5f8ec
        -0xe8edd5
        -0xe0e7c8
        -0xf0f5e0
    .end array-data

    :array_72
    .array-data 4
        -0x1000000
        -0xededee
        -0xe5e5e6
        -0xf6f6f7
    .end array-data

    .line 73
    :array_7e
    .array-data 4
        -0x587406
        -0x83a301
    .end array-data

    :array_86
    .array-data 4
        -0x9f5a06
        -0xc47d0a
    .end array-data

    :array_8e
    .array-data 4
        -0xcb2c67
        -0xef467f
    .end array-data

    :array_96
    .array-data 4
        -0xb8d4a
        -0x13b767
    .end array-data

    :array_9e
    .array-data 4
        -0x440dc
        -0xa61f5
    .end array-data

    .line 80
    :array_a6
    .array-data 4
        0x4
        0x8
        0x10
        0x20
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 94
    const/16 v0, 0x8

    iput v0, p0, Lhu/sajat/osb/MainActivity;->userdata:I

    .line 102
    const-string v0, ""

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->gsiStatus:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->gsiSize:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 63
    sget v0, Lhu/sajat/osb/MainActivity;->ACC:I

    return v0
.end method

.method static synthetic access$100(Lhu/sajat/osb/MainActivity;I)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1000(Lhu/sajat/osb/MainActivity;)V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->check()V

    return-void
.end method

.method static synthetic access$1100(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->setLang(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lhu/sajat/osb/MainActivity;I)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->setAccent(I)V

    return-void
.end method

.method static synthetic access$1300(Lhu/sajat/osb/MainActivity;)V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->buildIntro()V

    return-void
.end method

.method static synthetic access$1400(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Z)Ljava/util/List;
    .registers 4

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lhu/sajat/osb/MainActivity;->runCmd(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1500(Lhu/sajat/osb/MainActivity;I)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->applyTheme(I)V

    return-void
.end method

.method static synthetic access$1600(Lhu/sajat/osb/MainActivity;)Z
    .registers 2

    .prologue
    .line 63
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    return v0
.end method

.method static synthetic access$1602(Lhu/sajat/osb/MainActivity;Z)Z
    .registers 2

    .prologue
    .line 63
    iput-boolean p1, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    return p1
.end method

.method static synthetic access$1700(Lhu/sajat/osb/MainActivity;)V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->toast()V

    return-void
.end method

.method static synthetic access$1800(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 63
    invoke-static {p0}, Lhu/sajat/osb/MainActivity;->removeCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1900(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I
    .registers 3

    .prologue
    .line 63
    invoke-static {p0, p1}, Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    move-result v0

    return v0
.end method

.method static synthetic access$200(Lhu/sajat/osb/MainActivity;I)I
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$2000(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2100(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->work(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 63
    invoke-direct {p0, p1, p2, p3}, Lhu/sajat/osb/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$2300(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .prologue
    .line 63
    invoke-static {p0}, Lhu/sajat/osb/MainActivity;->lines(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400(Lhu/sajat/osb/MainActivity;Ljava/lang/String;J)Ljava/lang/String;
    .registers 6

    .prologue
    .line 63
    invoke-direct {p0, p1, p2, p3}, Lhu/sajat/osb/MainActivity;->preflight(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2500(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->load(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2600(Lhu/sajat/osb/MainActivity;Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->pop(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2700(Lhu/sajat/osb/MainActivity;)Lhu/sajat/osb/MainActivity$StatusText;
    .registers 2

    .prologue
    .line 63
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    return-object v0
.end method

.method static synthetic access$2800(Lhu/sajat/osb/MainActivity;)V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->syncBar()V

    return-void
.end method

.method static synthetic access$2900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->copyAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lhu/sajat/osb/MainActivity;)Z
    .registers 2

    .prologue
    .line 63
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->cancel:Z

    return v0
.end method

.method static synthetic access$3002(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 63
    iput-object p1, p0, Lhu/sajat/osb/MainActivity;->gsiStatus:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lhu/sajat/osb/MainActivity;Z)Z
    .registers 2

    .prologue
    .line 63
    iput-boolean p1, p0, Lhu/sajat/osb/MainActivity;->cancel:Z

    return p1
.end method

.method static synthetic access$3102(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 63
    iput-object p1, p0, Lhu/sajat/osb/MainActivity;->gsiSize:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3200(Lhu/sajat/osb/MainActivity;ZLjava/util/List;Ljava/util/List;)V
    .registers 4

    .prologue
    .line 63
    invoke-direct {p0, p1, p2, p3}, Lhu/sajat/osb/MainActivity;->show(ZLjava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$3300(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->confirm(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3400(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->removeFile(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3500(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lhu/sajat/osb/MainActivity;->prepare(Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$3700(Lhu/sajat/osb/MainActivity;)Ljava/util/Set;
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->deviceNames()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3800(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->ready(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .prologue
    .line 63
    invoke-direct {p0, p1, p2, p3}, Lhu/sajat/osb/MainActivity;->finishWork(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$400(Lhu/sajat/osb/MainActivity;IZ)V
    .registers 3

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lhu/sajat/osb/MainActivity;->tab(IZ)V

    return-void
.end method

.method static synthetic access$4000(Lhu/sajat/osb/MainActivity;Z)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->keepOn(Z)V

    return-void
.end method

.method static synthetic access$4100(Lhu/sajat/osb/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .prologue
    .line 63
    invoke-direct {p0, p1, p2, p3}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$4200(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->copy(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4300(Lhu/sajat/osb/MainActivity;)[Landroid/widget/LinearLayout;
    .registers 2

    .prologue
    .line 63
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabItems:[Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$4400(Lhu/sajat/osb/MainActivity;)Landroid/widget/FrameLayout;
    .registers 2

    .prologue
    .line 63
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$4402(Lhu/sajat/osb/MainActivity;Landroid/widget/FrameLayout;)Landroid/widget/FrameLayout;
    .registers 2

    .prologue
    .line 63
    iput-object p1, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    return-object p1
.end method

.method static synthetic access$4500(Lhu/sajat/osb/MainActivity;)Landroid/widget/FrameLayout;
    .registers 2

    .prologue
    .line 63
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$4600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->download(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 63
    invoke-static {p0, p1}, Lhu/sajat/osb/MainActivity;->fileNameOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$4800(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Landroid/net/Uri;J[J)Z
    .registers 7

    .prologue
    .line 63
    invoke-direct/range {p0 .. p5}, Lhu/sajat/osb/MainActivity;->downloadRanged(Ljava/lang/String;Landroid/net/Uri;J[J)Z

    move-result v0

    return v0
.end method

.method static synthetic access$4902(Lhu/sajat/osb/MainActivity;Z)Z
    .registers 2

    .prologue
    .line 63
    iput-boolean p1, p0, Lhu/sajat/osb/MainActivity;->downloading:Z

    return p1
.end method

.method static synthetic access$500(Lhu/sajat/osb/MainActivity;)I
    .registers 2

    .prologue
    .line 63
    iget v0, p0, Lhu/sajat/osb/MainActivity;->userdata:I

    return v0
.end method

.method static synthetic access$5000(Lhu/sajat/osb/MainActivity;)Z
    .registers 2

    .prologue
    .line 63
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->visible:Z

    return v0
.end method

.method static synthetic access$502(Lhu/sajat/osb/MainActivity;I)I
    .registers 2

    .prologue
    .line 63
    iput p1, p0, Lhu/sajat/osb/MainActivity;->userdata:I

    return p1
.end method

.method static synthetic access$5100(Lhu/sajat/osb/MainActivity;)Z
    .registers 2

    .prologue
    .line 63
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->noRoot:Z

    return v0
.end method

.method static synthetic access$5200(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;)V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->pickedNoRoot(Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic access$600()[I
    .registers 1

    .prologue
    .line 63
    sget-object v0, Lhu/sajat/osb/MainActivity;->PRESETS:[I

    return-object v0
.end method

.method static synthetic access$700(Lhu/sajat/osb/MainActivity;)V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->refreshChips()V

    return-void
.end method

.method static synthetic access$800(Lhu/sajat/osb/MainActivity;)V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->askSize()V

    return-void
.end method

.method static synthetic access$900(Lhu/sajat/osb/MainActivity;)V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->askLink()V

    return-void
.end method

.method private action(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    .line 771
    invoke-direct {p0, p2, p3, p4}, Lhu/sajat/osb/MainActivity;->row(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 772
    new-instance v1, Lhu/sajat/osb/MainActivity$21;

    invoke-direct {v1, p0, p6, p5}, Lhu/sajat/osb/MainActivity$21;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 782
    const/16 v1, 0x8

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 783
    return-void
.end method

.method private add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .registers 7

    .prologue
    .line 872
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 873
    invoke-direct {p0, p3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 874
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 875
    return-void
.end method

.method private applyLauncherLanguage(Ljava/lang/String;)V
    .registers 12

    .prologue
    const/4 v6, 0x3

    const/4 v2, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 448
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 449
    new-array v5, v6, [Ljava/lang/String;

    const-string v3, "hu"

    aput-object v3, v5, v0

    const-string v3, "en"

    aput-object v3, v5, v1

    const-string v3, "de"

    aput-object v3, v5, v2

    .line 450
    new-array v6, v6, [Ljava/lang/String;

    const-string v3, "LauncherHu"

    aput-object v3, v6, v0

    const-string v3, "LauncherEn"

    aput-object v3, v6, v1

    const-string v3, "LauncherDe"

    aput-object v3, v6, v2

    .line 452
    :try_start_24
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    move v3, v0

    .line 453
    :goto_29
    array-length v0, v5

    if-ge v3, v0, :cond_64

    .line 454
    new-instance v8, Landroid/content/ComponentName;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v9, v6, v3

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v4, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    aget-object v0, v5, v3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    move v0, v1

    .line 457
    :goto_53
    invoke-virtual {v7, v8}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v9

    if-eq v9, v0, :cond_5d

    .line 458
    const/4 v9, 0x1

    invoke-virtual {v7, v8, v0, v9}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_5d} :catch_63

    .line 453
    :cond_5d
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_29

    :cond_61
    move v0, v2

    .line 456
    goto :goto_53

    .line 460
    :catch_63
    move-exception v0

    .line 461
    :cond_64
    return-void
.end method

.method private applyTheme(I)V
    .registers 4

    .prologue
    .line 469
    const-string v0, "osb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "theme"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 470
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->recreate()V

    .line 471
    return-void
.end method

.method private ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 7

    .prologue
    .line 1037
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "M\u00e9gse"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lhu/sajat/osb/MainActivity$26;

    invoke-direct {v1, p0, p3}, Lhu/sajat/osb/MainActivity$26;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/Runnable;)V

    .line 1038
    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1037
    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->pop(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 1041
    return-void
.end method

.method private askLink()V
    .registers 7

    .prologue
    const/16 v4, 0x16

    const/4 v5, 0x0

    .line 1672
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-eqz v0, :cond_b

    .line 1673
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->toast()V

    .line 1696
    :goto_a
    return-void

    .line 1676
    :cond_b
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1677
    const-string v0, "https://\u2026"

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1678
    const v0, -0xa0c01

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1679
    const v0, -0x656c43

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1680
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1682
    :try_start_25
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 1683
    if-eqz v0, :cond_60

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-lez v2, :cond_60

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_60

    .line 1684
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1685
    const-string v2, "http"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_60

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_60} :catch_b1

    .line 1688
    :cond_60
    :goto_60
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1689
    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1690
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1691
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "K\u00f6zvetlen let\u00f6lt\u00e9si link"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "M\u00e9gse"

    .line 1692
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Let\u00f6lt\u00e9s"

    .line 1693
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$39;

    invoke-direct {v3, p0, v1}, Lhu/sajat/osb/MainActivity$39;-><init>(Lhu/sajat/osb/MainActivity;Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1691
    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->pop(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    goto/16 :goto_a

    .line 1687
    :catch_b1
    move-exception v0

    goto :goto_60
.end method

.method private askSize()V
    .registers 7

    .prologue
    const/16 v4, 0x16

    .line 786
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 787
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 788
    iget v1, p0, Lhu/sajat/osb/MainActivity;->userdata:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 789
    const v1, -0xa0c01

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 790
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 791
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 792
    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 793
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Adat az \u00faj rendszernek (GB, 2\u2013128)"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "M\u00e9gse"

    .line 795
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "K\u00e9sz"

    .line 796
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$22;

    invoke-direct {v3, p0, v0}, Lhu/sajat/osb/MainActivity$22;-><init>(Lhu/sajat/osb/MainActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 794
    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->pop(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 804
    return-void
.end method

.method private badge(IIIIZ)Landroid/widget/LinearLayout;
    .registers 11

    .prologue
    .line 961
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 962
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 963
    const v0, 0xffffff

    and-int/2addr v0, p2

    const/high16 v2, 0x26000000

    or-int/2addr v0, v2

    .line 964
    if-eqz p5, :cond_40

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_17
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 965
    new-instance v0, Lhu/sajat/osb/Ui$Icon;

    invoke-direct {v0, p0, p1, p2}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 966
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 967
    return-object v1

    .line 964
    :cond_40
    const/16 v2, 0xe

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_17
.end method

.method private banner(Ljava/lang/String;II)Landroid/widget/LinearLayout;
    .registers 11

    .prologue
    const v3, 0xffffff

    const/16 v6, 0x14

    const/16 v5, 0xe

    .line 971
    const/16 v0, 0xd

    invoke-direct {p0, v5, v0}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 972
    and-int v1, p3, v3

    const/high16 v2, 0x1a000000

    or-int/2addr v1, v2

    const/16 v2, 0x12

    and-int/2addr v3, p3

    const/high16 v4, 0x44000000    # 512.0f

    or-int/2addr v3, v4

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 973
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 974
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 975
    new-instance v2, Lhu/sajat/osb/Ui$Icon;

    invoke-direct {v2, p0, p2, p3}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    const v1, -0xa0c01

    invoke-direct {p0, p1, v5, v1}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 977
    return-object v0
.end method

.method private bottomParams()Landroid/widget/FrameLayout$LayoutParams;
    .registers 6

    .prologue
    const/16 v4, 0x1c

    .line 681
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x51

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 682
    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x28

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 683
    return-object v0
.end method

.method private buildIntro()V
    .registers 13

    .prologue
    const/16 v11, 0x8

    const/4 v7, 0x0

    const/16 v10, 0x16

    const/4 v9, 0x1

    const/4 v8, -0x1

    .line 1460
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    .line 1461
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v3, 0x3

    new-array v3, v3, [I

    sget v4, Lhu/sajat/osb/MainActivity;->BG:I

    aput v4, v3, v7

    sget v4, Lhu/sajat/osb/MainActivity;->BGMID:I

    aput v4, v3, v9

    const/4 v4, 0x2

    sget v5, Lhu/sajat/osb/MainActivity;->BG:I

    aput v5, v3, v4

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1462
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v9}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1463
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v9}, Landroid/widget/FrameLayout;->setFitsSystemWindows(Z)V

    .line 1464
    iget-object v6, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    sget v1, Lhu/sajat/osb/MainActivity;->ACC2:I

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/16 v4, 0x17c

    const/16 v5, 0x70

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->glow(IFFII)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x1cc

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v8, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1465
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1466
    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1467
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1468
    invoke-direct {p0, v10}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x1e

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v10}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x82

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1469
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1470
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1471
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "icon"

    const-string v5, "drawable"

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1472
    new-instance v3, Lhu/sajat/osb/MainActivity$36;

    invoke-direct {v3, p0}, Lhu/sajat/osb/MainActivity$36;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 1475
    invoke-virtual {v2, v9}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 1476
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x58

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x58

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1477
    const-string v2, "\u00dcdv a DSU V\u00e1lt\u00f3ban"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1a

    const v4, -0xa0c01

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1478
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1479
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1480
    const/16 v3, 0x12

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1481
    const-string v2, "El\u0151sz\u00f6r megn\u00e9zem, mire k\u00e9pes a telefonod: van-e root, nyitott-e a bootloader, \u00e9s hogy n\u00e9z ki a k\u00e9sz\u00fcl\u00e9k."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    const v4, -0x656c43

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1482
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1483
    invoke-direct {p0, v1, v2, v11}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1484
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1485
    const-string v3, "Ellen\u0151rz\u00e9s"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v2, v3, v7}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1486
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    .line 1487
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    const/16 v4, 0x12

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x12

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x10

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1488
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    sget v4, Lhu/sajat/osb/MainActivity;->CARD:I

    const v5, 0x1fffffff

    invoke-direct {p0, v4, v10, v5}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1489
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v3, v11}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1490
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lhu/sajat/osb/MainActivity;->introVerdict:Landroid/widget/LinearLayout;

    .line 1491
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->introVerdict:Landroid/widget/LinearLayout;

    const/16 v4, 0xc

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1492
    const-string v3, "K\u00e9sz\u00fcl\u00e9k"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v2, v3, v10}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1493
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->deviceCard()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-direct {p0, v2, v3, v11}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1494
    const/16 v3, 0x1a

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1495
    const-string v2, "Ellen\u0151rz\u00e9s..."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v9}, Lhu/sajat/osb/MainActivity;->primary(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/osb/MainActivity;->introBtn:Landroid/widget/LinearLayout;

    .line 1496
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->introBtn:Landroid/widget/LinearLayout;

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1497
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1498
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1499
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->introBtn:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->bottomParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1500
    const-string v0, "Ellen\u0151rz\u00e9s... (ha k\u00e9ri, enged\u00e9lyezd a root hozz\u00e1f\u00e9r\u00e9st)"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe

    const v2, -0x656c43

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1501
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1502
    new-instance v0, Lhu/sajat/osb/Ui$Shimmer;

    invoke-direct {v0, p0}, Lhu/sajat/osb/Ui$Shimmer;-><init>(Landroid/content/Context;)V

    .line 1503
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1504
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1505
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1506
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1507
    return-void
.end method

.method private buildLang()V
    .registers 14

    .prologue
    .line 620
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 621
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v3, 0x3

    new-array v3, v3, [I

    const/4 v4, 0x0

    sget v5, Lhu/sajat/osb/MainActivity;->BG:I

    aput v5, v3, v4

    const/4 v4, 0x1

    sget v5, Lhu/sajat/osb/MainActivity;->BGMID:I

    aput v5, v3, v4

    const/4 v4, 0x2

    sget v5, Lhu/sajat/osb/MainActivity;->BG:I

    aput v5, v3, v4

    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 622
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 623
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setFitsSystemWindows(Z)V

    .line 624
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 625
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 626
    const/16 v0, 0x1c

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    const/16 v1, 0x28

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    const/16 v4, 0x1c

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8c

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v0, v1, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 627
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 628
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v4, "icon"

    const-string v5, "drawable"

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 629
    new-instance v1, Lhu/sajat/osb/MainActivity$17;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$17;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 632
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 633
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x58

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x58

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 634
    const-string v0, "Nyelv / Language"

    const/16 v1, 0x1a

    const v4, -0xa0c01

    invoke-direct {p0, v0, v1, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 635
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 636
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 637
    const/16 v1, 0x16

    invoke-direct {p0, v3, v0, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 638
    const-string v0, "V\u00e1laszd ki a nyelvet \u00b7 Choose your language \u00b7 Sprache w\u00e4hlen"

    const/16 v1, 0xe

    const v4, -0x656c43

    invoke-direct {p0, v0, v1, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 639
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 640
    const/4 v1, 0x6

    invoke-direct {p0, v3, v0, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 641
    const/4 v0, 0x3

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "en"

    aput-object v1, v4, v0

    const/4 v0, 0x1

    const-string v1, "hu"

    aput-object v1, v4, v0

    const/4 v0, 0x2

    const-string v1, "de"

    aput-object v1, v4, v0

    .line 642
    const/4 v0, 0x3

    new-array v5, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "English"

    aput-object v1, v5, v0

    const/4 v0, 0x1

    const-string v1, "Magyar"

    aput-object v1, v5, v0

    const/4 v0, 0x2

    const-string v1, "Deutsch"

    aput-object v1, v5, v0

    .line 643
    const/4 v0, 0x0

    :goto_d7
    array-length v1, v4

    if-ge v0, v1, :cond_1cc

    .line 644
    aget-object v6, v4, v0

    .line 645
    sget-object v1, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 647
    const/16 v1, 0x10

    const/16 v8, 0xe

    invoke-direct {p0, v1, v8}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 648
    if-eqz v7, :cond_1ac

    const v1, 0x2ea78bfa

    const/16 v9, 0x16

    sget v10, Lhu/sajat/osb/MainActivity;->ACC:I

    invoke-direct {p0, v1, v9, v10}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    :goto_f7
    const/16 v9, 0x16

    invoke-direct {p0, v1, v9}, Lhu/sajat/osb/MainActivity;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 649
    new-instance v1, Ljava/util/Locale;

    const-string v9, "en"

    invoke-direct {v1, v9}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0xf

    if-eqz v7, :cond_1b9

    sget v1, Lhu/sajat/osb/MainActivity;->ACC:I

    :goto_111
    invoke-direct {p0, v9, v10, v1}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 650
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 651
    const/16 v1, 0x11

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 652
    if-eqz v7, :cond_1be

    const v1, 0x33a78bfa

    :goto_124
    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 653
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x2e

    invoke-direct {p0, v10}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v10

    const/16 v11, 0x2e

    invoke-direct {p0, v11}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    aget-object v9, v5, v0

    const/16 v10, 0x11

    if-eqz v7, :cond_1c2

    const v1, -0xa0c01

    :goto_148
    invoke-direct {p0, v9, v10, v1}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 655
    if-eqz v7, :cond_1c6

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_150
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 656
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual {v9, v1, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 657
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v1, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    if-eqz v7, :cond_189

    new-instance v1, Lhu/sajat/osb/Ui$Icon;

    const/4 v7, 0x3

    sget v9, Lhu/sajat/osb/MainActivity;->ACC:I

    invoke-direct {v1, p0, v7, v9}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x16

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    const/16 v10, 0x16

    invoke-direct {p0, v10}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 659
    :cond_189
    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 660
    new-instance v1, Lhu/sajat/osb/MainActivity$18;

    invoke-direct {v1, p0, v6}, Lhu/sajat/osb/MainActivity$18;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 663
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v7, -0x2

    invoke-direct {v6, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 664
    if-nez v0, :cond_1c9

    const/16 v1, 0x1e

    :goto_19f
    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 665
    invoke-virtual {v3, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_d7

    .line 648
    :cond_1ac
    sget v1, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v9, 0x16

    const v10, 0x1fffffff

    invoke-direct {p0, v1, v9, v10}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto/16 :goto_f7

    .line 649
    :cond_1b9
    const v1, -0x656c43

    goto/16 :goto_111

    .line 652
    :cond_1be
    sget v1, Lhu/sajat/osb/MainActivity;->CARD2:I

    goto/16 :goto_124

    .line 654
    :cond_1c2
    const v1, -0x656c43

    goto :goto_148

    .line 655
    :cond_1c6
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_150

    .line 664
    :cond_1c9
    const/16 v1, 0xc

    goto :goto_19f

    .line 667
    :cond_1cc
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x1

    invoke-direct {v0, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 668
    const-string v0, "Tov\u00e1bb \u00b7 Continue \u00b7 Weiter"

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->primary(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 669
    new-instance v1, Lhu/sajat/osb/MainActivity$19;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$19;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 675
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->bottomParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 676
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-direct {v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 677
    return-void
.end method

.method private buildThemeStep()V
    .registers 12

    .prologue
    const/4 v10, 0x3

    const/16 v9, 0x11

    const/16 v6, 0x1c

    const/4 v8, 0x1

    const/4 v7, -0x1

    .line 475
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 476
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v3, v10, [I

    const/4 v4, 0x0

    sget v5, Lhu/sajat/osb/MainActivity;->BG:I

    aput v5, v3, v4

    sget v4, Lhu/sajat/osb/MainActivity;->BGMID:I

    aput v4, v3, v8

    const/4 v4, 0x2

    sget v5, Lhu/sajat/osb/MainActivity;->BG:I

    aput v5, v3, v4

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 477
    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 478
    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setFitsSystemWindows(Z)V

    .line 479
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 480
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 481
    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 482
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 483
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "icon"

    const-string v5, "drawable"

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 484
    new-instance v3, Lhu/sajat/osb/MainActivity$12;

    invoke-direct {v3, p0}, Lhu/sajat/osb/MainActivity$12;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 487
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 488
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x58

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x58

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    const-string v2, "T\u00e9ma"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1a

    const v4, -0xa0c01

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 490
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 491
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 492
    const/16 v3, 0x16

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 493
    const-string v2, "V\u00e1lassz t\u00e9m\u00e1t az appnak."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    const v4, -0x656c43

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 494
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 495
    const/4 v3, 0x6

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 496
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->themeRow()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x18

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 497
    const-string v2, "Tov\u00e1bb"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v10}, Lhu/sajat/osb/MainActivity;->primary(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 498
    new-instance v3, Lhu/sajat/osb/MainActivity$13;

    invoke-direct {v3, p0}, Lhu/sajat/osb/MainActivity$13;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 504
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->bottomParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    return-void
.end method

.method private button(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/16 v5, 0x14

    const/16 v4, 0xf

    const/16 v3, 0xe

    .line 886
    const/16 v0, 0x10

    const v1, -0xa0c01

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 887
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 888
    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 889
    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 890
    sget v1, Lhu/sajat/osb/MainActivity;->CARD:I

    const v2, 0x1fffffff

    invoke-direct {p0, v1, v5, v2}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-direct {p0, v1, v5}, Lhu/sajat/osb/MainActivity;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 891
    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 892
    return-object v0
.end method

.method private check()V
    .registers 3

    .prologue
    .line 1085
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-eqz v0, :cond_5

    .line 1110
    :goto_4
    return-void

    .line 1086
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 1087
    const-string v0, "Ellen\u0151rz\u00e9s... (ha k\u00e9ri, enged\u00e9lyezd a root hozz\u00e1f\u00e9r\u00e9st)"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0xa0c01

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 1088
    new-instance v0, Lhu/sajat/osb/MainActivity$29;

    invoke-direct {v0, p0}, Lhu/sajat/osb/MainActivity$29;-><init>(Lhu/sajat/osb/MainActivity;)V

    .line 1109
    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity$29;->start()V

    goto :goto_4
.end method

.method private cleanOld()V
    .registers 2

    .prologue
    .line 1650
    new-instance v0, Lhu/sajat/osb/MainActivity$38;

    invoke-direct {v0, p0}, Lhu/sajat/osb/MainActivity$38;-><init>(Lhu/sajat/osb/MainActivity;)V

    .line 1668
    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity$38;->start()V

    .line 1669
    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 3

    .prologue
    .line 866
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 867
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 868
    return-object v0
.end method

.method private confirm(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 834
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-eqz v0, :cond_8

    .line 835
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->toast()V

    .line 861
    :goto_7
    return-void

    .line 838
    :cond_8
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    if-nez v0, :cond_1c

    .line 839
    const-string v0, "Nem ind\u00edthat\u00f3"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Valamelyik felt\u00e9tel hi\u00e1nyzik (l\u00e1sd a piros \u2716 jeleket), vagy nincs root enged\u00e9ly."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 842
    :cond_1c
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 843
    new-instance v1, Lhu/sajat/osb/MainActivity$23;

    invoke-direct {v1, p0, p1, v0}, Lhu/sajat/osb/MainActivity$23;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 860
    invoke-virtual {v1}, Lhu/sajat/osb/MainActivity$23;->start()V

    goto :goto_7
.end method

.method private copy(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1409
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "adb"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1410
    const-string v0, "Parancs a v\u00e1g\u00f3lapon"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1411
    return-void
.end method

.method private copyAsset(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    .line 1937
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 1939
    :try_start_d
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 1940
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1941
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 1942
    :goto_1e
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_2c

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1e

    .line 1946
    :catch_29
    move-exception v0

    .line 1947
    const/4 v0, 0x0

    :goto_2b
    return-object v0

    .line 1943
    :cond_2c
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 1944
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_32} :catch_29

    goto :goto_2b
.end method

.method private deviceCard()Landroid/widget/LinearLayout;
    .registers 15

    .prologue
    const/16 v3, 0x12

    const/4 v6, 0x0

    const-wide/high16 v12, 0x41d0000000000000L    # 1.073741824E9

    .line 1426
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1427
    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1428
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v2, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1429
    const-string v0, "ro.boot.slot_suffix"

    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "ro.boot.verifiedbootstate"

    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1430
    const-string v0, "Modell"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v0, v4}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1431
    const-string v0, "K\u00f3dn\u00e9v"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-direct {p0, v1, v0, v4}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1432
    const-string v0, "Android"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " (API "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v0, v4}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1433
    const-string v0, "Rendszerverzi\u00f3"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-direct {p0, v1, v0, v4}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1434
    const-string v0, "Biztons\u00e1gi jav\u00edt\u00e1s"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    invoke-direct {p0, v1, v0, v4}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1435
    const-string v0, "Processzor"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u00b7 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_168

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v0, v0, v6

    :goto_c5
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v4, v0}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1436
    const-string v0, "Kernel"

    const-string v4, "os.version"

    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v0, v4}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1438
    :try_start_db
    new-instance v4, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v4}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1439
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0, v4}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1440
    const-string v0, "Mem\u00f3ria"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "%.1f GB"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    iget-wide v10, v4, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    long-to-double v10, v10

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v7, v8

    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v0, v4}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1441
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1442
    const-string v4, "T\u00e1rhely"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "%.0f GB, ebb\u0151l szabad %.0f GB"

    invoke-static {v6}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    .line 1443
    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v10

    long-to-double v10, v10

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x1

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v10

    long-to-double v10, v10

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v7, v8

    .line 1442
    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v4, v0}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_149
    .catch Ljava/lang/Exception; {:try_start_db .. :try_end_149} :catch_16c

    .line 1445
    :goto_149
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_158

    const-string v0, "Akt\u00edv slot"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1446
    :cond_158
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_167

    const-string v0, "Ind\u00edt\u00e1s ellen\u0151rz\u00e9se"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0, v3}, Lhu/sajat/osb/MainActivity;->info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1447
    :cond_167
    return-object v1

    .line 1435
    :cond_168
    const-string v0, "?"

    goto/16 :goto_c5

    .line 1444
    :catch_16c
    move-exception v0

    goto :goto_149
.end method

.method private deviceNames()Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 1573
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1574
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ro.product.device"

    aput-object v3, v2, v0

    const/4 v3, 0x1

    const-string v4, "ro.product.vendor.device"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "ro.product.odm.device"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "ro.product.board"

    aput-object v4, v2, v3

    .line 1575
    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1576
    array-length v3, v2

    :goto_26
    if-ge v0, v3, :cond_42

    aget-object v4, v2, v0

    .line 1577
    invoke-static {v4}, Lhu/sajat/osb/MainActivity;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 1578
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3f

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1576
    :cond_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 1580
    :cond_42
    return-object v1
.end method

.method private download(Ljava/lang/String;)V
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 1717
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 1718
    const-string v0, "Nem j\u00f3 link"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "A linknek http:// vagy https:// kezdet\u0171nek kell lennie."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    .line 1862
    :goto_20
    return-void

    .line 1721
    :cond_21
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-eqz v0, :cond_29

    .line 1722
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->toast()V

    goto :goto_20

    .line 1725
    :cond_29
    iput-boolean v1, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 1726
    const/4 v0, 0x0

    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->cancel:Z

    .line 1727
    iput-boolean v1, p0, Lhu/sajat/osb/MainActivity;->downloading:Z

    .line 1728
    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->keepOn(Z)V

    .line 1729
    const-string v0, "Let\u00f6lt\u00e9s indul..."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0xa0c01

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 1730
    new-instance v0, Lhu/sajat/osb/MainActivity$40;

    invoke-direct {v0, p0, p1}, Lhu/sajat/osb/MainActivity$40;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    .line 1861
    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity$40;->start()V

    goto :goto_20
.end method

.method private downloadRanged(Ljava/lang/String;Landroid/net/Uri;J[J)Z
    .registers 27

    .prologue
    .line 1866
    const-wide/32 v2, 0x4000000

    cmp-long v2, p3, v2

    if-ltz v2, :cond_54

    const/4 v2, 0x6

    .line 1867
    :goto_8
    int-to-long v4, v2

    div-long v14, p3, v4

    .line 1868
    new-instance v12, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v4, 0x0

    invoke-direct {v12, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 1869
    const/4 v3, 0x1

    new-array v10, v3, [Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput-boolean v4, v10, v3

    .line 1873
    :try_start_19
    invoke-virtual/range {p0 .. p0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "rw"

    move-object/from16 v0, p2

    invoke-virtual {v3, v0, v4}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v16

    .line 1874
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-virtual/range {v16 .. v16}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_31} :catch_56

    move-result-object v11

    .line 1879
    new-array v0, v2, [Ljava/lang/Thread;

    move-object/from16 v17, v0

    .line 1880
    const/4 v3, 0x0

    move v13, v3

    :goto_38
    if-ge v13, v2, :cond_60

    .line 1881
    int-to-long v4, v13

    mul-long v6, v4, v14

    .line 1882
    add-int/lit8 v3, v2, -0x1

    if-ne v13, v3, :cond_59

    const-wide/16 v4, 0x1

    sub-long v8, p3, v4

    .line 1883
    :goto_45
    new-instance v3, Lhu/sajat/osb/MainActivity$41;

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-direct/range {v3 .. v12}, Lhu/sajat/osb/MainActivity$41;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;JJ[ZLjava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;)V

    aput-object v3, v17, v13

    .line 1880
    add-int/lit8 v3, v13, 0x1

    move v13, v3

    goto :goto_38

    .line 1866
    :cond_54
    const/4 v2, 0x4

    goto :goto_8

    .line 1875
    :catch_56
    move-exception v2

    .line 1876
    const/4 v2, 0x0

    .line 1933
    :goto_58
    return v2

    .line 1882
    :cond_59
    add-long v4, v6, v14

    const-wide/16 v8, 0x1

    sub-long v8, v4, v8

    goto :goto_45

    .line 1913
    :cond_60
    move-object/from16 v0, v17

    array-length v3, v0

    const/4 v2, 0x0

    :goto_64
    if-ge v2, v3, :cond_6e

    aget-object v4, v17, v2

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_64

    .line 1914
    :cond_6e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const-wide/16 v6, 0x0

    .line 1915
    const/4 v2, 0x1

    .line 1916
    :goto_75
    if-eqz v2, :cond_100

    .line 1917
    const-wide/16 v2, 0x96

    :try_start_79
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7c
    .catch Ljava/lang/InterruptedException; {:try_start_79 .. :try_end_7c} :catch_126

    .line 1918
    :goto_7c
    const/4 v2, 0x0

    .line 1919
    move-object/from16 v0, v17

    array-length v4, v0

    const/4 v3, 0x0

    :goto_81
    if-ge v3, v4, :cond_8c

    aget-object v5, v17, v3

    invoke-virtual {v5}, Ljava/lang/Thread;->isAlive()Z

    move-result v5

    if-eqz v5, :cond_fd

    const/4 v2, 0x1

    .line 1920
    :cond_8c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1921
    sub-long v4, v8, v14

    const-wide/16 v18, 0x2bc

    cmp-long v3, v4, v18

    if-ltz v3, :cond_12d

    .line 1922
    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    .line 1923
    sub-long v6, v4, v6

    long-to-double v6, v6

    const-wide/high16 v18, 0x4130000000000000L    # 1048576.0

    div-double v6, v6, v18

    sub-long v14, v8, v14

    long-to-double v14, v14

    const-wide v18, 0x408f400000000000L    # 1000.0

    div-double v14, v14, v18

    div-double/2addr v6, v14

    .line 1926
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "Let\u00f6lt\u00e9s: %d%% \u00b7 %d/%d MB \u00b7 %.1f MB/s"

    invoke-static {v13}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x4

    new-array v14, v14, [Ljava/lang/Object;

    const/4 v15, 0x0

    const-wide/16 v18, 0x64

    mul-long v18, v18, v4

    div-long v18, v18, p3

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    aput-object v18, v14, v15

    const/4 v15, 0x1

    const/16 v18, 0x14

    shr-long v18, v4, v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    aput-object v18, v14, v15

    const/4 v15, 0x2

    const/16 v18, 0x14

    shr-long v18, p3, v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    aput-object v18, v14, v15

    const/4 v15, 0x3

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v14, v15

    invoke-static {v3, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const v6, -0xa0c01

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v6}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 1928
    :goto_ef
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lhu/sajat/osb/MainActivity;->cancel:Z

    if-eqz v3, :cond_f9

    const/4 v3, 0x0

    const/4 v6, 0x1

    aput-boolean v6, v10, v3

    :cond_f9
    move-wide v6, v4

    move-wide v14, v8

    .line 1929
    goto/16 :goto_75

    .line 1919
    :cond_fd
    add-int/lit8 v3, v3, 0x1

    goto :goto_81

    .line 1930
    :cond_100
    :try_start_100
    invoke-virtual {v11}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_103
    .catch Ljava/lang/Exception; {:try_start_100 .. :try_end_103} :catch_129

    .line 1931
    :goto_103
    :try_start_103
    invoke-virtual/range {v16 .. v16}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_106
    .catch Ljava/lang/Exception; {:try_start_103 .. :try_end_106} :catch_12b

    .line 1932
    :goto_106
    const/4 v2, 0x0

    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    aput-wide v4, p5, v2

    .line 1933
    const/4 v2, 0x0

    aget-boolean v2, v10, v2

    if-nez v2, :cond_123

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lhu/sajat/osb/MainActivity;->cancel:Z

    if-nez v2, :cond_123

    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v2, v2, p3

    if-nez v2, :cond_123

    const/4 v2, 0x1

    goto/16 :goto_58

    :cond_123
    const/4 v2, 0x0

    goto/16 :goto_58

    .line 1917
    :catch_126
    move-exception v2

    goto/16 :goto_7c

    .line 1930
    :catch_129
    move-exception v2

    goto :goto_103

    .line 1931
    :catch_12b
    move-exception v2

    goto :goto_106

    :cond_12d
    move-wide v4, v6

    move-wide v8, v14

    goto :goto_ef
.end method

.method private dp(I)I
    .registers 4

    .prologue
    .line 863
    int-to-float v0, p1

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private static fileNameOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    .line 1699
    const/4 v0, 0x0

    .line 1700
    if-eqz p1, :cond_19

    .line 1701
    const-string v1, "filename\\*?=(?:UTF-8\'\')?\"?([^\";]+)"

    const/4 v2, 0x2

    invoke-static {v1, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 1702
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 1704
    :cond_19
    if-nez v0, :cond_52

    .line 1705
    const-string v1, "?"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const/4 v1, 0x0

    const/16 v2, 0x3f

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1706
    :cond_2e
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1707
    array-length v1, v2

    add-int/lit8 v1, v1, -0x1

    :goto_37
    if-ltz v1, :cond_52

    if-nez v0, :cond_52

    aget-object v3, v2, v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4f

    aget-object v3, v2, v1

    const-string v4, "download"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4f

    aget-object v0, v2, v1

    :cond_4f
    add-int/lit8 v1, v1, -0x1

    goto :goto_37

    .line 1710
    :cond_52
    if-nez v0, :cond_6d

    :try_start_54
    const-string v1, "letoltes"

    :goto_56
    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_5b} :catch_6f

    move-result-object v0

    .line 1712
    :goto_5c
    const-string v1, "[^\\p{L}0-9._() -]"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1713
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_6c

    const-string v0, "letoltes"

    :cond_6c
    return-object v0

    :cond_6d
    move-object v1, v0

    .line 1710
    goto :goto_56

    .line 1711
    :catch_6f
    move-exception v1

    goto :goto_5c
.end method

.method private fillIntro(ZIZZ)V
    .registers 12

    .prologue
    .line 1511
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_d

    .line 1568
    :cond_c
    :goto_c
    return-void

    .line 1512
    :cond_d
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1513
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introVerdict:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1514
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    const-string v1, "Root hozz\u00e1f\u00e9r\u00e9s"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lhu/sajat/osb/MainActivity;->mark(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    .line 1515
    const/4 v0, -0x1

    if-ne p2, v0, :cond_d1

    .line 1516
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1517
    const/16 v1, 0xb

    sget v2, Lhu/sajat/osb/MainActivity;->ACC:I

    const/16 v3, 0x1c

    const/16 v4, 0x10

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->badge(IIIIZ)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x1c

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x1c

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1518
    const-string v0, "Bootloader: root n\u00e9lk\u00fcl nem l\u00e1tom biztosan"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf

    const v2, -0xa0c01

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1519
    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1520
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1521
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    const/16 v1, 0xa

    invoke-direct {p0, v0, v6, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1523
    :goto_7b
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    const-string v1, "Dinamikus part\u00edci\u00f3k"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p3}, Lhu/sajat/osb/MainActivity;->mark(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    .line 1524
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    const-string v1, "DSU telep\u00edt\u0151 a rendszerben"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p4}, Lhu/sajat/osb/MainActivity;->mark(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    .line 1525
    const/4 v0, 0x0

    :goto_92
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_ef

    .line 1526
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1527
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 1528
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 1529
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    int-to-long v2, v0

    const-wide/16 v4, 0x8c

    mul-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x104

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1525
    add-int/lit8 v0, v0, 0x1

    goto :goto_92

    .line 1522
    :cond_d1
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->introRows:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    if-ne p2, v0, :cond_e5

    const-string v0, "Nyitott bootloader"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    :goto_dd
    const/4 v0, 0x1

    if-ne p2, v0, :cond_ed

    const/4 v0, 0x1

    :goto_e1
    invoke-direct {p0, v2, v1, v0}, Lhu/sajat/osb/MainActivity;->mark(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    goto :goto_7b

    :cond_e5
    const-string v0, "Z\u00e1rt bootloader"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_dd

    :cond_ed
    const/4 v0, 0x0

    goto :goto_e1

    .line 1531
    :cond_ef
    if-eqz p1, :cond_136

    const/4 v0, 0x1

    if-ne p2, v0, :cond_136

    if-eqz p3, :cond_136

    if-eqz p4, :cond_136

    const/4 v0, 0x1

    .line 1534
    :goto_f9
    if-eqz v0, :cond_138

    .line 1535
    const-string v0, "Minden rendben: a telefonod alkalmas rendszerek bet\u00f6lt\u00e9s\u00e9re."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1536
    const/4 v1, 0x3

    .line 1537
    const v0, -0xcb2c67

    .line 1551
    :goto_105
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->introVerdict:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v1, v0}, Lhu/sajat/osb/MainActivity;->banner(Ljava/lang/String;II)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1552
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introBtn:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1553
    const-string v1, "Tov\u00e1bb az apphoz"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1554
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introBtn:Landroid/widget/LinearLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1555
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introBtn:Landroid/widget/LinearLayout;

    new-instance v1, Lhu/sajat/osb/MainActivity$37;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$37;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1567
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->runIntroCommands(Z)V

    goto/16 :goto_c

    .line 1531
    :cond_136
    const/4 v0, 0x0

    goto :goto_f9

    .line 1538
    :cond_138
    if-nez p2, :cond_145

    .line 1539
    const-string v0, "Z\u00e1rt a bootloader: csak a gy\u00e1rt\u00f3 \u00e1ltal al\u00e1\u00edrt rendszer indulhat el. K\u00f6z\u00f6ss\u00e9gi GSI nem fog."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1540
    const/4 v1, 0x4

    .line 1541
    const v0, -0x48e7b

    goto :goto_105

    .line 1542
    :cond_145
    if-nez p1, :cond_154

    if-eqz p4, :cond_154

    .line 1543
    const-string v0, "Root aj\u00e1nlott, de nem k\u00f6telez\u0151. Root n\u00e9lk\u00fcl a telep\u00edt\u00e9shez egy ADB-parancs kell."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1544
    const/16 v1, 0xb

    .line 1545
    sget v0, Lhu/sajat/osb/MainActivity;->ACC:I

    goto :goto_105

    .line 1547
    :cond_154
    const-string v0, "Valami hi\u00e1nyzik, ez\u00e9rt nem biztos, hogy minden m\u0171k\u00f6dik. Az \u00c1llapot f\u00fcl\u00f6n k\u00e9s\u0151bb is megn\u00e9zheted."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1548
    const/16 v1, 0xb

    .line 1549
    const v0, -0x48e7b

    goto :goto_105
.end method

.method private finishWork(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 8

    .prologue
    const/4 v3, 0x0

    .line 2010
    iput-boolean v3, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 2011
    iput-boolean v3, p0, Lhu/sajat/osb/MainActivity;->downloading:Z

    .line 2012
    invoke-direct {p0, p1, p3}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 2013
    invoke-direct {p0, p1, p2}, Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    .line 2014
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->visible:Z

    if-nez v0, :cond_35

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lhu/sajat/osb/Keeper;->finish(Landroid/content/Context;Ljava/lang/String;)V

    .line 2015
    :cond_35
    new-instance v0, Lhu/sajat/osb/MainActivity$43;

    invoke-direct {v0, p0}, Lhu/sajat/osb/MainActivity$43;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2018
    return-void
.end method

.method private glow(IFFII)Landroid/view/View;
    .registers 13

    .prologue
    const v6, 0xffffff

    const/4 v5, 0x1

    .line 921
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 922
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 923
    invoke-direct {p0, p4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 924
    invoke-virtual {v0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setGradientCenter(FF)V

    .line 925
    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    shl-int/lit8 v3, p5, 0x18

    and-int v4, p1, v6

    or-int/2addr v3, v4

    aput v3, v1, v2

    and-int v2, p1, v6

    aput v2, v1, v5

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 926
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 927
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 928
    return-object v1
.end method

.method private grad(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 8

    .prologue
    .line 911
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 v3, 0x1

    aput p2, v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 912
    invoke-direct {p0, p3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 913
    return-object v0
.end method

.method private hbox(II)Landroid/widget/LinearLayout;
    .registers 8

    .prologue
    .line 952
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 953
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 954
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 955
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 956
    return-object v0
.end method

.method private info(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .prologue
    const/4 v5, 0x0

    const/4 v4, -0x2

    .line 1451
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1452
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1453
    const/16 v1, 0xd

    const v2, -0x656c43

    invoke-direct {p0, p2, v1, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1454
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x76

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1455
    if-nez p3, :cond_25

    const-string p3, ""

    :cond_25
    const/16 v1, 0xe

    const v2, -0xa0c01

    invoke-direct {p0, p3, v1, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1456
    const/16 v1, 0xa

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1457
    return-void
.end method

.method private keepOn(Z)V
    .registers 5

    .prologue
    const/16 v1, 0x80

    .line 1998
    if-eqz p1, :cond_33

    .line 1999
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2000
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_25

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_25

    .line 2001
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2002
    :cond_25
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Dolgozom..."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lhu/sajat/osb/Keeper;->start(Landroid/content/Context;Ljava/lang/String;)V

    .line 2007
    :goto_32
    return-void

    .line 2004
    :cond_33
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 2005
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhu/sajat/osb/Keeper;->stop(Landroid/content/Context;)V

    goto :goto_32
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 944
    new-instance v0, Ljava/util/Locale;

    const-string v1, "hu"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xb

    const v2, -0x656c43

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 945
    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 946
    const-string v1, "sans-serif-medium"

    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 947
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 948
    return-object v0
.end method

.method private static lines(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1060
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1061
    new-instance v1, Lhu/sajat/osb/MainActivity$27;

    invoke-direct {v1, v0}, Lhu/sajat/osb/MainActivity$27;-><init>(Ljava/util/List;)V

    invoke-static {p0, v1}, Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    .line 1062
    return-object v0
.end method

.method private load(Ljava/lang/String;)V
    .registers 6

    .prologue
    const/4 v2, 0x1

    .line 1952
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".zip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".7z"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1953
    :cond_19
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lhu/sajat/osb/MainActivity;->prepare(Landroid/net/Uri;Ljava/lang/String;)V

    .line 1995
    :goto_1d
    return-void

    .line 1956
    :cond_1e
    const-string v0, "prep.sh"

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->copyAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "install.sh"

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->copyAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1957
    if-eqz v0, :cond_2e

    if-nez v1, :cond_3e

    .line 1958
    :cond_2e
    const-string v0, "Hiba"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Nem siker\u00fclt el\u0151k\u00e9sz\u00edteni."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    .line 1961
    :cond_3e
    iput-boolean v2, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 1962
    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->keepOn(Z)V

    .line 1963
    const-string v2, "F\u00e1jl ellen\u0151rz\u00e9se..."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, -0xa0c01

    invoke-direct {p0, v2, v3}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 1964
    new-instance v2, Lhu/sajat/osb/MainActivity$42;

    invoke-direct {v2, p0, v0, p1, v1}, Lhu/sajat/osb/MainActivity$42;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1994
    invoke-virtual {v2}, Lhu/sajat/osb/MainActivity$42;->start()V

    goto :goto_1d
.end method

.method private mark(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V
    .registers 12

    .prologue
    const/16 v3, 0x1c

    const/4 v7, 0x0

    .line 1416
    invoke-direct {p0, v7, v7}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1417
    if-eqz p3, :cond_4a

    const v2, -0xcb2c67

    .line 1418
    :goto_c
    if-eqz p3, :cond_4e

    const/4 v1, 0x3

    :goto_f
    const/16 v4, 0xe

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->badge(IIIIZ)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1419
    const/16 v0, 0xf

    const v1, -0xa0c01

    invoke-direct {p0, p2, v0, v1}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1420
    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1421
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1422
    const/16 v0, 0xa

    invoke-direct {p0, p1, v6, v0}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1423
    return-void

    .line 1417
    :cond_4a
    const v2, -0x48e7b

    goto :goto_c

    .line 1418
    :cond_4e
    const/4 v1, 0x4

    goto :goto_f
.end method

.method private mark(Ljava/lang/String;Z)V
    .registers 4

    .prologue
    .line 1413
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, p1, p2}, Lhu/sajat/osb/MainActivity;->mark(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    return-void
.end method

.method private oval(I)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .prologue
    .line 904
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 905
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 906
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 907
    return-object v0
.end method

.method private pickedNoRoot(Landroid/net/Uri;)V
    .registers 13

    .prologue
    const/4 v10, 0x1

    const/4 v7, 0x0

    const/4 v3, 0x0

    .line 1240
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-eqz v0, :cond_b

    .line 1241
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->toast()V

    .line 1266
    :goto_a
    return-void

    .line 1245
    :cond_b
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-array v2, v10, [Ljava/lang/String;

    const-string v1, "_display_name"

    aput-object v1, v2, v7

    move-object v1, p1

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1246
    if-eqz v1, :cond_cf

    .line 1247
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_cc

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1248
    :goto_28
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    move-object v6, v0

    .line 1250
    :goto_2c
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    if-eqz v0, :cond_38

    if-eqz v6, :cond_38

    invoke-static {v6}, Lhu/sajat/osb/Core;->usable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 1251
    :cond_38
    const-string v0, "Nem ind\u00edthat\u00f3"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    if-eqz v0, :cond_4c

    const-string v0, "Ezt a f\u00e1jlt nem tudom bet\u00f6lteni (.img, .img.gz, .img.xz, .zip vagy .7z kell)."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_48
    invoke-direct {p0, v1, v0}, Lhu/sajat/osb/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    :cond_4c
    const-string v0, "Ezen a k\u00e9sz\u00fcl\u00e9ken nincs DSU telep\u00edt\u0151."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_48

    .line 1255
    :cond_53
    const-wide/16 v8, 0x0

    .line 1256
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-array v2, v10, [Ljava/lang/String;

    const-string v1, "_size"

    aput-object v1, v2, v7

    move-object v1, p1

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1257
    if-eqz v2, :cond_ca

    .line 1258
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_c8

    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-nez v0, :cond_c8

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 1259
    :goto_78
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1261
    :goto_7b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v6, v0, v1}, Lhu/sajat/osb/MainActivity;->preflight(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->locked:Z

    if-eqz v0, :cond_c5

    const-string v0, "\n\nFIGYELEM: z\u00e1rt a bootloader. K\u00f6z\u00f6ss\u00e9gi GSI vagy port nem fog elindulni, csak hivatalosan al\u00e1\u00edrt rendszer."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_92
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1262
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\nEl\u0151k\u00e9sz\u00edtem a k\u00e9pet a Let\u00f6lt\u00e9sek mapp\u00e1ba. Ehhez t\u00f6bb GB szabad hely kell, \u00e9s percekig is eltarthat. K\u00f6zben haszn\u00e1lhatod a telefont, az el\u0151rehalad\u00e1st az \u00e9rtes\u00edt\u00e9sben l\u00e1tod."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s"

    .line 1263
    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lhu/sajat/osb/MainActivity$33;

    invoke-direct {v2, p0, p1, v6}, Lhu/sajat/osb/MainActivity$33;-><init>(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;Ljava/lang/String;)V

    .line 1262
    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto/16 :goto_a

    .line 1261
    :cond_c5
    const-string v0, ""

    goto :goto_92

    :cond_c8
    move-wide v0, v8

    goto :goto_78

    :cond_ca
    move-wide v0, v8

    goto :goto_7b

    :cond_cc
    move-object v0, v3

    goto/16 :goto_28

    :cond_cf
    move-object v6, v3

    goto/16 :goto_2c
.end method

.method private pop(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .registers 10

    .prologue
    const v7, -0xa0c01

    .line 1007
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 1008
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 1009
    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/InsetDrawable;

    sget v3, Lhu/sajat/osb/MainActivity;->CARD2:I

    const/16 v4, 0x1a

    const v5, 0x33a78bfa

    invoke-direct {p0, v3, v4, v5}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1010
    :cond_2d
    const/4 v0, 0x3

    new-array v3, v0, [I

    fill-array-data v3, :array_7c

    .line 1011
    array-length v4, v3

    const/4 v0, 0x0

    move v1, v0

    :goto_36
    if-ge v1, v4, :cond_50

    aget v0, v3, v1

    .line 1012
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v5

    .line 1013
    if-eqz v5, :cond_48

    const/4 v6, -0x1

    if-ne v0, v6, :cond_4c

    sget v0, Lhu/sajat/osb/MainActivity;->ACC:I

    :goto_45
    invoke-virtual {v5, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 1011
    :cond_48
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_36

    .line 1013
    :cond_4c
    const v0, -0x656c43

    goto :goto_45

    .line 1015
    :cond_50
    const v0, 0x102000b

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1016
    if-eqz v0, :cond_5e

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1017
    :cond_5e
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "alertTitle"

    const-string v3, "id"

    const-string v4, "android"

    invoke-virtual {v0, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1018
    if-eqz v0, :cond_7a

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1019
    :goto_74
    if-eqz v0, :cond_79

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1020
    :cond_79
    return-object v2

    .line 1018
    :cond_7a
    const/4 v0, 0x0

    goto :goto_74

    .line 1010
    :array_7c
    .array-data 4
        -0x1
        -0x2
        -0x3
    .end array-data
.end method

.method private preflight(Ljava/lang/String;J)Ljava/lang/String;
    .registers 16

    .prologue
    .line 1584
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    # Automatikus adatterület (Auto.java): beállítja a userdata-t, és a magyarázatot a szöveg elejére teszi.
    iget v0, p0, Lhu/sajat/osb/MainActivity;->userdata:I
    iget-boolean v1, p0, Lhu/sajat/osb/MainActivity;->noRoot:Z
    invoke-static {p1, p2, p3, v0, v1}, Lhu/sajat/osb/Auto;->gb(Ljava/lang/String;JIZ)I
    move-result v0
    iput v0, p0, Lhu/sajat/osb/MainActivity;->userdata:I
    invoke-static {p1, p2, p3, v1}, Lhu/sajat/osb/Auto;->note(Ljava/lang/String;JZ)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1585
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 1586
    const/4 v0, 0x0

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 1587
    if-eqz v0, :cond_4e

    .line 1588
    const-string v1, "level"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "scale"

    const/16 v5, 0x64

    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string v5, "plugged"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 1589
    if-gez v1, :cond_116

    const/16 v0, 0x64

    .line 1590
    :goto_31
    const/16 v1, 0x1e

    if-ge v0, v1, :cond_4e

    if-nez v5, :cond_4e

    const-string v1, "\n\n\u26a0 Az akku "

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%. Tedd t\u00f6lt\u0151re, miel\u0151tt elkezded."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1593
    :cond_4e
    :try_start_4e
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v6

    .line 1594
    const-string v0, ".img"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_120

    const/4 v0, 0x1

    move v1, v0

    .line 1595
    :goto_69
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->noRoot:Z

    if-nez v0, :cond_7d

    const-string v0, ".zip"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7d

    const-string v0, ".7z"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_124

    :cond_7d
    const/4 v0, 0x1

    move v2, v0

    .line 1596
    :goto_7f
    const-wide/16 v8, 0x0

    cmp-long v0, p2, v8

    if-lez v0, :cond_12b

    if-eqz v1, :cond_128

    const-wide/16 v0, 0x3

    mul-long/2addr v0, p2

    .line 1597
    :goto_8a
    iget v5, p0, Lhu/sajat/osb/MainActivity;->userdata:I

    int-to-long v8, v5

    const-wide/32 v10, 0x40000000

    mul-long/2addr v8, v10

    add-long/2addr v8, v0

    if-eqz v2, :cond_12f

    const-wide/16 v10, 0x2

    div-long/2addr v0, v10

    :goto_97
    add-long/2addr v0, v8

    .line 1598
    const-wide/16 v8, 0x0

    cmp-long v2, p2, v8

    if-lez v2, :cond_ca

    cmp-long v2, v6, v0

    if-gez v2, :cond_ca

    .line 1599
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "\n\n\u26a0 Kev\u00e9s lehet a szabad hely: kb. %.0f GB kell, %.0f GB van."

    invoke-static {v5}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    long-to-double v0, v0

    const-wide/high16 v10, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v0, v10

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v8, v9

    const/4 v0, 0x1

    long-to-double v6, v6

    const-wide/high16 v10, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v6, v10

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    aput-object v1, v8, v0

    invoke-static {v2, v5, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_ca} :catch_16c

    .line 1601
    :cond_ca
    :goto_ca
    const-string v0, "[-_. ]+"

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1602
    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 1603
    const/4 v0, 0x0

    :goto_d4
    array-length v6, v5

    if-ge v0, v6, :cond_133

    .line 1604
    aget-object v6, v5, v0

    const-string v7, "aonly"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fc

    aget-object v6, v5, v0

    const-string v7, "a"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_fd

    add-int/lit8 v6, v0, 0x1

    array-length v7, v5

    if-ge v6, v7, :cond_fd

    add-int/lit8 v6, v0, 0x1

    aget-object v6, v5, v6

    const-string v7, "only"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_fd

    :cond_fc
    const/4 v3, 0x1

    .line 1605
    :cond_fd
    aget-object v6, v5, v0

    const-string v7, "ab"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_108

    const/4 v2, 0x1

    .line 1606
    :cond_108
    aget-object v6, v5, v0

    const-string v7, "x86"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_113

    const/4 v1, 0x1

    .line 1603
    :cond_113
    add-int/lit8 v0, v0, 0x1

    goto :goto_d4

    .line 1589
    :cond_116
    mul-int/lit8 v0, v1, 0x64

    const/4 v1, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    div-int/2addr v0, v1

    goto/16 :goto_31

    .line 1594
    :cond_120
    const/4 v0, 0x0

    move v1, v0

    goto/16 :goto_69

    .line 1595
    :cond_124
    const/4 v0, 0x0

    move v2, v0

    goto/16 :goto_7f

    :cond_128
    move-wide v0, p2

    .line 1596
    goto/16 :goto_8a

    :cond_12b
    const-wide/16 v0, 0x0

    goto/16 :goto_8a

    .line 1597
    :cond_12f
    const-wide/16 v0, 0x0

    goto/16 :goto_97

    .line 1608
    :cond_133
    const-string v0, "ro.boot.slot_suffix"

    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16a

    const/4 v0, 0x1

    .line 1609
    :goto_140
    if-eqz v1, :cond_14b

    const-string v1, "\n\n\u26a0 Ez x86-os k\u00e9p, ARM-os telefonon nem indul el."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1610
    :cond_14b
    if-eqz v0, :cond_158

    if-eqz v3, :cond_158

    const-string v1, "\n\n\u26a0 Ez A-only k\u00e9p, a te telefonod A/B-s. Val\u00f3sz\u00edn\u0171leg nem j\u00f3."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1611
    :cond_158
    if-nez v0, :cond_165

    if-eqz v2, :cond_165

    const-string v0, "\n\n\u26a0 Ez A/B k\u00e9p, a te telefonod nem A/B-s. Val\u00f3sz\u00edn\u0171leg nem j\u00f3."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1612
    :cond_165
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1608
    :cond_16a
    const/4 v0, 0x0

    goto :goto_140

    .line 1600
    :catch_16c
    move-exception v0

    goto/16 :goto_ca
.end method

.method private prepare(Landroid/net/Uri;Ljava/lang/String;)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    .line 1269
    const/16 v0, 0x2f

    invoke-virtual {p2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1270
    iput-boolean v1, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 1271
    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->keepOn(Z)V

    .line 1272
    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s..."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, -0xa0c01

    invoke-direct {p0, v1, v2}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 1273
    new-instance v1, Lhu/sajat/osb/MainActivity$34;

    invoke-direct {v1, p0, p1, p2, v0}, Lhu/sajat/osb/MainActivity$34;-><init>(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    .line 1374
    invoke-virtual {v1}, Lhu/sajat/osb/MainActivity$34;->start()V

    .line 1375
    return-void
.end method

.method private press(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 933
    new-instance v0, Lhu/sajat/osb/MainActivity$24;

    invoke-direct {v0, p0}, Lhu/sajat/osb/MainActivity$24;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 941
    return-void
.end method

.method private primary(Ljava/lang/String;I)Landroid/widget/LinearLayout;
    .registers 12

    .prologue
    const/16 v8, 0x10

    const/4 v7, -0x1

    const/4 v6, -0x2

    const/4 v5, 0x0

    const/16 v4, 0x16

    .line 981
    const/16 v0, 0x11

    invoke-direct {p0, v8, v0}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 982
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 983
    sget v1, Lhu/sajat/osb/MainActivity;->ACC2:I

    const v2, -0x26b911

    invoke-direct {p0, v1, v2, v4}, Lhu/sajat/osb/MainActivity;->grad(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-direct {p0, v1, v4}, Lhu/sajat/osb/MainActivity;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 984
    new-instance v1, Lhu/sajat/osb/Ui$Icon;

    invoke-direct {v1, p0, p2, v7}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 985
    invoke-direct {p0, p1, v8, v7}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 986
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 987
    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 988
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 989
    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 990
    return-object v0
.end method

.method private static prop(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 1195
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "getprop"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p0, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 1196
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 1197
    if-nez v0, :cond_2b

    const-string v0, ""

    .line 1199
    :goto_2a
    return-object v0

    .line 1197
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2e} :catch_30

    move-result-object v0

    goto :goto_2a

    .line 1198
    :catch_30
    move-exception v0

    .line 1199
    const-string v0, ""

    goto :goto_2a
.end method

.method private ready(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1378
    const/4 v0, 0x0

    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 1379
    const-string v0, "A k\u00e9p elk\u00e9sz\u00fclt. M\u00e1r csak a parancs hi\u00e1nyzik."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0xcb2c67

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 1380
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->visible:Z

    if-nez v0, :cond_20

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "A k\u00e9p elk\u00e9sz\u00fclt. Nyisd meg az appot a parancshoz."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lhu/sajat/osb/Keeper;->finish(Landroid/content/Context;Ljava/lang/String;)V

    .line 1381
    :cond_20
    new-instance v0, Lhu/sajat/osb/MainActivity$35;

    invoke-direct {v0, p0, p1}, Lhu/sajat/osb/MainActivity$35;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1406
    return-void
.end method

.method private refreshChips()V
    .registers 10

    .prologue
    const/4 v8, 0x4

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 712
    move v4, v1

    move v0, v3

    .line 713
    :goto_5
    if-ge v4, v8, :cond_37

    .line 714
    iget v2, p0, Lhu/sajat/osb/MainActivity;->userdata:I

    sget-object v5, Lhu/sajat/osb/MainActivity;->PRESETS:[I

    aget v5, v5, v4

    if-ne v2, v5, :cond_35

    move v2, v3

    .line 715
    :goto_10
    if-eqz v2, :cond_13

    move v0, v1

    .line 716
    :cond_13
    iget-object v5, p0, Lhu/sajat/osb/MainActivity;->chips:[Landroid/widget/TextView;

    aget-object v5, v5, v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lhu/sajat/osb/MainActivity;->PRESETS:[I

    aget v7, v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " GB"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v5, v6, v2}, Lhu/sajat/osb/MainActivity;->styleChip(Landroid/widget/TextView;Ljava/lang/String;Z)V

    .line 713
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_5

    :cond_35
    move v2, v1

    .line 714
    goto :goto_10

    .line 718
    :cond_37
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->chips:[Landroid/widget/TextView;

    aget-object v2, v1, v8

    if-eqz v0, :cond_56

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lhu/sajat/osb/MainActivity;->userdata:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " GB"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_52
    invoke-direct {p0, v2, v1, v0}, Lhu/sajat/osb/MainActivity;->styleChip(Landroid/widget/TextView;Ljava/lang/String;Z)V

    .line 719
    return-void

    .line 718
    :cond_56
    const-string v1, "M\u00e1s"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_52
.end method

.method private static removeCommand(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 766
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rm -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " && am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 767
    invoke-static {v1}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " >/dev/null 2>&1; [ ! -e "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 766
    return-object v0
.end method

.method private removeFile(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 745
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 746
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "V\u00e9gleg t\u00f6rl\u00f6d ezt a f\u00e1jlt?\n\n"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "T\u00f6rl\u00e9s"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$20;

    invoke-direct {v3, p0, p1, v0}, Lhu/sajat/osb/MainActivity$20;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 762
    return-void
.end method

.method private ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    .registers 7

    .prologue
    .line 917
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x33ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/high16 v2, -0x1000000

    const/4 v3, 0x0

    invoke-direct {p0, v2, p2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-direct {v0, v1, p1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private row(ILjava/lang/String;I)Landroid/widget/LinearLayout;
    .registers 13

    .prologue
    const/16 v2, 0x14

    const/16 v4, 0xe

    const/4 v5, 0x0

    const/4 v8, -0x2

    const/16 v3, 0x28

    .line 994
    const/16 v0, 0xc

    invoke-direct {p0, v4, v0}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 995
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const v1, 0x1fffffff

    invoke-direct {p0, v0, v2, v1}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lhu/sajat/osb/MainActivity;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 996
    const v0, -0xa0c01

    if-ne p3, v0, :cond_5d

    sget v2, Lhu/sajat/osb/MainActivity;->ACC:I

    .line 997
    :goto_25
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {v7, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 998
    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 999
    const/16 v4, 0x13

    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->badge(IIIIZ)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v6, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1000
    const/16 v0, 0x10

    invoke-direct {p0, p2, v0, p3}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v5, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1001
    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 1002
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1003
    return-object v6

    :cond_5d
    move v2, p3

    .line 996
    goto :goto_25
.end method

.method private runCmd(Ljava/lang/String;Z)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 511
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 512
    if-eqz p2, :cond_10

    .line 513
    new-instance v1, Lhu/sajat/osb/MainActivity$14;

    invoke-direct {v1, p0, v0}, Lhu/sajat/osb/MainActivity$14;-><init>(Lhu/sajat/osb/MainActivity;Ljava/util/List;)V

    invoke-static {p1, v1}, Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    .line 522
    :goto_f
    return-object v0

    .line 516
    :cond_10
    :try_start_10
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "sh"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "-c"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p1, v2, v3

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 517
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 518
    :cond_3e
    :goto_3e
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_58

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_3e

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 520
    :catch_56
    move-exception v1

    goto :goto_f

    .line 519
    :cond_58
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_5b} :catch_56

    goto :goto_f
.end method

.method private runIntroCommands(Z)V
    .registers 13

    .prologue
    const/4 v5, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x5

    const/4 v10, 0x3

    const/4 v1, 0x0

    .line 527
    new-array v6, v4, [Ljava/lang/String;

    const-string v0, "K\u00e9sz\u00fcl\u00e9k-ellen\u0151rz\u00e9s (root, bootloader, part\u00edci\u00f3k, DSU, processzor)"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v1

    const-string v0, "Bootloader-\u00e1llapot (AVB)"

    .line 528
    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v3

    const-string v0, "DSU-\u00e1llapot lek\u00e9rdez\u00e9se"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v5

    const-string v0, "Bet\u00f6lt\u00f6tt rendszer m\u00e9rete"

    .line 529
    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v10

    const/4 v0, 0x4

    const-string v2, "DSU napl\u00f3"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v6, v0

    .line 530
    new-array v2, v4, [Ljava/lang/String;

    const-string v0, "id -u; getprop ro.boot.flash.locked; getprop ro.boot.verifiedbootstate; getprop ro.boot.dynamic_partitions; pm path com.android.dynsystem >/dev/null && echo yes || echo no; uname -m"

    aput-object v0, v2, v1

    const-string v0, "getprop ro.boot.vbmeta.device_state"

    aput-object v0, v2, v3

    const-string v0, "gsi_tool status 2>&1 | tail -n 2"

    aput-object v0, v2, v5

    const-string v0, "du -sh /data/gsi 2>/dev/null"

    aput-object v0, v2, v10

    const/4 v0, 0x4

    const-string v3, "logcat -d -t 10 -s DynamicSystemInstallationService:V gsid:V 2>&1 | tail -n 3"

    aput-object v3, v2, v0

    .line 533
    new-array v3, v4, [Z

    fill-array-data v3, :array_e2

    .line 534
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_58

    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->intro:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_59

    .line 572
    :cond_58
    :goto_58
    return-void

    .line 535
    :cond_59
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introVerdict:Landroid/widget/LinearLayout;

    const-string v4, "Parancsok eredm\u00e9nye"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x16

    invoke-direct {p0, v0, v4, v5}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 536
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 537
    const/16 v0, 0x12

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/16 v8, 0xc

    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v7, v0, v4, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 538
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v4, 0x16

    const v5, 0x1fffffff

    invoke-direct {p0, v0, v4, v5}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 539
    array-length v0, v2

    new-array v5, v0, [Landroid/widget/TextView;

    move v0, v1

    .line 540
    :goto_9b
    array-length v4, v2

    if-ge v0, v4, :cond_cf

    .line 541
    aget-object v4, v6, v0

    const/16 v8, 0xd

    const v9, -0xa0c01

    invoke-direct {p0, v4, v8, v9}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 542
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 543
    if-nez v0, :cond_cc

    move v4, v1

    :goto_b1
    invoke-direct {p0, v7, v8, v4}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 544
    const-string v4, "\u2026"

    const/16 v8, 0xc

    const v9, -0x656c43

    invoke-direct {p0, v4, v8, v9}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 545
    sget-object v8, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 546
    invoke-direct {p0, v7, v4, v10}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 547
    aput-object v4, v5, v0

    .line 540
    add-int/lit8 v0, v0, 0x1

    goto :goto_9b

    .line 543
    :cond_cc
    const/16 v4, 0xa

    goto :goto_b1

    .line 549
    :cond_cf
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->introVerdict:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-direct {p0, v0, v7, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 550
    new-instance v0, Lhu/sajat/osb/MainActivity$15;

    move-object v1, p0

    move v4, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity$15;-><init>(Lhu/sajat/osb/MainActivity;[Ljava/lang/String;[ZZ[Landroid/widget/TextView;)V

    .line 571
    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity$15;->start()V

    goto/16 :goto_58

    .line 533
    :array_e2
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private say(Ljava/lang/String;I)V
    .registers 6

    .prologue
    .line 1066
    new-instance v0, Lhu/sajat/osb/MainActivity$28;

    invoke-direct {v0, p0, p2, p1}, Lhu/sajat/osb/MainActivity$28;-><init>(Lhu/sajat/osb/MainActivity;ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1073
    sget-boolean v0, Lhu/sajat/osb/Keeper;->running:Z

    if-eqz v0, :cond_2c

    .line 1074
    const-string v0, "(\\d{1,3})%"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1075
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2d

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_29
    invoke-static {v1, p1, v0}, Lhu/sajat/osb/Keeper;->update(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1077
    :cond_2c
    return-void

    .line 1075
    :cond_2d
    const/4 v0, -0x1

    goto :goto_29
.end method

.method private setAccent(I)V
    .registers 4

    .prologue
    .line 464
    const-string v0, "osb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "accent"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 465
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->recreate()V

    .line 466
    return-void
.end method

.method private setLang(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 441
    const-string v0, "osb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lang"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 442
    invoke-direct {p0, p1}, Lhu/sajat/osb/MainActivity;->applyLauncherLanguage(Ljava/lang/String;)V

    .line 443
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->recreate()V

    .line 444
    return-void
.end method

.method private shape(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .prologue
    .line 896
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 897
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 898
    invoke-direct {p0, p2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 899
    if-eqz p3, :cond_1a

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 900
    :cond_1a
    return-object v0
.end method

.method private show(ZLjava/util/List;Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1113
    const/4 v0, 0x0

    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 1114
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->syncBar()V

    .line 1115
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1116
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->files:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1117
    if-nez p1, :cond_36

    const/4 v0, 0x1

    :goto_13
    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->noRoot:Z

    .line 1118
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_38

    const/4 v0, 0x0

    :goto_1a
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1119
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->noRootNote:Landroid/view/View;

    if-eqz p1, :cond_3b

    const/16 v0, 0x8

    :goto_23
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1120
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->listTitle:Landroid/widget/TextView;

    if-eqz p1, :cond_3d

    const/4 v0, 0x0

    :goto_2b
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1121
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->noRoot:Z

    if-eqz v0, :cond_40

    .line 1122
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->showNoRoot()V

    .line 1191
    :cond_35
    :goto_35
    return-void

    .line 1117
    :cond_36
    const/4 v0, 0x0

    goto :goto_13

    .line 1118
    :cond_38
    const/16 v0, 0x8

    goto :goto_1a

    .line 1119
    :cond_3b
    const/4 v0, 0x0

    goto :goto_23

    .line 1120
    :cond_3d
    const/16 v0, 0x8

    goto :goto_2b

    .line 1125
    :cond_40
    const/4 v0, 0x1

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_66

    const/4 v0, 0x2

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "orange"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_276

    :cond_66
    const/4 v0, 0x1

    move v3, v0

    .line 1129
    :goto_68
    if-eqz p1, :cond_27a

    const/4 v0, 0x3

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27a

    const/4 v0, 0x1

    move v2, v0

    .line 1130
    :goto_7f
    if-eqz p1, :cond_27e

    const/4 v0, 0x4

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "yes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27e

    const/4 v0, 0x1

    move v1, v0

    .line 1131
    :goto_96
    const/4 v4, 0x1

    if-eqz p1, :cond_282

    const/4 v0, 0x1

    :goto_9a
    invoke-direct {p0, v4, v0, v2, v1}, Lhu/sajat/osb/MainActivity;->fillIntro(ZIZZ)V

    .line 1132
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->updateSystemCard()V

    .line 1133
    const-string v0, "Root hozz\u00e1f\u00e9r\u00e9s"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    .line 1134
    if-eqz p1, :cond_14d

    .line 1135
    const-string v0, "Nyitott bootloader"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    .line 1136
    if-nez v3, :cond_10a

    .line 1137
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "(nyers kiolvas\u00e1s: flash.locked="

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v0, 0x1

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", verifiedbootstate="

    .line 1138
    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v0, 0x2

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u2014 de root hozz\u00e1f\u00e9r\u00e9s csak nyitott bootloaderrel lehets\u00e9ges, teh\u00e1t val\u00f3j\u00e1ban nyitva van)"

    .line 1139
    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0xc

    const v5, -0x656c43

    .line 1137
    invoke-direct {p0, v0, v4, v5}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v4, 0x4

    invoke-direct {p0, v3, v0, v4}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1141
    :cond_10a
    const-string v0, "Dinamikus part\u00edci\u00f3k"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    .line 1142
    const-string v0, "DSU telep\u00edt\u0151 a rendszerben"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    .line 1143
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Processzor: "

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v0, 0x5

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0xd

    const v5, -0x656c43

    invoke-direct {p0, v0, v4, v5}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v4, 0x4

    invoke-direct {p0, v3, v0, v4}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1145
    :cond_14d
    if-eqz p1, :cond_285

    if-eqz v2, :cond_285

    if-eqz v1, :cond_285

    const/4 v0, 0x1

    :goto_154
    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    .line 1146
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    if-eqz v0, :cond_288

    const-string v0, "Minden rendben, v\u00e1lassz egy k\u00e9pet."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_162
    invoke-virtual {v1, v0}, Lhu/sajat/osb/MainActivity$StatusText;->setText(Ljava/lang/CharSequence;)V

    .line 1147
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    if-eqz v0, :cond_290

    const v0, -0xcb2c67

    :goto_16e
    invoke-virtual {v1, v0}, Lhu/sajat/osb/MainActivity$StatusText;->setTextColor(I)V

    .line 1148
    const/4 v0, 0x0

    .line 1149
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v1, v0

    :cond_177
    :goto_177
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2cd

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    .line 1150
    invoke-static {v6}, Lhu/sajat/osb/Core;->usable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_177

    .line 1151
    add-int/lit8 v7, v1, 0x1

    .line 1152
    const/16 v0, 0xc

    const/16 v1, 0xb

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 1153
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v1, 0x16

    const v2, 0x1fffffff

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const/16 v1, 0x16

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1154
    new-instance v0, Lhu/sajat/osb/MainActivity$30;

    invoke-direct {v0, p0, v6}, Lhu/sajat/osb/MainActivity$30;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1157
    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 1158
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x2e

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    const/16 v1, 0x2e

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {v10, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1159
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1160
    const/4 v1, 0x6

    sget v2, Lhu/sajat/osb/MainActivity;->ACC:I

    const/16 v3, 0x2e

    const/16 v4, 0x16

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->badge(IIIIZ)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v9, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1161
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1162
    const/16 v0, 0xf

    const v2, -0xa0c01

    invoke-direct {p0, v6, v0, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1163
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1164
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1165
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1166
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 1167
    const-string v2, ".zip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_295

    const-string v0, "ZIP csomag"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1168
    :goto_207
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 koppints a telep\u00edt\u00e9shez"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xc

    const v3, -0x656c43

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x2

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1169
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1170
    const/4 v1, 0x5

    const v2, -0x48e7b

    const/16 v3, 0x2a

    const/16 v4, 0x13

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->badge(IIIIZ)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1171
    new-instance v1, Lhu/sajat/osb/MainActivity$31;

    invoke-direct {v1, p0, v6}, Lhu/sajat/osb/MainActivity$31;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1174
    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 1175
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2a

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x2a

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1176
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1177
    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1178
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->files:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-direct {p0, v0, v9, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    move v1, v7

    .line 1179
    goto/16 :goto_177

    .line 1125
    :cond_276
    const/4 v0, 0x0

    move v3, v0

    goto/16 :goto_68

    .line 1129
    :cond_27a
    const/4 v0, 0x0

    move v2, v0

    goto/16 :goto_7f

    .line 1130
    :cond_27e
    const/4 v0, 0x0

    move v1, v0

    goto/16 :goto_96

    .line 1131
    :cond_282
    const/4 v0, 0x0

    goto/16 :goto_9a

    .line 1145
    :cond_285
    const/4 v0, 0x0

    goto/16 :goto_154

    .line 1146
    :cond_288
    const-string v0, "Ezen a k\u00e9sz\u00fcl\u00e9ken most nem haszn\u00e1lhat\u00f3."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_162

    .line 1147
    :cond_290
    const v0, -0x48e7b

    goto/16 :goto_16e

    .line 1167
    :cond_295
    const-string v2, ".7z"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a5

    const-string v0, "7z csomag"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_207

    :cond_2a5
    const-string v2, ".xz"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b5

    const-string v0, "XZ t\u00f6m\u00f6r\u00edtett k\u00e9p"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_207

    :cond_2b5
    const-string v2, ".gz"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c5

    const-string v0, "GZ t\u00f6m\u00f6r\u00edtett k\u00e9p"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_207

    :cond_2c5
    const-string v0, "Rendszerk\u00e9p"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_207

    .line 1180
    :cond_2cd
    if-nez v1, :cond_35

    .line 1181
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1182
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1183
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x1e

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x1e

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1184
    const v1, 0xdffffff

    const/16 v2, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1185
    new-instance v1, Lhu/sajat/osb/Ui$Icon;

    const/4 v2, 0x6

    const v3, -0x656c43

    invoke-direct {v1, p0, v2, v3}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x24

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x24

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1186
    const-string v1, "Nincs oper\u00e1ci\u00f3s rendszer a Let\u00f6lt\u00e9sek mapp\u00e1ban\n(GSI .img, .img.gz, .img.xz, .zip vagy .7z)."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    const v3, -0x656c43

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1187
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1188
    const/16 v2, 0xc

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1189
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->files:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto/16 :goto_35
.end method

.method private showNoRoot()V
    .registers 13

    .prologue
    const/16 v11, 0x8

    const v4, -0x48e7b

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1204
    const-string v0, "true"

    const-string v3, "ro.boot.dynamic_partitions"

    invoke-static {v3}, Lhu/sajat/osb/MainActivity;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 1207
    :try_start_13
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v3, "com.android.dynsystem"

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1d} :catch_b0

    move v0, v1

    .line 1211
    :goto_1e
    const-string v3, "ro.boot.flash.locked"

    invoke-static {v3}, Lhu/sajat/osb/MainActivity;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "ro.boot.verifiedbootstate"

    invoke-static {v3}, Lhu/sajat/osb/MainActivity;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1212
    const-string v3, "1"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a

    const-string v3, "green"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b4

    :cond_3a
    move v3, v1

    :goto_3b
    iput-boolean v3, p0, Lhu/sajat/osb/MainActivity;->locked:Z

    .line 1213
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    const-string v8, "Root aj\u00e1nlott: azzal egy gombnyom\u00e1s a telep\u00edt\u00e9s \u00e9s az ind\u00edt\u00e1s. Root n\u00e9lk\u00fcl egy ADB-parancs is kell."

    invoke-static {v8}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x7

    sget v10, Lhu/sajat/osb/MainActivity;->ACC:I

    invoke-direct {p0, v8, v9, v10}, Lhu/sajat/osb/MainActivity;->banner(Ljava/lang/String;II)Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-direct {p0, v3, v8, v11}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1214
    if-eqz v5, :cond_5a

    const-string v3, "Dinamikus part\u00edci\u00f3k"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    .line 1215
    :cond_5a
    const-string v3, "DSU telep\u00edt\u0151 a rendszerben"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v0}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    .line 1216
    iget-boolean v3, p0, Lhu/sajat/osb/MainActivity;->locked:Z

    if-eqz v3, :cond_b6

    const-string v3, "Z\u00e1rt bootloader: csak a Google vagy a gy\u00e1rt\u00f3 \u00e1ltal al\u00e1\u00edrt rendszer indulhat el"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    .line 1219
    :goto_70
    const-string v3, "El\u0151k\u00e9sz\u00edtett k\u00e9p t\u00f6rl\u00e9se"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 1220
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1221
    new-instance v8, Lhu/sajat/osb/MainActivity$32;

    invoke-direct {v8, p0}, Lhu/sajat/osb/MainActivity$32;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1232
    iget-object v8, p0, Lhu/sajat/osb/MainActivity;->files:Landroid/widget/LinearLayout;

    invoke-direct {p0, v8, v3, v11}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1233
    iget-boolean v3, p0, Lhu/sajat/osb/MainActivity;->locked:Z

    if-eqz v3, :cond_e6

    move v1, v2

    :cond_8f
    :goto_8f
    invoke-direct {p0, v2, v1, v5, v0}, Lhu/sajat/osb/MainActivity;->fillIntro(ZIZZ)V

    .line 1234
    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    .line 1235
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    if-eqz v0, :cond_f8

    const-string v0, "Root n\u00e9lk\u00fcli m\u00f3d. V\u00e1lassz egy f\u00e1jlt a \u201eF\u00e1jl kiv\u00e1laszt\u00e1sa\u201d gombbal."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_a0
    invoke-virtual {v1, v0}, Lhu/sajat/osb/MainActivity$StatusText;->setText(Ljava/lang/CharSequence;)V

    .line 1236
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->ready:Z

    if-eqz v0, :cond_ff

    const v0, -0xcb2c67

    :goto_ac
    invoke-virtual {v1, v0}, Lhu/sajat/osb/MainActivity$StatusText;->setTextColor(I)V

    .line 1237
    return-void

    .line 1208
    :catch_b0
    move-exception v0

    move v0, v2

    .line 1209
    goto/16 :goto_1e

    :cond_b4
    move v3, v2

    .line 1212
    goto :goto_3b

    .line 1217
    :cond_b6
    const-string v3, "0"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c6

    const-string v3, "orange"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d0

    :cond_c6
    const-string v3, "Nyitott bootloader"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Lhu/sajat/osb/MainActivity;->mark(Ljava/lang/String;Z)V

    goto :goto_70

    .line 1218
    :cond_d0
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    const-string v8, "?  A bootloader \u00e1llapot\u00e1t root n\u00e9lk\u00fcl nem l\u00e1tom. Nem hivatalos rendszerhez nyitottnak kell lennie."

    invoke-static {v8}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xe

    const v10, -0x656c43

    invoke-direct {p0, v8, v9, v10}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    const/4 v9, 0x3

    invoke-direct {p0, v3, v8, v9}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_70

    .line 1233
    :cond_e6
    const-string v3, "0"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8f

    const-string v3, "orange"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8f

    const/4 v1, -0x1

    goto :goto_8f

    .line 1235
    :cond_f8
    const-string v0, "Ezen a k\u00e9sz\u00fcl\u00e9ken nincs DSU telep\u00edt\u0151."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a0

    :cond_ff
    move v0, v4

    .line 1236
    goto :goto_ac
.end method

.method private styleChip(Landroid/widget/TextView;Ljava/lang/String;Z)V
    .registers 7

    .prologue
    const/16 v2, 0x10

    .line 722
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 723
    if-eqz p3, :cond_23

    const v0, -0xe9f2cd

    :goto_a
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 724
    if-eqz p3, :cond_27

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_11
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 725
    if-eqz p3, :cond_2a

    sget v0, Lhu/sajat/osb/MainActivity;->ACC:I

    const v1, -0x364701

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->grad(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_1f
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 726
    return-void

    .line 723
    :cond_23
    const v0, -0xa0c01

    goto :goto_a

    .line 724
    :cond_27
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_11

    .line 725
    :cond_2a
    sget v0, Lhu/sajat/osb/MainActivity;->CARD2:I

    const v1, 0x1fffffff

    invoke-direct {p0, v0, v2, v1}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_1f
.end method

.method private static su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I
    .registers 7

    .prologue
    .line 1046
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

    .line 1047
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1049
    :cond_2e
    :goto_2e
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4d

    .line 1050
    const-string v3, "\u001b\\[[0-9;]*m"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1051
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2e

    invoke-interface {p1, v2}, Lhu/sajat/osb/MainActivity$Line;->got(Ljava/lang/String;)V

    goto :goto_2e

    .line 1054
    :catch_4a
    move-exception v0

    .line 1055
    const/4 v0, -0x1

    :goto_4c
    return v0

    .line 1053
    :cond_4d
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_50} :catch_4a

    move-result v0

    goto :goto_4c
.end method

.method private syncBar()V
    .registers 5

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 1080
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->bar:Lhu/sajat/osb/Ui$Shimmer;

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-eqz v0, :cond_1b

    move v0, v1

    :goto_a
    invoke-virtual {v3, v0}, Lhu/sajat/osb/Ui$Shimmer;->setVisibility(I)V

    .line 1081
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->cancelBtn:Landroid/widget/TextView;

    iget-boolean v3, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-eqz v3, :cond_1d

    iget-boolean v3, p0, Lhu/sajat/osb/MainActivity;->downloading:Z

    if-eqz v3, :cond_1d

    :goto_17
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1082
    return-void

    :cond_1b
    move v0, v2

    .line 1080
    goto :goto_a

    :cond_1d
    move v1, v2

    .line 1081
    goto :goto_17
.end method

.method private tab(IZ)V
    .registers 15

    .prologue
    const/4 v11, 0x4

    const/4 v1, 0x1

    const v4, -0x656c43

    const/4 v10, 0x0

    const/4 v2, 0x0

    .line 694
    new-array v6, v11, [Landroid/widget/LinearLayout;

    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    aput-object v0, v6, v2

    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    aput-object v0, v6, v1

    const/4 v0, 0x2

    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->tabSystem:Landroid/widget/LinearLayout;

    aput-object v3, v6, v0

    const/4 v0, 0x3

    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    aput-object v3, v6, v0

    move v5, v2

    .line 695
    :goto_1c
    if-ge v5, v11, :cond_72

    .line 696
    if-ne v5, p1, :cond_64

    move v0, v1

    .line 697
    :goto_21
    aget-object v7, v6, v5

    if-eqz v0, :cond_66

    move v3, v2

    :goto_26
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 698
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->tabItems:[Landroid/widget/LinearLayout;

    aget-object v7, v3, v5

    if-eqz v0, :cond_69

    const v3, 0x2ea78bfa

    const/16 v8, 0x16

    const v9, 0x44a78bfa

    invoke-direct {p0, v3, v8, v9}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    :goto_3b
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 699
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->tabIcons:[Lhu/sajat/osb/Ui$Icon;

    aget-object v7, v3, v5

    if-eqz v0, :cond_6b

    sget v3, Lhu/sajat/osb/MainActivity;->ACC:I

    :goto_46
    invoke-virtual {v7, v3}, Lhu/sajat/osb/Ui$Icon;->setColor(I)V

    .line 700
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->tabLabels:[Landroid/widget/TextView;

    aget-object v7, v3, v5

    if-eqz v0, :cond_6d

    const v3, -0xa0c01

    :goto_52
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 701
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->tabLabels:[Landroid/widget/TextView;

    aget-object v3, v3, v5

    if-eqz v0, :cond_6f

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_5d
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 695
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_1c

    :cond_64
    move v0, v2

    .line 696
    goto :goto_21

    .line 697
    :cond_66
    const/16 v3, 0x8

    goto :goto_26

    .line 698
    :cond_69
    const/4 v3, 0x0

    goto :goto_3b

    :cond_6b
    move v3, v4

    .line 699
    goto :goto_46

    :cond_6d
    move v3, v4

    .line 700
    goto :goto_52

    .line 701
    :cond_6f
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_5d

    .line 703
    :cond_72
    if-eqz p2, :cond_a3

    .line 704
    aget-object v0, v6, p1

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 705
    aget-object v0, v6, p1

    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 706
    aget-object v0, v6, p1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v4, 0xf0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 707
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 709
    :cond_a3
    return-void
.end method

.method private tell(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1028
    new-instance v0, Lhu/sajat/osb/MainActivity$25;

    invoke-direct {v0, p0, p1, p2}, Lhu/sajat/osb/MainActivity$25;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1034
    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 878
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 879
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 880
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 881
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 882
    return-object v0
.end method

.method private themeRow()Landroid/widget/LinearLayout;
    .registers 13

    .prologue
    .line 576
    const/16 v0, 0xa

    const/16 v1, 0xe

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 577
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v1, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v0, v1, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 578
    const-string v0, "osb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 579
    const/4 v0, 0x2

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "Sz\u00fcrke"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v0

    const/4 v0, 0x1

    const-string v1, "Fekete"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v0

    .line 580
    const/4 v0, 0x0

    :goto_3a
    sget-object v1, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    array-length v1, v1

    if-ge v0, v1, :cond_116

    .line 582
    if-ne v0, v3, :cond_10f

    const/4 v1, 0x1

    .line 583
    :goto_42
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 584
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 585
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 586
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 587
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 588
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 589
    sget-object v9, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    aget-object v9, v9, v0

    const/4 v10, 0x0

    aget v9, v9, v10

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 590
    const/4 v9, 0x2

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    sget-object v10, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    aget-object v10, v10, v0

    const/4 v11, 0x1

    aget v10, v10, v11

    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 591
    invoke-virtual {v7, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 592
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x20

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    const/16 v10, 0x20

    invoke-direct {p0, v10}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 593
    const/16 v9, 0x11

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 594
    invoke-virtual {v6, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 595
    if-eqz v1, :cond_b3

    .line 596
    new-instance v7, Lhu/sajat/osb/Ui$Icon;

    const/4 v8, 0x3

    sget v9, Lhu/sajat/osb/MainActivity;->ACC:I

    invoke-direct {v7, p0, v8, v9}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    .line 597
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x10

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    const/16 v10, 0x10

    invoke-direct {p0, v10}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 598
    const/16 v9, 0x11

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 599
    invoke-virtual {v6, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 601
    :cond_b3
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/16 v9, 0x2c

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    aget-object v7, v4, v0

    const/16 v8, 0xc

    if-eqz v1, :cond_112

    const v1, -0xa0c01

    :goto_cb
    invoke-direct {p0, v7, v8, v1}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 603
    const/16 v7, 0x11

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 604
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 605
    const/4 v8, 0x4

    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 606
    invoke-virtual {v5, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 607
    new-instance v1, Lhu/sajat/osb/MainActivity$16;

    invoke-direct {v1, p0, v0}, Lhu/sajat/osb/MainActivity$16;-><init>(Lhu/sajat/osb/MainActivity;I)V

    invoke-virtual {v6, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 611
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v1, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 612
    const/4 v6, 0x3

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x3

    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v1, v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 613
    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 580
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3a

    .line 582
    :cond_10f
    const/4 v1, 0x0

    goto/16 :goto_42

    .line 602
    :cond_112
    const v1, -0x656c43

    goto :goto_cb

    .line 615
    :cond_116
    return-object v2
.end method

.method private toast()V
    .registers 3

    .prologue
    .line 1024
    const-string v0, "M\u00e9g dolgozom, v\u00e1rj egy kicsit."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1025
    return-void
.end method

.method private updateSystemCard()V
    .registers 13

    .prologue
    const/4 v8, 0x3

    const v7, -0x656c43

    const/16 v3, 0x2c

    .line 1616
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->sysCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_b

    .line 1646
    :goto_a
    return-void

    .line 1617
    :cond_b
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->sysCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1620
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->gsiStatus:Ljava/lang/String;

    const-string v1, "running"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 1622
    const v2, -0xcb2c67

    .line 1623
    const-string v0, "Most az \u00faj rendszer fut"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1624
    const-string v0, "Az \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v4

    move v1, v8

    .line 1636
    :goto_2b
    iget-object v4, p0, Lhu/sajat/osb/MainActivity;->gsiSize:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_f6

    iget-object v4, p0, Lhu/sajat/osb/MainActivity;->gsiSize:Ljava/lang/String;

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " Foglalt hely: "

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lhu/sajat/osb/MainActivity;->gsiSize:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "B"

    const-string v9, "B"

    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->gsiSize:Ljava/lang/String;

    const-string v10, "B"

    invoke-virtual {v0, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f2

    const-string v0, ""

    :goto_66
    invoke-virtual {v5, v9, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 1637
    :goto_73
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v10, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1638
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1639
    iget-object v11, p0, Lhu/sajat/osb/MainActivity;->sysCard:Landroid/widget/LinearLayout;

    const/16 v4, 0x16

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->badge(IIIIZ)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v11, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1640
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1641
    const/16 v1, 0x10

    const v2, -0xa0c01

    invoke-direct {p0, v6, v1, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1642
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1643
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1644
    const/16 v1, 0xd

    invoke-direct {p0, v9, v1, v7}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v0, v1, v8}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1645
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->sysCard:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_a

    .line 1625
    :cond_c3
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->gsiStatus:Ljava/lang/String;

    const-string v1, "installed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e0

    .line 1626
    const/16 v1, 0x9

    .line 1627
    sget v2, Lhu/sajat/osb/MainActivity;->ACC:I

    .line 1628
    const-string v0, "Bet\u00f6lt\u00f6tt rendszer: ind\u00edt\u00e1sra k\u00e9sz"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1629
    const-string v0, "Az \u201eInd\u00edt\u00e1s az \u00faj rendszerbe\u201d gombbal ind\u00edthat\u00f3."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v4

    goto/16 :goto_2b

    .line 1631
    :cond_e0
    const/16 v1, 0xb

    .line 1633
    const-string v0, "Nincs bet\u00f6lt\u00f6tt rendszer"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1634
    const-string v0, "V\u00e1lassz egy k\u00e9pet a Telep\u00edt\u00e9s f\u00fcl\u00f6n."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v4

    move v2, v7

    goto/16 :goto_2b

    .line 1636
    :cond_f2
    const-string v0, "B"

    goto/16 :goto_66

    :cond_f6
    move-object v9, v0

    goto/16 :goto_73
.end method

.method private work(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 2021
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    .line 2022
    const-string v0, "Dolgozom..."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0xa0c01

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V

    .line 2023
    new-instance v0, Lhu/sajat/osb/MainActivity$44;

    invoke-direct {v0, p0, p1}, Lhu/sajat/osb/MainActivity$44;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    .line 2033
    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity$44;->start()V

    .line 2034
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 11

    .prologue
    const/4 v6, 0x0

    .line 808
    const/4 v0, -0x1

    if-ne p2, v0, :cond_c

    if-eqz p3, :cond_c

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_d

    .line 831
    :cond_c
    :goto_c
    return-void

    .line 809
    :cond_d
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 810
    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->noRoot:Z

    if-eqz v0, :cond_19

    .line 811
    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->pickedNoRoot(Landroid/net/Uri;)V

    goto :goto_c

    .line 816
    :cond_19
    :try_start_19
    invoke-virtual {v1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lhu/sajat/osb/Core;->path(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 817
    if-nez v6, :cond_85

    .line 818
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_display_name"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 819
    if-eqz v1, :cond_85

    .line 820
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_83

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/storage/emulated/0/Download/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_59} :catch_79

    move-result-object v0

    .line 821
    :goto_5a
    :try_start_5a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5d} :catch_80

    .line 825
    :goto_5d
    if-eqz v0, :cond_65

    invoke-static {v0}, Lhu/sajat/osb/Core;->usable(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7c

    .line 826
    :cond_65
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    const-string v1, "Ezt a f\u00e1jlt nem tudom bet\u00f6lteni (.img, .img.gz, .img.xz, .zip vagy .7z kell)."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lhu/sajat/osb/MainActivity$StatusText;->setText(Ljava/lang/CharSequence;)V

    .line 827
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    const v1, -0x48e7b

    invoke-virtual {v0, v1}, Lhu/sajat/osb/MainActivity$StatusText;->setTextColor(I)V

    goto :goto_c

    .line 824
    :catch_79
    move-exception v0

    :goto_7a
    move-object v0, v6

    goto :goto_5d

    .line 830
    :cond_7c
    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->confirm(Ljava/lang/String;)V

    goto :goto_c

    .line 824
    :catch_80
    move-exception v1

    move-object v6, v0

    goto :goto_7a

    :cond_83
    move-object v0, v6

    goto :goto_5a

    :cond_85
    move-object v0, v6

    goto :goto_5d
.end method

.method public onBackPressed()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 689
    const-string v0, "osb"

    invoke-virtual {p0, v0, v2}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "seen"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_10

    .line 691
    :goto_f
    return-void

    .line 690
    :cond_10
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_f
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 13

    .prologue
    .line 121
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 122
    const-string v0, "osb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "lang"

    const-string v2, "en"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    .line 123
    sget-object v0, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->applyLauncherLanguage(Ljava/lang/String;)V

    .line 124
    const/4 v0, 0x0

    sget-object v1, Lhu/sajat/osb/MainActivity;->ACCENTS:[[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const-string v2, "osb"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "accent"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 125
    sget-object v1, Lhu/sajat/osb/MainActivity;->ACCENTS:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x0

    aget v1, v1, v2

    sput v1, Lhu/sajat/osb/MainActivity;->ACC:I

    .line 126
    sget-object v1, Lhu/sajat/osb/MainActivity;->ACCENTS:[[I

    aget-object v0, v1, v0

    const/4 v1, 0x1

    aget v0, v0, v1

    sput v0, Lhu/sajat/osb/MainActivity;->ACC2:I

    .line 127
    const/4 v0, 0x0

    sget-object v1, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const-string v2, "osb"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "theme"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 128
    sget-object v1, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x0

    aget v1, v1, v2

    sput v1, Lhu/sajat/osb/MainActivity;->BG:I

    .line 129
    sget-object v1, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x1

    aget v1, v1, v2

    sput v1, Lhu/sajat/osb/MainActivity;->CARD:I

    .line 130
    sget-object v1, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x2

    aget v1, v1, v2

    sput v1, Lhu/sajat/osb/MainActivity;->CARD2:I

    .line 131
    sget-object v1, Lhu/sajat/osb/MainActivity;->THEMES:[[I

    aget-object v0, v1, v0

    const/4 v1, 0x3

    aget v0, v0, v1

    sput v0, Lhu/sajat/osb/MainActivity;->BGMID:I

    .line 132
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    .line 133
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v3, 0x3

    new-array v3, v3, [I

    const/4 v4, 0x0

    sget v5, Lhu/sajat/osb/MainActivity;->BG:I

    aput v5, v3, v4

    const/4 v4, 0x1

    sget v5, Lhu/sajat/osb/MainActivity;->BGMID:I

    aput v5, v3, v4

    const/4 v4, 0x2

    sget v5, Lhu/sajat/osb/MainActivity;->BG:I

    aput v5, v3, v4

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 134
    iget-object v6, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    sget v1, Lhu/sajat/osb/MainActivity;->ACC2:I

    const v2, 0x3f59999a    # 0.85f

    const/4 v3, 0x0

    const/16 v4, 0x154

    const/16 v5, 0x66

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->glow(IFFII)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/16 v3, 0x1a4

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    iget-object v6, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    const v1, -0xb8d4a

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x12c

    const/16 v5, 0x2e

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/MainActivity;->glow(IFFII)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/16 v3, 0x1a4

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x50

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 137
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 138
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lhu/sajat/osb/MainActivity;->setContentView(Landroid/view/View;)V

    .line 140
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v2, Lhu/sajat/osb/MainActivity;->BG:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 141
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v2, Lhu/sajat/osb/MainActivity;->BG:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 143
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->scroll:Landroid/widget/ScrollView;

    .line 144
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 145
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 146
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 147
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x14

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x14

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 148
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 149
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 153
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 154
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 155
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 156
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "icon"

    const-string v6, "drawable"

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 157
    new-instance v4, Lhu/sajat/osb/MainActivity$1;

    invoke-direct {v4, p0}, Lhu/sajat/osb/MainActivity$1;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 160
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 161
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x3e

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x3e

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 163
    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 164
    const-string v4, "DSU V\u00e1lt\u00f3"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1d

    const v6, -0xa0c01

    invoke-direct {p0, v4, v5, v6}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 165
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 166
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    const-string v4, "1.8.0.0 BETA"

    const/16 v5, 0xb

    sget v6, Lhu/sajat/osb/MainActivity;->ACC:I

    invoke-direct {p0, v4, v5, v6}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 168
    const-string v5, "sans-serif-medium"

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 169
    const v5, 0x3da3d70a    # 0.08f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 170
    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x3

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xa

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x3

    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 171
    const v5, 0x22a78bfa

    const/16 v6, 0x14

    const v7, 0x55a78bfa

    invoke-direct {p0, v5, v6, v7}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    const/4 v6, 0x5

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 174
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    const-string v2, "Pr\u00f3b\u00e1lj ki egy let\u00f6lt\u00f6tt rendszert az Android DSU funkci\u00f3j\u00e1val. A mostani rendszered k\u00f6zben \u00e9rintetlen marad."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    const v4, -0x656c43

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xe

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 179
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    .line 180
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    .line 181
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/osb/MainActivity;->tabSystem:Landroid/widget/LinearLayout;

    .line 182
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    .line 183
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    const/16 v3, 0x12

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 184
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    const/16 v3, 0x12

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 185
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->tabSystem:Landroid/widget/LinearLayout;

    const/16 v3, 0x12

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 186
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const/16 v3, 0x12

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 189
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 190
    sget v2, Lhu/sajat/osb/MainActivity;->CARD2:I

    const/16 v3, 0x14

    const v4, 0x33a78bfa

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 191
    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 192
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 193
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 194
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 195
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 196
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 197
    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 198
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    new-instance v4, Lhu/sajat/osb/MainActivity$StatusText;

    invoke-direct {v4, p0, p0}, Lhu/sajat/osb/MainActivity$StatusText;-><init>(Lhu/sajat/osb/MainActivity;Landroid/content/Context;)V

    iput-object v4, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    .line 200
    iget-object v4, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    iput-object v3, v4, Lhu/sajat/osb/MainActivity$StatusText;->dot:Landroid/view/View;

    .line 201
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Lhu/sajat/osb/MainActivity$StatusText;->setTextSize(F)V

    .line 202
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    const v4, -0xa0c01

    invoke-virtual {v3, v4}, Lhu/sajat/osb/MainActivity$StatusText;->setTextColor(I)V

    .line 203
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->status:Lhu/sajat/osb/MainActivity$StatusText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    const-string v3, "Megszak\u00edt\u00e1s"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    sget v5, Lhu/sajat/osb/MainActivity;->ACC:I

    invoke-direct {p0, v3, v4, v5}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lhu/sajat/osb/MainActivity;->cancelBtn:Landroid/widget/TextView;

    .line 205
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->cancelBtn:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 206
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->cancelBtn:Landroid/widget/TextView;

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x6

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 207
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->cancelBtn:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 208
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->cancelBtn:Landroid/widget/TextView;

    new-instance v4, Lhu/sajat/osb/MainActivity$2;

    invoke-direct {v4, p0}, Lhu/sajat/osb/MainActivity$2;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->cancelBtn:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v2, Lhu/sajat/osb/Ui$Shimmer;

    invoke-direct {v2, p0}, Lhu/sajat/osb/Ui$Shimmer;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lhu/sajat/osb/MainActivity;->bar:Lhu/sajat/osb/Ui$Shimmer;

    .line 214
    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->bar:Lhu/sajat/osb/Ui$Shimmer;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lhu/sajat/osb/Ui$Shimmer;->setVisibility(I)V

    .line 215
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 216
    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 217
    iget-object v3, p0, Lhu/sajat/osb/MainActivity;->bar:Lhu/sajat/osb/Ui$Shimmer;

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 219
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 220
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 224
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 226
    sget v0, Lhu/sajat/osb/MainActivity;->CARD2:I

    const/16 v3, 0x1e

    const v4, 0x1fffffff

    invoke-direct {p0, v0, v3, v4}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 227
    const/4 v0, 0x4

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v4, "Telep\u00edt\u00e9s"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x1

    const-string v4, "\u00c1llapot"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x2

    const-string v4, "Rendszer"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x3

    const-string v4, "Be\u00e1ll\u00edt\u00e1sok"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    .line 228
    const/4 v0, 0x4

    new-array v4, v0, [I

    fill-array-data v4, :array_a6c

    .line 229
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->tabItems:[Landroid/widget/LinearLayout;

    .line 230
    const/4 v0, 0x4

    new-array v0, v0, [Lhu/sajat/osb/Ui$Icon;

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->tabIcons:[Lhu/sajat/osb/Ui$Icon;

    .line 231
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->tabLabels:[Landroid/widget/TextView;

    .line 232
    const/4 v0, 0x0

    :goto_409
    const/4 v5, 0x4

    if-ge v0, v5, :cond_48e

    .line 234
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 235
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 236
    const/4 v6, 0x0

    const/16 v7, 0x9

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 237
    iget-object v6, p0, Lhu/sajat/osb/MainActivity;->tabIcons:[Lhu/sajat/osb/Ui$Icon;

    new-instance v7, Lhu/sajat/osb/Ui$Icon;

    aget v8, v4, v0

    const v9, -0x656c43

    invoke-direct {v7, p0, v8, v9}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    aput-object v7, v6, v0

    .line 238
    iget-object v6, p0, Lhu/sajat/osb/MainActivity;->tabIcons:[Lhu/sajat/osb/Ui$Icon;

    aget-object v6, v6, v0

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x18

    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x18

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    iget-object v6, p0, Lhu/sajat/osb/MainActivity;->tabLabels:[Landroid/widget/TextView;

    aget-object v7, v3, v0

    const/16 v8, 0xb

    const v9, -0x656c43

    invoke-direct {p0, v7, v8, v9}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    aput-object v7, v6, v0

    .line 240
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 241
    const/4 v7, 0x2

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 242
    iget-object v7, p0, Lhu/sajat/osb/MainActivity;->tabLabels:[Landroid/widget/TextView;

    aget-object v7, v7, v0

    invoke-virtual {v5, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    new-instance v6, Lhu/sajat/osb/MainActivity$3;

    invoke-direct {v6, p0, v0}, Lhu/sajat/osb/MainActivity$3;-><init>(Lhu/sajat/osb/MainActivity;I)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 246
    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 247
    iget-object v6, p0, Lhu/sajat/osb/MainActivity;->tabItems:[Landroid/widget/LinearLayout;

    aput-object v5, v6, v0

    .line 248
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_409

    .line 250
    :cond_48e
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 251
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    const/16 v5, 0x10

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 252
    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    const-string v1, "Adat az \u00faj rendszernek"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 256
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 257
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v0

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 258
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v2, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 259
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 260
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 261
    const/4 v0, 0x5

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->chips:[Landroid/widget/TextView;

    .line 262
    const/4 v0, 0x0

    :goto_4fa
    const/4 v3, 0x5

    if-ge v0, v3, :cond_54b

    .line 264
    const-string v3, ""

    const/16 v4, 0xe

    const v5, -0xa0c01

    invoke-direct {p0, v3, v4, v5}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 265
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 266
    const/4 v4, 0x0

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 267
    new-instance v4, Lhu/sajat/osb/MainActivity$4;

    invoke-direct {v4, p0, v0}, Lhu/sajat/osb/MainActivity$4;-><init>(Lhu/sajat/osb/MainActivity;I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 276
    iget-object v4, p0, Lhu/sajat/osb/MainActivity;->chips:[Landroid/widget/TextView;

    aput-object v3, v4, v0

    .line 277
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 278
    const/4 v5, 0x3

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x3

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 279
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    add-int/lit8 v0, v0, 0x1

    goto :goto_4fa

    .line 281
    :cond_54b
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    const-string v0, "Ennyi t\u00e1rhelyet kap az \u00faj rendszer az adatainak."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xc

    const v3, -0x656c43

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0xa

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 283
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 284
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->refreshChips()V

    .line 285
    const-string v0, "Rendszerk\u00e9p kiv\u00e1laszt\u00e1sa"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->primary(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 286
    new-instance v1, Lhu/sajat/osb/MainActivity$5;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$5;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    const/16 v2, 0xe

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 295
    const/4 v0, 0x0

    const-string v1, "Let\u00f6lt\u00e9s linkr\u0151l"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, -0xa0c01

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->row(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 296
    new-instance v1, Lhu/sajat/osb/MainActivity$6;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$6;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 300
    const-string v0, ".img, .img.gz, .img.xz, .zip vagy .7z"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc

    const v2, -0x656c43

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 301
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 302
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 303
    const-string v0, "Rendszerk\u00e9pek a Let\u00f6lt\u00e9sek mapp\u00e1ban"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->listTitle:Landroid/widget/TextView;

    .line 304
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->listTitle:Landroid/widget/TextView;

    const/16 v2, 0x18

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 305
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->files:Landroid/widget/LinearLayout;

    .line 306
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabInstall:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->files:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 309
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k \u00e1llapota"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 310
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    .line 311
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 312
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    sget v1, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v2, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 313
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 314
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k adatai"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x16

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 315
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->deviceCard()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 316
    const-string v0, "Root ellen\u0151rz\u00e9se \u00fajra"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->again:Landroid/widget/TextView;

    .line 317
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->again:Landroid/widget/TextView;

    new-instance v1, Lhu/sajat/osb/MainActivity$7;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$7;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 320
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabState:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->again:Landroid/widget/TextView;

    const/16 v2, 0xe

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 323
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    .line 324
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSystem:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 325
    const-string v0, "Ezekhez a funkci\u00f3khoz root hozz\u00e1f\u00e9r\u00e9s kell. Root n\u00e9lk\u00fcl a telep\u00edt\u00e9s a Telep\u00edt\u00e9s f\u00fcl\u00f6n, ADB-paranccsal megy."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xb

    sget v2, Lhu/sajat/osb/MainActivity;->ACC:I

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->banner(Ljava/lang/String;II)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->noRootNote:Landroid/view/View;

    .line 326
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSystem:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->noRootNote:Landroid/view/View;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 327
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const-string v1, "A bet\u00f6lt\u00f6tt rendszer"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 328
    const/16 v0, 0x10

    const/16 v1, 0xe

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/MainActivity;->sysCard:Landroid/widget/LinearLayout;

    .line 329
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->sysCard:Landroid/widget/LinearLayout;

    sget v1, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v2, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 330
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->sysCard:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 331
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->updateSystemCard()V

    .line 332
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const-string v1, "M\u0171veletek"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x14

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 333
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    const-string v0, "Telefon \u00fajraind\u00edt\u00e1sa"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0xa0c01

    const-string v0, "\u00dajraind\u00edtod a telefont?"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "svc power reboot || reboot"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lhu/sajat/osb/MainActivity;->action(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 334
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const/16 v2, 0xb

    const-string v0, "\u00c1llapot"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0xa0c01

    const/4 v5, 0x0

    const-string v6, "gsi_tool status 2>&1"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lhu/sajat/osb/MainActivity;->action(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 335
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const/16 v2, 0x9

    const-string v0, "Ind\u00edt\u00e1s az \u00faj rendszerbe (\u00fajraindul)"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0xcb2c67

    const-string v0, "A telefon most \u00fajraindul a bet\u00f6lt\u00f6tt rendszerbe, egy ind\u00edt\u00e1sra. A k\u00f6vetkez\u0151 \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    .line 336
    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "gsi_tool enable -s 2>&1 && reboot"

    move-object v0, p0

    .line 335
    invoke-direct/range {v0 .. v6}, Lhu/sajat/osb/MainActivity;->action(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 338
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    const-string v0, "Napl\u00f3"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0xa0c01

    const/4 v5, 0x0

    const-string v6, "logcat -d -t 80 -s DynamicSystemInstallationService:V DynInstallationService:V gsid:V DynamicSystemService:V 2>&1"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lhu/sajat/osb/MainActivity;->action(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 340
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->rootOnly:Landroid/widget/LinearLayout;

    const/4 v2, 0x5

    const-string v0, "Bet\u00f6lt\u00f6tt rendszer t\u00f6rl\u00e9se"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0x48e7b

    const-string v0, "T\u00f6rl\u00f6d a DSU-val telep\u00edtett rendszert \u00e9s az adatait?"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "gsi_tool wipe 2>&1"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lhu/sajat/osb/MainActivity;->action(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 343
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const-string v1, "Nyelv"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 344
    const/16 v0, 0xa

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 345
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v1, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v0, v1, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "Magyar"

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-string v1, "English"

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "Deutsch"

    aput-object v1, v3, v0

    .line 347
    const/4 v0, 0x3

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "hu"

    aput-object v1, v4, v0

    const/4 v0, 0x1

    const-string v1, "en"

    aput-object v1, v4, v0

    const/4 v0, 0x2

    const-string v1, "de"

    aput-object v1, v4, v0

    .line 348
    const/4 v0, 0x0

    move v1, v0

    :goto_79b
    const/4 v0, 0x3

    if-ge v1, v0, :cond_82d

    .line 349
    aget-object v5, v4, v1

    .line 350
    aget-object v6, v3, v1

    const/16 v7, 0xe

    sget-object v0, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_824

    const v0, -0xa0c01

    :goto_7af
    invoke-direct {p0, v6, v7, v0}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 351
    sget-object v0, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_828

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_7bd
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 352
    const/16 v0, 0x11

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 353
    const/4 v0, 0x0

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0xc

    invoke-direct {p0, v9}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v6, v0, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 354
    sget-object v0, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82b

    const/high16 v0, 0x2e000000

    sget v7, Lhu/sajat/osb/MainActivity;->ACC:I

    const v8, 0xffffff

    and-int/2addr v7, v8

    or-int/2addr v0, v7

    const/16 v7, 0x10

    const/high16 v8, 0x44000000    # 512.0f

    sget v9, Lhu/sajat/osb/MainActivity;->ACC:I

    const v10, 0xffffff

    and-int/2addr v9, v10

    or-int/2addr v8, v9

    invoke-direct {p0, v0, v7, v8}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_7f6
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 355
    new-instance v0, Lhu/sajat/osb/MainActivity$8;

    invoke-direct {v0, p0, v5}, Lhu/sajat/osb/MainActivity$8;-><init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 358
    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 359
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 360
    const/4 v5, 0x3

    invoke-direct {p0, v5}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v5

    const/4 v7, 0x0

    const/4 v8, 0x3

    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v0, v5, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 361
    invoke-virtual {v2, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_79b

    .line 350
    :cond_824
    const v0, -0x656c43

    goto :goto_7af

    .line 351
    :cond_828
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_7bd

    .line 354
    :cond_82b
    const/4 v0, 0x0

    goto :goto_7f6

    .line 363
    :cond_82d
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-direct {p0, v0, v2, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 365
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const-string v1, "Megjelen\u00e9s"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x16

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 366
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const-string v1, "V\u00e1lassz kiemel\u0151sz\u00ednt az appnak."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xd

    const v3, -0x656c43

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 367
    const/16 v0, 0xa

    const/16 v1, 0xe

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 368
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v1, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v0, v1, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 369
    const-string v0, "osb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "accent"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 370
    const/4 v0, 0x0

    :goto_87f
    sget-object v1, Lhu/sajat/osb/MainActivity;->ACCENTS:[[I

    array-length v1, v1

    if-ge v0, v1, :cond_8fb

    .line 372
    if-ne v0, v3, :cond_8f9

    const/4 v1, 0x1

    .line 373
    :goto_887
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 374
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 375
    sget-object v6, Lhu/sajat/osb/MainActivity;->ACCENTS:[[I

    aget-object v6, v6, v0

    const/4 v7, 0x0

    aget v6, v6, v7

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 376
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x20

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x20

    invoke-direct {p0, v8}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 377
    const/16 v7, 0x11

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 378
    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    if-eqz v1, :cond_8da

    .line 380
    new-instance v1, Lhu/sajat/osb/Ui$Icon;

    const/4 v5, 0x3

    const v6, -0xf5f8ec

    invoke-direct {v1, p0, v5, v6}, Lhu/sajat/osb/Ui$Icon;-><init>(Landroid/content/Context;II)V

    .line 381
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x10

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x10

    invoke-direct {p0, v7}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 382
    const/16 v6, 0x11

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 383
    invoke-virtual {v4, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 385
    :cond_8da
    new-instance v1, Lhu/sajat/osb/MainActivity$9;

    invoke-direct {v1, p0, v0}, Lhu/sajat/osb/MainActivity$9;-><init>(Lhu/sajat/osb/MainActivity;I)V

    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 388
    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->press(Landroid/view/View;)V

    .line 389
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/16 v6, 0x2c

    invoke-direct {p0, v6}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 390
    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    add-int/lit8 v0, v0, 0x1

    goto :goto_87f

    .line 372
    :cond_8f9
    const/4 v1, 0x0

    goto :goto_887

    .line 392
    :cond_8fb
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-direct {p0, v0, v2, v1}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 394
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const-string v1, "V\u00e1lassz t\u00e9m\u00e1t az appnak."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xd

    const v3, -0x656c43

    invoke-direct {p0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x12

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 395
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->themeRow()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 397
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const-string v1, "Bevezet\u0151"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x16

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 398
    const-string v0, "Bevezet\u0151 \u00fajran\u00e9z\u00e9se"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lhu/sajat/osb/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 399
    new-instance v1, Lhu/sajat/osb/MainActivity$10;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$10;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 405
    iget-object v1, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 407
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const-string v1, "N\u00e9vjegy"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lhu/sajat/osb/MainActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x16

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 408
    const/16 v0, 0x10

    const/16 v1, 0xe

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->hbox(II)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 409
    sget v0, Lhu/sajat/osb/MainActivity;->CARD:I

    const/16 v2, 0x16

    const v3, 0x1fffffff

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/osb/MainActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 410
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 411
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "icon"

    const-string v4, "drawable"

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 412
    new-instance v2, Lhu/sajat/osb/MainActivity$11;

    invoke-direct {v2, p0}, Lhu/sajat/osb/MainActivity$11;-><init>(Lhu/sajat/osb/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 415
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 416
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x30

    invoke-direct {p0, v4}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 417
    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lhu/sajat/osb/MainActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 418
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 419
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 420
    const-string v0, "DSU V\u00e1lt\u00f3"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x10

    const v4, -0xa0c01

    invoke-direct {p0, v0, v3, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 421
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 422
    const/4 v3, 0x0

    invoke-direct {p0, v2, v0, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 423
    const-string v0, "?"

    .line 424
    :try_start_9d2
    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {p0}, Lhu/sajat/osb/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-object v0, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_9e1
    .catch Ljava/lang/Exception; {:try_start_9d2 .. :try_end_9e1} :catch_a69

    .line 425
    :goto_9e1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Verzi\u00f3"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0xc

    const v4, -0x656c43

    invoke-direct {p0, v0, v3, v4}, Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v3, 0x2

    invoke-direct {p0, v2, v0, v3}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 426
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->tabSettings:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 428
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->tab(IZ)V

    .line 429
    const-string v0, "osb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lhu/sajat/osb/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 430
    const-string v0, "seen"

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_a52

    const/4 v0, 0x1

    .line 433
    :goto_a34
    if-eqz v0, :cond_a40

    iget-object v2, p0, Lhu/sajat/osb/MainActivity;->tabItems:[Landroid/widget/LinearLayout;

    const/4 v3, 0x3

    aget-object v2, v2, v3

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 434
    :cond_a40
    if-eqz v0, :cond_a54

    const-string v2, "lang_done"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_a54

    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->buildLang()V

    .line 437
    :cond_a4e
    :goto_a4e
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->check()V

    .line 438
    return-void

    .line 430
    :cond_a52
    const/4 v0, 0x0

    goto :goto_a34

    .line 435
    :cond_a54
    if-eqz v0, :cond_a63

    const-string v2, "theme_done"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_a63

    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->buildThemeStep()V

    goto :goto_a4e

    .line 436
    :cond_a63
    if-eqz v0, :cond_a4e

    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->buildIntro()V

    goto :goto_a4e

    .line 424
    :catch_a69
    move-exception v3

    goto/16 :goto_9e1

    .line 228
    :array_a6c
    .array-data 4
        0x0
        0x1
        0x2
        0xc
    .end array-data
.end method

.method protected onPause()V
    .registers 2

    .prologue
    .line 740
    const/4 v0, 0x0

    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->visible:Z

    .line 741
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 742
    return-void
.end method

.method protected onResume()V
    .registers 2

    .prologue
    .line 730
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 731
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/osb/MainActivity;->visible:Z

    .line 732
    iget-object v0, p0, Lhu/sajat/osb/MainActivity;->checks:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity;->busy:Z

    if-nez v0, :cond_14

    .line 733
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->check()V

    .line 734
    invoke-direct {p0}, Lhu/sajat/osb/MainActivity;->cleanOld()V

    .line 736
    :cond_14
    return-void
.end method
