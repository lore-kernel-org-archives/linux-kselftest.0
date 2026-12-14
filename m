Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216978;
	b=IrN5eSwsbz7dKUGXsSFozJj8yGaE2fMyLCJ4CQLtzbaq4ZqoSLmEgyfBcM4dkBhUnSv6
	 rlpK7BM6F6xgVN3apm38bLgfTK9KUwliERDypdGI2bchZdq4o0ndTm1iG/He+W3FJB2VI
	 iJnwJ1A8JaIg8bj4YZYzhbgCDVtlVoZB4/gLEOqDJpUCN7ZtiYMUJuE69OgSkg+imszNY
	 zncp+XJXoctw4vogoPGs93EnbZ2Ln9sO17s4rQr3WATX/4XUT6COY8m9BtO2yDlGLCRT8
	 XihKZHl5bTLuDoSRf7bOtGgsfVOX01ai6KFTcJB4f3/8uXkKoCeu0q5IG3Wd2AD5iDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216978;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erEXf9kdjkF2csIL/T21VR4GYRpxvFTJGzoAMKJU3uM=;
	b=z2WT1T7G87K74ilD+3vEFq0GiP8xXciBtfxXZFNBOj5NyKbJbvvqEMH0jC1UQye8g83y
	 cV+jzc3ApPearmNR0vNYYtrlZrdNBtVZzW9YZOK7ILdBNddNyXYa6ODu+zlk0lD8MV1+n
	 y0k4Q/QfHAePPOpCDKiGb18b4yGPnGnhlYBDtUJ56IZ6zSyrjbKdHu2R20hxW6lYslzf9
	 ZsO5WTv59rZnl67EvniEKs4lxarbZrqOorG2aZaB9ckU0/UAfh4XLPV7voUhcb250b0uN
	 DbWKP0hHQufYf7w4ia6pR8GbIJGGrnZ/05WNH+oAll4Kx9FYEfHnRph15QF39vcvgDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAium89d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6382606A696;
	Mon, 14 Dec 2026 02:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAium89d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216977;
	b=pvp7jMD6DPawIUvIIncbKAxyRdpb7AERFKp265WfLPpE3jilezj354fj2mkqlmc9+X2L
	 SJwuH240Sfs3irF7hQw92lzWaj7okTeROwORiglHC/qka55k1ZWuvr/8oK51H5kfc7nPS
	 UlQyavk+BMFexM7H4MfL3Yb3+WlYi6KFHJjUxiER1TDYuThdT6oCZymK5RvsOtRCUQ8mf
	 H99RWqdsFz7EEn9RNZjS9XImbGnJCtWJ+8re0lwk6rQtOMmtOpE4tL/6t81lfkPkl0Sdr
	 vvMV4myiE1vdgM56469YmPIqi3Id81wPlNcUs10iACyYppbc73+CYMgF2idkPHQJk3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216977;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erEXf9kdjkF2csIL/T21VR4GYRpxvFTJGzoAMKJU3uM=;
	b=bz+pISLKaXXxg3ZjSp7svZ1iQC+zOc/Nzf1mThvRnVCKX19Y2cVa4aA58z60aPpbPYyx
	 r4slm0NKr/m1fHm5goNqdr2eaJfL8AV3dbBbkm2hNd1OHHrXVVicU10YldvARChujUsbG
	 vf3nQZ371tjT/t1AJkrTNyLoPJkgmL9qkEhY63CYpd1wszD/Vo9V55VKLjRNMMiAEPgwP
	 s8o2btvZHNHiWVnNgMuhGGuGeXG8HWMdYCi76Eb/V5fhtPRnnmgC09ZTDUF2PdgXLEaSM
	 HC7nX4x3T1Ypmp9UV1I9GbvkTU+F12qR3ZZKiuVgebjWWSqWYpuybUPZIV/FHPHJM2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85D531F01569;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216977;
	bh=erEXf9kdjkF2csIL/T21VR4GYRpxvFTJGzoAMKJU3uM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HAium89d8Qu7W69kQg3ElxgNvpPA0nAibzd+v0310map1/kVua0W1k7N7xVH6/Nbe
	 UdNzQmC6ZfJMNXxKQGXKYjjdjs3opguOxz+HkPR3/fxeh1eDCgxQtd24VebO1V+NST
	 L8FqsHF8DGuDjAmu5cD8STdymVZvkCsv3kLksoZZPUeW07nK8CeAeq91k9QFvTUPFq
	 +hgW2U8doBBQW3aNrJYjyJk4aQMevH3fPvhcgcFkGVbsyBTfstDq5Jv42b1j2/fP1H
	 dC7a21AZ9+0rjCIWNmT2SsVOUb6jrmJ80sk747PiIPzAqvUIv8BYdvsfqslp0QDttr
	 wpliWMqygPLjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 530EF538AE;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:12 -0800
Subject: [PATCH RFC 11/21] selftests/mm: add unreserved allocation above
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
Message-Id: <20261213-hugetlb-accounting-v1-11-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2575;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=OeZB0M4+sJ0Vh4uGu1s10ASo3dNnDyc6w3g2XGplXkk=;
 b=JPxrf0uhxLYYWvXoa9n7N19L6TL9HZ+DF7301EZ8o0na7kYBPZIqxPL9e5UpnKWYmdp8vbfZ1
 cwrUiGzQwvKCIw4mjky8KEr7mCh4qBuZ65OLk8b1q0RvxijWxPt/sUT
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Verify unreserved allocation that crosses above a partially depleted
subpool minimum-size floor and restores the full floor when freed.

When a subpool reserve is only partially consumed, a subsequent unreserved
allocation must drain the remaining subpool reserve before charging
global availability, and freeing all pages must refill the floor.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index dda0f9104d750..fd9b29389ed79 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -536,4 +536,44 @@ TEST_F(accounting, unreserved_alloc_and_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unreserved allocation crossing above a partially depleted subpool
+ * minimum-size floor and restoring the full floor when freed.
+ */
+TEST_F(accounting, unreserved_alloc_above_floor_and_free)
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
+	/* Allocate 2 more pages unreserved (3 total: crosses above floor). */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free all 3 allocated pages: restores the full subpool floor. */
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


