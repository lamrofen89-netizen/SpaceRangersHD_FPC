.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.super Landroid/app/Activity;
.source "UniverseModManagerActivity.java"

.field private statusView:Landroid/widget/TextView;
.field private contentLayout:Landroid/widget/LinearLayout;
.field private modsLayout:Landroid/widget/LinearLayout;
.field private tabCatalog:Landroid/widget/Button;
.field private tabInstalled:Landroid/widget/Button;
.field private cachedIndex:Ljava/lang/String;
.field private selectedInstalled:Ljava/util/LinkedHashSet;
.field private tabUpdates:Landroid/widget/Button;
.field private updatesLayout:Landroid/widget/LinearLayout;
.field private updatesBox:Landroid/widget/LinearLayout;
.field private lastManifestUrl:Ljava/lang/String;
.field private progressBar:Landroid/widget/ProgressBar;
.field private safDialog:Landroid/app/AlertDialog;
.field private safText:Landroid/widget/TextView;
.field private safSpin:Landroid/widget/ProgressBar;
.field private safCancel:Landroid/widget/Button;
.field private safClose:Landroid/widget/Button;
.field private safRunning:Z
.field private importStatus:Landroid/widget/TextView;
.field public catalogRefs:Ljava/util/ArrayList;
.field public catalogTitle:Ljava/lang/String;
.field public catalogTreeLayout:Landroid/widget/LinearLayout;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method private dp(I)I
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    int-to-float v1, p1
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f000000
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private hasText(Ljava/lang/String;)Z
    .locals 2
    const/4 v0, 0x0
    if-eqz p1, :out
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :out
    const/4 v0, 0x1
    :out
    return v0
.end method

