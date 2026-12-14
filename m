Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797216980;
	b=aQlp2srnh4SlPKjc65xwgshFDf2i1MyP5GDi/3APVgSxaUp3MHvGukJANAJaMWm9RECS
	 9FnrR0z9RdWDCF7H44zZZ4rmshMouoAJolG8fDRMuJxQtw1avygJmgFUF/iiYG/8RwyK0
	 xkrXrWSU2SAg12J1rBxilZwQ4EUMAUIYHhTiZ9QnZ/HZgiwOMlnkWjZ029VYaS+U798tx
	 TlHkAD+t8YSRoYqxanje5/EMY13kFphz1kyFB4IzyzJjTf9nq0stYIZHAUt86hoqT0v3e
	 /1wlJZkENGac44tGiSAY03IWCRfv8W8LDC5JX6LsvB1BZ9DgJsNjJdP9HeE3YjbQ69g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216980;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oGRQFCDjlLlsVOziJIMUDvBL+GTCkkY1FkGnGclLlB0=;
	b=2RlvqIhVGyGJpBTszPdkKnz3GBdYXEoIBFa/m02vMLZ4Cux08uQ22j4sH2QuqseN/47A
	 ufrApaW4oDrrPww1yKgz4+NGlNN72Yi0eDNl5a5dTSkndV+HiM9qmnCL5oQzgth1HGGcn
	 xe7v8MF3aQa/x371JqKvvaaRaY7ikff8oWJTAfAReCWtkO82oyqy6F+xfKl0cbP7DCyld
	 8I0RfiZNlg1H97je1OY0i+zA0MWGOTbAZypcMePsnM1IuYVeXKZ5D/4WDNMgOBSpEJsJJ
	 M8H2JOrMSR+tEbpq1u5QP/KclE5JQcxoUPL7wBtug8ponZejJiAJMfyteoffk/bVcHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mcpeo/+L";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD54160A380C;
	Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcpeo/+L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216980;
	b=EL9XEmibizatPQCZ6F6X8eDXZB2bJfD4BUTuBKpRWA3Qv3kxW+zUiSkBsqu4TuEJZkf2
	 twhEhRznZOpx4QccOfK4zhuh++uEQY3ePFk2qMhGf11gTNYERGEkCwq1wtFUycdgiix87
	 gjUrZ/gzSNJUVq+hlaRTEUrfYVOFE4Q2rzWgKjFcgLnNcB2JsakYfEefEdACaN8LlpQs6
	 Ty8iqY2H9kTkuqM6JvMGX2+YOeUtLaYN/vgnDVtvA/xR0azp+vWrK1Np9b7rApFl2AD19
	 bdkjbyoO5qomcwKy8CCPEzRMubU5mmE8/R4KPtMZwK+B4qqlf0sS/zKCKOwJLFZyqIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oGRQFCDjlLlsVOziJIMUDvBL+GTCkkY1FkGnGclLlB0=;
	b=HF/APzxaNkpl28v6TFXUL9AISn7MFOBw2FVOqrBSlpWUrs8YavpJEuO3HLGQ5j2GH/c8
	 4XiaC+xe9/05C9SZjletXuBMJHjECVoruN+n/8bhOKlf5QbYmS+NXccRpAFCStkFX0PX1
	 asxjv85kTL+lxKlpdP+b0/0rCfqTG2S+Rym/7wUWxrwvpQ7JwAPeaKi7k8p8ypcRMq9V0
	 H6BZzGHOPLWlH1wJww/USt/yuBruaPNeRAVOQrQEwDr7W6l5sC7T2RaeL19Ez1M4feCAr
	 oWaVniwIkwBqWnD/TfRm/sANCz3iA//4c2Tz7RuLe4Qrfu5ccrJJ+ZOjlmMStKA7fwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE0F11F01579;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216980;
	bh=oGRQFCDjlLlsVOziJIMUDvBL+GTCkkY1FkGnGclLlB0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mcpeo/+LuPJZous5yqrwyl92K8AQMjwyW6Xh/8aXG9R6OZeTBVcIANO5/2R820UFQ
	 vNJxfWctiGFkM7ND/stad/YYE4Hpr3mp62aot9wEU5hoHunAibL+ADr+788rpLaTGn
	 7HuuOyOKjzS06RZOCJkLFwpwosOLIkOdvZaLhAJlWTKMiAT9lWSUrKyx9FFXB38f5z
	 et71cFRPzHh/eChcmCW67OvBaP4QecT1A/oJncDEgBfyZW/wXLcJ5X78sOyHaGbKsa
	 YO/2p4Co1w60JA3Os/yJnOoKbQTBi/FJuFmR5BLBuVkYClJXCAhX2jJYyjHbGRonWv
	 VGZK5VTeiHtag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDCB1538B5;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:14 -0800
Subject: [PATCH RFC 13/21] selftests/mm: add unreserved allocation OOM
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
Message-Id: <20261213-hugetlb-accounting-v1-13-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2662;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=jhOZ8DRLbkzbEJOPZhyjbptk+OGMRkns3E3h+yKmdec=;
 b=MmremjSuZf1oHWDmK7X4W5y2zJpUPnrE0xxd1a/RVc4+XTspdWct4SitZ3YWw0VkYpf1qOua4
 IvvuHE0fg+hBzb9BjjiM8UQ4QD9F7o4Gqyq/N9JyuBSlsUS71e0wAzG
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Verify unreserved allocation ceiling enforcement and atomic failure
preservation across all five subpool variants.

Allocating up to the subpool or global ceiling and then attempting one
additional unreserved page must fail with no space left while leaving
all accounting counters unchanged.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index eeb4dac428d77..45ec8d4890c9a 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -617,4 +617,49 @@ TEST_F(accounting, unreserved_partial_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unreserved allocation ceiling enforcement and atomic failure
+ * preservation against both the subpool maximum ceiling and global
+ * availability.
+ */
+TEST_F(accounting, unreserved_alloc_oom)
+{
+	long limit = variant->max_hpages != -1 ?
+		     min(variant->max_hpages, TEST_NR_HUGEPAGES) :
+		     TEST_NR_HUGEPAGES;
+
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
+	/* Allocate up to the exact subpool or global ceiling. */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, limit), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, limit), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Exceeding max_hpages or system_available by 1 fails atomically. */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 1), -ENOSPC);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 1), -ENOSPC);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free all allocated pages: subpool floor returns cleanly. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, limit), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, limit), 0);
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


