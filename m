Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309379;
	b=EX3WF61VhpPOJOtvjSfV7BFWcp7hjLm38+wPwVONiKwe8NJkZUDysCX46HkKuzb3wGrl
	 +zYdgK8yGjHfOBW7E4Uw8r5bJHLXcLcWNsI9n3F5QUItzN/mf5tOdNXmZWvnh8S4nzbxj
	 PZmSQy6tdIynRqOFDnvelZh+UnsbZO8siHcGs8gcFKMDaSkQrQp7iE+P722uOka0jTkOz
	 ESz7NaXerSP9Efwi+NfPgr59SRmxcfvVHS0YUJUHQhV5auiAZFqXNjPhsvpXGqolSQ8/y
	 MhLP9zJMdgpfT8mgKamXeYM/kVZnB4anF+quzONU2HulMvJB/BRTC/a+qdh1OgR0MvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
	b=5VfM+zjffyS9PeHYBoEn+hz3FqIFqN614VMlPkcnu8rhPg4G499+voqiB1ejuSNQ4aqO
	 7t8tInMkgzUsN/50tfSYz8LbkdKmuPgpltTXvpg9HTwrQOla6LNx95RANklY5s6R0t9+6
	 e88kRbilM/xvWPncmoFK4UVCBotYJU9VojHuexXew2ikylUMV21St07Fdx+88cIeSQtkl
	 DjiH7tAblZTytqOJC4wqmiLUSHW1eYH12wwx2B/8vsOBkUPzZYQUdR67XFwxk7/0BIJO0
	 2OMESs2EQy21ZubrLRcYBb0/qbu2qiJPjoqQJpPg8KCqTaAe08z99MIqfjV1FDUPoZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w91ftTi1;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711FE606A322
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 04:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 711FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w91ftTi1
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f020d0169eso2309525ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 20:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309378; x=1797914178; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
        b=w91ftTi1rNAJugy2X+FJpysV5Gf7hGb57IDuF7OXne0JsnJv0llsTTrLawFoLiG+vq
         UQhO9EJluHD/zcQLDjGmrhuP7KxO1IvTtVGp0HRvwXihIQ3DyK2nNlL8up4eVp0Mq3dk
         TSqS69nEWWAc8fpggtXO22qCSJUOyFVmJHEVIFs/Z38j93PFzVu5zzCnOpWMJUNLi5N7
         pg9srYfMowtZ0M4BYOjpdyH9BI0pIFRrN+ew7NxlO8GcbjqxnRcyEdB8zdhL2E6K3LmE
         2cge3PVjtE1gpy2y4qk+gCjnN/l0jOGCsY70MQj8h4i9hW0i/AX2fjbFqwGf2IxYbqXN
         rzWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309378; x=1797914178;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
        b=vjrQAS5VtpC2ETUFknQbPo3sLYA1gl7f7UP2jIZJR5kpR/v+e5T8wNq7YTA9tKlEiD
         ox5WNT9tokOZ/hq8WwjmE3CQYPNBomDreZ4VHMK0dRfGQEHyt6U03+QjiO3dBxZMdHWS
         sXlW1TLNNYpNpfUUUVg8MtTpT/H5QubI9FEuRyxG8f06eyH2uqw2SWxDUyo9y1xMCU8n
         9ghr/nzK5ehyPfLHBtrDURVOe3/F6wqSoKe/VtdfBuUybDJ3ng9ihYG9HhnLEe9vHLjs
         S8VCM2f+Sy5Fv2T0NHK+aChfzGa689PAm2ofclnkVBtN+PDnxZTpfLYq7yZLQEJefnGt
         B8dQ==
X-Forwarded-Encrypted: i=1; AL+hErFbIJn12WV22mxomZOOmEy7869HVWd2gn3FpfhVS0r4atn/ax2aB0IkQz+oinRiamdSoC4XUvR56pA9X4ZUvf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYPauPtmPYIiFJJstVgxD5fjMAJ9EVmOjUy+BCOEFW70XB0pq4
	bCTmbhaBh31+JmxC4XMiCHrnfnarHs/DzmkoSNBAC2TZT975BI6z1CZ+
