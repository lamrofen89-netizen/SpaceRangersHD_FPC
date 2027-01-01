.class public final Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$DelTouch;
.super Ljava/lang/Object;
.source "SRHDVirtualKeys.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 0x0
    if-ne v0, v1, :release
    const/16 v0, 0x70
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    sget-object v2, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys;->held:Ljava/util/HashSet;
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V
    const/4 v0, 0x1
    return v0
    :release
    const/4 v1, 0x1
    if-eq v0, v1, :up
    const/4 v1, 0x3
    if-ne v0, v1, :consume
    :up
    const/16 v0, 0x70
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    sget-object v2, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys;->held:Ljava/util/HashSet;
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V
    :consume
    const/4 v0, 0x1
    return v0
.end method
