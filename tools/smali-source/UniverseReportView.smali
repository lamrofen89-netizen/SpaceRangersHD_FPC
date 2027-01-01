.class public final Lio/github/pakompom/spacerangershd/tools/UniverseReportView;
.super Ljava/lang/Object;

# Presentation only: turns the text report of UniverseDependencyAnalyzer into
# grouped, collapsible cards. The analysis itself and all files stay untouched.
# Group keys start with a severity digit: 0 error, 1 blocked, 2 active, 3 connectable.

.method private static dp(Landroid/content/Context;I)I
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    int-to-float v1, p1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V
    return-object v0
.end method

.method private static add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/ArrayList;
    if-nez v0, :have
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :have
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :done
    return-void
.end method

.method private static join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static plural(I)Ljava/lang/String;
    .locals 3
    rem-int/lit8 v0, p0, 0x64
    const/16 v1, 0xb
    if-lt v0, v1, :tail
    const/16 v1, 0xe
    if-gt v0, v1, :tail
    goto :many
    :tail
    rem-int/lit8 v0, p0, 0xa
    const/4 v1, 0x1
    if-ne v0, v1, :few
    const-string v2, " мод"
    return-object v2
    :few
    const/4 v1, 0x2
    if-lt v0, v1, :many
    const/4 v1, 0x4
    if-gt v0, v1, :many
    const-string v2, " мода"
    return-object v2
    :many
    const-string v2, " модов"
    return-object v2
.end method

