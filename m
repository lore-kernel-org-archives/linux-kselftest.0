Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216983;
	b=jQ/23FgUHRpjmQojf7c2Tsx7XJ8CaeITzPosK8BJqc+r2lH879Qz0gI8M2fhCKjwprUT
	 CkAQKKuxVqYRuBU/cxc+m4x6FNCp/Vk9cOJN81KYcbZn/NMuMUe1VAZQizKdzn1GXWOIm
	 qXTXDgJpXTWmYRF5PzBwyoNY53JMdsoRlNRXspuNyIGa1xgRtiOmxEp/qBUZ0bBP5MPee
	 xtw1kxNQ3x2Dsib7QyLSzwXkWRJrb3xRs1b2ofKcdY0TAt4YX/JelAvqqafYKn2fChTKo
	 94jeQEExGGfA84dNVOoOC2q4CEbIu9s+J8/kr+YAnqsNbVdRXYbYjT9nDwRrTVe47hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216983;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aCvcTxLwzlT5tojSd5scraWC35wtU5JwaE2cOZ43Mx8=;
	b=BucBPxmV5QuLFSrekikHKYejsdOt3X1JF1mt1UW0w7cZxs98c4XT1ThuxWO71owFwNKZ
	 GF1sN8fSqGS1lCybdGi3X050/cpwWy2i2mMODQBWhSibWzNTAl45CzvnS18NpO1blj7u3
	 Sv7wNW3KOxPPZGPT5giI0IaaqAh9S22J1ZiOEBkib2C88GXIaqHvQF1Parc4dtB6r84QM
	 mhzB5QzmJDmfr0H5Ph3waQ8rh+V1SbylWFgrwGoEXHSiLuu7UVK1fYGqAoDkt5nbeSy+R
	 OMPSNkOWdVkJ8LM5tu4VbxAtMI7XcLSyHYUCOKFDaije6ydGCSzhMvOFcQdZdfk249Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhPggpBY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1847260A5BE3;
	Mon, 14 Dec 2026 02:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhPggpBY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216982;
	b=fhtWFSpnmQYuoJiTbuiQiVofvpX7kRyA/6BCCgPQW2SZMst+VT5h+k8oKpqpCpu5Xgbr
	 6pvoAivtEq5Yw6hvE0iD+2fzvpgEVOKTh1SHoDY87tnq7jKoO4SYLYWpRIBSYa44xB0SW
	 dgu6TuEuqVzR47/Z4JVWUl2A349vVq0QuIxt9oTr30qKnNPUzFaR9TkTf8aCyfrEhT2wv
	 zxaEmtsaRsJs8evELpIghKUO1/07PskcWrHmIVhwNxtjXWWzXOyapRZjnahXnkZ2OU4ip
	 X0G02q7SAoa979lsTnzcOTDw/Hu64dfBm8DMhPfoazpEr9DBrDaxhcBzYMSWELxVFZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aCvcTxLwzlT5tojSd5scraWC35wtU5JwaE2cOZ43Mx8=;
	b=HGVXyLENHampbv+43DeSpJ8D9cGkpGnZFUgelBpR3xEQQjKCNRz5O7Ca9Bkz+D4Sg80D
	 +8ZuPtjkx+ItwKGLAyhYS9T1VtHe73Ut46SW//WVbhUeNcaTnLKcnOzwPyvhkVRpvA7te
	 F9zIA1yhL0ESq5PL+KuoGlrqhe//8KdcWNLKsSGAp2XDLmBvlwV7ZC7lqi0Pm0S9b2gz6
	 iTugjxI+fgdkHrFmvyJkjslz2pz9U2tVj7TqCnRVmWQsu4+dm2FHJ2HG1vu05idpfOOWc
	 nwe14f6pVQwHiBHjxCOZ5mdyZOy09x0UC/FcJ9fokcUPTe0dxdPOmE59eMSYkythrTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 332EB1F0157C;
	Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216982;
	bh=aCvcTxLwzlT5tojSd5scraWC35wtU5JwaE2cOZ43Mx8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bhPggpBY+z9rRZJJWrWFPvd1r8rda8FOeH9AIBgIrxUV9hSfzRI6NVFThyqPho1U7
	 2pioBUAIsj1PeIUdOjltqyz4bZqfjW9/StvhfZ2/eRzp/U72H4wKRFcNLvJBQsEgJ0
	 pxK7U8i9rWftkCIvkYCBsnE8zL4UMtvoccY+zPwO40yiDaZUi3DXKurwhOZ+anKVIW
	 j6sPYZFeXiSLWtWv0N9+1dOl9VkK0tdJQog7r+k/yVQD+VNvjBNdd7d9H/blbjv1og
	 Dq3UxW6PpJkoHXIl4bm09/ecY4v0NRB/Nu1FEqu0c/y7e5+xndyGSNwsDnuWhLOtaM
	 9RzNMPQDXuNIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C223538BF;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:17 -0800
