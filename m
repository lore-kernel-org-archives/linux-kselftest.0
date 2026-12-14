Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216978;
	b=fxApchQEtYeuuPOWG0u3aaV/12aDD1ZYnRshWRIM9c3GI5wok3IJ+lJfQmnp7lOsGfQm
	 vzhKSxIKjSv5X/jwx6Qx4jNC2EwyD/VCApNhF9dSc87YpZ6p6XTuikApifzGtcn4HkDZJ
	 XGDkyvAsQjaW4Uno/pFkcYMmWf8J3wRpHyY8VQc5uNjngwHCcRpSNVEn/WGZug5dvwD6a
	 26g5kOF+aafUKplTCaV56JPRntT6Yv99P5vwvRsC7ezZrhhgMhA5SvAt+LVxF/EbFz0Cg
	 phVuxDnxlZkB5+S46m59ePeiUqGD2wCtSRPkwe+I6RQbZUzuFFDDQ81VLKkcKc4Y3JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216978;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r6wMTxCuUi1myFh9bWzFI/hljhgJj9BO1sZ+Hs+h0JA=;
	b=oF8ZTOiht2HXWchgGuIzgw8OHnU+RfDtkzP2qWf/p/jy0Vt+Zo2yGxHMmXH00hk5OUSy
	 anJ6fuWuGXZShDqdXbdQdgwB3tLNtMB97HO3z2pTxfyv8F93Qmw1/q3adf+aKnusmB2Np
	 4/MjtDzZWuhvaVrQpL6dRt/AQgNV03f/23bmqTTZIrjI+pxYxNMNm69/1XPO+/C/w6MDN
	 ABNeb6K9wedAohu1/kpYybZUIVOt245cYgxAopZHul+2QgP47QWcRliS9yzdZJqeDa5+5
	 xrQV1F7IE+vT+60HDnSQmh5/YsC6d66dgGB+Nt6IEZN29WBxPuv7kn6FV9qQfNDrwyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZTZkQcJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4417860A260A;
	Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZTZkQcJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216978;
	b=tdV7JLBK2/qZ6scfddiULIzmAb5C+YFxdX9pEMuAug5quF10DXgn3ct6C0QayhqTERmF
	 jlPFp+BLaz+r3u4DJcu3QnBML49u/+oKLAZfNn6Pwrh6c9POgd0o850DfncSklgPLMbjJ
	 hIjFtBJcplPv1HLO1u8g6Ng8GKrpq12hBtigENcAPFNSPCgEzsRFj06wk4kG9oSXfBidc
	 dLDd6+QRXOaalRlLVcSqJ+GTlsU6QYOLEzlpY8t92SHSrktkEDgeZqFPZoaL6gewUnnwt
	 nBs0WLWhzggzp5iCs3XW2ykzAXa2CA6IjnbdaRapBggHHpVB/bXlYv6DQ9NSiu+Qslg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r6wMTxCuUi1myFh9bWzFI/hljhgJj9BO1sZ+Hs+h0JA=;
	b=rxJqgsNSstY65/IFDxTUBlchU3icBJ9ztuZihZj2cEgURkqbzsKazQCigxFnR/kjQwdE
	 +FILHXU9xFpdBDMPv3U0Z8vUkzu6EKzZviT3kzQ/7cCSi+7UA3j0oD8RSHqtk70rMYKpd
	 /ZRivhNYJ8Nd3Ypu9ZWi7bRSZIEMK4Ueshg24e61763U0lSfXrjqtHsuXDrrciZ5lHvRV
	 Vj4j8YSkjvv7qPAaaXP6cnL8RJ64+Lxad24NkgnYZmWONH12okZfdf/w4HHbr05HDQyQ6
	 CeXYIRhAOPNmxnepCNn96OTHe0alw7UAq4b3upbY/nwXNq4ClK2YQsS3g5L1jnsJx+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 869471F0156B;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216978;
	bh=r6wMTxCuUi1myFh9bWzFI/hljhgJj9BO1sZ+Hs+h0JA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HZTZkQcJhQUCxFflvDC1AaiGkTo6cQfJMixkkxk+WCKAEvlt4d4Gt1xXyVuIHA/S3
	 1AEqTO6XfXvD6Lm7vUNKJE33syeo4vW7lRdT640KXgXcuUSwhcKESfCjyfhZ9VO9Nc
	 bOriyOBnomiKVmSFLYp7xHJYYyNpoYFWpAUo2/YzNL4wkoDe7F+p7kJ/+K3AYLP0eJ
	 JTK7mft7M4FnP9lZrKah20O+hNDMkOuncaHzijxmwquZNzfXuhpLbZFwQ/Q5SjHQex
	 wsFkRgpaxBO8cvNFTRKmlsXtPhb/Ikyr9TrxnDpTK2DlXDQi/CoZ/KQm8AFvfcQwIV
	 fh7taVOCUMP+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89694538B2;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:13 -0800
Subject: [PATCH RFC 12/21] selftests/mm: add partial free of unreserved
 HugeTLB allocation test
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
Message-Id: <20261213-hugetlb-accounting-v1-12-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2951;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=VNLObEhAvSwWnHd+qglVJ5Lb0ACzgREnOs515C5m68g=;
 b=aTbWRko/ZCEwY3nUv/X8qhKSCxJcq2Qq9TM0nxN2SEduZbv/CD4N2Q02s8IK5fQvWw4STDu2G
 PUQQa5sUL96BEofLSh8cT9hAM+LJsUIry6OOfwPIArzYYrRIFh3cfri
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Verify partial freeing of unreservedly allocated folios while another
folio still satisfies part of the subpool minimum-size floor.

When pages are freed while another folio remains allocated, the subpool
reserve refill must be capped to the remaining deficit below the minimum
size so over-refill leaks in single-folio free paths are caught.

Suggested-by: Jinmeng Zhou <zhoujinmeng@bytedance.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@bytedance.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-used-v3-0-38aae9b5ccdd@google.com/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index fd9b29389ed79..eeb4dac428d77 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -576,4 +576,45 @@ TEST_F(accounting, unreserved_alloc_above_floor_and_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test partial freeing of unreservedly allocated folios while another folio
+ * still satisfies part of the minimum-size floor. Subpool floor refill must
+ * be capped to the remaining deficit below min_size.
+ */
+TEST_F(accounting, unreserved_partial_free)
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
+	/* Allocate 3 pages unreserved (draws above min_hpages == 2 floor). */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 3), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free 2 pages while 1 remains allocated: floor refill is capped. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free the remaining 1 page: restores the full subpool floor. */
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


