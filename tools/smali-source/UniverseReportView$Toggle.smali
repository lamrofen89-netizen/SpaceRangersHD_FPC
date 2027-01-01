.class public final Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final header:Landroid/widget/TextView;
.field private final body:Landroid/view/View;
.field private final caption:Ljava/lang/String;

.method public constructor <init>(Landroid/widget/TextView;Landroid/view/View;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->header:Landroid/widget/TextView;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->body:Landroid/view/View;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->caption:Ljava/lang/String;
    return-void
.end method

.method public set(Z)V
    .locals 4
    const/16 v0, 0x8
    const-string v1, "▸  "
    if-eqz p1, :apply
    const/4 v0, 0x0
    const-string v1, "▾  "
    :apply
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->body:Landroid/view/View;
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->caption:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->header:Landroid/widget/TextView;
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->body:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I
    move-result v0
    const/4 v1, 0x0
    if-eqz v0, :apply
    const/4 v1, 0x1
    :apply
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->set(Z)V
    return-void
.end method
