Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034082;
	b=0r3VCaopuIT/Hcjl3leoFukoed6dI5QRc+ZUkgAfPqgKy0M6lJzJiDAxC3FXLw5u2HJ2
	 TjseAbDcoM+UqhmdqS0jNLKcf7gB+51JgxliB2mGt3Rj+UmFpp9qkry73iuTiOSSBRbi5
	 UAQAGiWrXIy1jIcb8KZATJytSNO23MfTsxYi2D8t5AWBJeciViec7EEbW3y9NN9KVek6N
	 z6YEj58kH3J4jtxt7X+JcXbK3SX1x5jijs8FAZ4fiKXxsVebVktwilHFF3rrcZEL8g6dA
	 A0i0aeA2+W7UzVXQD7H9YlBn1+b0F4sXGJb5wA+GhFDrRkuIk2ZkWSnjw9BHdquA1yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hc6pjEWRkhKUw8yIIZDG1doeMb+klbdwyr/dyJTwKhE=;
	b=zANkeCdqO92ge3jdXxFty863kToyiWtuV0lEzKmBqjCPawUr9hXhvMozfvgagjEM7cDe
	 KEVe2cojjlJosvdVjHpMLKsK/rLKK1ViJK4G9/2ltMMZnlThlhZ3L/GmYZEHtSGdgT1Sz
	 JpTxsIdvKyOF7vb62sKzIgKzT3CW3k54MBQjBPiEGNPq2SHTxYFWDsI36qYb3GtZ9l7mQ
	 vTyqZPQc0eBA99Cy8mhbKvnO77Rt3WFcNlst9ffPuSCH5bAqIctF+Pr2Rh2runYN7zmzM
	 YnayLTgZaThclm1tl4PRTlYRp6/EACXUkYMg4j0bCVQDYoRU44zc8VY6zRHtrx0PObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jiaqiyan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WrxAlkto;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A174606A327
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 00:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A174606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jiaqiyan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WrxAlkto
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1929415a91.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797034082; x=1797638882; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hc6pjEWRkhKUw8yIIZDG1doeMb+klbdwyr/dyJTwKhE=;
        b=WrxAlktoOItIgZyhAwnT4ADnes4TzaWGizsFdznqh5TXg41XDdhkgmbWc8efrqcJzq
         1oOkIosPTXBNv96ddikV/ywiwewaiwwrTCWvFKjd20ldpXhTOKAs2+8lLWdnNEkrvzco
         vgbBc37LmP6Xz6FJmPraWGg6EtEZBSMtigD4AtRncPySQFAHiV8LPb2jo4GjOFNHDoYv
         m9cfCdi1Amgvtz1F8wVyL2lJ0N0TcJLmybknKaAUKYjX+6Fpfzjb6WdL6IwE4rVlyLwS
         Mf/ypWIXFVLQxFdXMxO8zAIzxhZ7OaD/jUMY4QsPe/aDc93mSq902PnfqGNm2pf9QhU5
         x1jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034082; x=1797638882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc6pjEWRkhKUw8yIIZDG1doeMb+klbdwyr/dyJTwKhE=;
        b=2OWVgxBVfLOOGTRM99AUI7tqOxAYQQ6Aq729mnkxZA8ZM/IDjBB1eduIaHjGPzOcKZ
         41H6h3SdGI31cEvAHrkY/k47CjF22fx7urcijEknwnb814aID7RjiRROgA1dDu8OChYe
         Yqmj//26+7/U+o0T96WfPifLSsxSJ0JjFnnAyXTSna5RImY4jds0mfnGaNk5kG9N5K5a
         ybTdSN1QXQcsRE28nAcuvhZ2vEARq+eYDbbxxhdTvqlZx42Jk/8oIRxvNBUk89i2HIga
         hkC4IozrBnJJA84CD8gHMU2DvTcAi530gEkFQ7uLueMXWXv3D3HKoKCYnlj9Bxzj2GRV
         pDtA==
X-Forwarded-Encrypted: i=1; AL+hErEx/5jxGNJvskSmONVPbss953dCfV8pHU6CuwdGuLR/ZL/NYcPQC9n5ZiG4U7sOvfywRceP/SXJWpJsX4k5ttQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcE2X51FU5YIV/XE7QUWozvcw+fHgUNcDNvf0eGATX3pFGlpdG
	6B5wABaFhrR8e+FMe8uFg6nUdVNtV+DvTJIXbEApU2p6KVdvpFpdmzjrrZxiaJxSUp6ya9Zq3mI
	+N0nv5KMPOzOjkw==
