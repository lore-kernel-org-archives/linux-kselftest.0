Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216976;
	b=mC8/yN164nAj/sqYhCc6ChaZFD0v1nZ4APiplYq0S2Jw6gllCnuuMBLbm/+Crn8Hfrsz
	 Q3TskMOLIysCkCwY+SgOcTNyWNrs9voUxk+fGWWGxJhpKqT59qM9OnoWXNYj8+KIn2dKh
	 8sOm5jt6C+XwP9B5QlZdtpMuvoMJTte79yB2R2mwLnwyKTWpJwkKykY+1ZT03MXGc11O6
	 jSxR8jX+oSgrnRB6dvR8+r8jGwi+ZhGxTbp5uk0P9PEkQI7Elmp0IWT6RUecnIAybGPtp
	 jXDDeaYmE+EIVhd22haR3tgG7TM8xbeO6C/2n+fo93z0j0kSLaamoDVFW3LN3/DAjmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216976;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pjAzMheCQijAgQwscjryZI6RHqqZIMHWivq/jPNMbos=;
	b=S52mHGEsGvppb2mHqjoRTm5YNkpCvJnaHj/oyeI8n12rOb3O9ofoVY6gz8OewAKiFJBq
	 8F+7DKvu54H+1kHd6r48yufNgftaRLif7DNmz+BMg2LBESYNFJG+w+ErGJeOCQt/2Is59
	 9lEUYhNB7TgsIo1S7e3i+uso6604DDBJ7XuX119C6fXrMPdUjpiJonAJ5MC75YHAlt6QC
	 B5nMoHuXfVK6uHkB05b2/w6D+CSrcd3FABvXBfWicGkXwYMC9wJ/O+QlweQjTVbi6HPwc
	 IN7XyPE/dD8tq1/JJ3l5Z5VqTAxxoizD0w0Xedogs1Ou0rOpz434RBwFjfPliGFTH1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYk54gSP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68893606A6AD;
	Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYk54gSP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216976;
	b=PRUuFQfymJZMo5EMHePwmYEEUQ9vVIookrmx663zj7lTvFHlYo1hNknd7vBTQAnbnc6b
	 SiPGU7Y/uuJIVFadz48myw5o1XrjwLxfyOw3YceVAG9MIf0bx9pLl5gqRBOOlynZ/5DYO
	 DYxj/AAH2drMk8FKHUOOOsalA4rXiIvSOtlx2LVgSIkHKYOOmJEdgWmu39LpgYREdDL00
	 VyVZm7hMcBl9SE/pgNm+tWq0hBhFljMjHyO6dfL2uaNshgkUPPpYwy0itz4KPNoDu0pWH
	 wOUUpk/V0ybk8tEm5/t9y6suzw/lYIBYlpsCpIEO3Imj43dsVVi5284+1efkt5TuAdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216976;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pjAzMheCQijAgQwscjryZI6RHqqZIMHWivq/jPNMbos=;
	b=j8+smTgwHZRh+WVp19RmhloKQIZ2Vr9YCQR4tf+DYpi61L41p2FqitOALJrSMWMTyZYA
	 F4fLgWIgwHFfcnc8vSuo4Xb8ftqnMP0KpcwOY71rhhFNZsO+N8hiFlATbD6KWLzk2V/mV
	 +/B+02dE7BZlOSSr9X8p0ZsNuTSQ3IpSMWXn231leX2wYMyerOqQSKl+97FXyrw+gCrku
	 tqs1GcyqEZSULIsOOljvl+10qtdK6oKH2E7mG9G6po8m0GPVKzsf4RCe0aW38AhF0gMtU
	 GNzHCG53voWPCVFbYm9Fc6FbAzOAD1SwxG9Ch1hBjlg2R2+QVptbagG/DVGXnpLrr5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3B051F01563;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216976;
	bh=pjAzMheCQijAgQwscjryZI6RHqqZIMHWivq/jPNMbos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gYk54gSPZRPlH7wp2F+y9hCtzQ1mAX2d8pLi539QdOoh81VpcV1pTOJxXdXHTnMFc
	 wFPvU4jzrAs4WQPc6cS1l47mos2SdhQm4xqjoPIyQZtwrci6Hg1B8wW501Rtfln/zq
	 HqYv5bKdNTsyrReMJT94NH7GgUkgxybVLjwZvqbt83qiF1EpS+/8v4u5GudV8ac8km
	 7NllmOkNmotcdHJR1+f0awAA1xWxIHb9tasaNGq5qsK4emb94WUGj0zCBJRdyyqUVm
	 JJyimme1DuuDk7v2Mw32LKKz2BcEC4m65MhlSQEO24Ryf42lLda9xFUj24mGePDkPv
	 yUdiXzVcCBPhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E69D5389F;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:08 -0800
Subject: [PATCH RFC 07/21] selftests/mm: add reserved allocation above
 floor HugeTLB test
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
Message-Id: <20261213-hugetlb-accounting-v1-7-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2825;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=sGIxj3iNUgEe5m68WsUGyZUuxcKMKRghT1gyZwEoWPA=;
 b=Qo1mkC7rQvxMuV7v73ikcUiJyfe3F+6bJE4GYmHCcRWYFk7UW3WariVQ0BffEdcZakpkG+//4
 vVnUhYiOK/ICL4a9PibbQjwSisr0+n8pBHQ/lM0sEINusx3//PXOOYn
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Allocating reserved pages within a subpool minimum-size floor only
consumes pre-reserved floor capacity, whereas allocating beyond the floor
must draw additional pages from the global pool. Verifying this
transition separately ensures that global pool charges and subsequent
full restoration of the subpool floor are accounted accurately across all
five subpool variants.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 577af110835ff..6747a994d16f7 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -375,4 +375,49 @@ TEST_F(accounting, allocate_and_free_reserved)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Allocating reserved pages above the subpool min_size floor draws additional
+ * pages from the global pool, and freeing all allocated pages restores the
+ * full floor.
+ */
+TEST_F(accounting, allocate_above_floor_and_free)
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
+	/* Reserve and allocate 1 page, then 2 more (3 total: above floor). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Freeing all 3 allocated pages restores the full floor. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, 3), 0);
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


