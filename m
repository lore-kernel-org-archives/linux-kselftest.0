Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216974;
	b=MUi0b/gB9H0jTfBICoIZ3yD0KV0y42Fb0k8R7XvA6PiicgX5ObZ9XtbMnA+i8JXKwo6F
	 35F4j+RH4ZL29rrxdpqeq+1RVsQ5SSCWgBpsb4vEcAI+LKmXKZu6Fc8CAA34HPrtuzW/M
	 PnSceCIpbp65iKjf9S+vmNIXYO2yIEd7xDs0yWeXO8SUnMD6Tw8BabWxS+Mo0J7Zp919e
	 iiCBBS+6snBRlSXrUbosrZsmH6piIdH5b1DX1UWbXvRHZBGHZlKA7r/otv9yOjO8L6LVG
	 1Www5wJq3+JQkkqyZz14+agqPiNBzaYbHmVSzYTxqi8A/c20yLjORxgnQKapkvAGO7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216974;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2vja8h/WwbQtW62i1bn5dBePon35B4WPRf8Tf9xQjIE=;
	b=q4XL/0HrVzFDhuqZVQqli2C9tyIoaNEDtTCFrHI+OLEgALtCQfhOrOiatEW+/YvuWdAx
	 SfIzyshiyM86ulFIpLKExlVImf1nveYdCfy/jR32Ch2YVi+tb7xESVChLS1Yh/Xf1+ngL
	 tFHJ8n+WAhbE/mImNlujHCZ+IEpN0Dn7ewRQ1Sf84jlpE06brv1XuFuFpo3ahntBSSmyx
	 mFFMJsNlEu8RYuu+kxpQpkTJqlatrchBu3mpPbYG8A3+supo5NsHts3lVtA7Hfil+Y7Jh
	 D2k/0NgiCHbrCR1Ko8Vnl9s7OMO9L4Of31KHuJTzobM/EaEIYUj5RmO/Yf/W6JLtyPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkvYBzj3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E8B606A688;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkvYBzj3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216973;
	b=p74PkBV9iQvSL9icxB9bOWRjdvqeEepe5LP4Cu0DliNp3gbcBoP5rDQUtDYzZSX8xVfS
	 gTVUobrn7ESe9phtd9FGLJdYpwj0Jusml5M0VHkX+gpELC/o5XKAZnBttAd7LIL7Xe2mO
	 Q+2RtQg+h+AhK5Uo+5V0u6HBbEjbPw7ZZ2n1f5YsgBkA6CnCQg7mrUJqcy4x6F8zGI0n+
	 T8c195E84nWFQ7MPQIyQGDXPFT0ZPL/xTKN/yDD2ex/+x1LxYgC46oge6LnXB9yDCf/+y
	 G7Wobv835BoDxJTBedzUob8qGEE9gIUKCx8TxHGQiuoeo21yZVWhMXRaDdrGRsdt8wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216973;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2vja8h/WwbQtW62i1bn5dBePon35B4WPRf8Tf9xQjIE=;
	b=mYnSqAydLGY0ZM/BcrV2Fv38768Epzi5iy2HAIBGqxo34PNraNMsXrxoOlUiwy02UTNE
	 Jw49YtxyVq457S1ynnU8mj3IC/Zyx+HFPeffc+YcVmVX9LiayR8zuFIvlXcPsiDUUQZ7/
	 XFxPZQ2d44MOizpwh4ml+bNo01gOgV5ZcK8ZXJFsG/59RCegRoLufu+W8kA69jomqE/eY
	 iDe/w354NGF1qldZc2t8rorJkZLdls69qfb3GyVSTz8oXv/fZJCOLLEs4XFolcteGvuAi
	 ZT2VnQJi+WXBGvlcZewFvv81oEn9LO7noMytGfJThC4617ocM2Gc4Sdoo5HZ5OOBbaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 228EC1F01565;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216973;
	bh=2vja8h/WwbQtW62i1bn5dBePon35B4WPRf8Tf9xQjIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YkvYBzj3/n9VmBzXfAK4MFajMoG6bysTSDN6OadujYaEW9vViB/u5eSv9zu1jL50g
	 kluNOELFrhqRxDUUjS7V4xC0Jq6UvFsKdbNYLLt7LsQwRhA7A47RhUjzeWXnq5Rc+W
	 PHx3p/iuIh5yeQeiaBIAx0oJj5pFa6NTLOHNQWc9HtD9O84MDX2bLw2ZKfo0JP4/1v
	 j9idzxKzDxlcBxvqN0OAVuEi6nZmBG1uVVapSoWjcswt/mp58FpBcsHVH+2jwYGUyV
	 9Jwg9IdI0yYLjeMT2VBmZmcGxKXhdEdVe5pTRPp4pFftV/J7GiLDi/391i9j0hWmRL
	 pCxq4vAn7ohGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A25F25388F;
	Mon, 14 Dec 2026 02:56:11 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:04 -0800
Subject: [PATCH RFC 03/21] selftests/mm: add HugeTLB reservation extension
 and teardown test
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
Message-Id: <20261213-hugetlb-accounting-v1-3-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2581;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=MK+SXhJkXQocYDhra35ynHzFL/NIZWTkDmzWb/z9nxg=;
 b=ybF5YeL3aoNCKJWe/fCdwYT6ZAwmsvjSV/S4g1kBsw8SzaSqzhPZCwmChA+aCZcrbMAJmLf8n
 XPrdEKgq9P4CIllcDPmSRXWUqLz7Df+96Tj8UF7qMff8MseQSMiBmf6
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Extending a reservation past a subpool's minimum-size floor switches
accounting from drawing against the upfront floor to charging the global
pool, and tearing down a mapping directly without an explicit unreserve
must release all reserved pages while restoring only the subpool floor.

Add a dedicated test covering reservation extension above the minimum-size
floor followed by direct mapping teardown across all five subpool mount
configurations so that floor restoration and global pool release are
verified independently of explicit unreserve transitions.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 5b07ed9addd39..415ee4ccc4002 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -223,4 +223,39 @@ TEST_F(accounting, reserve_and_unreserve)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Extending a reservation above the subpool min_size floor draws additional
+ * pages from the global pool, and destroying the mapping directly releases
+ * all reserved pages while restoring the subpool floor.
+ */
+TEST_F(accounting, reserve_extend_and_destroy)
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
+	/* Reserve 1 page, then extend by 2 (3 total: draws above floor). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Destroying the resv_map releases all 3 reserved pages. */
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