X-Received: from pjkv8.prod.google.com ([2002:a17:90a:7788:b0:3b8:dc59:2938])
 (user=jiaqiyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3c92:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b8e06ec554mr158784a91.63.1797034081343;
 Fri, 11 Dec 2026 16:08:01 -0800 (PST)
Date: Sat, 12 Dec 2026 00:07:58 +0000
In-Reply-To: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000759.1879770-2-jiaqiyan@google.com>
Subject: [PATCH v1 1/2] mm/page_alloc: reject whole folio if it contains
 HWPoison page
From: Jiaqi Yan <jiaqiyan@google.com>
To: David Hildenbrand <david@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Wilcox <willy@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	David Rientjes <rientjes@google.com>, Jane Chu <jane.chu@oracle.com>, 
	William Roche <william.roche@oracle.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	James Houghton <jthoughton@google.com>, duenwen@google.com, boudewijn@delta-utec.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Jiaqi Yan <jiaqiyan@google.com>
Content-Type: text/plain; charset="UTF-8"

At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
becomes non-HugeTLB, and it is released to buddy allocator as a
high-order folio, e.g. a folio that contains 262144 pages if the
folio was a 1G HugeTLB hugepage.

This is problematic if the HugeTLB hugepage contained HWPoison
pages. __free_pages_prepare() only keeps an order-0 HWPoison page
out of buddy allocator; for a high-order folio, the raw HWPoison
page can be given out with its buddy pages and be reused by either
kernel or userspace.

Memory failure recovery (MFR) in kernel does attempt to take raw
HWPoison page off buddy allocator after dissolve_free_hugetlb_folio().
However, there is always a time window between
dissolve_free_hugetlb_folio() freeing a HWPoison high-order folio to
buddy allocator and MFR taking the raw HWPoison page off buddy
allocator. Worse, a free HWPoison HugeTLB folio can also be dissolved
outside of MFR, e.g. when shrinking the HugeTLB pool, and then nobody
takes its HWPoison pages off buddy allocator.

Another similar situation is when a transparent huge page (THP) runs
into memory failure but splitting it failed. Such THP is eventually
released to buddy allocator when its owning userspace processes are
gone, with some of its pages being HWPoison.

One obvious way to avoid these problems is to always check
PageHWPoison() when allocating pages, which check_new_pages() only
does if page sanity checks are enabled. However, it is against the
past efforts to reduce sanity check overhead [1,2,3].

Instead, keep HWPoison pages out of buddy allocator when freeing a
high-order folio. __free_pages_prepare() already walks through all
tail pages of a high-order folio to check and clear their flags, so
checking PageHWPoison() pages in that loop is cheap, as pointed out
by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
maintained for THP, this catches HWPoison pages in any high-order
folio, including dissolved HugeTLB folios.

If any page is HWPoison, then after all checks pass and the folio's
metadata (page owner, page table check, alloc tag) is reset,
__free_pages_prepare() returns false, so the whole folio is kept out
of buddy allocator, like what it does to an order-0 HWPoison page.
Sanitizing (e.g. page poisoning and init_on_free) is skipped too, so
nothing writes to the HWPoison pages.

Leaking the whole folio is intended. For a 1G HugeTLB hugepage, one
memory error now costs 1G of memory instead of a 4K page. HugeTLB
already leaks a hugepage on purpose when its raw error pages are not
known reliably (raw_hwp_unreliable). Handing out a page with an
uncorrectable memory error may crash the kernel or corrupt user data,
so reliability is preferred over memory efficiency here. To reduce
the cost of leaking the whole folio, future work can free its healthy
pages to buddy allocator and isolate only the HWPoison pages, like
what [5] proposed.

As a result, memory_failure() can no longer take the raw HWPoison
page off buddy allocator after dissolving a HugeTLB folio, as it is
not in buddy allocator. For a free HugeTLB folio, or an anonymous one
that becomes free after being unmapped, try_memory_failure_hugetlb()
and me_huge_page() call __page_handle_poison(), which dissolves the
folio and then calls take_page_off_buddy(). take_page_off_buddy()
would always fail, and memory_failure() would report MF_FAILED. So
these two callers now only call dissolve_free_hugetlb_folio(): once
the folio is dissolved, its HWPoison page can't be reused, and
MF_RECOVERED is reported. The raw HWPoison page no longer holds a
refcount, and unpoison_memory() only clears its PG_hwpoison, while
the folio stays leaked. Soft offline keeps using
__page_handle_poison(), because it marks a page HWPoison only after
dissolving the folio and taking the page off buddy allocator.

This commit message text was reworded with an AI assistant, then
reviewed and edited by me. The code changes are my own, but they
are reviewed by the AI assistant.

[1] https://lore.kernel.org/linux-mm/1460711275-1130-15-git-send-email-mgorman@techsingularity.net
[2] https://lore.kernel.org/linux-mm/1460711275-1130-16-git-send-email-mgorman@techsingularity.net
[3] https://lore.kernel.org/all/20230216095131.17336-1-vbabka@suse.cz
[4] https://lore.kernel.org/linux-mm/8e48c288-2183-4d58-b69d-5f78344b5da5@kernel.org
[5] https://lore.kernel.org/linux-mm/20261110053331.2708996-3-jiaqiyan@google.com

Suggested-by: David Hildenbrand <david@kernel.org>
Assisted-by: Antigravity:claude-opus-5-5
Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
---
 mm/memory-failure.c | 20 ++++++--------------
 mm/page_alloc.c     | 10 ++++++++++
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index b215312f261b..8ab5204a7c4b 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -1200,16 +1200,12 @@ static int me_huge_page(struct page_state *ps, struct page *p)
 		folio_unlock(folio);
 		/*
 		 * migration entry prevents later access on error hugepage,
-		 * so we can free and dissolve it into buddy to save healthy
-		 * subpages.
+		 * so we can free and dissolve it. The free path keeps the
+		 * whole folio out of the buddy allocator.
 		 */
 		folio_put(folio);
-		if (__page_handle_poison(p) > 0) {
-			page_ref_inc(p);
-			res = MF_RECOVERED;
-		} else {
-			res = MF_FAILED;
-		}
+		res = dissolve_free_hugetlb_folio(page_folio(p)) == 0 ?
+			MF_RECOVERED : MF_FAILED;
 	}
 
 	if (has_extra_refcount(ps, p, extra_pins))