X-Gm-Gg: AZFdTZdiB1mGmFFt/V5GDpGiIo6JLH6fOCGp0MMGJBFr8SZdyjrgi95k+bPYbljutgD
	arEiiZVgEc/RcMwlJ5CQsZk8I1giAzR9nkUjmHjs4uzLhQB6PsCxe1mrcszJqvGtAI3cG4XIoJ2
	p3RqRevXyw/CZ66xV02+UNi8xM2SEJvAcXV+X41yhRFjcJt2ctdM5DSXLXDS4AdTADzda/1i+Rm
	gdCV2YbA0gXdjTGz4lL93xCZpPh/TjQvMfLBLQ53UyEzx9b3Ynv4FnpqCuIigR3ulNFsgzGnig1
	XMzUKIh4hDVSL9WXMZ4GmXGd1p8k7E9QRfTx3re3v30hCvzaEGtoMUYUO40RNiva9RiMJyZC1u5
	Cdr8TBvr+ipIM9DzZZfXB/mYTUwaqDatCSaQXEpDo7UU6aEZnvw8o1EGiB5rsuZIupIAxaw2OUe
	uQJvXVRlMxoAl7693I7qUtq0g/WTUIy/LxHYd5/KzC0Uzii55Oxo1T1L3yxnRj81+YDd+y/AwsK
	FqPQ39GNd09xm9aYCBCjaN2xdohBCFLtiONojpJpLGkRMmytEiskrjLA0Ip8JKDHMRq+Tjx2qxk
	FYixfkwxeZ+QXXVwYjp5oSKM4tz3hvSeFXnrqotQua+Bkx0mJMmzh29Ig8LDtiD0LShS/CPYwyk
	VFcAmMnoXT0VLGytf+TzLO09Tosq5KySwTa+oLbyViZZciNH+Ia/q0lIPfuBu3IjLd5lA0kKLCL
	ceLw==
X-Received: by 2002:a17:902:db09:b0:2f0:a586:81d9 with SMTP id d9443c01a7336-2f4a93e1fdcmr73767365ad.50.1797309377369;
        Mon, 14 Dec 2026 20:36:17 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9effsm4768345ad.67.2026.12.14.20.36.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:36:17 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:36:16 +0000
Message-Id: <DNL100ZAB8EB.1W7WIL156OMDI@gmail.com>
Cc: <kasan-dev@googlegroups.com>, <linux-mm@kvack.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/4] kasan: share shadow pages for sparse vmalloc areas
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>,
 "Alexander Potapenko" <glider@google.com>, "Andrey Konovalov"
 <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:59 PM Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org> wrote:
> Share a single reservation-private shadow page across the interior of
> eligible sparse vmalloc areas, retaining ordinary writable shadow at
> the boundaries. Update the shared page in place during activation and
> removal, preserving poisoning without replacing PTEs or adding data
> TLB flushes.

The problem is real. It hurts bpf CI.
But 1019 lines is way too much for it.

Why does the page have to be private?
It differs from a page of zeroes in two windows only:

  window                           who can hit the poison
  -------------------------------  -----------------------------------
  inside get_vm_area()             nobody, the address is not out yet
  free_vm_area() until the purge   a late access, that's a kernel bug

KASAN has a read-only page of zeroes: kasan_early_shadow_page.
kasan_add_zero_shadow() maps it at run time already.
Without CONFIG_KASAN_VMALLOC it's the shadow of all of vmalloc space.
Lets map it as the shadow of a VM_SPARSE area.
Lets also align the area, like MODULE_ALIGN does for modules.
Then the area doesn't share a page of shadow with a neighbour.

  the series                                 with kasan_early_shadow_page
  -----------------------------------------  ----------------------------
  alloc_page() per area                      the page exists since boot
  try_get_page() per pte, owner reference    no refcount
  FOLIO_REF_COUNT_LIMIT fallback             gone
  write via direct map, dcache fallback      nobody writes the page
  VMAP_KASAN_SHARED, kasan_shared_shadow     the pfn in the pte says it
  head and tail with writable shadow         the area is aligned
  unmap, flush, free stale shadow pages      memset() them to zero

