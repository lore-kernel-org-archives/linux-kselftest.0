Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216980;
	b=tUDQM5QNJbMS3ie40RbWx6COfhCd5fH9U0IjX95pR46pqlAfjdx2cIjYXM6GsHP+L5cN
	 2ifOznhLY2HLFAYWLkr8hM2BiFKDKCrDPgGVs6aSet8+CTVe3D8E4d8DzSJpQw4JhYBJ3
	 aZlYUdJPIvgNG82p3dGzxo1eTappiwrxs5C8zET6WGv0/83nYjkEYJqePLX5XXdnFj4BL
	 S30uWe5fnGeod6J2+nji98F48PyYuuxKcrQv84cqlL4pjaPS1smxtKhirN9Kj5pDLcBBa
	 KPRA0cfDv5OF9azny203mRpm+JflyeJjj2Ee4oy0LYzR0CVACbTLH43apz5TOWw/OoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216980;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zdjfPqqkesnvUJtjoh67aWjm0wodT8fhZKQmecGBy9k=;
	b=QXZO5fiz3H4D5CRRQSK4ZE3+ACvw4DWlTnt1mLCQGvNUkzi/5JnBEyzNH5BLLITwKP53
	 w24DzhR7Km3EmBNSHk5JX6k+UgI+R+QD1zOeAYoD/e/pj/KQUEWR5gZl7XjYRc8H4ty5V
	 cMhq/J/x9FN0FlDJDFkOvZqVcxB4RG2wSsD13+VawjXi+/GP7s62tP8fdWKl+nGShZNBY
	 6phiMU0nZ0nzSPgtjbNCyScg4/YcuQkch88oDNT4If80IBV9ERMWphhXCsMvI0C3y/Phv
	 FNZMttMkN5osvEYcY7niGPpLwPSop3/OExi1Av2gQrZ8g/5VNluhtnKWVs44c+jAyOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TASd1H2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE3760A263D;
	Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TASd1H2u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216980;
	b=eJHO4tDg99FF/5R+qGDUNPLNfQEw0ciB1jHCJ8UpMVL13G2ySPL/4HJz9HiAqDk31ZHQ
	 zNzYAGeeMX7bMlIC2tfDWzBiPia8A0uZm45ttYHFe7SIOtX6VjzUQUc8i1jr5NVpYLVJZ
	 VaWY0epQnnSuQ/YWLOU4Ir6GAejbaiyWpKIqdn5wnsnyRIxiNxVjWVRZHvLatsgxIv1tu
	 xgqb6kEKGBW8UsmKmBsf0CBWb7Vnsy7QEasa1LH1rUqDQPNjRpLov7Xl0C1aSURaDctoz
	 HG73RtytbiANp8NUxnElexDwjmHMMH4bn3JdltxdIwm/CQ4983puV125vNIb64CjKAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zdjfPqqkesnvUJtjoh67aWjm0wodT8fhZKQmecGBy9k=;
	b=e6E06AOWbtmktR2g9xMzmACSW9D+ldN9vyTgPeIXKFRmpIfV63pq0pILwYWilz6Iw4wQ
	 8ueo4DvU45xyFhsZasG/AaTqaoTIU2OiKniSpF9BeIolv/hyHWjDKwolF7wTaaEoBYCTo
	 xZpYq9nPdpo0658KritmWHIWk0NcwhuWfzolUDmPJeKt/DUgU+/ORw8ZP7X2PL3nQ4sAJ
	 x5fXRxFDwJAHUyqimS71WjQ9JWQJSAbgJ/Mck1r0yElnHQLrSfSvRZDpUvy+6nMSA/Ups
	 A0fgEIjnUC8texEYSQfGMnIJRsAbsq6hERxFsZfNX4TeOHinftt4znS0BVLFy0GuPOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 543D71F01808;
	Mon, 14 Dec 2026 02:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216980;
	bh=zdjfPqqkesnvUJtjoh67aWjm0wodT8fhZKQmecGBy9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TASd1H2uYLXwLWg6kuYtoFFhS8NwYE7iLVbbZLW6zhCHSA9s6nOJc2zw4cCGb37Cd
	 KU05jNDJWXu/6pHtra80y6zZLg3xF3SLiZNuJQ56PJR0iTkYl3ovujTcVDdd9SgBIm
	 5Zs4mF/ozc0omnmxswplk8GvFBY0X/eF0sA2I+yHIt7Jk3uQyeDa4863Y1OnC+924i
	 s0RykJn/6jJbtiy7E4qhX32Jnmnc6fdT6Cokce39KLn25UfDnum6FpSbEGV52xM4DP
	 litVIDIbWhK2CIkYd+AmPtIUpzdnXgA5A8puPNkTwaPAx7RHLa8SnDp9s8JnXMmskK
	 u4jgYK5l1eRyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11F3A538CA;
	Mon, 14 Dec 2026 02:56:15 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:20 -0800
Subject: [PATCH RFC 19/21] selftests/mm: add pinned unallocate-to-reserve
 HugeTLB test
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
Message-Id: <20261213-hugetlb-accounting-v1-19-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=3010;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=0UroIQcp7ykQ5nVnKDW4G0CTf+ZIGa9G3/O907rdzI0=;
 b=n6f1ZPZaYUvpnm0kK9y39h9sSvC0HDuz6cm3OOietb3x/BAT4yTLOeEd+c6d2nshr+JEIro1+
 HH2A6rt51BsCgooTFAh+8tFsNihXKqvTqYdVbrpzLjV8kwKY/MnWiEB
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Add a test across all five subpool variants verifying that
unallocating a pinned private folio does not restore a reservation
into the mapping while the physical hugepage remains in use.

Releasing the detached pin before unmounting isolates the
reservation underflow when the mapping is torn down and the folio is
later unpinned.

Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Link: https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-14-4dd9e94ea9ac@kernel.org/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index c32bdef856419..0328040680c13 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -906,4 +906,51 @@ TEST_F(accounting, unallocate_to_reserve)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unallocating a pinned private folio. Unallocating a pinned folio
+ * must not restore a reservation because the physical folio remains in use
+ * until the pin is dropped.
+ */
+TEST_F(accounting, unallocate_to_reserve_pinned)
+{
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map_private(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map_private(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_pin_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_pin_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Pinned unallocate-to-reserve must not restore reservation. */
+	ASSERT_EQ(kernel_unallocate_to_reserve(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unallocate_to_reserve(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Closing VMA detaches the pinned folio. */
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Releasing the detached pin before unmount isolates underflow. */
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


