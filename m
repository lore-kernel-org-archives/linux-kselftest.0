Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216979;
	b=w8wkaVCLGVLv/OIfZPG9UnLXWQ0uWp8hQJojmC8wmz6TC2r8GPEP5DCXmJ9XAPbwM5RP
	 wQqOfjNs8Oe8jcQjvL8qYi9yXCaOk2GA3Bdna3XbsM8mVA8Kk0IRbK7CKPLarr2OM0qc8
	 hSD3Yj2viQ0ejz4HA5HcVa9DRtrwTnWgiBrXTx2MI/K+Kziv8IjlBsQG/YoTwTAipajmq
	 P9qhwZi/OUuDXXBcecKOFT9hwKM0Ax36sgBtHXQ0Dx2cylGcvKV8k6c6UDAcw0Cx9GXGR
	 ciHbmvdyg8LvGzIZ2cz+H3rnOwz6o4avFPlCp6kp+rLuGqMnwbfRJ3YLW/CzOwEVeFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XGi1dpqeUMTbFY78Yn+y1WTVoA1GvOBAo7gjVwuct8Q=;
	b=p66jk//c0v97pceFIRW6VnNCN7tH0bIFQTtyZuoS3kiOms639mHgDPMFTpTKWBXYiprH
	 J7px4RbFAuz7+3/3pA1ajEOhs63w1mg7y+jYpNg5BMjl1gZOY6PRgf+sUFpXLVPTNHyQm
	 YcdbQhGJKmYiF9Wp4m1TcGRFA8oFMtUwH+us5OsvURXvC/6X8okbH5UjjfiTlrXHD1ZwM
	 EmPAb4TZZ/GAX1Q+9reX5aNZxY0lbYgGRgZyX3MLT0WLN5zWHg3ZR2DAzenyD7tiZQTLv
	 oK6A3cJHBdBpAruoptjFI6KC2EhCYKkqRAqQXZZBe8Tiox/2f+TjDrC1lZf23PCUtbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjkVWsCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A268760A262B;
	Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjkVWsCs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216979;
	b=PMZraCc2+eGR6kgOHL9nOOU1HdsFOe9c/Wm5KKE9waP74+juJ7LLRL5Nm2hSeL5CsTd4
	 wDmEJSCd2SbIEJOwqw7gYJ5VDJpp3Z9R08QUOLJUw2sXglIkHknnxbSZQqcVjSrpdo6qb
	 7GZrSrR/Oz5yvwCDSBlqLqOpCJHbFB0KYIH+cZxApKdgPtTG/Q0cosG8k64ZA7KP4T5Pj
	 X5mqyhfDjQFU8vVGuL67x7rZ/P5ZwQrxkKwXaBxF6yu1RppbJhwbAE57vhF7XY3sKz1XN
	 CQlGdiNP3N8XD7CyIxMvza19vE9aaWS1j8+Wfx+qCKHIISSKn364GjjqnLHH6VI/gnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XGi1dpqeUMTbFY78Yn+y1WTVoA1GvOBAo7gjVwuct8Q=;
	b=irvWbQDIZAP43+J+i4lKhW043FRbQse2Jxd89x08qK1srDfX26APlDAJPKvWnfpbKc+n
	 Khow6CO/4ysAq89XwRe+xrh+IqjJHnqIhd9Ci97EXVg/twXaFlke4FrFQSsQ2xjMFL8hc
	 puzlX4XtNrM2m+0117Ww6PdX2qTnp5cw7T+NR1sJO0v0yPv0wkFh1Quy5YNILNdjM6ti7
	 GTU5zS/flNHKR+oxSooR0kN3P2/Ji/8MVabx9kgomxpel/NeUcyYa7JqSkkvHp9scNOlS
	 u2zygSrpgvSS8qwvfbTCPqScxhYPL+0gnANuq8DP6pODzAJtkpg4IgSEg+yUfio9fwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F6A91F01571;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216979;
	bh=XGi1dpqeUMTbFY78Yn+y1WTVoA1GvOBAo7gjVwuct8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JjkVWsCsmQus5Kqi2pEeymSnXH/2pG3ORCFFcMQMlvvoErbBdqLQFg05fHHUys0gM
	 3aFaAPDY1LccT+NluL2oF2AAUbQJEk4dH+lTKLk2IJWY7tVYsKWk9ctIrXC2aKTeyh
	 CpSrR8LXvzYojs4pPnkIJBADlKoMX3ayTdHSDpfhG6yIZGvEcrj85ASxjDhgHZn81l
	 cmaDsXVlQBBUmLkT8Y1idYZ+mCDWIuN+Cleco52SpNxc84ckRqHZ9Rkk+n7WOVwkl6
	 2WAgFnqhKDHoEoEODOrmiG9JFgqanr9XuA5y6rzC3Uw9+YuxS3M3R59eDpp+bK4/We
	 tViL8HMH40qwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E11B0538A6;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:10 -0800
Subject: [PATCH RFC 09/21] selftests/mm: add partial truncate with
 allocated pages HugeTLB test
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
Message-Id: <20261213-hugetlb-accounting-v1-9-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=3269;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=wCNW8wnOV55AlUJ31h4LOOghTM/u0IU+0Dfb/zrxI/M=;
 b=vJTLcCOA5YUCFkQU+OoYjPmdqO5q4lOuLjM80BZWgM4/IMLNQDtcILDNsdTae+LK+f4mpLfIf
 ZZijJDKTrq0C0F4OS/tI0K95OoMGXLfxzjLPSK8Oe83KD6ScufBqj5R
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Add a test exercising partial truncation across all five subpool
variants: partially allocating from a larger reservation and then
unreserving the remaining unallocated slots while an allocated page
remains.

Because allocated folios count toward the subpool usage that satisfies a
minimum-size floor, partially unreserving unallocated slots must cap
subpool reserve refills to the remaining deficit rather than leaking
global reservations.

Suggested-by: Jinmeng Zhou <zhoujinmeng@bytedance.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@bytedance.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-used-v3-0-38aae9b5ccdd@google.com/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index df7951aee4c6e..8902fa74b1725 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -456,4 +456,49 @@ TEST_F(accounting, destroy_mixed_allocated_and_reserved)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test partial truncate while pages remain allocated. Freeing unallocated
+ * reservations while allocated pages still satisfy part of the subpool minimum
+ * floor must cap subpool reserve refills to the remaining deficit rather than
+ * leaking global reservations.
+ */
+TEST_F(accounting, partial_truncate_with_allocated)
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
+	/* Partial truncate drops 2 unallocated slots; 1 stays allocated. */
+	ASSERT_EQ(kernel_unreserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_unreserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Freeing the remaining allocated page restores the full floor. */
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


