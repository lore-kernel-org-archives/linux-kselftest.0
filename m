Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034082;
	b=sY1hdnRjJCiZvyg76gqEmeMwcQ9JCr5pVwkPXsAZ6PKX2J/0+nGhUhuAfRSZlWJpvqgN
	 EfNLVmMAHNn2PRtCIRg0ho4/4QcAvgQRlNurnO2Z55oXQel44l9bIqdBqDlwbxCTv/fun
	 wwjzGxLpsioPSUE/UQHEaZNfcLaXn7qdEQX65WR3poTi+wQi1EZAIUgPQ1+tkHBXSZof5
	 roTt0JpURcVqS2Mq6p6ZpI/BvmVUdyks9zTjWR2fLQHMATVOAFuZ1s8uIi58AqUlpZpHd
	 HYqomZOEpKzNgx4pJFgLQ996wbnrLuzXLhsFvhbXgXJqy3+9Yp1t/vSh29RhpsD6Lnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wiX3/aMieY8nFRbGM3j+1Og6YROLTwec7tABPnZJXF0=;
	b=XZmdGWox/2OOjgVkbtjqjTUP+/NPEHuT6uIzU+P944pd7CGQjzaQ+Mn/caMMO7sWnI81
	 WC4py/BeSkP8KvmM88DT2cIJWrdIXX0r170HH+N5Kk52g5N4zdp50L6c9+lz736b//oGp
	 zsY59uuzPlJtFfbnbm6chJk1JwwjbaYaOLU2tNTUg1qjMXajNCCBClYJgrO6WYWUzOvud
	 etiGU9I0RE1sdwKTfxaB7/FjjyDLpBdG33GcyMhft0enHXl1r8NCTaXMap5sqdFkkOb77
	 ttWT/y+cXi4mcMPpGKsZnkHqxIv+QkMwZDl771AzvwqtB0F0pg2BKv9MkImMrkPM8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jiaqiyan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="SxyRlut/";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7A6606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 00:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jiaqiyan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SxyRlut/
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b85f5db031so1160922a91.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797034081; x=1797638881; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wiX3/aMieY8nFRbGM3j+1Og6YROLTwec7tABPnZJXF0=;
        b=SxyRlut/j6AUMCuuSXnFNfi1Xu5hYJJPcYpkaCnGkSQ1eVGJ94/uODwG3qLctH+RPL
         /pRNjnKMmDNgitU/uWV8yRa1VktPw9+q4eRj+unzgynrrc9QW0MivOFQCC7+wezmSYmt
         gfMmoMIkr1sxraWc+ioYuZDUd2cT/1E6SFTuhXW+kXZUzPtvZnS4QE0qWnO596l7l+Et
         cNRDZNE6CkfcZDX46OGngJ9oV+fKdjkeJiBR4RjJ02ND+9rcYPOpOjoI0gsxJa0orxHk
         rlrlvQ0NimMJ7AUdTJB6MuIrWLJBj2Q+7Wvz1Ww5jg4NPsPJ7aNDm2fT1uZguWsru/UY
         tOzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034081; x=1797638881;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wiX3/aMieY8nFRbGM3j+1Og6YROLTwec7tABPnZJXF0=;
        b=ltAUscVWhBH1tTONAegWS4kboxlAIgQOO540QyhEnpQfCyXyi3PcJh2lRZHEIFhiyV
         3QtOPdGCazxTyais8AioXNg2kAoczrZJ3vOUeef0E50fxblWQuiR5naG/rebKzRj/kg7
         0AEdii7HkuiAgEXR23uzDhkn7CKL4QM7cOFehCoi4uHhCmfwHYv2YZz6oT8JCZW4zCkT
         wa1QTy6w2ZkqGY8cJSmqGbg9BzoetmqRRrcVFfDtszfMqsJmjrg/1jWYTVch8b1tN3EM
         o9rduq+LBjCNRgcr9Bcb3JOWk608BplMcyj5idFpQBXpSsBhxu+DRLt8j7xlIG8t3iWn
         OafQ==
