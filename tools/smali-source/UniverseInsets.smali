.class public final Lio/github/pakompom/spacerangershd/tools/UniverseInsets;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

# Pads a view by whatever part of the system bars still overlaps it.
.field private final view:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseInsets;->view:Landroid/view/View;
    return-void
.end method

.method public run()V
    .locals 11
    iget-object v10, p0, Lio/github/pakompom/spacerangershd/tools/UniverseInsets;->view:Landroid/view/View;
    invoke-virtual {v10}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object v0
    if-eqz v0, :done
    const/4 v1, 0x2
    new-array v1, v1, [I
    invoke-virtual {v10, v1}, Landroid/view/View;->getLocationInWindow([I)V
    const/4 v2, 0x0
    aget v2, v1, v2
    const/4 v3, 0x1
    aget v3, v1, v3
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I
    move-result v4
    sub-int/2addr v4, v2
    const/4 v8, 0x0
    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I
    move-result v4
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I
    move-result v5
    sub-int/2addr v5, v3
    const/4 v8, 0x0
    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I
    move-result v5
    # distances from the right and bottom window edges
    invoke-virtual {v10}, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I
    move-result v6
    sub-int/2addr v6, v2
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I
    move-result v8
    sub-int/2addr v6, v8
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I
    move-result v7
    sub-int/2addr v7, v3
    invoke-virtual {v10}, Landroid/view/View;->getHeight()I
    move-result v8
    sub-int/2addr v7, v8
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I
    move-result v2
    sub-int/2addr v2, v6
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I
    move-result v3
    sub-int/2addr v3, v7
    const/4 v8, 0x0
    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-virtual {v10, v4, v5, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    :done
    return-void
.end method