.method private orDash(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    invoke-direct {p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hasText(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :keep
    const-string p1, "—"
    :keep
    return-object p1
.end method

.method private addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    .locals 3
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v1, 0x4
    invoke-direct {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v1
    const/4 v2, 0x0
    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method private newCard()Landroid/widget/LinearLayout;
    .locals 5
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0xe
    invoke-direct {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v1
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v3, 0xff303e50
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v3, 0xa
    invoke-direct {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v3, 0x1
    const v4, 0xff53677f
    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-object v0
.end method

.method private attachCard(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    .locals 4
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -0x1
    const/4 v2, -0x2
    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v3, 0x6
    invoke-direct {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v3
    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const v1, 0xff202936
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->selectedInstalled:Ljava/util/LinkedHashSet;

    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V
    const v1, 0xff202936
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x10
    invoke-direct {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "UNIVERSE"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v3, 0x41b00000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const v3, 0xffffffff
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->statusView:Landroid/widget/TextView;
    const-string v3, "Подключение к каталогу..."
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v3, 0x41600000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const v3, 0xffc7d2df
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v3, 0x6
    invoke-direct {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v3
    const/4 v4, 0x0
    invoke-virtual {v2, v4, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/ProgressBar;
    const/4 v3, 0x0
    const v4, 0x1010078
    invoke-direct {v2, p0, v3, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/16 v3, 0x64
    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setMax(I)V
    const/16 v3, 0x8
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    iput-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->progressBar:Landroid/widget/ProgressBar;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "КАТАЛОГ"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41400000
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, 0xffffffff
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;
    const/4 v5, 0x0
    invoke-direct {v4, p0, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    iput-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->tabCatalog:Landroid/widget/Button;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v5, 0x3f800000
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "УСТАНОВЛЕННЫЕ"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41400000
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, 0xffffffff
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;
    const/4 v5, 0x1
    invoke-direct {v4, p0, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    iput-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->tabInstalled:Landroid/widget/Button;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v5, 0x3f800000
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "ОБНОВЛЕНИЯ"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41400000
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, 0xffffffff
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;
    const/4 v5, 0x2
    invoke-direct {v4, p0, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    iput-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->tabUpdates:Landroid/widget/Button;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v5, 0x3f800000
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # row 2: SAF check, ModCFG import, catalog refresh
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "ПРОВЕРИТЬ ModCFG"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41300000
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, 0xffffffff
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckClick;
    invoke-direct {v4, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v5, 0x3f800000
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "Импортировать ModCFG"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41300000
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, 0xffffffff
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseClick;
    const/4 v5, 0x0
    const/4 v6, 0x0
    invoke-direct {v4, p0, v5, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/Object;)V
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v5, 0x3f800000
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iput-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->importStatus:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "ОБНОВИТЬ"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41300000
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, 0xffffffff
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$RefreshClick;
    invoke-direct {v4, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$RefreshClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v5, 0x3f800000
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->toolbar(Landroid/widget/LinearLayout;)V
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/ScrollView;
    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iput-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iput-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->modsLayout:Landroid/widget/LinearLayout;
    const/16 v5, 0x8
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iput-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->updatesLayout:Landroid/widget/LinearLayout;
    const/16 v5, 0x8
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V
    new-instance v5, Landroid/widget/Button;
    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "ПРОВЕРИТЬ ОБНОВЛЕНИЯ"
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v6, Lio/github/pakompom/spacerangershd/tools/UniverseClick;
    const/4 v7, 0x1
    const/4 v8, 0x0
    invoke-direct {v6, p0, v7, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/Object;)V
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v6, 0x1
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iput-object v5, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->updatesBox:Landroid/widget/LinearLayout;
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -0x1
    const/4 v6, 0x0
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v6, 0x3f800000
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -0x1
    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->updateImportStatus()V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->refreshIndex()V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->selectTab(I)V
    return-void
.end method

.method public refreshIndex()V
    .locals 3
    const/4 v0, 0x0
    sput-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseState;->catalog:Ljava/util/ArrayList;
    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->loadInstalledMods()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->statusView:Landroid/widget/TextView;
    if-eqz v0, :done
    const-string v1, "Загрузка каталога Universe..."
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v2, 0x0
    invoke-virtual {p0, v2, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setProgressUi(II)V
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$IndexFetch;
    invoke-direct {v1, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$IndexFetch;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :done
    return-void
.end method

.method public showIndexResult(Ljava/lang/String;)V
    .locals 9
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hideProgressUi()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->cachedIndex:Ljava/lang/String;
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    const-string v1, "\nГруппы каталога:\n"
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    aget-object v4, v2, v3
    const-string v7, "V|"
    const-string v8, ""
    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v4
    const-string v7, "|"
    const-string v8, " • "
    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v4
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->statusView:Landroid/widget/TextView;
    if-eqz v5, :skip_status
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :skip_status
    array-length v6, v2
    const/4 v7, 0x1
    if-le v6, v7, :done
    aget-object v8, v2, v7
    new-instance v6, Ljava/util/Scanner;
    invoke-direct {v6, v8}, Ljava/util/Scanner;-><init>(Ljava/lang/String;)V
    :line_loop
    invoke-virtual {v6}, Ljava/util/Scanner;->hasNextLine()Z
    move-result v1
    if-eqz v1, :close_scan
    invoke-virtual {v6}, Ljava/util/Scanner;->nextLine()Ljava/lang/String;
    move-result-object v1
    const-string v3, "G|"
    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :line_loop
    invoke-direct {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addGroupCard(Ljava/lang/String;)V
    goto :line_loop
    :close_scan
    invoke-virtual {v6}, Ljava/util/Scanner;->close()V
    :done
    return-void
.end method

# Index line: G|id|state|nameRu|nameEn|descRu|descEn|x|y|repoUrl
.method private addGroupCard(Ljava/lang/String;)V
    .locals 10
    const-string v0, "\\|"
    const/4 v1, -0x1
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0x7
    if-lt v1, v2, :done
    const/4 v2, 0x2
    aget-object v3, v0, v2
    const/4 v2, 0x3
    aget-object v4, v0, v2
    const/4 v2, 0x5
    aget-object v5, v0, v2

    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->newCard()Landroid/widget/LinearLayout;
    move-result-object v6
    const v7, 0xffffffff
    const/high16 v8, 0x41900000
    invoke-direct {p0, v6, v4, v8, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V

    const-string v7, "<"
    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v7
    if-eqz v7, :desc_ok
    const-string v5, "Набор модов автора, состав берётся из его репозитория"
    :desc_ok
    invoke-direct {p0, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hasText(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :no_desc
    const v7, 0xffc7d2df
    const/high16 v8, 0x41600000
    invoke-direct {p0, v6, v5, v8, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :no_desc

    const-string v7, "Не выбрано по умолчанию"
    const-string v8, "base"
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :chk_on
    const-string v7, "Основная сборка"
    goto :badge
    :chk_on
    const-string v8, "on"
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :badge
    const-string v7, "Выбрано по умолчанию"
    :badge
    const v8, 0xff80cbc4
    const/high16 v9, 0x41400000
    invoke-direct {p0, v6, v7, v9, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V

    array-length v1, v0
    const/16 v2, 0xa
    if-lt v1, v2, :attach
    const/16 v2, 0x9
    aget-object v2, v0, v2
    invoke-direct {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hasText(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :attach
    const v8, 0xff8a9bb0
    const/high16 v9, 0x41400000
    invoke-direct {p0, v6, v2, v9, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :attach
    invoke-virtual {v6, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v7, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$GroupClick;
    invoke-direct {v7, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$GroupClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    invoke-direct {p0, v1, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->attachCard(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    :done
    return-void
.end method

# Whole file as text: UTF-16 LE/BE (BOM or NUL-second-byte), UTF-8 (BOM or not), fallback windows-1251
.method private decodeFile(Ljava/io/File;)Ljava/lang/String;
    .locals 11
    const/4 v0, 0x0
    :try_start
    invoke-virtual {p1}, Ljava/io/File;->length()J
    move-result-wide v1
    long-to-int v1, v1
    new-array v2, v1, [B
    new-instance v3, Ljava/io/FileInputStream;
    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    new-instance v4, Ljava/io/DataInputStream;
    invoke-direct {v4, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    invoke-virtual {v4, v2}, Ljava/io/DataInputStream;->readFully([B)V
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    const-string v3, "UTF-8"
    const/4 v4, 0x0
    const/4 v5, 0x2
    if-lt v1, v5, :decode
    const/4 v5, 0x0
    aget-byte v6, v2, v5
    const/4 v5, 0x1
    aget-byte v7, v2, v5
    const/4 v5, -0x1
    if-ne v6, v5, :chk_be
    const/4 v5, -0x2
    if-ne v7, v5, :chk_be
    const-string v3, "UTF-16LE"
    const/4 v4, 0x2
    goto :decode
    :chk_be
    const/4 v5, -0x2
    if-ne v6, v5, :chk_utf8
    const/4 v5, -0x1
    if-ne v7, v5, :chk_utf8
    const-string v3, "UTF-16BE"
    const/4 v4, 0x2
    goto :decode
    :chk_utf8
    const/4 v5, 0x3
    if-lt v1, v5, :chk_nobom16
    const/16 v5, -0x11
    if-ne v6, v5, :chk_nobom16
    const/16 v5, -0x45
    if-ne v7, v5, :chk_nobom16
    const/4 v5, 0x2
    aget-byte v8, v2, v5
    const/16 v5, -0x41
    if-ne v8, v5, :chk_nobom16
    const/4 v4, 0x3
    goto :decode
    :chk_nobom16
    if-nez v7, :decode
    if-eqz v6, :decode
    const-string v3, "UTF-16LE"
    :decode
    sub-int v5, v1, v4
    new-instance v0, Ljava/lang/String;
    invoke-direct {v0, v2, v4, v5, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    const-string v5, "UTF-8"
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :done_try
    const v5, 0xfffd
    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I
    move-result v5
    if-ltz v5, :done_try
    const-string v3, "windows-1251"
    const/4 v4, 0x0
    new-instance v0, Ljava/lang/String;
    invoke-direct {v0, v2, v4, v1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :done_try
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_all
    :ret
    return-object v0
    :catch_all
    move-exception v1
    const/4 v0, 0x0
    goto :ret
.end method

# Result: [0]=Name [1]=Author [2]=Section [3]=Priority [4]=Dependence [5]=SmallDescription (first occurrence wins)
.method private readInfo(Ljava/io/File;)[Ljava/lang/String;
    .locals 9
    const/4 v0, 0x6
    new-array v0, v0, [Ljava/lang/String;
    invoke-direct {p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->decodeFile(Ljava/io/File;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :ret
    const/4 v6, 0x6
    new-array v6, v6, [Ljava/lang/String;
    const/4 v2, 0x0
    const-string v3, "Name="
    aput-object v3, v6, v2
    const/4 v2, 0x1
    const-string v3, "Author="
    aput-object v3, v6, v2
    const/4 v2, 0x2
    const-string v3, "Section="
    aput-object v3, v6, v2
    const/4 v2, 0x3
    const-string v3, "Priority="
    aput-object v3, v6, v2
    const/4 v2, 0x4
    const-string v3, "Dependence="
    aput-object v3, v6, v2
    const/4 v2, 0x5
    const-string v3, "SmallDescription="
    aput-object v3, v6, v2
    const-string v2, "\\r?\\n"
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v7, v1
    const/4 v8, 0x0
    :line_loop
    if-ge v8, v7, :ret
    aget-object v2, v1, v8
    add-int/lit8 v8, v8, 0x1
    const/4 v3, 0x0
    :key_loop
    const/4 v5, 0x6
    if-ge v3, v5, :line_loop
    aget-object v4, v6, v3
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :next_key
    aget-object v5, v0, v3
    if-nez v5, :next_key
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v5
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
    aput-object v5, v0, v3
    :next_key
    add-int/lit8 v3, v3, 0x1
    goto :key_loop
    :ret
    return-object v0
.end method

.method private applyTab(Landroid/view/View;Landroid/view/View;Z)V
    .locals 2
    if-eqz p3, :off
    const/4 v0, 0x0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V
    const v1, 0xff3f6b8f
    invoke-static {p2, p3}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->tab(Landroid/view/View;Z)V
    return-void
    :off
    const/16 v0, 0x8
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V
    const v1, 0xff4b5563
    invoke-static {p2, p3}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->tab(Landroid/view/View;Z)V
    return-void
.end method

.method public selectTab(I)V
    .locals 9
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->modsLayout:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->updatesLayout:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->tabCatalog:Landroid/widget/Button;
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->tabInstalled:Landroid/widget/Button;
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->tabUpdates:Landroid/widget/Button;
    if-eqz v0, :done
    if-eqz v1, :done
    if-eqz v2, :done
    if-eqz v3, :done
    if-eqz v4, :done
    if-eqz v5, :done
    const/4 v6, 0x0
    if-ne p1, v6, :c_off
    const/4 v7, 0x1
    goto :c_go
    :c_off
    const/4 v7, 0x0
    :c_go
    invoke-direct {p0, v0, v3, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->applyTab(Landroid/view/View;Landroid/view/View;Z)V
    const/4 v6, 0x1
    if-ne p1, v6, :i_off
    const/4 v7, 0x1
    goto :i_go
    :i_off
    const/4 v7, 0x0
    :i_go
    invoke-direct {p0, v1, v4, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->applyTab(Landroid/view/View;Landroid/view/View;Z)V
    const/4 v6, 0x2
    if-ne p1, v6, :u_off
    const/4 v7, 0x1
    goto :u_go
    :u_off
    const/4 v7, 0x0
    :u_go
    invoke-direct {p0, v2, v5, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->applyTab(Landroid/view/View;Landroid/view/View;Z)V
    :done
    return-void
.end method

# Collapsible section header + its container (tree level 1)
.method private addSection(Landroid/widget/LinearLayout;Ljava/lang/String;ILandroid/widget/LinearLayout;)V
    .locals 8
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "  ("
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v2, ")"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "▶  "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v2, 0x41880000
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V
    const v2, 0xffffffff
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/16 v2, 0xc
    invoke-direct {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v2
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v4, 0xff3a4a60
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v4, 0x8
    invoke-direct {p0, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v3, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;
    invoke-direct {v3, p4, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;-><init>(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v6, 0x6
    invoke-direct {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v6
    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v6, 0x10
    invoke-direct {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v6
    const/4 v7, 0x0
    invoke-virtual {v3, v6, v7, v7, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, p4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

# Mod panel (tree level 2): title + author/priority; tap expands path, dependencies, description
.method public updateInstalledSelection(Ljava/lang/String;Z)V
    .locals 4
    invoke-static {p1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->selectedInstalled:Ljava/util/LinkedHashSet;
    if-eqz v1, :done
    if-eqz p2, :remove
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto :update
    :remove
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    :update
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->statusView:Landroid/widget/TextView;
    if-eqz v2, :done
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v0, "Выбрано модов: "
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I
    move-result v0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method

.method private addModPanel(Landroid/widget/LinearLayout;Ljava/io/File;Ljava/io/File;[Ljava/lang/String;)V
    .locals 14
    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->newCard()Landroid/widget/LinearLayout;
    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x8
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Mods\\"
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-object/from16 v9, p2
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "\\"
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-object/from16 v9, p3
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10

    new-instance v11, Landroid/widget/CheckBox;
    invoke-direct {v11, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V
    const-string v12, "Выбрать мод"
    invoke-virtual {v11, v12}, Landroid/widget/CompoundButton;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    move-object/from16 v9, p2
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v13
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v13, "\\"
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-object/from16 v9, p3
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v13
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    new-instance v13, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SelectionChanged;
    invoke-direct {v13, p0, v12}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SelectionChanged;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)V
    invoke-virtual {v11, v13}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/4 v2, 0x0
    move-object/from16 v9, p4
    aget-object v3, v9, v2
    invoke-direct {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hasText(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :have_name
    move-object/from16 v9, p3
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v3
    :have_name
    const v4, 0xffffffff
    const/high16 v5, 0x41800000
    invoke-direct {p0, v0, v3, v5, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V

    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Автор: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v2, 0x1
    move-object/from16 v9, p4
    aget-object v7, v9, v2
    invoke-direct {p0, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->orDash(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "   •   Приоритет: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v2, 0x3
    move-object/from16 v9, p4
    aget-object v7, v9, v2
    invoke-direct {p0, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->orDash(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const v7, 0xff80cbc4
    const/high16 v8, 0x41500000
    invoke-direct {p0, v0, v6, v8, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V

    const v7, 0xff8a9bb0
    const/high16 v8, 0x41400000
    invoke-direct {p0, v1, v10, v8, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V

    const/4 v2, 0x4
    move-object/from16 v9, p4
    aget-object v6, v9, v2
    invoke-direct {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hasText(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :no_dep
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Зависит от: "
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const v7, 0xffffcc80
    const/high16 v8, 0x41400000
    invoke-direct {p0, v1, v6, v8, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :no_dep

    const/4 v2, 0x5
    move-object/from16 v9, p4
    aget-object v6, v9, v2
    invoke-direct {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hasText(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :no_small
    const v7, 0xffc7d2df
    const/high16 v8, 0x41600000
    invoke-direct {p0, v1, v6, v8, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :no_small

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;
    const/4 v3, 0x0
    invoke-direct {v2, v1, v3, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;-><init>(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-direct {p0, p1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->attachCard(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-void
.end method

# Tree: <filesDir>/game/Mods/<Section>/<Mod>/ModuleInfo.txt  ->  section header (collapsed) -> mod panels
.method private loadInstalledMods()V
    .locals 14
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->modsLayout:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v2
    new-instance v1, Ljava/io/File;
    const-string v3, "game"
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v2, Ljava/io/File;
    const-string v3, "Mods"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v2
    const/4 v1, 0x0
    if-eqz v2, :empty
    invoke-static {v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V
    array-length v3, v2
    const/4 v4, 0x0
    :sec_loop
    if-ge v4, v3, :after
    aget-object v5, v2, v4
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z
    move-result v6
    if-eqz v6, :sec_loop
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v6
    if-eqz v6, :sec_loop
    invoke-static {v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V
    array-length v7, v6
    const/4 v8, 0x0
    const/4 v13, 0x0
    new-instance v12, Landroid/widget/LinearLayout;
    invoke-direct {v12, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v11, 0x1
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v11, 0x8
    invoke-virtual {v12, v11}, Landroid/view/View;->setVisibility(I)V
    :mod_loop
    if-ge v8, v7, :sec_done
    aget-object v9, v6, v8
    add-int/lit8 v8, v8, 0x1
    new-instance v10, Ljava/io/File;
    const-string v11, "ModuleInfo.txt"
    invoke-direct {v10, v9, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z
    move-result v11
    if-eqz v11, :mod_loop
    invoke-direct {p0, v10}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->readInfo(Ljava/io/File;)[Ljava/lang/String;
    move-result-object v10
    invoke-direct {p0, v12, v5, v9, v10}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addModPanel(Landroid/widget/LinearLayout;Ljava/io/File;Ljava/io/File;[Ljava/lang/String;)V
    add-int/lit8 v13, v13, 0x1
    add-int/lit8 v1, v1, 0x1
    goto :mod_loop
    :sec_done
    if-eqz v13, :sec_loop
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v11
    invoke-direct {p0, v0, v11, v13, v12}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addSection(Landroid/widget/LinearLayout;Ljava/lang/String;ILandroid/widget/LinearLayout;)V
    goto :sec_loop
    :after
    iget-object v11, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->tabInstalled:Landroid/widget/Button;
    if-eqz v11, :chk_empty
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    const-string v13, "УСТАНОВЛЕННЫЕ ("
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v13, ")"
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :chk_empty
    if-nez v1, :done
    :empty
    const-string v3, "Модов пока нет. Положите мод в Mods\\<Раздел>\\<Мод> через файловый менеджер."
    const/high16 v2, 0x41600000
    const v1, 0xff8a9bb0
    invoke-direct {p0, v0, v3, v2, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :done
    return-void
.end method

.method public openGroup(Ljava/lang/String;)V
    .locals 8
    const-string v0, "\\|"
    const/4 v1, -0x1
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0x2
    if-lt v1, v2, :invalid
    const/4 v1, 0x1
    aget-object v2, v0, v1
    const/4 v3, 0x0
    const-string v4, "https://raw.githubusercontent.com/space-rangers-universe/universe/main/"
    const-string v5, "/manifest.txt"
    const-string v6, "base"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :internal
    const-string v6, "sol"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :internal
    const-string v6, "kot"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :internal
    const-string v6, "zel"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :internal
    const-string v6, "den"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :internal
    const-string v6, "fairan"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :internal
    const-string v6, "other"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :mercs
    :internal
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    goto :start
    :mercs
    const-string v6, "mercs"
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :unsupported
    array-length v6, v0
    const/16 v7, 0xa
    if-lt v6, v7, :mercs_fallback
    const/16 v6, 0x9
    aget-object v6, v0, v6
    if-eqz v6, :mercs_fallback
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v7
    if-lez v7, :mercs_fallback
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "/manifest.txt"
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    goto :start
    :mercs_fallback
    const-string v3, "https://raw.githubusercontent.com/Whisky20/universe-mercs/main/manifest.txt"
    :start
    iput-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->lastManifestUrl:Ljava/lang/String;
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showManifestLoading(Ljava/lang/String;)V
    new-instance v6, Ljava/lang/Thread;
    new-instance v7, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;
    invoke-direct {v7, p0, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-direct {v6, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V
    return-void
    :unsupported
    array-length v6, v0
    const/16 v7, 0xa
    if-lt v6, v7, :no_ext
    const/16 v6, 0x9
    aget-object v6, v0, v6
    if-eqz v6, :no_ext
    const-string v7, "https://github.com/"
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :no_ext
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showManifestLoading(Ljava/lang/String;)V
    new-instance v3, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;
    invoke-direct {v3, p0, v2, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    new-instance v4, Ljava/lang/Thread;
    invoke-direct {v4, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V
    return-void
    :no_ext
    const-string v0, "Источник этой группы не подключён."
    invoke-virtual {p0, v2, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showManifestError(Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :invalid
    const-string v0, "Некорректная запись группы каталога."
    const-string v1, "Ошибка"
    invoke-virtual {p0, v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showManifestError(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public showCatalogPath(Ljava/lang/String;)V
    .locals 7
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->catalogTreeLayout:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    if-eqz p1, :tree
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v2
    if-lez v2, :tree
    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "← Назад"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const-string v2, "/"
    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v3
    if-gez v3, :parent_path
    const-string v4, ""
    goto :parent_ready
    :parent_path
    const/4 v4, 0x0
    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    :parent_ready
    invoke-virtual {v1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseFolderClick;
    invoke-direct {v2, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseFolderClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->catalogTitle:Ljava/lang/String;
    if-eqz v2, :tree
    const-string v3, " / "
    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const/high16 v3, 0x41800000
    const v4, 0xffffffff
    invoke-direct {p0, v0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :tree
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->catalogRefs:Ljava/util/ArrayList;
    if-eqz v2, :done
    invoke-static {p0, v0, v2, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->renderTree(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Ljava/lang/String;)V
    :done
    return-void
.end method

.method public showManifestLoading(Ljava/lang/String;)V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    const-string v1, "‹  Назад к каталогу"
    const/4 v2, 0x0
    const v3, 0xffffffff
    const/high16 v2, 0x41800000
    invoke-direct {p0, v0, v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "← Назад"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;
    invoke-direct {v2, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Загрузка группы: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "\nПолучение манифеста..."
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/high16 v2, 0x41800000
    invoke-direct {p0, v0, v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :done
    return-void
.end method

.method public showManifestResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 13
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "← Назад к каталогу"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;
    invoke-direct {v2, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "Манифест: "
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const/high16 v2, 0x41900000
    const v3, 0xffffffff
    invoke-direct {p0, v0, v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    const-string v1, "\\r?\\n"
    invoke-virtual {p2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    const-string v7, ""
    const/4 v8, 0x0
    array-length v9, v1
    :parse_loop
    if-ge v8, v9, :parse_done
    aget-object v10, v1, v8
    const-string v11, "P|"
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :parse_f
    add-int/lit8 v3, v3, 0x1
    goto :parse_next
    :parse_f
    const-string v11, "F|"
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :parse_d
    add-int/lit8 v4, v4, 0x1
    const-string v11, "\\|"
    const/4 v12, -0x1
    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v11
    array-length v12, v11
    const/4 v10, 0x2
    if-lt v12, v10, :parse_next
    const/4 v12, 0x1
    aget-object v12, v11, v12
    const-string v10, "\\"
    const-string v6, "/"
    invoke-virtual {v12, v10, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v12
    const-string v10, "/"
    invoke-virtual {v12, v10}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v10
    if-lez v10, :parse_next
    invoke-virtual {v12, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v6
    const-string v11, "/ModuleInfo.txt"
    invoke-virtual {v6, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :parse_next
    const/4 v6, 0x0
    invoke-virtual {v12, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v12
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :parse_next
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :parse_next
    :parse_d
    const-string v11, "D|"
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :parse_v
    add-int/lit8 v5, v5, 0x1
    goto :parse_next
    :parse_v
    const-string v11, "V|"
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :parse_next
    const-string v11, "\\|"
    const/4 v12, -0x1
    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v11
    array-length v12, v11
    const/4 v10, 0x3
    if-lt v12, v10, :parse_next
    const/4 v12, 0x1
    aget-object v12, v11, v12
    const/4 v10, 0x2
    aget-object v10, v11, v10
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Версия: "
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v12, " • "
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    :parse_next
    add-int/lit8 v8, v8, 0x1
    goto :parse_loop
    :parse_done
    const/high16 v8, 0x41600000
    const v9, 0xffc7d2df
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v10
    if-lez v10, :stats
    invoke-direct {p0, v0, v7, v8, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :stats
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, "Пакетов: "
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v10, "   Файлов: "
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v10, "   Каталогов: "
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-direct {p0, v0, v7, v8, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, "Модули в группе: "
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v10
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-direct {p0, v0, v7, v8, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    iget-object v10, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->lastManifestUrl:Ljava/lang/String;
    if-eqz v10, :plain
    invoke-static {p0, v0, p1, v10, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->groupPage(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :plain
    const/4 v8, 0x0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v9
    :module_loop
    if-ge v8, v9, :done
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    const/high16 v11, 0x41400000
    const v12, 0xffc7d2df
    invoke-direct {p0, v0, v10, v11, v12}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    add-int/lit8 v8, v8, 0x1
    goto :module_loop
    :done
    return-void
.end method

.method public showManifestError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showManifestLoading(Ljava/lang/String;)V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    const/high16 v1, 0x41600000
    const v2, 0xffff8a80
    invoke-direct {p0, v0, p2, v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    :done
    return-void
.end method

.method public returnToCatalog()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->cachedIndex:Ljava/lang/String;
    if-eqz v0, :refresh
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showIndexResult(Ljava/lang/String;)V
    return-void
    :refresh
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->refreshIndex()V
    return-void
.end method

.method public setStatusText(Ljava/lang/String;)V
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->statusView:Landroid/widget/TextView;
    if-eqz v0, :done
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method

.method public postStatus(Ljava/lang/String;)V
    .locals 3
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-direct {v0, p0, v1, p1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/String;Ljava/util/ArrayList;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getCachedIndex()Ljava/lang/String;
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->cachedIndex:Ljava/lang/String;
    return-object v0
.end method

.method public getContentLayout()Landroid/widget/LinearLayout;
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->contentLayout:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method public getUpdatesBox()Landroid/widget/LinearLayout;
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->updatesBox:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method public uiLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    .locals 0
    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    return-void
.end method

.method public reloadInstalled()V
    .locals 0
    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->loadInstalledMods()V
    return-void
.end method

# Checks the game's active internal Mods directory, never the SAF-selected tree.
.method public updateImportStatus()V
    .locals 2
    # Launch a background file check; do not show any dialog here.
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusTask;
    invoke-direct {v1, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method public applyImportStatus(Z)V
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->importStatus:Landroid/widget/TextView;
    if-eqz v0, :done
    invoke-static {v0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseStyle;->importState(Landroid/widget/TextView;Z)V
    :done
    return-void
.end method

.method public importModCfgClick()V
    .locals 4
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v0
    new-instance v1, Ljava/io/File;
    const-string v2, "game"
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v0, Ljava/io/File;
    const-string v2, "Mods"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/io/File;
    const-string v2, "ModCFG.txt"
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z
    move-result v0
    if-eqz v0, :pick
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "ModCFG.txt уже существует"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const-string v1, "Файл найден в папке Mods, хотите загрузить новый или оставить имеющийся?"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const-string v1, "Да"
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseImportConfirmClick;
    invoke-direct {v2, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseImportConfirmClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v1, "Нет"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
    :pick
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->pickModCfg()V
    return-void
.end method

.method public pickModCfg()V
    .locals 3
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "*/*"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x5543
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
    const/16 v0, 0x5543
    if-ne p1, v0, :end
    const/4 v0, -0x1
    if-ne p2, v0, :end
    if-eqz p3, :end
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :end
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v1
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readStream(Ljava/io/InputStream;)[B
    move-result-object v2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->decode([B)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfg;->parse(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v2
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v3
    if-eqz v3, :go
    const-string v3, "В файле нет строки CurrentMod= или она пуста"
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    return-void
    :go
    # Validation succeeded. Copy the original selected document asynchronously;
    # only the completion callback may publish the parsed config to UniverseState.
    const-string v3, "Проверка пройдена. Копирование ModCFG в игровую папку..."
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    new-instance v3, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;
    invoke-direct {v3, p0, v0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/net/Uri;Ljava/util/ArrayList;)V
    new-instance v4, Ljava/lang/Thread;
    invoke-direct {v4, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V
    :end
    return-void
    :catch
    move-exception v1
    const-string v2, "Не удалось прочитать выбранный файл"
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    return-void
.end method

# ---------- system ProgressBar in the header ----------
.method public setProgressUi(II)V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->progressBar:Landroid/widget/ProgressBar;
    if-eqz v0, :done
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    if-gtz p1, :determinate
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V
    return-void
    :determinate
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V
    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setMax(I)V
    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V
    :done
    return-void
.end method

.method public hideProgressUi()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->progressBar:Landroid/widget/ProgressBar;
    if-eqz v0, :done
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :done
    return-void
.end method

# thread-safe: max = 0 means indeterminate
.method public postProgress(II)V
    .locals 3
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;
    const/4 v1, 0x4
    invoke-direct {v0, p0, v1, p1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;III)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public postHideProgress()V
    .locals 4
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;
    const/4 v1, 0x5
    const/4 v2, 0x0
    invoke-direct {v0, p0, v1, v2, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;III)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

# ---------- Internal ModCFG audit dialog: scrollable report and fixed controls ----------
.method public startSafCheck()V
    .locals 12
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safRunning:Z
    if-eqz v0, :go
    return-void
    :go
    const/4 v0, 0x1
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safRunning:Z
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x14
    invoke-direct {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    new-instance v3, Landroid/widget/ProgressBar;
    invoke-direct {v3, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V
    iput-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safSpin:Landroid/widget/ProgressBar;
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/TextView;
    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v5, "Чтение внутреннего ModCFG и проверка установок..."
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iput-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safText:Landroid/widget/TextView;
    new-instance v6, Landroid/widget/ScrollView;
    invoke-direct {v6, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const/4 v7, 0x1
    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V
    const/16 v8, 0x190
    invoke-direct {p0, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->dp(I)I
    move-result v8
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, -0x1
    const/4 v11, -0x2
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v6, v4, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v9, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v5, Landroid/widget/Button;
    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "ОТМЕНА"
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v6, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCancelClick;
    invoke-direct {v6, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCancelClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    iput-object v5, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safCancel:Landroid/widget/Button;
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v5, Landroid/widget/Button;
    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "ЗАКРЫТЬ"
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v6, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCloseClick;
    invoke-direct {v6, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCloseClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/16 v6, 0x8
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V
    iput-object v5, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safClose:Landroid/widget/Button;
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v6, Landroid/app/AlertDialog$Builder;
    invoke-direct {v6, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v7, "Проверка ModCFG"
    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v6, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    const/4 v7, 0x1
    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v6
    iput-object v6, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safDialog:Landroid/app/AlertDialog;
    invoke-virtual {v6}, Landroid/app/Dialog;->show()V
    new-instance v7, Ljava/lang/Thread;
    new-instance v8, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckTask;
    invoke-direct {v8, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-direct {v7, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method public applySafProgress(Ljava/lang/String;)V
    .locals 2
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safRunning:Z
    if-eqz v0, :done
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safText:Landroid/widget/TextView;
    if-eqz v1, :done
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method

.method public finishSafCheck(Ljava/lang/String;)V
    .locals 3
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safRunning:Z
    if-nez v0, :go
    return-void
    :go
    const/4 v0, 0x0
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safRunning:Z
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safText:Landroid/widget/TextView;
    if-eqz v0, :skip_text
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :has_text
    const-string p1, "Не удалось проверить папку модов"
    :has_text
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    # grouped view of the report; on any failure the plain text stays
    :try_view
    invoke-static {p0, v0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->render(Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;)V
    :try_view_end
    .catch Ljava/lang/Throwable; {:try_view .. :try_view_end} :view_failed
    goto :skip_text
    :view_failed
    move-exception v1
    :skip_text
    const/16 v1, 0x8
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safSpin:Landroid/widget/ProgressBar;
    if-eqz v0, :no_spin
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :no_spin
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safCancel:Landroid/widget/Button;
    if-eqz v0, :no_cancel
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :no_cancel
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safClose:Landroid/widget/Button;
    if-eqz v0, :no_close
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    :no_close
    return-void
.end method

.method public cancelSafCheck()V
    .locals 1
    const/4 v0, 0x0
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safRunning:Z
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->closeSafDialog()V
    return-void
.end method

.method public closeSafDialog()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safDialog:Landroid/app/AlertDialog;
    if-eqz v0, :after
    :try_start
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    :after
    const/4 v1, 0x0
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safDialog:Landroid/app/AlertDialog;
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safText:Landroid/widget/TextView;
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safSpin:Landroid/widget/ProgressBar;
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safCancel:Landroid/widget/Button;
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safClose:Landroid/widget/Button;
    const/4 v1, 0x0
    iput-boolean v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->safRunning:Z
    return-void
    :catch
    move-exception v0
    goto :after
.end method
