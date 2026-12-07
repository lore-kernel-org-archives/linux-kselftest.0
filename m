Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670314;
	b=Dz2KXOF9cjCwKbl3IXQk8uS0eFa+EBLh7eVX7eHcav0VSmyLE2NvJwzkjUCDP48uTT1J
	 eX+6wFzXOoe3PQiPsPbxRnUN4jsjJRFGK2hyf7Zb3h8OowPqS7sbxBq9bT09M7t9RHNiw
	 ruG0yO8dTf4GRDFAUYpJYnMqF6dde/5XSm7t1lD4PmWSuNAqid1Hw9CR2sFsQPhsckQJC
	 qvrIIDFcWXL7LTQaZ0rB9ZMxK90432cifJNAFBuULWqnhwUSyo4GT0EQI8yFV74VP5b1Z
	 zONFKv0kf06oA0ubK3geQ/SCJ7mm7lO7QU2yfg2yOjr4Tl/TjLiwbprWvmzxKY8/yaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nG0L/zGaBXLpRvYTfU0ENbMkZxDS4ZZq9CcYhxzjfXI=;
	b=OoNtA0A3NwQr3n22sSMFpxuOepZLb12WjNfip9dbpLcLsF3Km4rgCustAsNV8ZHnlPNU
	 7ZaDSlUPHp0I8Ap4HF8u+g/uO9UyYqKVRttmvVdXE+Fo4B5delIXIbmTiX3Fv2JdlRTd8
	 6vDhfsh0Ae1yHU9sUckceiAwJqRKwarWsV+ja0yzll1FTmwLP9ERY+a7CM/w2gLp318c5
	 /96pptu9ihIyJ0/bnYYmj7TBFLKlaR7pWL+5dkWTg1FuDmf8484bMRi1QUd5g7k7HMgDz
	 Kk3BVW8N+PHicw4bryvsYu7bpit+r4B+l7eoGqqhujb348ljrOEx/wh7WJ5TnveqyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rLo9gQWY;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16028606A6A1
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16028606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rLo9gQWY
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6767d92cde6so3449326d50.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670312; x=1797275112; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nG0L/zGaBXLpRvYTfU0ENbMkZxDS4ZZq9CcYhxzjfXI=;
        b=rLo9gQWYth3Q49gMqx6N4oRZZqr/q9j0X1cLj4/z/uAuRMARyETyL/BITfRub1acxc
         wMqRb74jGsdc3jfzjVxn4e4fvjls6I2gmbwhfkDo+mNM9D/AIz4in60CJHD8neiPRXbP
         fzyiSDP0B1VkzzDSZghfViTqYuqGqCvBJur2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670312; x=1797275112;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nG0L/zGaBXLpRvYTfU0ENbMkZxDS4ZZq9CcYhxzjfXI=;
        b=eOeynKjAdB73dmgAVPK5nShVUNL+LqDalyrNTqXAbKsBmCI1HihxnhyWeLVbWJMdlA
         EUsHZLSwrS9UbYmBmu4hHGC1tVZox5P78scf0yd427GJctye3iIythyCb5jFPLld6ORP
         O3MZcUhlziGDrMmK1RR32y5ktP297BkfbcrDExgZZY8fgftifix+K6vNTJBRP018hrbm
         HB22ibjJipKgf+yw9hpRVegAlWeZ185/tUWKdZiyxYVFouZPq0j3N/k+wiMSdkGm8Ywk
         OYp1Vrk+S2FUQS8Q1gUqL/TZO7IMyouw7PFJzjnhunOlZHJHtwvzOUnJoP5MP7QgsGG5
         J8rA==
X-Forwarded-Encrypted: i=1; AL+hErEFf/gBkD8vgtuNypOC1qVALJpDyO3nq2Crj6f8+0VsFOn/5CQy3rLGtg1SqBZ755o2E0T/OoAKq0zjSqDdAkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIFI8VcXl+6NxF9HRkXJeUeL1Se9x0MyWtNaZU74q+blR0tmOc
	Ns6ZCjfuUfExS9UFypqfsZJFVBeWKZhgI48EOibLIIpjIv+0qZb3csM2Y949Bm+O3A4=