Subject: [PATCH RFC 16/21] selftests/mm: add HugeTLB page pin outliving
 file close test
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
Message-Id: <20261213-hugetlb-accounting-v1-16-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=11463;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=l0dkUskYo8zFpnQdKf14J/o4J0dwXzBnqacwXOR6smc=;
 b=U4no9hH4ZHOx2htxL4kl8OpJ7O+wS7Bqi7CQddba1kD6vAFbeNF/F9IjOwsIDOI1q7GwP1SQK
 BcUGSOwa21HDkI5KhfMVFamXFhOaFPk3Vyuq7/qsn6JaUm9GILBD6qF
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Track detached pinned folios in the reference model and kernel helpers
so pipe-based pins can be transferred out of a destroyed mapping while
the subpool remains mounted.

Add a test across all five subpool variants verifying that a pinned
folio outliving file close and unlink remains accounted against the
mounted subpool and refills the minimum-size floor when unpinned.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/mm/hugetlb_accounting_kernel.c       | 53 ++++++++++++++++++-
 .../selftests/mm/hugetlb_accounting_kernel.h       |  6 +++
 .../selftests/mm/hugetlb_accounting_model.h        | 59 +++++++++++++++++++---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 +++++++++++++++++
 4 files changed, 154 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
index 3c357ed3ef1b6..96fc8685925d8 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
@@ -66,6 +66,10 @@ int kernel_init_system_state(struct kernel_system_state *ksys,
 		return -ENOMEM;
 
 	ksys->h->hpage_size = hpage_size;
+	for (err = 0; err < MAX_PIN_PAGES; err++) {
+		ksys->h->detached_pin_pipes[err][0] = -1;
+		ksys->h->detached_pin_pipes[err][1] = -1;
+	}
 	return 0;
 }
 
@@ -104,8 +108,16 @@ void kernel_cleanup_system_state(struct kernel_system_state *ksys)
 			kernel_unpin_pages(ksys, ksys->rm->pinned_pages);
 		kernel_destroy_resv_map(ksys);
 	}
-	if (ksys->spool)
+	if (ksys->spool) {
+		if (ksys->spool->detached_pinned > 0) {
+			long nr = ksys->spool->detached_pinned;
+
+			kernel_unpin_detached_pages(ksys, nr);
+		}
 		kernel_umount_subpool(ksys);
+	}
+	if (ksys->h && ksys->h->detached_pinned > 0)
+		kernel_unpin_detached_pages(ksys, ksys->h->detached_pinned);
 	free(ksys->h);
 	ksys->h = NULL;
 }
