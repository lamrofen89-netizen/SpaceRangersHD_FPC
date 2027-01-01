.class public final Lio/github/pakompom/spacerangershd/tools/UniverseStyle;
.super Ljava/lang/Object;

.method private static dp(Landroid/view/View;I)I
    .locals 2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    int-to-float v1, p1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

# rounded fill + outline + press ripple
.method private static paint(Landroid/widget/TextView;II)V
    .locals 5
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v1, 0xe
    invoke-static {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->dp(Landroid/view/View;I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v1, 0x2
    invoke-static {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->dp(Landroid/view/View;I)I
    move-result v1
    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    const v1, 0x40ffffff
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;
    const/4 v3, 0x0
    invoke-direct {v2, v1, v0, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p0, v3}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V
    const/4 v3, 0x0
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setAllCaps(Z)V
    const/4 v4, 0x4
    invoke-virtual {p0, v4, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V
    const/16 v4, 0x11
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setGravity(I)V
    return-void
.end method

.method public static tab(Landroid/view/View;Z)V
    .locals 3
    check-cast p0, Landroid/widget/TextView;
    const v0, 0xff252e3b
    const v1, 0xff364253
    if-eqz p1, :paint
    const v0, 0xff2f6690
    const v1, 0xff7cc4f5
    :paint
    invoke-static {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->paint(Landroid/widget/TextView;II)V
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->cell(Landroid/view/View;)V
    return-void
.end method

# children: check, import, refresh
.method public static toolbar(Landroid/widget/LinearLayout;)V
    .locals 8
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->cell(Landroid/view/View;)V
    const/4 v3, 0x1
    if-eq v0, v3, :import
    const-string v4, "✓ Проверить\nModCFG"
    const v5, 0xff2c3e55
    const v6, 0xff5b9bd5
    if-eqz v0, :apply
    const-string v4, "⟳\nОбновить"
    const v5, 0xff333c4a
    const v6, 0xff8a97a8
    :apply
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-static {v1, v5, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->paint(Landroid/widget/TextView;II)V
    goto :next
    # until the file check answers
    :import
    const-string v4, "⇩ Импорт ModCFG\n…"
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v5, 0xff333c4a
    const v6, 0xff8a97a8
    invoke-static {v1, v5, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->paint(Landroid/widget/TextView;II)V
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return-void
.end method

# ModCFG.txt state shown inside the import button
.method public static importState(Landroid/widget/TextView;Z)V
    .locals 7
    const-string v0, "⇩ Импорт ModCFG\n"
    const-string v1, "● подключён"
    const v2, 0xff4ade80
    const v3, 0xff1f4033
    if-eqz p1, :off
    goto :build
    :off
    const-string v1, "○ не подключён"
    const v2, 0xffff7a70
    const v3, 0xff482b30
    :build
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    new-instance v4, Landroid/text/SpannableString;
    invoke-direct {v4, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
    new-instance v5, Landroid/text/style/ForegroundColorSpan;
    invoke-direct {v5, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v0
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v1
    const/16 v6, 0x21
    invoke-virtual {v4, v5, v0, v1, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
    invoke-static {p0, v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->paint(Landroid/widget/TextView;II)V
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private static cell(Landroid/view/View;)V
    .locals 4
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/LinearLayout;
    if-eqz v1, :size
    check-cast v0, Landroid/widget/LinearLayout;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V
    :size
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 0x3
    invoke-static {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->dp(Landroid/view/View;I)I
    move-result v1
    const/4 v2, 0x4
    invoke-static {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->dp(Landroid/view/View;I)I
    move-result v2
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    const/16 v3, 0x3c
    invoke-static {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->dp(Landroid/view/View;I)I
    move-result v3
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    check-cast p0, Landroid/widget/TextView;
    const/high16 v3, 0x41280000    # 10.5sp
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTextSize(F)V
    return-void
.end method