X-Gm-Gg: AZFdTZe8xoW5qK5J5jrHqZ6j5fGOA2KwiBwqY3afmjf6G+X/JvZ+4kVwrv2vPX9wquG
	JF2+DOSMAXKJXb8i8Z0ilYCWRZqSurpRIHzRgNGNk9zDNskCRa3lLB7d5hkpLM1bnQVFFeaIb9Z
	hcDPFyw9Dx9qofuvAx9czMoQl61kBPTwC58MOipyJjoewh9B33zo18YTBQe+kiF4zkktqU0Fseh
	mZecX0xL3mgP8YjBujyGEnNnlmBervy3bFldhKFqkGxX8+/C4AviIQNYcTJ0t9jVSHTT0ZPlwvG
	WSjvRTx6tbNK/iTorYC0ptoP4YvvuEtisjeJ/coS18Ua8JyVyM7phgLRvNIwBTkLLv+2VbPwaO3
	EhuFnBR7rp4qh21EVOtfEpW3bKYFTqR+RUPIRwSn7Y5F3OfmVOIJtv2dZorOJMwJ2ZfrrB1PINu
	E5XitUncvjPKvqyC7ukHmNAHVdHbmv0EJ//goJI4Ee+WdCPSibi9pSP7DrH21ZiBZnpmgTS9pPy
	zIUktBLKkBIb33WRQFZGFqynbnSbMwOdxHcbpvznx4wbbDCwvzWNDyhZe4S2EyHxsVNoBfFGrQQ
	7tMA/rsMa5kpYhs0Ht+Wf3MoalBueI5XHgFTahS6OIcLFlkHk0rp2T3zF4tHfaXx//lSAu9X78T
	l783BKfD7vhX53HimaLvNQNlg92V4K+YBhc73mjHqze113hpZQPQN/fiSLrO3VJlPIojPPgSvdi
	izdTul5eneIXAeFRZjLVwB0b71f2yB8ZQNKJrK/rP+2gqtZk8y2TwwiIj6R4jU9xboRdkrzjhOX
	I5A8pyNXHR0RUAiy3wIySE=
X-Received: by 2002:a05:690e:440d:b0:67e:a0b4:eff0 with SMTP id 956f58d0204a3-67f7248135bmr3526430d50.108.1796670311870;
        Mon, 07 Dec 2026 11:05:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm4650989d50.13.2026.12.07.11.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:11 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:09 -0800
Message-ID: <3cc982520a64babca03cbeb8588bb6eb32ef9336.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 3/4] memcg: cache whole pages in the per-CPU objcg stock
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The per-CPU objcg stock holds less than a page of charge per slot. When
a slot is short, kmalloc() charges a page and leaves the unused charge
in the slot, and kfree() can then push it over the limit and uncharge
the page again. A loop can therefore unfortunately hit both slow paths
on every iteration. The same limit also unfortunately makes whole kmem
page charges bypass the stock.

To improve this, let's let slots keep whole pages and drop
allow_uncharge, and trim to 16 pages when a slot goes over 32. That
would constitute half the charge stock's per-slot limit, and be enough
to cycle all 16 pages of a default pipe through one slot once the next
patch uses the stock for kmem pages. Cached pages then stay charged and
count towards MEMCG_KMEM.

Offlining a memcg reparents its objcgs before draining the stocks.
__refill_obj_stock() checks percpu_ref_is_dying() under the stock lock
and uncharges whole pages for dying objcgs. Otherwise a refill after the
drain could leave those pages charged to the parent.

The drain scan also runs without the stock lock. If a refill sees the
objcg as live before offlining kills its percpu ref, the scan can then
pass that CPU before the refill updates nr_pages[]. This can leave up to
32 pages per slot charged to the parent, so to avoid this let's have the
drain scan also look for whole pages on dying objcgs so a later drain
can pick them up after reparenting.