.method private static describe(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    const/16 v0, 0x3a
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I
    move-result v0
    if-ltz v0, :raw
    const/4 v1, 0x0
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    add-int/lit8 v0, v0, 0x1
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    const-string v0, "MISSING"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :case_0
    const-string v3, "Не хватает "
    invoke-static {v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :case_0
    const-string v0, "AMBIGUOUS"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :case_1
    const-string v3, "Несколько копий "
    invoke-static {v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :case_1
    const-string v0, "CYCLE"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :case_2
    const-string v3, "Зависимости по кругу: "
    invoke-static {v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :case_2
    const-string v0, "SCAN_INCOMPLETE"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :case_3
    const-string v3, "Не удалось проверить "
    invoke-static {v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :case_3
    const-string v0, "INVALID_DEPENDENCY"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :case_4
    const-string v3, "Повреждена зависимость "
    invoke-static {v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :case_4
    const-string v0, "CONFLICT"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :raw
    const-string v3, "Конфликт с "
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :raw
    return-object p0
.end method

.method private static classify(Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashSet;Ljava/lang/String;)V
    .locals 8
    const-string v0, "CONNECTABLE"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_connectable
    const-string v0, "3Можно подключить"
    invoke-static {p2, v0, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :not_connectable
    const-string v0, "ACTIVE"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_active
    const-string v0, "2Включены и работают"
    invoke-static {p2, v0, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :not_active
    const-string v0, "CONFLICTED:"
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :problem
    const/16 v0, 0xb
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "\tмешает: "
    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "4⚠ Сейчас не включить из-за конфликта"
    invoke-static {p2, v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :problem
    invoke-virtual {p3, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const-string v0, "INVALID_MODULE"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :dependency
    if-nez p4, :has_message
    const-string p4, "ошибка в ModuleInfo.txt"
    :has_message
    const-string v0, "\t"
    invoke-static {p0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0, p4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "0Повреждённые моды"
    invoke-static {p2, v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :dependency
    const-string v1, "1"
    const-string v0, "INCONSISTENT_ACTIVE:"
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :prefix_ready
    const-string v1, "0Уже включены: "
    :prefix_ready
    const-string v0, "^(BLOCKED|INCONSISTENT_ACTIVE):"
    const-string v2, ""
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v2, " \\| "
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0x0
    :causes
    if-ge v4, v3, :done
    aget-object v5, v2, v4
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->describe(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-static {v1, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-static {p2, v5, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v4, v4, 0x1
    goto :causes
    :done
    return-void
.end method

.method private static parse(Ljava/lang/String;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashSet;[I)V
    .locals 12
    const-string v0, "\n"
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V
    const/4 v2, 0x0
    const/4 v3, 0x0
    :loop
    array-length v4, v0
    if-ge v3, v4, :done
    aget-object v4, v0, v3
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    const-string v5, "Корректные локальные записи"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :not_summary
    const/4 v2, 0x1
    goto :next
    :not_summary
    const-string v5, "Транзитивная проверка"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :not_graph
    const/4 v2, 0x2
    goto :next
    :not_graph
    const-string v5, "Конфликты,"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :done
    const-string v5, "• "
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :next
    const/4 v5, 0x2
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    const/4 v6, 0x0
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v7
    add-int/lit8 v7, v7, -0x1
    if-eqz v2, :cfg
    const/4 v5, 0x1
    if-eq v2, v5, :physical

    # dependency graph line: "path [STATUS]"
    const-string v5, " ["
    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v5
    if-ltz v5, :next
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v8
    add-int/lit8 v5, v5, 0x2
    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    aget v10, p3, v6
    add-int/lit8 v10, v10, 0x1
    aput v10, p3, v6
    invoke-virtual {v1, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    invoke-static {v8, v9, p1, p2, v10}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->classify(Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashSet;Ljava/lang/String;)V
    goto :next

    # ModCFG entry with an error
    :cfg
    const-string v5, "  [ОШИБКА: "
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v5
    if-ltz v5, :next
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v8
    add-int/lit8 v5, v5, 0xb
    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {p2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const-string v10, "\t"
    invoke-static {v8, v10}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-static {v8, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v10, "0Ошибки в ModCFG"
    invoke-static {p1, v10, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    goto :next

    # physical scan line: remember module errors, collect traversal errors
    :physical
    const-string v5, " [активен]"
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v5
    if-gez v5, :module
    const-string v5, " [неактивен]"
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v5
    if-gez v5, :module
    const-string v8, "Обход папок\t"
    invoke-static {v8, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v10, "0Ошибки чтения папок"
    invoke-static {p1, v10, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    goto :next
    :module
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v8
    const-string v9, " [ОШИБКА: "
    invoke-virtual {v4, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v9
    if-ltz v9, :next
    add-int/lit8 v9, v9, 0xa
    invoke-virtual {v4, v9, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v1, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :next
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    return-void
.end method

# Adds a rounded card with a tappable header; returns the collapsible body.
.method private static section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/LinearLayout;
    .locals 8
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v3, -0xd3cec6
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v3, 0xc
    invoke-static {p0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->dp(Landroid/content/Context;I)I
    move-result v3
    int-to-float v4, v3
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v4, 0x0
    invoke-virtual {v0, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    const-string v2, ""
    const/high16 v4, 0x41800000    # 16sp
    invoke-static {p0, v2, v4, p3}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v2
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 v4, 0x30
    invoke-static {p0, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMinHeight(I)V
    const/16 v4, 0x10
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v5, 0x0
    invoke-virtual {v4, v5, v5, v5, v3}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;
    invoke-direct {v5, v2, v4, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;-><init>(Landroid/widget/TextView;Landroid/view/View;Ljava/lang/String;)V
    invoke-virtual {v5, p4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$Toggle;->set(Z)V
    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x1
    const/4 v7, -0x2
    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v6, 0x8
    invoke-static {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->dp(Landroid/content/Context;I)I
    move-result v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    invoke-virtual {p1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v4
.end method

# Fills a card body: mods grouped by their folder, one name per line.
.method private static fill(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/ArrayList;)V
    .locals 9
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V
    const/4 v1, 0x0
    :items
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :draw
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    const-string v3, "\t"
    const/4 v4, 0x2
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    aget-object v3, v2, v3
    const/16 v4, 0x2f
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v4
    const-string v5, "Mods"
    if-ltz v4, :folder_ready
    const/4 v6, 0x0
    invoke-virtual {v3, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5
    :folder_ready
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    array-length v4, v2
    const/4 v6, 0x2
    if-lt v4, v6, :name_ready
    const-string v4, "\n     "
    invoke-static {v3, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x1
    aget-object v4, v2, v4
    invoke-static {v3, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    :name_ready
    invoke-static {v0, v5, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->add(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v1, v1, 0x1
    goto :items

    :draw
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :folders
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/ArrayList;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v5, "  "
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 0x41500000    # 13sp
    const v6, -0x473d31
    invoke-static {p0, v4, v5, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v4
    const/16 v5, 0x8
    invoke-static {p0, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->dp(Landroid/content/Context;I)I
    move-result v5
    const/4 v6, 0x0
    invoke-virtual {v4, v6, v5, v6, v6}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v4, "\n"
    invoke-static {v4, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 0x41700000    # 15sp
    const v6, -0xd0b09
    invoke-static {p0, v4, v5, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v4
    const/16 v5, 0xc
    invoke-static {p0, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->dp(Landroid/content/Context;I)I
    move-result v5
    const/4 v6, 0x0
    invoke-virtual {v4, v5, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :folders
    :done
    return-void
.end method

# Draws all groups of one severity.
.method private static groups(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/LinkedHashMap;CIZ)V
    .locals 8
    invoke-virtual {p2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :done
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C
    move-result v2
    if-ne v2, p3, :loop
    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/ArrayList;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const/4 v4, 0x1
    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, " · "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-static {v4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->plural(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {p0, p1, v3, p4, p5}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/LinearLayout;
    move-result-object v3
    invoke-static {p0, v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->fill(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/ArrayList;)V
    goto :loop
    :done
    return-void
.end method

.method public static render(Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 13
    const-string v0, "Транзитивная проверка Dependence:"
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/ScrollView;
    if-eqz v1, :done
    check-cast v0, Landroid/widget/ScrollView;

    new-instance v1, Ljava/util/LinkedHashMap;
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V
    new-instance v2, Ljava/util/LinkedHashSet;
    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V
    const/4 v3, 0x1
    new-array v4, v3, [I
    invoke-static {p2, v1, v2, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->parse(Ljava/lang/String;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashSet;[I)V

    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    # headline
    invoke-virtual {v2}, Ljava/util/HashSet;->size()I
    move-result v2
    const-string v6, "Проблем не найдено"
    const v7, -0x902975
    if-eqz v2, :headline
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Модов с проблемами: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const v7, -0x37a9
    :headline
    const/high16 v8, 0x41a00000    # 20sp
    invoke-static {p0, v6, v8, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v6
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Всего найдено: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v7, 0x0
    aget v7, v4, v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const/high16 v7, 0x41600000    # 14sp
    const v8, -0x473d31
    invoke-static {p0, v6, v7, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "Полнота сканирования: НЕПОЛНОЕ"
    invoke-virtual {p2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v6
    if-eqz v6, :count
    const-string v6, "Проверка неполная: часть папок не прочитана"
    const/high16 v7, 0x41600000
    const v8, -0x8590
    invoke-static {p0, v6, v7, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # install plan, visible right under the headline
    :count
    const-string v6, "\n\nЧто установить"
    invoke-virtual {p2, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v6
    if-ltz v6, :no_plan
    invoke-virtual {p2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    invoke-static {p0, v5, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->planCard(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    :no_plan
    const/4 v6, 0x0
    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v7
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v7
    :count_loop
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z
    move-result v8
    if-eqz v8, :count_done
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    const/4 v9, 0x0
    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C
    move-result v8
    const/16 v9, 0x32
    if-lt v8, v9, :count_problem
    goto :count_loop
    :count_problem
    add-int/lit8 v6, v6, 0x1
    goto :count_loop
    :count_done
    const/4 v12, 0x0
    if-ne v6, v3, :draw
    const/4 v12, 0x1

    :draw
    move-object v6, p0
    move-object v7, v5
    move-object v8, v1
    const/16 v9, 0x30
    const v10, -0x8590
    move v11, v12
    invoke-static/range {v6 .. v11}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->groups(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/LinkedHashMap;CIZ)V
    const/16 v9, 0x31
    const v10, -0x37a9
    invoke-static/range {v6 .. v11}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->groups(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/LinkedHashMap;CIZ)V
    const/4 v11, 0x0
    const/16 v9, 0x34
    const v10, -0x60bd
    invoke-static/range {v6 .. v11}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->groups(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/LinkedHashMap;CIZ)V
    const/16 v9, 0x32
    const v10, -0x902975
    invoke-static/range {v6 .. v11}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->groups(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/LinkedHashMap;CIZ)V
    const/16 v9, 0x33
    invoke-static/range {v6 .. v11}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->groups(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/LinkedHashMap;CIZ)V

    # the original text stays available at the bottom
    const-string v6, "Полный текст отчёта"
    const v7, -0x473d31
    const/4 v8, 0x0
    invoke-static {p0, v5, v6, v7, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/LinearLayout;
    move-result-object v6
    const/high16 v7, 0x41500000
    const v8, -0x473d31
    invoke-static {p0, p2, v7, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v7
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    :done
    return-void
.end method

.method private static planCard(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 6
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;->refs:Ljava/util/ArrayList;
    const/4 v1, 0x0
    if-eqz v0, :counted
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    :counted
    const-string v2, "Что установить"
    if-eqz v1, :titled
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v2, " · "
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    :titled
    const v3, -0xd0b09
    const/4 v4, 0x1
    invoke-static {p0, p1, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/LinearLayout;
    move-result-object v2

    # drop the header line, the card already has it
    const/16 v4, 0xa
    invoke-virtual {p2, v4}, Ljava/lang/String;->indexOf(I)I
    move-result v4
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {p2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 0x41700000
    invoke-static {p0, v4, v5, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    move-result-object v4
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v1, :done
    new-instance v4, Landroid/widget/Button;
    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v5, "Исправить"
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v5, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;
    invoke-direct {v5, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;-><init>(Ljava/util/ArrayList;)V
    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :done
    return-void
.end method
