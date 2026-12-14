Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216981;
	b=H4GEzaYbbFGnedz5gK0/n4JIT9C6uETUaYQEzK2/BRkscU9ts58HBZzVdQwp7sP1AUyb
	 r9Ola+kw0G+6we/XPzhmTidqMryo5QiWMXaOWXmR1Kme6mFiISC/QsF6OPLwF2T3cG82y
	 +JEfD9FxTOW6dx0UEk3d4JuLb0WFSQCqKnx76Og/TM0VjiNof9U/O/mKagwn93qcFaOIk
	 4pr0lL2p0xJhShfO2a8QZUAQwYBMP6PKC5k8Ck6Z7BjouzRCljqQ12jH2oIOx1bMoinSt
	 wVsyh0cn4VlkxWzMs+/XHGnvl0k21nErOc+laLFmx25o6PzAV/0YGjkLdI7+VC0e23A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216981;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0r5nDDioY86AH8iuoBqJ35tGbXgYnwktJeusy41295E=;
	b=2UAz0fGj6Dfe+ttnznZ8Pd3aTL3zD2tNrE9wxsTU2eFVGpqvomHR0ViJzdZFCr9WnGB8
	 azrtBtnQDgn/UhS5ko7pk7kreE7ii50efOUWBFI8XOojswPRBdzuzAzGayuEGRXUNJ6CR
	 cYBmUTSuCh4dU8PbbMaObUmYG3MVe6h4u1H/jy4RjzlirL7Kih+v5l38FOGNmNkjQHCGs
	 21KuCo1N6HVA7r0CTkydVobxG3Eii++wbjV5H5b2vaCkK4BzCJREWQU0yPJc1WohE8jP9
	 7PIZQpMkoiDZdFh1jH/eB8tHdv+6P/gGAE3vx9zLqaVhlG1dTSVK7FyaVGVTAFwH8tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ee52q17D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED860A382D;
	Mon, 14 Dec 2026 02:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ee52q17D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216981;
	b=mf4wQItDpI8UQV1alq8HDCQgxoGGjO8BfqTMl0ZJkb97of5uF2Uo4AwTkIkY8brJ25XK
	 5ehkQ2ZMsFbqNOoJhpNYxWTm2Ar8H0GJraRlWE5ShX235zpTsj5Y8PbYeLB47sxDqGenL
	 jz6hUAXY0PSLnQFuy8mn7OS6gbWPv+Vry/0TDHjLp9ubUQ0myaqZxQRLY3QvsPldTcFwB
	 u3AskLHXRfeT5zDc4wDmq39KJYbyOJpIZ0gJUnceywOkLSFeAUVbz4v/K947sEDJnf1HL
	 1FwniyqDgNtwPsrmidvmpLK+LvtCifDB++bqBEAyjAKqJVqcV7PgXYX8uxNPOsjrleA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0r5nDDioY86AH8iuoBqJ35tGbXgYnwktJeusy41295E=;
	b=SSWsJnqT1/cJKxpYzST12FAipFG+/+ZOx5bNRNrnApbxyh4KUrcQcuGFu0ezJwqQI4IV
	 hG4vQeBOO/q3nL+GtSf25/y8SE4l3BRakAnl0AhwPxVwocXq/jiyP4uNT6tz0jPnCM1TZ
	 6wSreZS9KX0yE0efQyulIykNPET2YV0tft5DjI8rzUnAF/F5ANS03L+Mx2omeFsuSQnNj
	 Fn8C00tBUiq7ziTs/RyHzDVPgKPyi/WuPKoMoLMPy0aHvMmJTyI0T9w5LDDaHPiAwjEBk
	 JfW5MSCe4ooXaUqJGSzhC1kfvVtMR8OcJDs4j8CkifI0uPlSrV0bDLD41dyCovf6RXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 308FF1F01568;
	Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216981;
	bh=0r5nDDioY86AH8iuoBqJ35tGbXgYnwktJeusy41295E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ee52q17DGB1+lYBZWXACiKZLxmzyH/ixQszkh17K50uhgdDHyrqVBZ1hJjUGEPBey
	 UT9WxSWUryZ0Uz4orLzAElYJ62qygTZr15nIE/vg3uxR/U13/1jZlyaLo5TEel7eqs
	 yahZSJbdUxjmD+oQZPpcEG5gLyphcDTqqHyzyQ463OzlIrwF1eMyV7gdqe0ylZkHUL
	 ddeau0t+5VdEGYWXWQpZCpF/P6T9DYAKS6p/ZcmF4M6K/l6vSEWNEWLwR3Zd2eRal7
	 CK1Ta53DilotEBfgjSJVjnm+V2c351B+aRzpYGWP3Mk1Dx/35G6kHzVIxU47IyfwuP
	 VimuJOKoxRSDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33D00538BC;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:16 -0800
