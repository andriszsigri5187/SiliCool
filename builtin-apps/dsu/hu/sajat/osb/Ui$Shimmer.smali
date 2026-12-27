.class Lhu/sajat/osb/Ui$Shimmer;
.super Landroid/view/View;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Shimmer"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 161
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 158
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lhu/sajat/osb/Ui$Shimmer;->p:Landroid/graphics/Paint;

    .line 159
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lhu/sajat/osb/Ui$Shimmer;->r:Landroid/graphics/RectF;

    .line 161
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/4 v11, 0x4

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v2, 0x0

    .line 165
    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Shimmer;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Shimmer;->getHeight()I

    move-result v8

    .line 166
    iget-object v1, p0, Lhu/sajat/osb/Ui$Shimmer;->r:Landroid/graphics/RectF;

    int-to-float v3, v0

    int-to-float v4, v8

    invoke-virtual {v1, v2, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 167
    iget-object v1, p0, Lhu/sajat/osb/Ui$Shimmer;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 168
    iget-object v1, p0, Lhu/sajat/osb/Ui$Shimmer;->p:Landroid/graphics/Paint;

    const v3, 0x22ffffff

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 169
    iget-object v1, p0, Lhu/sajat/osb/Ui$Shimmer;->r:Landroid/graphics/RectF;

    int-to-float v3, v8

    div-float/2addr v3, v10

    int-to-float v4, v8

    div-float/2addr v4, v10

    iget-object v5, p0, Lhu/sajat/osb/Ui$Shimmer;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 170
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    div-long/2addr v4, v6

    const-wide/16 v6, 0x514

    rem-long/2addr v4, v6

    long-to-float v1, v4

    const v3, 0x44a28000    # 1300.0f

    div-float/2addr v1, v3

    .line 171
    int-to-float v3, v0

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    neg-float v4, v3

    int-to-float v0, v0

    add-float/2addr v0, v3

    mul-float/2addr v0, v1

    add-float v1, v4, v0

    .line 172
    iget-object v9, p0, Lhu/sajat/osb/Ui$Shimmer;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    add-float/2addr v3, v1

    new-array v5, v11, [I

    fill-array-data v5, :array_6e

    new-array v6, v11, [F

    fill-array-data v6, :array_7a

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v4, v2

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 174
    iget-object v0, p0, Lhu/sajat/osb/Ui$Shimmer;->r:Landroid/graphics/RectF;

    int-to-float v1, v8

    div-float/2addr v1, v10

    int-to-float v2, v8

    div-float/2addr v2, v10

    iget-object v3, p0, Lhu/sajat/osb/Ui$Shimmer;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 175
    invoke-virtual {p0}, Lhu/sajat/osb/Ui$Shimmer;->postInvalidateOnAnimation()V

    .line 176
    return-void

    .line 172
    :array_6e
    .array-data 4
        0xa78bfa
        -0x587406
        -0xb8d4a
        0xf472b6
    .end array-data

    :array_7a
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method
