Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216979;
	b=H/zWTxZTNGb1v8EFlmDV0ilpApyLhSnW66Dr+ZdZ3+bSH483aeYPqsY/2y07mIx6hyUg
	 +0kZyLnW9RlDxButg34YOCdKf5eyLOxFngxdkQrgrI8SpWvx9Hr4xff7gnJWIzgHu4Kqr
	 KfyK6spoEoWJAUn/EMkuDekh2IUkoesuaaz0+umCiWV1sKhijxPVA+CRqjNIJTX5LoK+U
	 wodRcY4Cchpn1EcnaXAPqp0nYW4limMrmHeeFz9swePkJBuX1kiH9QYKnSG24I9SChEYM
	 3kQuSc+6V465UNHKRA2vkZO1jrOvgxShK2p15Z2g+hRPZbEY7KltHWzMdkq7bU3mTtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iljX9u4NbX72EGdvh3z1UwAbRnBB/S13hahFpfLoew4=;
	b=5NH5EKh8UoOVfVT7aagZM9SlJWnxZR0/zeUYpx/LnIj5YNs8xcged8Ot7F8GzMAndoNr
	 LxjE4IjZ0U06MS2JBG/gky5Nyx0W0Y+WfUEfEydYcuKjg6YO1W6KFtvBtcb46hh13BaQS
	 +iTY8T6Fy5TmQzXn+YhFP/Y1FBM5o6bq9u/uIyGK6fl/+xMlIAtrkWWOlPGDKkDc1uJ0c
	 sLdG/xhucuD/CEk0DJzlhwBAe91IR5PQ/zkHm/9aqHH/gXCGVByTL9slCuSHV21scDvnn
	 byHE6L1CDvM/gBAuDxO4IExgQx1XsWYvdt08mqNPHdHMfOKthMolNjgr5SmhvYYkF2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKvoHcRX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4300C606A6A5;
	Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKvoHcRX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216978;
	b=jzsYNxzN0NdKbpMBu7Glo6S6ZlWVrZMH87/wSya0+aSJw2Wvt+iZtr82ObIWTVjI58/y
	 6V1i00j4EtxlqQTMxPRq1Ckgrq38/ZyuzzLPEbJhsx9HeEaee5zTPpye7IUkeSHt1MKCo
	 rWBjriIz55KNQZRqgFdHB7u73x9OkgT0S2MCC0nT7BkIOggDLHuBoYb77EZGAoXibQxSK
	 uYnqNPsDbct0wpvAxvTEENEbtYEw7gHFBwotMAW1WmWORMeMKA5qgR3NsymvqsUZ/BfG1
	 4lsxXtyzk1WSUC9UbkrK2EawyBEHBJv9gJDFrLVMkuqAq8yuaL8AgS8uokRVAwh74rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iljX9u4NbX72EGdvh3z1UwAbRnBB/S13hahFpfLoew4=;
	b=OVpzQGd0WyNedi/icCPG8cSjtBgGaRSqwoFQUaQyrmlZx6858Qy0zw/PWiMTz9rINsTW
	 gImkWTx/gTkGE/4Ab2urpBOzV+zANQBW5v2LpbdNB67Wg3nL+JQaSqs4dXAotubEOK/CB
	 c4PrguKi3uc2GrOGA3eJuDTZ9fwZYsYKXxIHs0Tx8todRiLN5fooX33VG2PUYqpDdsyNx
	 32TuiBSXPm59/5rauv10ktolIUke1txo/HSiQod7dcr2RxFAegDu86RQMOvNaePIXDSe1
	 L54NSwBGdtHaEquL1Zx955miwyusDZ5OpMUoVbutS98An/OQhk5Ot4HEMcvkA6aq/+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 385EF1F01574;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216978;
	bh=iljX9u4NbX72EGdvh3z1UwAbRnBB/S13hahFpfLoew4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZKvoHcRXix1Y9+7P0+CXVihnoYNhmhcOQMUGhxg0mPqFS7C2WUQZnsmKE9fnCFOzc
	 ePOpsNnwzOC55+ZO5bCVldGvP6H6F8oAr1Lib/cVh8RIt3rOlCPplZqZPEc1Bpjxqd
	 M5ZbjhXwpcPkucq09bKOE0AwB1qUPsJeNFwxAb3PKRiH91izix4xFZrYtGkYCpvSY0
	 h3lZ4ZyT2hU19o6E7uAu5JLVznct+ODr+BOOomirRGUUujXANRm9kgGqxZMkqRSmF2
	 OiAopTWj2ks20udbW+VepQgJTVLvkQKA+yblbeOkxC//otqhxvRMuoyMhPsdJCvxQ4
	 aWSxylQJ2osQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20A4B538AA;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:11 -0800