@@ -124,6 +136,7 @@ int kernel_mount_subpool(struct kernel_system_state *ksys,
 	spool = calloc(1, sizeof(*spool));
 	if (!spool)
 		return -ENOMEM;
+	init_pin_pipes(spool->detached_pin_pipes);
 
 	strcpy(spool->mount_dir, "/tmp/hugetlb_acct_XXXXXX");
 	if (!mkdtemp(spool->mount_dir)) {
@@ -228,6 +241,20 @@ int kernel_destroy_resv_map(struct kernel_system_state *ksys)
 		rm->fd = -1;
 	}
 
+	if (rm->pinned_pages > 0) {
+		int (*dst)[2] = ksys->spool ? ksys->spool->detached_pin_pipes :
+				ksys->h->detached_pin_pipes;
+		long *dst_cnt = ksys->spool ? &ksys->spool->detached_pinned :
+				&ksys->h->detached_pinned;
+		long i;
+
+		for (i = 0; i < rm->pinned_pages; i++) {
+			dst[*dst_cnt][0] = rm->pin_pipes[i][0];
+			dst[*dst_cnt][1] = rm->pin_pipes[i][1];
+			(*dst_cnt)++;
+		}
+	}
+
 	ksys->rm = NULL;
 	free(rm);
 	return err;
@@ -429,3 +456,27 @@ int kernel_unpin_pages(struct kernel_system_state *ksys, long nr_pages)
 	close_pin_pipes(rm->pin_pipes, &rm->pinned_pages, nr_pages);
 	return 0;
 }