@@ -2150,12 +2146,8 @@ static int try_memory_failure_hugetlb(unsigned long pfn, int flags)
 	 */
 	if (res == MF_HUGETLB_FREED) {
 		folio_unlock(folio);
-		if (__page_handle_poison(p) > 0) {
-			page_ref_inc(p);
-			res = MF_RECOVERED;
-		} else {
-			res = MF_FAILED;
-		}
+		res = dissolve_free_hugetlb_folio(page_folio(p)) == 0 ?
+			MF_RECOVERED : MF_FAILED;
 		return action_result(pfn, MF_MSG_FREE_HUGE, res);
 	}
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 15ff5c1feef4..031163c1da41 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1320,6 +1320,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 	bool init = want_init_on_free();
 	bool compound = PageCompound(page);
 	struct folio *folio = page_folio(page);
+	bool has_hwpoisoned = false;
 
 	if (fpi_flags & FPI_PREPARED)
 		return true;
@@ -1376,6 +1377,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 			folio->_nr_pages = 0;
 #endif
 		}
+		has_hwpoisoned |= PageHWPoison(page);
 		for (i = 1; i < (1 << order); i++) {
 			struct page *tail_page = page + i;
 
@@ -1394,6 +1396,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 				}
 			}
 			tail_page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+			has_hwpoisoned |= PageHWPoison(tail_page);
 		}
 	}
 	if (folio_test_anon(folio)) {
@@ -1418,6 +1421,13 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 	page_table_check_free(page, order);
 	pgalloc_tag_sub(page, 1 << order);
 
+	/*
+	 * Keep the whole folio out of the buddy allocator
+	 * when any page is HWPoison.
+	 */
+	if (unlikely(has_hwpoisoned))
+		return false;
+
 	if (!PageHighMem(page) && !(fpi_flags & FPI_NOLOCK)) {
 		debug_check_no_locks_freed(page_address(page),
 					   PAGE_SIZE << order);
-- 
2.56.1.987.g2ec0ab4260-goog