Subject: [PATCH RFC 15/21] selftests/mm: add basic HugeTLB page pin and
 unpin test
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-15-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, 
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kaitao Cheng <kaitao.cheng@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
 Zhao Li <enderaoelyther@gmail.com>, Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=9018;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=X60n77c3414LXgxdjh4HPpDBO8ygvnT3FdJOn9WVSoQ=;
 b=DNaX46oRYPOHdVdCYK8Aba9VVIknJJ9p3WnIQ7G2req+3Q+/VROhoX4TXt0Konl1+6J9OH/fN
 KjclyiFS+3IBPiaXqcSfR3Ow2w/d/szXjgqSqdT8UnL6hC7ipLHRJLJ
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Add open-mapping page pinning and unpinning support to the reference
model and kernel helpers so tests can verify that pinning a faulted
shared HugeTLB folio prevents premature freeing without altering
reservation or allocation counters.

Add a test across all five subpool variants that reserves, faults,
pins, and unpins a page while the mapping remains open.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/mm/hugetlb_accounting_kernel.c       | 84 +++++++++++++++++++++-
 .../selftests/mm/hugetlb_accounting_kernel.h       |  6 ++
 .../selftests/mm/hugetlb_accounting_model.h        | 34 +++++++++
 .../testing/selftests/mm/hugetlb_accounting_test.c | 42 +++++++++++
 4 files changed, 165 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
index 92faf5e8d3cbb..3c357ed3ef1b6 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
@@ -13,6 +13,7 @@
 #include <string.h>
 #include <sys/mman.h>
 #include <sys/mount.h>
+#include <sys/uio.h>
 #include <unistd.h>
 
 #include "hugetlb_accounting_kernel.h"
@@ -68,10 +69,41 @@ int kernel_init_system_state(struct kernel_system_state *ksys,
 	return 0;
 }
 
+static void init_pin_pipes(int pipes[MAX_PIN_PAGES][2])
+{
+	int i;
+
+	for (i = 0; i < MAX_PIN_PAGES; i++) {
+		pipes[i][0] = -1;
+		pipes[i][1] = -1;
+	}
+}
+
+static void close_pin_pipes(int pipes[MAX_PIN_PAGES][2], long *count,
+			    long nr_pages)
+{
+	long i;
+
+	for (i = 0; i < nr_pages; i++) {
+		int *p = pipes[*count - 1 - i];
+
+		if (p[0] >= 0)
+			close(p[0]);
+		if (p[1] >= 0)
+			close(p[1]);
+		p[0] = -1;
+		p[1] = -1;
+	}
+	*count -= nr_pages;
+}
+
 void kernel_cleanup_system_state(struct kernel_system_state *ksys)
 {
-	if (ksys->rm)
+	if (ksys->rm) {
+		if (ksys->rm->pinned_pages > 0)
+			kernel_unpin_pages(ksys, ksys->rm->pinned_pages);
 		kernel_destroy_resv_map(ksys);
+	}
 	if (ksys->spool)
 		kernel_umount_subpool(ksys);
 	free(ksys->h);
@@ -152,6 +184,7 @@ int kernel_create_resv_map(struct kernel_system_state *ksys)
 	rm = calloc(1, sizeof(*rm));
 	if (!rm)
 		return -ENOMEM;
+	init_pin_pipes(rm->pin_pipes);
 
 	snprintf(rm->file_path, sizeof(rm->file_path), "%s/testfile",
 		 ksys->spool->mount_dir);
@@ -347,3 +380,52 @@ int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages)
 	rm->allocated_pages -= nr_pages;
 	return 0;
 }
+
+int kernel_pin_pages(struct kernel_system_state *ksys, long nr_pages)
+{
+	long base_page_size = sysconf(_SC_PAGESIZE);
+	struct kernel_resv_map *rm = ksys->rm;
+	long i;
+
+	if (!ksys->h || !rm || rm->mapped_addr == MAP_FAILED || nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages > rm->allocated_pages - rm->pinned_pages)
+		return -EINVAL;
+	if (rm->pinned_pages + nr_pages > MAX_PIN_PAGES)
+		return -ENOSPC;
+
+	for (i = 0; i < nr_pages; i++) {
+		size_t off = (rm->pinned_pages + i) * ksys->h->hpage_size;
+		struct iovec iov = {
+			.iov_base = (char *)rm->mapped_addr + off,
+			.iov_len = (size_t)base_page_size,
+		};
+		int *p = rm->pin_pipes[rm->pinned_pages + i];
+
+		if (pipe(p) < 0)
+			return -errno;
+		if (vmsplice(p[1], &iov, 1, 0) < 0) {
+			int err = -errno;
+
+			close(p[0]);
+			close(p[1]);
+			p[0] = -1;
+			p[1] = -1;
+			return err;
+		}
+	}
+
+	rm->pinned_pages += nr_pages;
+	return 0;
+}
+
+int kernel_unpin_pages(struct kernel_system_state *ksys, long nr_pages)
+{
+	struct kernel_resv_map *rm = ksys->rm;
+
+	if (!rm || nr_pages < 0 || nr_pages > rm->pinned_pages)
+		return -EINVAL;
+
+	close_pin_pipes(rm->pin_pipes, &rm->pinned_pages, nr_pages);
+	return 0;
+}
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
index a6ba479b06ae0..99d2593622596 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
@@ -5,14 +5,18 @@
 #include <stdbool.h>
 #include <stddef.h>
 