Subject: [PATCH RFC 10/21] selftests/mm: add basic unreserved allocation
 and free HugeTLB test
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
Message-Id: <20261213-hugetlb-accounting-v1-10-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=5806;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=Ceaw2UhaRZdFI5uMNdzeJod7pETrdYaWgtxWArXJz9k=;
 b=FEQ20G2IjH0zIUu6a8/eMBwjSLFL60n1Bn0AbJwgLKu/hrJpoiPZw4QGwm27SHqWbZMEFUyM/
 kkJCmG66dFxBgadSBxFxUj9Rp6cYTw6C1kaGte0erXDwYeQi7H6T8p6
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Add unreserved allocation support to the reference model and kernel
helpers and verify basic within-floor unreserved allocation and full
free across all five subpool variants.

Unreserved allocations must consume subpool minimum-size reserves before
drawing from global availability and restore the subpool reserve floor
cleanly when the allocated page is freed.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/mm/hugetlb_accounting_kernel.c       | 20 +++++++++++
 .../selftests/mm/hugetlb_accounting_kernel.h       |  2 ++
 .../selftests/mm/hugetlb_accounting_model.h        | 41 ++++++++++++++++++++++
 .../testing/selftests/mm/hugetlb_accounting_test.c | 35 ++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
index 16b53c6150369..92faf5e8d3cbb 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
@@ -287,6 +287,26 @@ int kernel_allocate_reserved_pages(struct kernel_system_state *ksys,
 	return 0;
 }
 
+int kernel_allocate_unreserved_pages(struct kernel_system_state *ksys,
+				     long nr_pages)
+{
+	struct kernel_resv_map *rm = ksys->rm;
+	size_t len;
+
+	if (!ksys->h || !rm || rm->fd < 0 || nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	len = (size_t)nr_pages * ksys->h->hpage_size;
+	if (fallocate(rm->fd, 0, (off_t)rm->file_size, (off_t)len) < 0)
+		return -errno;
+
+	rm->allocated_pages += nr_pages;
+	rm->file_size += len;
+	return 0;
+}
+
 int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages)
 {
 	struct kernel_resv_map *rm = ksys->rm;
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
index 9e1eba31c35d8..a6ba479b06ae0 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
@@ -49,6 +49,8 @@ int kernel_reserve_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_unreserve_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_allocate_reserved_pages(struct kernel_system_state *ksys,
 				   long nr_pages);
+int kernel_allocate_unreserved_pages(struct kernel_system_state *ksys,
+				     long nr_pages);
 int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages);
 
 #endif /* _HUGETLB_ACCOUNTING_KERNEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index dfa2ad8423307..a7c7449de17a2 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -406,4 +406,45 @@ static inline int action_free_pages(struct model_system_state *sys,
 	return 0;
 }
 
+/*
+ * Mirrors MAP_NORESERVE faults or unreserved fallocate(): claims availability
+ * directly and allocates physical folios.
+ */
+static inline int action_allocate_unreserved_pages(struct model_system_state *sys,
+						   long nr_pages)
+{
+	struct model_subpool *spool = sys->spool;
+	struct model_resv_map *rm = sys->rm;
+	long from_spool = 0;
+	long from_system;
+	int err;
+
+	if (!rm || nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	if (spool && spool->max_hpages != -1 &&
+	    nr_pages > spool->max_hpages - spool->used)
+		return -ENOSPC;
+
+	if (spool)
+		from_spool = min(nr_pages, spool->available);
+	from_system = nr_pages - from_spool;
+
+	err = hstate_take_availability(sys->h, from_system);
+	if (err)
+		return -ENOSPC;
+
+	if (spool) {
+		spool->available -= from_spool;
+		spool->used += nr_pages;
+		spool->allocated += nr_pages;
+	}
+	rm->allocated += nr_pages;
+	sys->h->allocated += nr_pages;
+
+	return 0;
+}
+
 #endif /* _HUGETLB_ACCOUNTING_MODEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 8902fa74b1725..dda0f9104d750 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -501,4 +501,39 @@ TEST_F(accounting, partial_truncate_with_allocated)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test basic unreserved allocation within the subpool minimum-size floor
+ * (when min_hpages == 2) and full free across all subpool variants.
+ */
+TEST_F(accounting, unreserved_alloc_and_free)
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
+	/* Allocate 1 page unreserved (within floor when min_hpages == 2). */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free the allocated page: subpool floor is restored cleanly. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, 1), 0);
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


