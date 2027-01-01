.class public final Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;
.super Ljava/lang/Object;
.source "SRHDVirtualKeys.java"

# interfaces
.implements Landroid/view/View$OnClickListener;

.field private final keyCode:I
.field private final button:Landroid/widget/Button;

.method public constructor <init>(ILandroid/widget/Button;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;->keyCode:I
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;->button:Landroid/widget/Button;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;->keyCode:I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    sget-object v2, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys;->held:Ljava/util/HashSet;
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :press
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;->button:Landroid/widget/Button;
    const/high16 v2, 0x3f800000
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setAlpha(F)V
    return-void
    :press
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/SRHDVirtualKeys$ToggleClick;->button:Landroid/widget/Button;
    const/high16 v2, 0x3f000000
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setAlpha(F)V
    return-void
.end method