The diff loses the KASAN report in the second window.
The ptes of the area are cleared there. A late access is a page fault,
unless TLB still has the entry.
An access to the guard page is a page fault too.
imo that's fine for VM_SPARSE, but it's a call for KASAN maintainers.

Here is the diff

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac797..e9bffb4 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -693,6 +693,34 @@ static inline void kasan_vrealloc(const void *start, unsigned long old_size,

 #endif /* CONFIG_KASAN_VMALLOC */

+#if defined(CONFIG_KASAN_VMALLOC) && defined(CONFIG_KASAN_GENERIC) && \
+		!defined(CONFIG_UML)
+
+/* One page of shadow covers that much of vmalloc space. */
+#define KASAN_VMALLOC_ZERO_ALIGN	(PAGE_SIZE << KASAN_SHADOW_SCALE_SHIFT)
+
+int __kasan_populate_vmalloc_zero(unsigned long addr, unsigned long size,
+				  gfp_t gfp_mask);
+static inline int kasan_populate_vmalloc_zero(unsigned long addr,
+					      unsigned long size, gfp_t gfp_mask)
+{
+	if (kasan_enabled())
+		return __kasan_populate_vmalloc_zero(addr, size, gfp_mask);
+	return 0;
+}
+
+#else /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
+#define KASAN_VMALLOC_ZERO_ALIGN	0UL
+
+static inline int kasan_populate_vmalloc_zero(unsigned long addr,
+					      unsigned long size, gfp_t gfp_mask)
+{
+	return 0;
+}
+
+#endif /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
 #if (defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS)) && \
 		!defined(CONFIG_KASAN_VMALLOC)

diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
index d286e0a..05313eb 100644
--- a/mm/kasan/shadow.c
+++ b/mm/kasan/shadow.c
@@ -465,6 +465,64 @@ int __kasan_populate_vmalloc(unsigned long addr, unsigned long size, gfp_t gfp_m
 	return 0;
 }

+#define KASAN_ZERO_PFN	PFN_DOWN(__pa_symbol(kasan_early_shadow_page))
+
+#if defined(CONFIG_KASAN_GENERIC) && !defined(CONFIG_UML)
+static int kasan_populate_vmalloc_zero_pte(pte_t *ptep, unsigned long addr,
+					   void *unused)
+{
+	lazy_mmu_mode_pause();
+
+	/*
+	 * No neighbour shares this page of shadow, hence no lock. An earlier
+	 * area that ended in the middle of it left it mapped and poisoned.
+	 */
+	if (pte_none(ptep_get(ptep)))
+		set_pte_at(&init_mm, addr, ptep,
+			   pte_wrprotect(pfn_pte(KASAN_ZERO_PFN, PAGE_KERNEL)));
+	else
+		__memset((void *)addr, 0, PAGE_SIZE);
+
+	lazy_mmu_mode_resume();
+
+	return 0;
+}
+
+/*
+ * Map kasan_early_shadow_page as the shadow of [addr, addr + size): all of it
+ * is accessible and nothing can poison it. Both addr and size are multiples of
+ * KASAN_VMALLOC_ZERO_ALIGN. kasan_release_vmalloc() undoes it.
+ */
+int __kasan_populate_vmalloc_zero(unsigned long addr, unsigned long size,
+				  gfp_t gfp_mask)
+{
+	unsigned long shadow_start, shadow_size;
+	unsigned int flags;
+	int ret;
+
+	if (!is_vmalloc_or_module_addr((void *)addr))
+		return 0;
+
+	shadow_start = (unsigned long)kasan_mem_to_shadow((void *)addr);
+	shadow_size = size >> KASAN_SHADOW_SCALE_SHIFT;
+
+	flags = memalloc_apply_gfp_scope(gfp_mask);
+	ret = apply_to_page_range(&init_mm, shadow_start, shadow_size,
+				  kasan_populate_vmalloc_zero_pte, NULL);
+	memalloc_restore_scope(flags);
+
+	/* The next area at this address writes to the shadow that it finds. */
+	if (ret)
+		__kasan_release_vmalloc(addr, addr + size, addr, addr + size,
+					KASAN_VMALLOC_PAGE_RANGE |
+					KASAN_VMALLOC_TLB_FLUSH);
+	else
+		flush_cache_vmap(shadow_start, shadow_start + shadow_size);
+
+	return ret;
+}
+#endif
+
 static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
 					void *unused)
 {
@@ -480,7 +538,7 @@ static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
 		pte_clear(&init_mm, addr, ptep);
 	spin_unlock(&init_mm.page_table_lock);

-	if (likely(!none))
+	if (likely(!none) && pte_pfn(pte) != KASAN_ZERO_PFN)
 		__free_page(pfn_to_page(pte_pfn(pte)));

 	lazy_mmu_mode_resume();
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c5..86eb4e8 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2044,6 +2044,15 @@ static inline void setup_vmalloc_vm(struct vm_struct *vm,
 	va->vm = vm;
 }

+/*
+ * Nothing poisons a part of a VM_SPARSE area. Its KASAN shadow is all zeroes
+ * from get_vm_area() to free_vm_area(), and kasan_early_shadow_page backs it.
+ */
+static bool vm_zero_shadow(const struct vm_struct *vm)
+{
+	return KASAN_VMALLOC_ZERO_ALIGN && vm && (vm->flags & VM_SPARSE);
+}
+
 /*
  * Allocate a region of KVA of the specified size and alignment, within the
  * vstart and vend. If vm is passed in, the two will also be bound.
@@ -2148,7 +2157,10 @@ retry:
 	BUG_ON(va->va_start < vstart);
 	BUG_ON(va->va_end > vend);

-	ret = kasan_populate_vmalloc(addr, size, gfp_mask);
+	if (vm_zero_shadow(vm))
+		ret = kasan_populate_vmalloc_zero(addr, size, gfp_mask);
+	else
+		ret = kasan_populate_vmalloc(addr, size, gfp_mask);
 	if (ret) {
 		free_vmap_area(va);
 		return ERR_PTR(ret);
@@ -3278,6 +3290,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	area->caller = caller;
 	area->requested_size = requested_size;

+	/* Like MODULE_ALIGN: don't share a page of shadow with a neighbour. */
+	if (vm_zero_shadow(area)) {
+		align = max(align, KASAN_VMALLOC_ZERO_ALIGN);
+		size = ALIGN(size, KASAN_VMALLOC_ZERO_ALIGN);
+	}
+
 	va = alloc_vmap_area(size, align, start, end, node, gfp_mask, 0, area);
 	if (IS_ERR(va)) {
 		kfree(area);
@@ -3292,7 +3310,7 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	 * With hardware tag-based KASAN, marking is skipped for
 	 * non-VM_ALLOC mappings, see __kasan_unpoison_vmalloc().
 	 */
-	if (!(flags & VM_ALLOC))
+	if (!(flags & VM_ALLOC) && !vm_zero_shadow(area))
 		area->addr = kasan_unpoison_vmalloc(area->addr, requested_size,
 						    KASAN_VMALLOC_PROT_NORMAL);

@@ -3384,7 +3402,8 @@ struct vm_struct *remove_vm_area(const void *addr)
 	debug_check_no_locks_freed(vm->addr, get_vm_area_size(vm));
 	debug_check_no_obj_freed(vm->addr, get_vm_area_size(vm));
 	kasan_free_module_shadow(vm);
-	kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));
+	if (!vm_zero_shadow(vm))
+		kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));

 	free_unmap_vmap_area(va);
 	return vm;

pw-bot: cr
