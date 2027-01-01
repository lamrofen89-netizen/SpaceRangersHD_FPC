.class public final Lio/github/pakompom/spacerangershd/tools/UniverseUi;
.super Ljava/lang/Object;

# checkbox list + action buttons appended to target; refs are UniverseModRef
.method public static renderList(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Ljava/lang/String;Z)V
    .locals 11
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :end
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniversePage;
    invoke-direct {v0}, Lio/github/pakompom/spacerangershd/tools/UniversePage;-><init>()V

    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseClick;
    const/4 v3, 0x2
    invoke-direct {v2, p0, v3, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/Object;)V
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "ВЫБРАТЬ ВСЕ / СНЯТЬ ВЫБОР"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseClick;
    const/4 v3, 0x3
    invoke-direct {v2, p0, v3, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/Object;)V
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :end
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    add-int/lit8 v3, v3, 0x1

    # Card container
    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v6, 0x1
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v6, 0xe
    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v7, 0xff303e50
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v7, 0x41200000
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v7, 0x1
    const v8, 0xff53677f
    invoke-virtual {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    # Selection checkbox remains the installer's source of truth
    new-instance v6, Landroid/widget/CheckBox;
    invoke-direct {v6, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V
    const-string v7, "Выбрать мод"
    invoke-virtual {v6, v7}, Landroid/widget/CompoundButton;->setText(Ljava/lang/CharSequence;)V
    const v7, 0xffffffff
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v6, p4}, Landroid/widget/CompoundButton;->setChecked(Z)V
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Derive the visible module name from the final path segment
    iget-object v7, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    const-string v8, "/"
    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v8
    if-ltz v8, :name_ready
    add-int/lit8 v8, v8, 0x1
    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v7
    :name_ready
    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v9, 0x41a00000
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V
    const v9, 0xffffffff
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Installed state / catalog note
    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iget-object v9, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->note:Ljava/lang/String;
    const-string v10, "Состояние: "
    invoke-virtual {v10, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v9, 0x41500000
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V
    const v9, 0xff80cbc4
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Repository path
    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iget-object v9, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    const-string v10, "Путь: "
    invoke-virtual {v10, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v9, 0x41400000
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V
    const v9, 0xff9eafc2
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Expandable ModuleInfo panel (collapsed by default)
    new-instance v8, Landroid/widget/LinearLayout;
    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v9, 0x1
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v9, 0x8
    invoke-virtual {v8, v9}, Landroid/view/View;->setVisibility(I)V
    const/16 v9, 0x8
    invoke-virtual {v8, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V
    new-instance v9, Landroid/widget/TextView;
    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v10, "Нажмите, чтобы загрузить описание мода."
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v10, 0x41500000
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V
    const v10, 0xffc7d2df
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Resolve ModuleInfo URL from the manifest entry; release-only cards have no manifest.
    const/4 v10, 0x0
    iget-object v7, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    if-eqz v7, :url_ready
    iget-object v10, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->key:Ljava/lang/String;
    if-eqz v10, :url_ready
    iget-object v7, v7, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v7, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    if-eqz v10, :url_ready
    iget-object v7, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    iget-object v7, v7, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->base:Ljava/lang/String;
    if-eqz v7, :url_ready
    const-string v7, "files/mods/"
    invoke-virtual {v7, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    iget-object v7, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    iget-object v7, v7, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->base:Ljava/lang/String;
    invoke-virtual {v7, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    const-string v7, "/ModuleInfo.txt"
    invoke-virtual {v10, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    :url_ready
    invoke-static {v5, v8, v9, v10, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->attach(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;Lio/github/pakompom/spacerangershd/tools/UniverseModRef;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v9, -0x1
    const/4 v10, -0x2
    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v9, 0x6
    invoke-virtual {v8, v9, v9, v9, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, v0, Lio/github/pakompom/spacerangershd/tools/UniversePage;->refs:Ljava/util/ArrayList;
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v7, v0, Lio/github/pakompom/spacerangershd/tools/UniversePage;->boxes:Ljava/util/ArrayList;
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :end
    return-void
.end method

.method public static install(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniversePage;)V
    .locals 8
    if-eqz p0, :install_end
    if-eqz p1, :install_invalid
    iget-object v1, p1, Lio/github/pakompom/spacerangershd/tools/UniversePage;->boxes:Ljava/util/ArrayList;
    iget-object v2, p1, Lio/github/pakompom/spacerangershd/tools/UniversePage;->refs:Ljava/util/ArrayList;
    if-eqz v1, :install_invalid
    if-eqz v2, :install_invalid
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ne v3, v4, :install_invalid
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    const/4 v4, 0x0
    :install_loop
    if-ge v4, v3, :install_go
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    instance-of v6, v5, Landroid/widget/CheckBox;
    if-eqz v6, :install_invalid
    check-cast v5, Landroid/widget/CheckBox;
    invoke-virtual {v5}, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v6
    if-eqz v6, :install_next
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    if-eqz v6, :install_invalid
    instance-of v7, v6, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    if-eqz v7, :install_invalid
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :install_next
    add-int/lit8 v4, v4, 0x1
    goto :install_loop
    :install_go
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-eqz v1, :install_start
    const-string v1, "Ничего не выбрано"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    return-void
    :install_start
    const-string v1, "Подготовка установки..."
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    new-instance v1, Ljava/lang/Thread;
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;
    invoke-direct {v2, p0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)V
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    return-void
    :install_invalid
    const-string v1, "Ошибка каталога: список модов повреждён. Обновите страницу."
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    :install_end
    return-void
.end method

# if any box is unchecked -> check all, otherwise uncheck all
.method public static toggle(Lio/github/pakompom/spacerangershd/tools/UniversePage;)V
    .locals 6
    if-eqz p0, :toggle_end
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniversePage;->boxes:Ljava/util/ArrayList;
    if-eqz v0, :toggle_end
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/UniversePage;->refs:Ljava/util/ArrayList;
    if-eqz v5, :toggle_end
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I
    move-result v5
    if-ne v1, v5, :toggle_end
    const/4 v2, 0x0
    const/4 v3, 0x0
    :toggle_find
    if-ge v2, v1, :toggle_apply
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/CheckBox;
    if-eqz v5, :toggle_end
    check-cast v4, Landroid/widget/CheckBox;
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v5
    if-nez v5, :toggle_find
    const/4 v3, 0x1
    :toggle_apply
    const/4 v2, 0x0
    :toggle_set
    if-ge v2, v1, :toggle_end
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/CheckBox;
    if-eqz v5, :toggle_end
    check-cast v4, Landroid/widget/CheckBox;
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v4, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V
    goto :toggle_set
    :toggle_end
    return-void
.end method

# group page: every module of the group with an install checkbox
.method public static groupPage(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11
    if-eqz p3, :end
    const-string v0, "manifest.txt"
    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :end
    invoke-virtual {p3}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0xc
    if-le v0, v1, :end
    sub-int/2addr v0, v1
    const/4 v1, 0x0
    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static {p2, v0, p4}, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    move-result-object v1
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->localKeySet(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashSet;
    move-result-object v2
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    iget-object v4, v1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v4
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v4
    :loop
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :render
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    iget-object v6, v1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual {v2, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v7
    const-string v8, "не установлен"
    if-eqz v7, :mk
    const-string v8, "установлен"
    :mk
    new-instance v9, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v9, v1, v5, v6, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :render
    iput-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->catalogRefs:Ljava/util/ArrayList;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->catalogTitle:Ljava/lang/String;
    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iput-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->catalogTreeLayout:Landroid/widget/LinearLayout;
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v4, ""
    invoke-virtual {p0, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showCatalogPath(Ljava/lang/String;)V
    :end
    return-void
.end method

.method public static renderTree(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Ljava/lang/String;)V
    .locals 12
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    const-string v2, ""
    if-eqz p3, :prefix_ready
    invoke-virtual {p3}, Ljava/lang/String;->length()I
    move-result v3
    if-lez v3, :prefix_ready
    const-string v2, "/"
    invoke-virtual {p3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    :prefix_ready
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I
    move-result v4
    const/4 v3, 0x0
    :scan_loop
    if-ge v3, v4, :scan_done
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    iget-object v6, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    if-eqz v6, :scan_next
    if-eqz p3, :root_remainder
    invoke-virtual {p3}, Ljava/lang/String;->length()I
    move-result v7
    if-lez v7, :root_remainder
    invoke-virtual {v6, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :scan_next
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v7
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v6
    goto :remainder_ready
    :root_remainder
    :remainder_ready
    const-string v7, "/"
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v8
    if-lez v8, :is_module
    const/4 v7, 0x0
    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :scan_next
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :scan_next
    :is_module
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :scan_next
    add-int/lit8 v3, v3, 0x1
    goto :scan_loop
    :scan_done
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v4
    const/4 v3, 0x0
    :folder_loop
    if-ge v3, v4, :folders_done
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    new-instance v6, Landroid/widget/Button;
    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v7, "▸  "
    invoke-virtual {v7, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    if-eqz p3, :root_child_path
    invoke-virtual {p3}, Ljava/lang/String;->length()I
    move-result v7
    if-lez v7, :root_child_path
    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    goto :child_path_ready
    :root_child_path
    move-object v7, v5
    :child_path_ready
    invoke-virtual {v6, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v8, Lio/github/pakompom/spacerangershd/tools/UniverseFolderClick;
    invoke-direct {v8, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseFolderClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v6, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    add-int/lit8 v3, v3, 0x1
    goto :folder_loop
    :folders_done
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v3
    if-nez v3, :empty_level
    const-string v3, "УСТАНОВИТЬ ВЫБРАННЫЕ"
    const/4 v4, 0x0
    invoke-static {p0, p1, v1, v3, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->renderList(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Ljava/lang/String;Z)V
    return-void
    :empty_level
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v3
    if-eqz v3, :done
    new-instance v3, Landroid/widget/TextView;
    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v4, "В этой папке нет модов."
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :done
    return-void
.end method

# ModCFG import report inside the catalog tab (with a Back button)
.method public static showImport(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 6
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->getContentLayout()Landroid/widget/LinearLayout;
    move-result-object v0
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "← НАЗАД К КАТАЛОГУ"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;
    invoke-direct {v2, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "Импорт ModCFG.txt"
    const v2, 0xffffffff
    const/high16 v3, 0x41800000
    invoke-virtual {p0, v0, v1, v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->uiLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    const v2, 0xffc7d2df
    const/high16 v3, 0x41600000
    invoke-virtual {p0, v0, p1, v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->uiLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    const-string v1, "СКАЧАТЬ ВЫБРАННЫЕ"
    const/4 v2, 0x1
    invoke-static {p0, v0, p2, v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->renderList(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Ljava/lang/String;Z)V
    const-string v1, "ModCFG разобран. Подробности на вкладке КАТАЛОГ"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    const/4 v1, 0x0
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->selectTab(I)V
    :end
    return-void
.end method

.method public static showUpdates(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 6
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->getUpdatesBox()Landroid/widget/LinearLayout;
    move-result-object v0
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    const v2, 0xffc7d2df
    const/high16 v3, 0x41600000
    invoke-virtual {p0, v0, p1, v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->uiLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    const-string v1, "ОБНОВИТЬ ВЫБРАННЫЕ"
    const/4 v2, 0x1
    invoke-static {p0, v0, p2, v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->renderList(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Ljava/lang/String;Z)V
    const-string v1, "Проверка завершена"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    :end
    return-void
.end method

# group page for GitHub release archives: text = "header\ninfo"
.method public static showRelease(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 9
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->getContentLayout()Landroid/widget/LinearLayout;
    move-result-object v0
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    new-instance v1, Landroid/widget/Button;
    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v2, "← НАЗАД К КАТАЛОГУ"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;
    invoke-direct {v2, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$BackClick;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/16 v1, 0xa
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I
    move-result v1
    if-gez v1, :split
    move-object v2, p1
    const-string v3, ""
    goto :show
    :split
    const/4 v2, 0x0
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    add-int/lit8 v1, v1, 0x1
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    :show
    const v4, 0xffffffff
    const/high16 v5, 0x41800000
    invoke-virtual {p0, v0, v2, v5, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->uiLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    const v4, 0xffc7d2df
    const/high16 v5, 0x41600000
    invoke-virtual {p0, v0, v3, v5, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->uiLine(Landroid/widget/LinearLayout;Ljava/lang/String;FI)V
    const-string v1, "УСТАНОВИТЬ ВЫБРАННЫЕ"
    const/4 v2, 0x0
    invoke-static {p0, v0, p2, v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->renderList(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Ljava/lang/String;Z)V
    const-string v1, "Выберите архивы для установки"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    :end
    return-void
.end method
