Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216974;
	b=acCptJP5b/BMRJBWi9qnUgQ4kPVZccMlZs/rZdZUpcsyX08c3ZLV/73XNyeFxg3nWjE0
	 NaCigeiDLx9g8p1Mf96GZUwSCxntRjN0NkEHBILFF32gGYl+bM1Tt+SVtN3NONGjJGtje
	 nzMuDueExLO/GuDjQKOdX4rmNCzPDoFsPdQh4ER9crFF3PoWtRvHhLBtKqf2eYQ+XPie8
	 hp8GNk7ZhfIgr8nt4UXYsbLOql40dUJerE7tDwAqgH3GpjgtTUy1qxK4EEJWMbdq/yGsJ
	 jFznGDjHHdrNEJyKXl2p463hdOgBO1NiPikO7WhBOdVySTJxWS2Rm70whYWkY0y9kVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216974;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PIBtKSYma7PTIEIo1yMojrU7AdO7dSbxYCZPJWX286c=;
	b=Sm1OwlKl1cGg7gXjUA7hCV02YXOc+0+HCzX2rFl+FVe1a/T3zXzfYDgtmdy40B3/Qyrt
	 j4v4vZWW745qxbsEoKAshq3FbrUQBrwQDWbyiSPGAZsvfaaIBSvPsn5WKPbN62IqbxwPH
	 bzcaKKhHnAjNO3tocXAZqUj4twNzM2DpPuCkmmTomLHui4rHMOOlTHdTYUxfq6bsvYJvK
	 UVu0A4KuiRL8DF87+zZvOU10Z3wFoCG23YjTOEQdoW/unrHaYXJDxQeZPf7cpddyzffk8
	 PXjrvhU0dFd/yCGK6ZKqkC2fe0/PLSUJuaaRg9tuWSe/ZFM7zwWgJsUpkFNDARPmGsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNQeL6pU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479FD606A686;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNQeL6pU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216974;
	b=t0dvVuWl+1/34s/U6sPXInf+uBo4MbR78tukNNtXRwL9wcwUII+TTn5ZTI3Mxhjb0XMw
	 J801ehDAtACgavte/a4F6EzAwqDotj3vNIGA1CxyDUFyq3BjD9mkHHr+y0PSy1GfJegRD
	 ARiSEjPPpbbs3zXuo5Q2Koq9bJ2u1Hd18gHS2Pj9Ln3xyU8kKlcCN6qXRcMxs1x1bHkPX
	 +dmwqEtNP5lVcXkgCecTLhZ3XccBRIxD4YceOKT8ZuEjV1uY2t3t7Z5/zhg4gRMk7Xg0y
	 YqaXsDVmPpm5cAS/wjgU5QOqt+W3sJJ514Gh6LeASQWwxqyedrQVwC+DV2EAaAKhrZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216974;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PIBtKSYma7PTIEIo1yMojrU7AdO7dSbxYCZPJWX286c=;
	b=PSliHgEHC83URU1Nwh4nytrmrkr736/aU4BOirLoOMa12/tVmhmvWx+rNzqErLoo8j/4
	 tKm5KXpmdLJ0cA9g1bIcgiiVrUyk6Vc/lGh5WozI84pBzvgDYD2E4B5HZkZHdQPQ9Xea1
	 E0RgUIt/XBCEPFGrFq1shw+SzuUGWyiF6Xxt2d3yECYoRck8cBFWMHj1oVOJjRuu/Z8pp
	 zmb/90y3373h6p+eDb1KqZmfVYJXrE+o+n9yxavEKOjhbXBETL+dMoP1ThnxV4JxDOkOx
	 gKRhPcRIPhpfcQ7Wy9CqihW89DvnzityFhHwYRmfXBkIv9eFG+Uxx26XmsBHuLBrSLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E3E5B1F00936;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216974;
	bh=PIBtKSYma7PTIEIo1yMojrU7AdO7dSbxYCZPJWX286c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gNQeL6pUGBMCRJ8FYYc+MO+2pm3+owsU9y1U92l9+fBIOTgYg0ydhZa0prkTkm3Jh
	 zApWfArCJQO1WgBFu77iFyyBrYuP5OZC0kdg2dbJyFiCjoaHpDetxCieQoA9mz/RfV
	 l5LcZ7YZqVKDjs8uQsRdirqsKrv+pC62Mzzb19LtfBzr9U40I70uS1qZWrdY4gJaiq
	 wdM3M3kiU//NQoWo379QSTc+psmkuKgw44qoayXRjNsvmMyB45cqPzJnvYyzUCm+P3
	 71jYqaDR06gqIYVDXSkjzx6L1/D4fUfOyiAEwdfn5+xlBfJwWR2pVyiyY2J63UG7/r
	 ZOowoiQ/YUCMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 159EB53897;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:06 -0800
Subject: [PATCH RFC 05/21] selftests/mm: add subpool reservation OOM
 HugeTLB accounting test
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
Message-Id: <20261213-hugetlb-accounting-v1-5-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=3044;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=DavCTMH67FYa4Qg2B4rHE1aSVAo3QfRHbVYcVD/PFn4=;
 b=lymqxinZWHmSdamyKuMBiwQE5BNkQ68nomgDDpJKozhRTJTLt98wDECVWmNu39S/8LzOmNg98
 2bLd/jccFgkCGzyT6slLUqF/Iw89+AHumjULsuK4AgsjKdzHWYOZ7+O
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Enforce the configured subpool maximum ceiling during reservation
requests in the reference model and add a test covering reservation
failures against both the subpool ceiling and global availability across
all five subpool variants.

Failed reservation requests must leave global availability, subpool
reserves, and subpool usage unchanged.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/mm/hugetlb_accounting_model.h        |  4 +++
 .../testing/selftests/mm/hugetlb_accounting_test.c | 39 ++++++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index 8cf8c72d7bac4..6efdb598b2992 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -293,6 +293,10 @@ static inline int action_reserve_pages(struct model_system_state *sys,
 	if (nr_pages == 0)
 		return 0;
 
+	if (spool && spool->max_hpages != -1 &&
+	    nr_pages > spool->max_hpages - spool->used)
+		return -ENOMEM;
+
 	if (spool)
 		from_spool = min(nr_pages, spool->available);
 	from_system = nr_pages - from_spool;
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 678b500788d90..51ffdbf02cd6e 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -295,4 +295,43 @@ TEST_F(accounting, partial_unreserve)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test reservation OOM. Rollback failing against either the subpool
+ * maximum ceiling or global availability should leave all counters intact.
+ */
+TEST_F(accounting, reserve_oom_preserves_state)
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
+	if (variant->max_hpages != -1) {
+		long over_max = variant->max_hpages + 1;
+
+		ASSERT_EQ(kernel_reserve_pages(&self->ksys, over_max), -ENOMEM);
+		ASSERT_EQ(action_reserve_pages(&self->sys, over_max), -ENOMEM);
+		ASSERT_KERNEL_MATCHES_MODEL();
+	}
+
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, TEST_NR_HUGEPAGES + 1),
+		  -ENOMEM);
+	ASSERT_EQ(action_reserve_pages(&self->sys, TEST_NR_HUGEPAGES + 1),
+		  -ENOMEM);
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


