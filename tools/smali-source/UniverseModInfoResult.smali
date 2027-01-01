.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModInfoResult;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final text:Landroid/widget/TextView;
.field private final value:Ljava/lang/String;

.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoResult;->text:Landroid/widget/TextView;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoResult;->value:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoResult;->text:Landroid/widget/TextView;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoResult;->value:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