X-Forwarded-Encrypted: i=1; AL+hErFV8qHKZ52FUoAwZFBoTAIHMp0X7QA8j4FDkhRfoeyq5eYtNZqUBdI51RFGZeYugngArVFowXvWLhuI44OnBRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtPjCLC834/1dLvuVWYI0/ThlkR0w/lu8wXuKj3VoRFxn4byO4
	sc84ewOOg/fhlIqcp7FNAAeNh4Epjb2L+N239UKggHgAYET5ewk8+V+oCawf3j+R7KgySgDd8uh
	05wRWLNZqltfW7w==
X-Received: from pjje6.prod.google.com ([2002:a17:90a:6306:b0:3b4:119b:5835])
 (user=jiaqiyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5690:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b8ba7d7237mr3585541a91.44.1797034080569;
 Fri, 11 Dec 2026 16:08:00 -0800 (PST)
Date: Sat, 12 Dec 2026 00:07:57 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000759.1879770-1-jiaqiyan@google.com>
Subject: [PATCH v1 0/2] Buddy allocator rejects high-order folio with HWPoison page(s)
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

When a high-order folio is freed, __free_pages_prepare() only keeps an
order-0 HWPoison page out of the buddy allocator. A high-order folio
that has HWPoison pages goes to the buddy allocator as is, and its
HWPoison pages can be handed out again, to either the kernel or
userspace. This happens at least when:

- A HugeTLB folio with HWPoison pages is dissolved, either by
  memory_failure(), which then races to take the raw HWPoison page off
  the buddy allocator, or outside memory_failure(), e.g. when shrinking
  the HugeTLB pool, where nobody takes it off.

- A THP fails to be split by memory_failure() and is freed later, when
  its owners are gone.

This series is the fix part split out of "Only free healthy pages in
high-order folio" v7 [1], as suggested by David [2]: instead of freeing
the healthy pages of such a folio, keep the whole folio out of the
buddy allocator.

Patch 1 checks PageHWPoison() pages in the loop where
__free_pages_prepare() already checks every tail page of a high-order
folio, and if there is any, returns false after the folio's metadata
is reset, without sanitizing the pages. Since the raw HWPoison page of
a dissolved HugeTLB folio no longer reaches the buddy allocator,
memory_failure() reports MF_RECOVERED once dissolve_free_hugetlb_folio()
succeeds, instead of trying take_page_off_buddy() and reporting
MF_FAILED.

Patch 2 adds an anon_hugetlb testcase to selftests/mm/memory-failure,
which checks that MADV_HWPOISON recovers, and that the whole hugepage
leaves the HugeTLB pool without any of its pages reaching the buddy
allocator.

Intended leak
=============

Keeping the whole folio out of the buddy allocator leaks it: one memory
error now costs the whole folio, e.g. 1G for a 1G HugeTLB hugepage,
instead of one 4K page. This is intended. HugeTLB already leaks a
hugepage on purpose when its raw error pages are not reliably known
(raw_hwp_unreliable), and handing out a page with an uncorrectable
memory error, which may crash the kernel or corrupt user data, is much
worse than losing the memory. Recycling the healthy pages of such a
folio is left for future work on top of this series, reworking what
v7 [1] proposed.

HugeTLB pages from hugetlb_cma
==============================

This also applies to HugeTLB pages allocated from hugetlb_cma: they
are compound, so cma_release_frozen() frees them with
free_frozen_pages() as one high-order folio, and the whole folio is
kept out of the buddy allocator.

cma_release_frozen() still clears the whole range in the CMA bitmap,
as it does today when only the raw HWPoison page is taken off the
buddy allocator. hugetlb_cma only serves gigantic page allocations,
so the CMA range containing a HWPoison page was already unusable, and
still is with this series: a later cma_alloc() may pick the range,
but alloc_contig_frozen_range() fails in test_pages_isolated() with
-EBUSY, and cma_range_alloc() moves on to the next range. CMA never
hands out the HWPoison page or the leaked pages. The failed attempt
is actually cheaper than before: no page in the range can be in use,
so there is nothing to migrate, and
__test_page_isolated_in_pageblock() stops at the first pfn instead of
at the HWPoison page.

Similarly, cma_release_frozen() adds the whole range back to
cma->available_count, as /sys/kernel/mm/cma/<name>/available_pages.
The value is the same before and after this series, so the
"count > cma->available_count" early exit in cma_range_alloc()
behaves the same too. What changes is how far it is from the memory
that is actually free: for each HWPoison folio, it over-reports by
the number of HWPoison pages today, and by the whole folio
(262144 pages, i.e. 1G, for a 1G hugepage) with this series.
/proc/meminfo's CmaFree only counts pages in the buddy allocator,
so it remains accurate.

Known regression: memory hot-remove
===================================

Although simpler than [1], this series regresses offlining a memory block
that contains a HWPoison folio.

Today, the folio is freed to the buddy allocator, and either
memory_failure() takes the raw HWPoison page off it, or for a THP the
HWPoison page sits in a free buddy page. offline_pages() handles such
a block fine: start_isolate_page_range() and test_pages_isolated() treat
a HWPoison page as removable in PB_ISOLATE_MODE_MEM_OFFLINE, and
__offline_isolated_pages() skips it and takes the rest off the buddy
allocator.

With this series, the healthy pages of the leaked folio have a refcount
of 0, and are neither in the buddy allocator nor HWPoison. They pass
start_isolate_page_range() (a page with a refcount of 0 is considered
movable), and scan_movable_pages() finds nothing to migrate, but
__test_page_isolated_in_pageblock() stops at the first of them, so
test_pages_isolated() fails with -EBUSY. offline_pages() then retries
scan_movable_pages(), dissolve_free_hugetlb_folios() and
test_pages_isolated() until signal_pending() lets it back off, or
retries forever for a caller that never gets a signal.

A possible fix is to mark each healthy page of the leaked folio
PageOffline with a refcount of 0, and remove them from the managed
pages, when __free_pages_prepare() rejects the folio. That is what
memory offlining expects from pages that a driver (e.g. a balloon)
took away: scan_movable_pages(), test_pages_isolated() and
__offline_isolated_pages() skip PageOffline pages with a refcount of 0
in PB_ISOLATE_MODE_MEM_OFFLINE, while alloc_contig_range() still never
hands them out. It is not part of this series, to keep the fix small,
and because it gives PageOffline a new user that is not a driver.

Recycling the healthy pages of the folio and isolating only the
HWPoison pages (the aforementioned future work [1]) also avoids this
regression, as offlining then sees the same free buddy pages and
isolated HWPoison pages as today.

I will appreciate feedback on this.

Testing
=======

On an x86_64 host, with this series on top of mm-unstable:

- selftests/mm/memory-failure, all testcases, with
  vm.hugetlb_optimize_vmemmap=1 and =0 (2M default hugepage size):
  11 passed, 1 skipped (madv_soft.anon_hugetlb, soft offline is not
  covered by the new test).

- memory_failure.madv_hard.anon_hugetlb, 20 runs in a row, each leaking
  a 2M hugepage.

[1] https://lore.kernel.org/linux-mm/20261110053331.2708996-1-jiaqiyan@google.com
[2] https://lore.kernel.org/linux-mm/b6e83318-7964-45a5-8fca-5ff9c755d5a3@kernel.org

Jiaqi Yan (2):
  mm/page_alloc: reject whole folio if it contains HWPoison page
  selftests/mm: add hard memory failure anonymous HugeTLB test

 mm/memory-failure.c                         | 20 ++---
 mm/page_alloc.c                             | 10 +++
 tools/testing/selftests/mm/memory-failure.c | 95 ++++++++++++++++++++-
 tools/testing/selftests/mm/vm_util.h        |  2 +
 4 files changed, 109 insertions(+), 18 deletions(-)

base-commit: 0ea6dc8c4a2192227ec25768625686b8fcd5cb09

-- 
2.56.1.987.g2ec0ab4260-goog

