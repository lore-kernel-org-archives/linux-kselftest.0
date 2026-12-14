Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216976;
	b=5lJVMS6Eq5tgzwWeiv0eCa90rfog76ZEC8ygi9lxOFbEKF0J5Mc+9cMPs/pUzNCmoiXC
	 JSsC7YEEFUBqhxPMSo/oUf37PYpUFQzhDFRZWib/My4/ii+8spEKK5tPhAeLUMAzeDpWk
	 KLkHPE7Jn6Go5bUQnHFsf1opmCWlYYwzqIlcRvaLHbXz3FVXtAEt0DqtbbknOFFvttGJh
	 nXysd5L/QxfrxgC5t0MBzkbRoNhRWkOMy0QwhZ/RcY9AiKO+1IEjIfMqwJleGBZdFCgrQ
	 Sv3uRRQknA109/mxCUvf8GGa0IVKnTxooDAeCduajU56sPv3Sz1d3Zd9P3JCAo7V2rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216976;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qNFQJxQIJWWVXerCogGSdM+g0hOfsXI0mEZ0dgjUKrM=;
	b=rXhckkXKnB7zfFP25zXvNeCB/igYjD7lNiKoPoy5pPNoxI2CUwJEc0PlARJpQc/ndQR1
	 DpUt95P3EKgXCeI0esh8lf/2lucTQ7BeJkoIBlimGg6lN9fMPjgfkUp6BxpJgF8gZXsiR
	 rwhC7kpDnLO/svwK/MPeHHmz0qnwVDSSem4lxh8hJf0m4HKwyTQyXc6SuRdeWH61VoJYA
	 PNn4F/BzOU8pzHnoz7AZAmsQZ0O9STid6d+Z2IlOK4Ij3LVp5QmMLjKr+zRF9spS4QhQK
	 +zWnpSypBSGFSOD+T/G6OlK/REvicjLC+thHLMyN4UroM/UdFUTMO6c8QoF4GxcGYKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5XDwMkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE8B606A6A5;
	Mon, 14 Dec 2026 02:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5XDwMkO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216975;
	b=F2y2fRK/8vXULqHL/ilPA680Hw+5OxroU3ZlmCljOZmci8Auzj/L4oeDDzrWupJIF/Gr
	 5YWbQQ7pbziskDjnUnlquSZwDbLU6/FmD0ttGb//JhYEcbh2F62TWoskMFZYojdyOmrBL
	 k8fGgo9G6WwasL/jVpVP8frRiK1jOtKN9AbuaoUhyKkmYFVhKx9OPwtGz+/lMtEktBJhB
	 MYelwUbmBBzc26421kTMLKoYs4ovCqXCstwXMpuLb6f6YvCTt6pKI5mWLvw3ndlZKf4eB
	 YJagFnttePZGZY4aVtYXBuvBpzxumLGxCE/R/2/YTlZLpdOSIpk9x52NNckcm9eQ1qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216975;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qNFQJxQIJWWVXerCogGSdM+g0hOfsXI0mEZ0dgjUKrM=;
	b=OjAjfCpseLwkXq42SEteT7kPqeG2zFp+JhvL3JTFSvMSWCb9utBV7XdKwos2tPHp59nW
	 PsNuo/7FsxECVYOK1ONJZRUddMMS96VNAwRKA3bBFGWjguv5eqM+VCttGe7siXRVX0KAl
	 UweYqgkKih+P8zNLBjebw2he6/ro77b+f9MC2yx+ztWB1hfrww8YZzODS5ZjtFYH8OI1Z
	 n/UAsALZLmo+1iWb7fmun90STwhosceu8FTnuzWuXlEgvDamzbwPMlbuQDcSW8fPUby0+
	 rmC5tB5EyoBB3dJWBEOybJ4zEtL19IOT28euv2DaCl3h25jYSYHF+ZHnzXlSYdKss2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C712B1F01568;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216975;
	bh=qNFQJxQIJWWVXerCogGSdM+g0hOfsXI0mEZ0dgjUKrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N5XDwMkOZNlGXx1cu/cMvZYT0etktLxuvqE8N1Emy5IostLCUCc8u0zxWrV0Sv2uL
	 kK8LZTd6KS+clbbFfb+SioQMhzYmmnZf91FcseELxSoysPHtAqpJ+6FOGGxX7OT+3F
	 LETkr5H4xggP5zYotU8NglIv2MYVWWnJcnTaFfA3OdZuZ2P1VKdvqwdUtEyBWIuXLG
	 LE4gmh3ZiquEsktuZoRfVaNAyC+znFvrSLt5s9dZHDS00paI2npylH4Evxtvcq697A
	 FadYJCZ82ukJ2hEe0uxJ/7BVYEnPEH4TX244ADLEZtNzONubWUwdM4pfMqtmLcHKL/
	 vgLWLCFdvW2Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1639538A2;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:09 -0800
Subject: [PATCH RFC 08/21] selftests/mm: add mixed allocated and reserved
 teardown HugeTLB test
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
Message-Id: <20261213-hugetlb-accounting-v1-8-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2498;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=YO8zbisrdhJhr57nqAWOL1ubrsqDcJnNpPBvJuqr19E=;
 b=R3ShGKw7dvTldUA3Nlimq80KFkFxIF6HfA3CCJ0BgGAUb32Ar0PbHVrMLbrCHf16eju92NDoL
 BECFpu5v8/ECJSvjo3ficnuTSlWENMKuxMQFNulG2qGMdzFYkmzFwaN
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Add a test exercising mapping teardown when both allocated folios and
unconsumed reservations coexist on the same file across all five subpool
variants.

Tearing down a partially allocated mapping exercises both the folio-free
and unreserve paths together, verifying that the accounting accounts for
the split without double-releasing or leaking global reservations and
restores the subpool floor.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 6747a994d16f7..df7951aee4c6e 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -420,4 +420,40 @@ TEST_F(accounting, allocate_above_floor_and_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test tearing down a mapping that has both allocated pages and unconsumed
+ * reservations. Destroying the mapping releases both the allocated pages and
+ * the remaining unconsumed reservations together and restores the subpool
+ * floor.
+ */
+TEST_F(accounting, destroy_mixed_allocated_and_reserved)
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
+	/* Reserve 3 pages, allocate 1 (2 unallocated reservations remain). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 3), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Destroying resv_map frees allocated and reserved pages together. */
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