In the same setup as in the previous patch, kmalloc() and kfree() pairs
take the following times in ns:

                                             before   after
    2048 bytes, straddling a page             82-98   40-44
    2048 bytes, other runs                    40-47   40-44
    256 bytes, not straddling                  40.8    40.9

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 99 +++++++++++++++++++++++++++++--------------------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b2bbc1c0fef8..fb766ef066e4 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2125,15 +2125,19 @@ static DEFINE_PER_CPU_ALIGNED(struct memcg_stock_pcp, memcg_stock) = {
 
 /*
  * NR_OBJ_STOCK is sized so the entire hot path of obj_stock_pcp
- * (lock, accounting metadata, nr_bytes[] and cached[]) fits within a
- * single 64-byte cache line on non-debug 64-bit builds. With 5 slots:
+ * (lock, accounting metadata, nr_bytes[], nr_pages[] and cached[]) fits
+ * within a single 64-byte cache line on non-debug 64-bit builds. With 5
+ * slots:
  *   lock(1) + index(1) + node_id(2) + slab stats(4) + nr_bytes(10)
- *   + pad(6) + cached(40) == 64 bytes.
+ *   + nr_pages(5) + pad(1) + cached(40) == 64 bytes.
  * A CPU can thus consume/refill/account against five different objcgs
  * (typically per-node variants of the same memcg) while incurring at
  * most one cache miss on the stock.
  */
 #define NR_OBJ_STOCK 5
+
+#define OBJ_STOCK_PAGES_LOW	(MEMCG_CHARGE_BATCH / 4)
+#define OBJ_STOCK_PAGES_HIGH	(MEMCG_CHARGE_BATCH / 2)
 struct obj_stock_pcp {
 	local_trylock_t lock;
 	int8_t index;
@@ -2150,6 +2154,7 @@ struct obj_stock_pcp {
 #else
 	uint16_t nr_bytes[NR_OBJ_STOCK];
 #endif
+	uint8_t nr_pages[NR_OBJ_STOCK];
 	struct obj_cgroup *cached[NR_OBJ_STOCK];
 
 	struct work_struct work;
@@ -3462,6 +3467,7 @@ static bool __consume_obj_stock(struct obj_cgroup *objcg,
 				struct obj_stock_pcp *stock,
 				unsigned int nr_bytes)
 {
+	unsigned int nr_pages;
 	int i;
 
 	for (i = 0; i < NR_OBJ_STOCK; ++i) {
@@ -3471,7 +3477,15 @@ static bool __consume_obj_stock(struct obj_cgroup *objcg,
 			stock->nr_bytes[i] -= nr_bytes;
 			return true;
 		}
-		return false;
+
+		nr_pages = DIV_ROUND_UP(nr_bytes - stock->nr_bytes[i], PAGE_SIZE);
+		if (stock->nr_pages[i] < nr_pages)
+			return false;
+
+		WRITE_ONCE(stock->nr_pages[i], stock->nr_pages[i] - nr_pages);
+		stock->nr_bytes[i] = stock->nr_bytes[i] +
+				     (nr_pages << PAGE_SHIFT) - nr_bytes;
+		return true;
 	}
 
 	return false;
@@ -3525,20 +3539,18 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
 	if (!old)
 		return;
 
-	if (stock->nr_bytes[i]) {
-		unsigned int nr_pages = stock->nr_bytes[i] >> PAGE_SHIFT;
-		unsigned int nr_bytes = stock->nr_bytes[i] & (PAGE_SIZE - 1);
-
-		if (nr_pages) {
-			struct mem_cgroup *memcg;
+	if (stock->nr_pages[i]) {
+		struct mem_cgroup *memcg;
 
-			memcg = get_mem_cgroup_from_objcg(old);
+		memcg = get_mem_cgroup_from_objcg(old);
 
-			memcg_uncharge_kmem(memcg, nr_pages);
+		memcg_uncharge_kmem(memcg, stock->nr_pages[i]);
 
-			css_put(&memcg->css);
-		}
+		css_put(&memcg->css);
+		WRITE_ONCE(stock->nr_pages[i], 0);
+	}
 
+	if (stock->nr_bytes[i]) {
 		/*
 		 * The leftover is flushed to the centralized per-memcg value.
 		 * On the next attempt to refill obj stock it will be moved
@@ -3549,7 +3561,7 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
 		 * limit enforcement accuracy and potential CPU contention,
 		 * so it might be changed in the future.
 		 */
-		atomic_add(nr_bytes, &old->nr_charged_bytes);
+		atomic_add(stock->nr_bytes[i], &old->nr_charged_bytes);
 		stock->nr_bytes[i] = 0;
 	}
 
@@ -3582,6 +3594,12 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 		objcg = READ_ONCE(stock->cached[i]);
 		if (!objcg)
 			continue;
+		/* a refill racing with offline drain can leave pages */
+		if (READ_ONCE(stock->nr_pages[i]) &&
+		    percpu_ref_is_dying(&objcg->refcnt)) {
+			flush = true;
+			break;
+		}
 		memcg = obj_cgroup_memcg(objcg);
 		if (memcg && mem_cgroup_is_descendant(memcg, root_memcg)) {
 			flush = true;
@@ -3595,8 +3613,7 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 
 static void __refill_obj_stock(struct obj_cgroup *objcg,
 			       struct obj_stock_pcp *stock,
-			       unsigned int nr_bytes,
-			       bool allow_uncharge)
+			       unsigned int nr_bytes)
 {
 	unsigned int nr_pages = 0;
 	unsigned int stock_nr_bytes;
@@ -3635,26 +3652,34 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 		}
 		obj_cgroup_get(objcg);
 		/*
-		 * Keep the xchg result in the unsigned int local; storing
-		 * it directly into stock->nr_bytes[slot] (uint16_t) would
-		 * silently truncate values >= U16_MAX and bypass the flush
-		 * guard below, leaking page-counter charges.
+		 * Keep the xchg result in the unsigned int local, since
+		 * stock->nr_bytes[slot] only has room for what is left of it
+		 * once the whole pages are taken out below.
 		 */
 		stock_nr_bytes = atomic_read(&objcg->nr_charged_bytes)
 				? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
 		WRITE_ONCE(stock->cached[slot], objcg);
-
-		allow_uncharge = true;	/* Allow uncharge when objcg changes */
 	} else {
 		stock_nr_bytes = stock->nr_bytes[slot];
 	}
 
 	stock_nr_bytes += nr_bytes;
 
-	if ((allow_uncharge && (stock_nr_bytes > PAGE_SIZE)) ||
-	    stock_nr_bytes > U16_MAX) {
-		nr_pages = stock_nr_bytes >> PAGE_SHIFT;
+	if (stock_nr_bytes >= PAGE_SIZE) {
+		unsigned int stock_nr_pages = stock->nr_pages[slot] +
+					      (stock_nr_bytes >> PAGE_SHIFT);
+
+		BUILD_BUG_ON(OBJ_STOCK_PAGES_HIGH > U8_MAX);
+
 		stock_nr_bytes &= (PAGE_SIZE - 1);
+		if (unlikely(percpu_ref_is_dying(&objcg->refcnt))) {
+			nr_pages = stock_nr_pages;
+			stock_nr_pages = 0;
+		} else if (unlikely(stock_nr_pages > OBJ_STOCK_PAGES_HIGH)) {
+			nr_pages = stock_nr_pages - OBJ_STOCK_PAGES_LOW;
+			stock_nr_pages = OBJ_STOCK_PAGES_LOW;
+		}
+		WRITE_ONCE(stock->nr_pages[slot], stock_nr_pages);
 	}
 	stock->nr_bytes[slot] = stock_nr_bytes;
 
@@ -3663,12 +3688,10 @@ out:
 		obj_cgroup_uncharge_pages(objcg, nr_pages);
 }
 
-static void refill_obj_stock(struct obj_cgroup *objcg,
-			     unsigned int nr_bytes,
-			     bool allow_uncharge)
+static void refill_obj_stock(struct obj_cgroup *objcg, unsigned int nr_bytes)
 {
 	struct obj_stock_pcp *stock = trylock_stock();
-	__refill_obj_stock(objcg, stock, nr_bytes, allow_uncharge);
+	__refill_obj_stock(objcg, stock, nr_bytes);
 	unlock_stock(stock);
 }
 
@@ -3709,24 +3732,18 @@ int obj_cgroup_charge(struct obj_cgroup *objcg, gfp_t gfp, size_t size)
 	 * to allow one less page from being charged, but we can't rely
 	 * on the pre-charged bytes not being changed outside of
 	 * consume_obj_stock() or refill_obj_stock(). So ignore those
-	 * pre-charged bytes as well when charging pages. To avoid a
-	 * page uncharge right after a page charge, we set the
-	 * allow_uncharge flag to false when calling refill_obj_stock()
-	 * to temporarily allow the pre-charged bytes to exceed the page
-	 * size limit. The maximum reachable value of the pre-charged
-	 * bytes is (sizeof(object) + PAGE_SIZE - 2) if there is no data
-	 * race.
+	 * pre-charged bytes as well when charging pages.
 	 */
 	ret = __obj_cgroup_charge(objcg, gfp, size, &remainder);
 	if (!ret && remainder)
-		refill_obj_stock(objcg, remainder, false);
+		refill_obj_stock(objcg, remainder);
 
 	return ret;
 }
 
 void obj_cgroup_uncharge(struct obj_cgroup *objcg, size_t size)
 {
-	refill_obj_stock(objcg, size, true);
+	refill_obj_stock(objcg, size);
 }
 
 static inline size_t obj_full_size(struct kmem_cache *s)
@@ -3813,7 +3830,7 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				return false;
 			stock = trylock_stock();
 			if (remainder)
-				__refill_obj_stock(objcg, stock, remainder, false);
+				__refill_obj_stock(objcg, stock, remainder);
 		}
 		__account_obj_stock(objcg, stock, obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
@@ -3850,7 +3867,7 @@ void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
 		slab_obj_ext_set_objcg(slab, obj_ext, NULL);
 
 		stock = trylock_stock();
-		__refill_obj_stock(objcg, stock, obj_size, true);
+		__refill_obj_stock(objcg, stock, obj_size);
 		__account_obj_stock(objcg, stock, -obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
 		unlock_stock(stock);
-- 
2.56.1