+#define MAX_PIN_PAGES 8
+
 struct kernel_subpool {
 	char mount_dir[64];
 	bool mounted;
 };
 
 struct kernel_resv_map {
+	int pin_pipes[MAX_PIN_PAGES][2];
 	char file_path[128];
 	long allocated_pages;
+	long pinned_pages;
 	size_t mapped_size;
 	size_t file_size;
 	void *mapped_addr;
@@ -52,5 +56,7 @@ int kernel_allocate_reserved_pages(struct kernel_system_state *ksys,
 int kernel_allocate_unreserved_pages(struct kernel_system_state *ksys,
 				     long nr_pages);
 int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages);
+int kernel_pin_pages(struct kernel_system_state *ksys, long nr_pages);
+int kernel_unpin_pages(struct kernel_system_state *ksys, long nr_pages);
 
 #endif /* _HUGETLB_ACCOUNTING_KERNEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index a7c7449de17a2..fcaba5612b319 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -48,6 +48,8 @@ struct model_resv_map {
 	long available;
 	/* Allocated folios currently owned by this mapping/file. */
 	long allocated;
+	/* Subset of allocated folios pinned via get_user_pages / vmsplice. */
+	long pinned;
 };
 
 struct model_hstate {
@@ -121,6 +123,8 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 	if (sys->rm) {
 		ASSERT_GE(sys->rm->available, 0L);
 		ASSERT_GE(sys->rm->allocated, 0L);
+		ASSERT_GE(sys->rm->pinned, 0L);
+		ASSERT_LE(sys->rm->pinned, sys->rm->allocated);
 		ASSERT_EQ(sys->rm->allocated, h->allocated);
 	} else {
 		ASSERT_EQ(h->allocated, 0L);
@@ -391,6 +395,8 @@ static inline int action_free_pages(struct model_system_state *sys,
 
 	if (!rm || nr_pages < 0 || nr_pages > rm->allocated)
 		return -EINVAL;
+	if (nr_pages > rm->allocated - rm->pinned)
+		return -EBUSY;
 	if (nr_pages == 0)
 		return 0;
 
@@ -447,4 +453,32 @@ static inline int action_allocate_unreserved_pages(struct model_system_state *sy
 	return 0;
 }
 
+/* Mirrors pinning @nr_pages allocated folios via vmsplice / GUP. */
+static inline int action_pin_pages(struct model_system_state *sys,
+				   long nr_pages)
+{
+	struct model_resv_map *rm = sys->rm;
+
+	if (!rm || nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages > rm->allocated - rm->pinned)
+		return -EINVAL;
+
+	rm->pinned += nr_pages;
+	return 0;
+}
+
+/* Mirrors releasing @nr_pages pins while the mapping is still open. */
+static inline int action_unpin_pages(struct model_system_state *sys,
+				     long nr_pages)
+{
+	struct model_resv_map *rm = sys->rm;
+
+	if (!rm || nr_pages < 0 || nr_pages > rm->pinned)
+		return -EINVAL;
+
+	rm->pinned -= nr_pages;
+	return 0;
+}
+
 #endif /* _HUGETLB_ACCOUNTING_MODEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 4ed0f4b184e92..1ee54cbceb951 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -725,4 +725,46 @@ TEST_F(accounting, unreserved_alloc_global_oom)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test basic open-mapping pinning and unpinning of a faulted shared
+ * folio: reserve, fault, pin, and unpin 1 page while the mapping is
+ * open without altering reservation or allocation counters.
+ */
+TEST_F(accounting, shared_pin_and_unpin)
+{
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_pin_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_pin_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_unpin_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unpin_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_umount_subpool(&self->ksys), 0);
+	ASSERT_EQ(action_remove_subpool(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1.987.g2ec0ab4260-goog