+
+int kernel_unpin_detached_pages(struct kernel_system_state *ksys, long nr_pages)
+{
+	if (nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	if (ksys->spool) {
+		if (nr_pages > ksys->spool->detached_pinned)
+			return -EINVAL;
+		close_pin_pipes(ksys->spool->detached_pin_pipes,
+				&ksys->spool->detached_pinned, nr_pages);
+	} else if (ksys->h) {
+		if (nr_pages > ksys->h->detached_pinned)
+			return -EINVAL;
+		close_pin_pipes(ksys->h->detached_pin_pipes,
+				&ksys->h->detached_pinned, nr_pages);
+	} else {
+		return -EINVAL;
+	}
+
+	return 0;
+}
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
index 99d2593622596..111fbed82e5a7 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
@@ -8,7 +8,9 @@
 #define MAX_PIN_PAGES 8
 
 struct kernel_subpool {
+	int detached_pin_pipes[MAX_PIN_PAGES][2];
 	char mount_dir[64];
+	long detached_pinned;
 	bool mounted;
 };
 
@@ -24,7 +26,9 @@ struct kernel_resv_map {
 };
 
 struct kernel_hstate {
+	int detached_pin_pipes[MAX_PIN_PAGES][2];
 	unsigned long hpage_size;
+	long detached_pinned;
 };
 
 struct kernel_system_state {
@@ -58,5 +62,7 @@ int kernel_allocate_unreserved_pages(struct kernel_system_state *ksys,
 int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_pin_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_unpin_pages(struct kernel_system_state *ksys, long nr_pages);
+int kernel_unpin_detached_pages(struct kernel_system_state *ksys,
+				long nr_pages);
 
 #endif /* _HUGETLB_ACCOUNTING_KERNEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index fcaba5612b319..ce0be310af920 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -41,6 +41,8 @@ struct model_subpool {
 	long used;
 	/* Allocated folios currently belonging to this subpool. */
 	long allocated;
+	/* Pinned folios detached from closed/unlinked files on this subpool. */
+	long detached_pinned;
 };
 
 struct model_resv_map {
@@ -59,6 +61,8 @@ struct model_hstate {
 	long nr_hugepages;
 	/* Total allocated folios currently in use in this hstate. */
 	long allocated;
+	/* Pinned folios from closed mappings with no subpool. */
+	long unpooled_detached_pinned;
 };
 
 struct model_system_state {
@@ -92,6 +96,7 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 	long resv_map_avail = sys->rm ? sys->rm->available : 0;
 	long total_resv = subpool_avail + resv_map_avail;
 	const struct model_hstate *h = sys->h;
+	long detached_pinned;
 	long subpool_used;
 	long total_free;
 
@@ -104,6 +109,8 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 	ASSERT_EQ(h->allocated + total_free, h->nr_hugepages);
 	ASSERT_LE(total_resv, total_free);
 
+	ASSERT_GE(h->unpooled_detached_pinned, 0L);
+
 	if (sys->spool) {
 		const struct model_subpool *spool = sys->spool;
 		long floor = subpool_min_floor(spool);
@@ -111,6 +118,8 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 		ASSERT_GE(spool->available, 0L);
 		ASSERT_GE(spool->used, 0L);
 		ASSERT_GE(spool->allocated, 0L);
+		ASSERT_GE(spool->detached_pinned, 0L);
+		ASSERT_LE(spool->detached_pinned, spool->allocated);
 		ASSERT_LE(spool->allocated, spool->used);
 		ASSERT_LE(spool->allocated, h->allocated);
 
@@ -120,14 +129,16 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 			ASSERT_LE(spool->used, spool->max_hpages);
 	}
 
+	detached_pinned = h->unpooled_detached_pinned +
+			  (sys->spool ? sys->spool->detached_pinned : 0);
 	if (sys->rm) {
 		ASSERT_GE(sys->rm->available, 0L);
 		ASSERT_GE(sys->rm->allocated, 0L);
 		ASSERT_GE(sys->rm->pinned, 0L);
 		ASSERT_LE(sys->rm->pinned, sys->rm->allocated);
-		ASSERT_EQ(sys->rm->allocated, h->allocated);
+		ASSERT_EQ(sys->rm->allocated + detached_pinned, h->allocated);
 	} else {
-		ASSERT_EQ(h->allocated, 0L);
+		ASSERT_EQ(detached_pinned, h->allocated);
 	}
 
 	subpool_used = sys->spool ? sys->spool->used : 0;
@@ -288,23 +299,26 @@ static inline int action_destroy_resv_map(struct model_system_state *sys)
 	struct model_subpool *spool = sys->spool;
 	struct model_resv_map *rm = sys->rm;
 	long unconsumed_resv;
-	long allocated;
+	long unpinned_alloc;
 
 	if (!rm)
 		return -EINVAL;
 
 	sys->rm = NULL;
 	unconsumed_resv = rm->available;
-	allocated = rm->allocated;
-	sys->h->allocated -= allocated;
+	unpinned_alloc = rm->allocated - rm->pinned;
+	sys->h->allocated -= unpinned_alloc;
 	if (spool) {
-		spool->allocated -= allocated;
-		spool->used -= unconsumed_resv + allocated;
+		spool->detached_pinned += rm->pinned;
+		spool->allocated -= unpinned_alloc;
+		spool->used -= unconsumed_resv + unpinned_alloc;
+	} else {
+		sys->h->unpooled_detached_pinned += rm->pinned;
 	}
 	free(rm);
 
 	subpool_return_availability(sys->h, spool,
-				    unconsumed_resv + allocated);
+				    unconsumed_resv + unpinned_alloc);
 
 	return 0;
 }
@@ -481,4 +495,33 @@ static inline int action_unpin_pages(struct model_system_state *sys,
 	return 0;
 }
 
+/* Mirrors unpinning detached folios after close/unlink. */
+static inline int action_unpin_detached_pages(struct model_system_state *sys,
+					      long nr_pages)
+{
+	struct model_subpool *spool = sys->spool;
+
+	if (nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	if (spool) {
+		if (nr_pages > spool->detached_pinned)
+			return -EINVAL;
+		spool->detached_pinned -= nr_pages;
+		spool->allocated -= nr_pages;
+		spool->used -= nr_pages;
+	} else {
+		if (nr_pages > sys->h->unpooled_detached_pinned)
+			return -EINVAL;
+		sys->h->unpooled_detached_pinned -= nr_pages;
+	}
+	sys->h->allocated -= nr_pages;
+
+	subpool_return_availability(sys->h, spool, nr_pages);
+
+	return 0;
+}
+
 #endif /* _HUGETLB_ACCOUNTING_MODEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 1ee54cbceb951..aa05d2073ab19 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -767,4 +767,49 @@ TEST_F(accounting, shared_pin_and_unpin)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test pinned shared folio outliving file close and unlink while the
+ * subpool remains mounted. The detached folio stays accounted against the
+ * subpool until unpinned, at which point it refills the subpool floor.
+ */
+TEST_F(accounting, shared_pin_outlives_file)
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
+	/* Reserve, fault, and pin 1 page. */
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
+	/* Close + unlink: folio survives as detached pin on mounted subpool. */
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Unpin detached folio: frees folio and refills subpool floor. */
+	ASSERT_EQ(kernel_unpin_detached_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unpin_detached_pages(&self->sys, 1), 0);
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


