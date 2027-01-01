.class public final Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys;
.super Ljava/lang/Object;
.source "SRHDVirtualKeys.java"

.field public static final held:Ljava/util/HashSet;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    sput-object v0, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys;->held:Ljava/util/HashSet;
    return-void
.end method

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static install(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 4
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "Ctrl"
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;
    const/16 v3, 0x71
    invoke-direct {v2, v3, v1}, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;-><init>(ILandroid/widget/Button;)V
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "Alt"
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;
    const/16 v3, 0x39
    invoke-direct {v2, v3, v1}, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;-><init>(ILandroid/widget/Button;)V
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "Del"
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$DelTouch;
    invoke-direct {v2}, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$DelTouch;-><init>()V
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method public static releaseAll()V
    .locals 3
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys;->held:Ljava/util/HashSet;
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    move-result v2
    invoke-static {v2}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V
    goto :loop
    :done
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V
    return-void
.end method
