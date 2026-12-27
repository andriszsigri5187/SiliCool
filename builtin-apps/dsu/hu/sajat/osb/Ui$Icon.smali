.class Lhu/sajat/osb/Ui$Icon;
.super Landroid/view/View;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Icon"
.end annotation


# instance fields
.field private color:I

.field private final kind:I

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .prologue
    .line 24
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    .line 21
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    .line 25
    iput p2, p0, Lhu/sajat/osb/Ui$Icon;->kind:I

    .line 26
    iput p3, p0, Lhu/sajat/osb/Ui$Icon;->color:I

    .line 27
    return-void
.end method

.method private dot(Landroid/graphics/Canvas;FFF)V
    .registers 7

    .prologue
    .line 45
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 46
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 47
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 48
    return-void
.end method

.method private line(Landroid/graphics/Canvas;FFFF)V
    .registers 12

    .prologue
    .line 34
    iget-object v5, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private varargs poly(Landroid/graphics/Canvas;Z[F)V
    .registers 8

    .prologue
    .line 37
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 38
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    const/4 v1, 0x0

    aget v1, p3, v1

    const/4 v2, 0x1

    aget v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 39
    const/4 v0, 0x2

    :goto_11
    array-length v1, p3

    if-ge v0, v1, :cond_22

    iget-object v1, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    aget v2, p3, v0

    add-int/lit8 v3, v0, 0x1

    aget v3, p3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_11

    .line 40
    :cond_22
    if-eqz p2, :cond_29

    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 41
    :cond_29
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 42
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .prologue
    .line 52
    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Icon;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Icon;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    div-float/2addr v0, v1

    .line 53
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 54
    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Icon;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Icon;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 55
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 56
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    iget v1, p0, Lhu/sajat/osb/Ui$Icon;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 58
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 59
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 60
    iget-object v1, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    iget v0, p0, Lhu/sajat/osb/Ui$Icon;->kind:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_59

    iget v0, p0, Lhu/sajat/osb/Ui$Icon;->kind:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_67

    :cond_59
    const/high16 v0, 0x40400000    # 3.0f

    :goto_5b
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 61
    iget v0, p0, Lhu/sajat/osb/Ui$Icon;->kind:I

    packed-switch v0, :pswitch_data_300

    .line 152
    :cond_63
    :goto_63
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 153
    return-void

    .line 60
    :cond_67
    const/high16 v0, 0x40000000    # 2.0f

    goto :goto_5b

    .line 63
    :pswitch_6a
    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 64
    const/4 v0, 0x0

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_320

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    .line 65
    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x41980000    # 19.0f

    const/high16 v5, 0x41a00000    # 20.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    goto :goto_63

    .line 68
    :pswitch_8f
    const/4 v0, 0x0

    const/16 v1, 0xc

    new-array v1, v1, [F

    fill-array-data v1, :array_330

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    goto :goto_63

    .line 71
    :pswitch_9b
    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x40c00000    # 6.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x40c00000    # 6.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 72
    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41400000    # 12.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 73
    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41900000    # 18.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41900000    # 18.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 74
    const/high16 v0, 0x41700000    # 15.0f

    const/high16 v1, 0x40c00000    # 6.0f

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, p1, v0, v1, v2}, Lhu/sajat/osb/Ui$Icon;->dot(Landroid/graphics/Canvas;FFF)V

    .line 75
    const/high16 v0, 0x41000000    # 8.0f

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, p1, v0, v1, v2}, Lhu/sajat/osb/Ui$Icon;->dot(Landroid/graphics/Canvas;FFF)V

    .line 76
    const/high16 v0, 0x41800000    # 16.0f

    const/high16 v1, 0x41900000    # 18.0f

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, p1, v0, v1, v2}, Lhu/sajat/osb/Ui$Icon;->dot(Landroid/graphics/Canvas;FFF)V

    goto :goto_63

    .line 79
    :pswitch_de
    const/4 v0, 0x0

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_34c

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    goto/16 :goto_63

    .line 82
    :pswitch_ea
    const/high16 v2, 0x40d00000    # 6.5f

    const/high16 v3, 0x40d00000    # 6.5f

    const/high16 v4, 0x418c0000    # 17.5f

    const/high16 v5, 0x418c0000    # 17.5f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 83
    const/high16 v2, 0x418c0000    # 17.5f

    const/high16 v3, 0x40d00000    # 6.5f

    const/high16 v4, 0x40d00000    # 6.5f

    const/high16 v5, 0x418c0000    # 17.5f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_63

    .line 86
    :pswitch_106
    const/high16 v2, 0x40900000    # 4.5f

    const/high16 v3, 0x40e00000    # 7.0f

    const/high16 v4, 0x419c0000    # 19.5f

    const/high16 v5, 0x40e00000    # 7.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 87
    const/4 v0, 0x0

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_35c

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    .line 88
    const/4 v0, 0x0

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_370

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    .line 89
    const v2, 0x41233333    # 10.2f

    const/high16 v3, 0x41300000    # 11.0f

    const v4, 0x41233333    # 10.2f

    const/high16 v5, 0x41800000    # 16.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 90
    const v2, 0x415ccccd    # 13.8f

    const/high16 v3, 0x41300000    # 11.0f

    const v4, 0x415ccccd    # 13.8f

    const/high16 v5, 0x41800000    # 16.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_63

    .line 93
    :pswitch_149
    const/4 v0, 0x1

    const/16 v1, 0xa

    new-array v1, v1, [F

    fill-array-data v1, :array_384

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    .line 94
    const/4 v0, 0x0

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_39c

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    .line 95
    const/high16 v2, 0x41180000    # 9.5f

    const/high16 v3, 0x41500000    # 13.0f

    const/high16 v4, 0x41700000    # 15.0f

    const/high16 v5, 0x41500000    # 13.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 96
    const/high16 v2, 0x41180000    # 9.5f

    const/high16 v3, 0x41840000    # 16.5f

    const/high16 v4, 0x41700000    # 15.0f

    const/high16 v5, 0x41840000    # 16.5f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_63

    .line 99
    :pswitch_17a
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 100
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    const v1, 0x3f99999a    # 1.2f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 101
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 102
    const/4 v0, 0x0

    move v1, v0

    :goto_190
    const/16 v0, 0xa

    if-ge v1, v0, :cond_1d0

    .line 103
    const-wide v2, -0x4006de04abbbd2e8L    # -1.5707963267948966

    int-to-double v4, v1

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4014000000000000L    # 5.0

    div-double/2addr v4, v6

    add-double/2addr v2, v4

    .line 104
    rem-int/lit8 v0, v1, 0x2

    if-nez v0, :cond_1c7

    const/high16 v0, 0x41100000    # 9.0f

    .line 105
    :goto_1aa
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    const/high16 v5, 0x41480000    # 12.5f

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v5

    .line 106
    if-nez v1, :cond_1ca

    iget-object v2, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 102
    :goto_1c3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_190

    .line 104
    :cond_1c7
    const/high16 v0, 0x40800000    # 4.0f

    goto :goto_1aa

    .line 107
    :cond_1ca
    iget-object v2, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1c3

    .line 109
    :cond_1d0
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 110
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_63

    .line 114
    :pswitch_1de
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v0, 0x40b00000    # 5.5f

    const/high16 v2, 0x40b00000    # 5.5f

    const/high16 v3, 0x41940000    # 18.5f

    const/high16 v4, 0x41940000    # 18.5f

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, -0x3db80000    # -50.0f

    const/high16 v3, 0x438c0000    # 280.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 115
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 116
    const/4 v0, 0x1

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_3ac

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    goto/16 :goto_63

    .line 119
    :pswitch_209
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 120
    iget-object v0, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    const v1, 0x3fcccccd    # 1.6f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 121
    const/4 v0, 0x1

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_3bc

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    goto/16 :goto_63

    .line 124
    :pswitch_224
    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x40e00000    # 7.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x40e00000    # 7.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 125
    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41400000    # 12.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 126
    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x41880000    # 17.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 127
    const v0, 0x4099999a    # 4.8f

    const/high16 v1, 0x40e00000    # 7.0f

    const v2, 0x3fa66666    # 1.3f

    invoke-direct {p0, p1, v0, v1, v2}, Lhu/sajat/osb/Ui$Icon;->dot(Landroid/graphics/Canvas;FFF)V

    .line 128
    const v0, 0x4099999a    # 4.8f

    const/high16 v1, 0x41400000    # 12.0f

    const v2, 0x3fa66666    # 1.3f

    invoke-direct {p0, p1, v0, v1, v2}, Lhu/sajat/osb/Ui$Icon;->dot(Landroid/graphics/Canvas;FFF)V

    .line 129
    const v0, 0x4099999a    # 4.8f

    const/high16 v1, 0x41880000    # 17.0f

    const v2, 0x3fa66666    # 1.3f

    invoke-direct {p0, p1, v0, v1, v2}, Lhu/sajat/osb/Ui$Icon;->dot(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_63

    .line 132
    :pswitch_26e
    const/high16 v0, 0x41400000    # 12.0f

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x41080000    # 8.5f

    iget-object v3, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 133
    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x41300000    # 11.0f

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v5, 0x41840000    # 16.5f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 134
    const/high16 v0, 0x41400000    # 12.0f

    const v1, 0x40f9999a    # 7.8f

    const v2, 0x3f99999a    # 1.2f

    invoke-direct {p0, p1, v0, v1, v2}, Lhu/sajat/osb/Ui$Icon;->dot(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_63

    .line 137
    :pswitch_293
    const/high16 v0, 0x41400000    # 12.0f

    const/high16 v1, 0x41400000    # 12.0f

    const v2, 0x40866666    # 4.2f

    iget-object v3, p0, Lhu/sajat/osb/Ui$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 138
    const/4 v0, 0x0

    move v6, v0

    :goto_2a1
    const/16 v0, 0x8

    if-ge v6, v0, :cond_63

    .line 139
    int-to-double v0, v6

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    div-double/2addr v0, v2

    .line 140
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v3, v4

    const v4, 0x40d33333    # 6.6f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x40d33333    # 6.6f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 141
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    const v7, 0x4119999a    # 9.6f

    mul-float/2addr v5, v7

    add-float/2addr v4, v5

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x4119999a    # 9.6f

    mul-float/2addr v0, v1

    add-float/2addr v5, v0

    move-object v0, p0

    move-object v1, p1

    .line 142
    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/Ui$Icon;->line(Landroid/graphics/Canvas;FFFF)V

    .line 138
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_2a1

    .line 146
    :pswitch_2e8
    const/4 v0, 0x1

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_3cc

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    .line 147
    const/4 v0, 0x1

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_3e0

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/osb/Ui$Icon;->poly(Landroid/graphics/Canvas;Z[F)V

    goto/16 :goto_63

    .line 61
    :pswitch_data_300
    .packed-switch 0x0
        :pswitch_6a
        :pswitch_8f
        :pswitch_9b
        :pswitch_de
        :pswitch_ea
        :pswitch_106
        :pswitch_149
        :pswitch_17a
        :pswitch_1de
        :pswitch_209
        :pswitch_224
        :pswitch_26e
        :pswitch_293
        :pswitch_2e8
    .end packed-switch

    .line 64
    :array_320
    .array-data 4
        0x40e00000    # 7.0f
        0x41280000    # 10.5f
        0x41400000    # 12.0f
        0x41780000    # 15.5f
        0x41880000    # 17.0f
        0x41280000    # 10.5f
    .end array-data

    .line 68
    :array_330
    .array-data 4
        0x40200000    # 2.5f
        0x41400000    # 12.0f
        0x40f00000    # 7.5f
        0x41400000    # 12.0f
        0x41200000    # 10.0f
        0x40b00000    # 5.5f
        0x41600000    # 14.0f
        0x41940000    # 18.5f
        0x41840000    # 16.5f
        0x41400000    # 12.0f
        0x41ac0000    # 21.5f
        0x41400000    # 12.0f
    .end array-data

    .line 79
    :array_34c
    .array-data 4
        0x40a00000    # 5.0f
        0x41480000    # 12.5f
        0x41200000    # 10.0f
        0x418c0000    # 17.5f
        0x41980000    # 19.0f
        0x40e00000    # 7.0f
    .end array-data

    .line 87
    :array_35c
    .array-data 4
        0x41100000    # 9.0f
        0x40e00000    # 7.0f
        0x41100000    # 9.0f
        0x40900000    # 4.5f
        0x41700000    # 15.0f
        0x40900000    # 4.5f
        0x41700000    # 15.0f
        0x40e00000    # 7.0f
    .end array-data

    .line 88
    :array_370
    .array-data 4
        0x40d00000    # 6.5f
        0x40e00000    # 7.0f
        0x40f00000    # 7.5f
        0x419c0000    # 19.5f
        0x41840000    # 16.5f
        0x419c0000    # 19.5f
        0x418c0000    # 17.5f
        0x40e00000    # 7.0f
    .end array-data

    .line 93
    :array_384
    .array-data 4
        0x40d00000    # 6.5f
        0x40600000    # 3.5f
        0x41580000    # 13.5f
        0x40600000    # 3.5f
        0x41900000    # 18.0f
        0x41000000    # 8.0f
        0x41900000    # 18.0f
        0x41a40000    # 20.5f
        0x40d00000    # 6.5f
        0x41a40000    # 20.5f
    .end array-data

    .line 94
    :array_39c
    .array-data 4
        0x41580000    # 13.5f
        0x40600000    # 3.5f
        0x41580000    # 13.5f
        0x41000000    # 8.0f
        0x41900000    # 18.0f
        0x41000000    # 8.0f
    .end array-data

    .line 116
    :array_3ac
    .array-data 4
        0x41180000    # 9.5f
        0x40b33333    # 5.6f
        0x4117d70a    # 9.49f
        0x411028f6    # 9.01f
        0x40c4cccd    # 6.15f
        0x40a0f5c3    # 5.03f
    .end array-data

    .line 121
    :array_3bc
    .array-data 4
        0x41000000    # 8.0f
        0x40b00000    # 5.5f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
        0x41000000    # 8.0f
        0x41940000    # 18.5f
    .end array-data

    .line 146
    :array_3cc
    .array-data 4
        0x41080000    # 8.5f
        0x40600000    # 3.5f
        0x418c0000    # 17.5f
        0x40600000    # 3.5f
        0x418c0000    # 17.5f
        0x41680000    # 14.5f
        0x41080000    # 8.5f
        0x41680000    # 14.5f
    .end array-data

    .line 147
    :array_3e0
    .array-data 4
        0x40b00000    # 5.5f
        0x41180000    # 9.5f
        0x41680000    # 14.5f
        0x41180000    # 9.5f
        0x41680000    # 14.5f
        0x41a40000    # 20.5f
        0x40b00000    # 5.5f
        0x41a40000    # 20.5f
    .end array-data
.end method

.method setColor(I)V
    .registers 2

    .prologue
    .line 30
    iput p1, p0, Lhu/sajat/osb/Ui$Icon;->color:I

    .line 31
    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Icon;->invalidate()V

    .line 32
    return-void
.end method
