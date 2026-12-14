Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216973;
	b=T2grjQW72DjUEV2wrUYEP7FeDSWh8JvdkFnCJG8e8VSHt8PYz8v0CYnwQCoIcst1J2jN
	 kMfN64zSdpJPIONEQTyFMb2fKFQeJQk5Ls1VZQVrLv3Rkyp/P92b1yVcpZMLdk57z4IBh
	 2MRJtKL2mf98aYSIp0yKpAXMBcsCuHHhGuzQoccNnjfnKO55dy3Q6CxtyRMSp7aTXW83u
	 LE85s82P92zwS+9mMsL7vgyP4f4SHi1wnqtIi4/XLJ61HURbZ2QtRfGqyBTSvdEIiR/rw
	 tNQSNU5+OPx79UWw7dG3CN3PtxweuUof7+QO+7inbjXcbu91ZPpQ+jjuCWumecxKvyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216973;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1NsrvFyPCwco3H8IF7+/JVvBmgc62WwVe6YgPhR1ho8=;
	b=N9//7aK3NzbvFnDFeRNw2b/OgTttWPiZfVFr8jap1jmhyp3FQxXauaTk9GxJ/IrGQ/+q
	 24hR9Gic8LIHuZPyi/I3CKzqi9+tKiID5lmZ/z9NFPZSFVGJjlX0u4lLt0+MrzxVwFw1U
	 pUeOZMbQzElG6tEbQ6aFvGIWPLjwfRoKnBlX8zUUSnRKyv+GA6m18BOr9abMwKF7YClo6
	 Prv7VvlMeVSmB2bhJ7Jestr6KmLrms0kJOsnpMKgGMFIbDqOHKsXalHuXg2OEklHTcMCQ
	 aDakngQE+slM9W0aM1f7ar4MOOTt62INi2PNGowl9Wu43HY517DOW633dC4+zPy/khg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBhM34S9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D543D606A33A;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBhM34S9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216973;
	b=YTx0K8Xw026bXSDCGyNoEwLm2KgWN2uU6QnvhOXXy54WLIWin/92DOEKxKB+AZhQ2TFd
	 6DkJ2027+kODLfM4PP051skcd2zeIteuYonP5SVPB9+LYfBcWv7+vQdjVBkzXlf8XATN1
	 +GsGckzh0Y8HLWQ1y9ia494Zy0uQr4ukSyuRZhKi9Pl/qsafMxwM+l9bYCaNEMWT2c0Ml
	 OTv3jrTh6xhBKDb1SA1UanS5ZgxqfRo5xhA7QM5AB5QWUU30UFdTWA/tjqaVysKmN6Kb3
	 V6feqNJ97+OQISjNpskjgQGJ8lkCxbYg1O0LLf7YW4QkNRpTK7pz+3s9z9YXgmTGYdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216973;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1NsrvFyPCwco3H8IF7+/JVvBmgc62WwVe6YgPhR1ho8=;
	b=O0DKB+qyLT4KlKiwew/76jnduG2urBVvP5PqueeWtlhTMoCuuyQZDfn00+sc3Y1cUmRF
	 fNYsLfcbzftKq6qPALmj/mwi+9YGSfPhbsr42JYRpclWpSoltMiGSEV3zALEQR0cQel/r
	 bBimgPHE80PjfxMftBBw8y43ZxvkTPS52hKaQpP2C/P8jpI++fedyBq4eRk1VDm57721v
	 UZNO0bYV7HX+Jmqyc+NyHButm1Hz6v7r1gv+fxfk4ZVckPaIHTSDzVWowSLRhkvJf0aT7
	 CcMi1VVKRpIiLY4WaVcqY0JvpfOvKWztgEZ82zg6m6SNC3VBw0+Hy9N2g7UILD1V0fQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 577BF1F01566;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216973;
	bh=1NsrvFyPCwco3H8IF7+/JVvBmgc62WwVe6YgPhR1ho8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mBhM34S95jnzj/W/QptXCZ3InNTVim2pHblpKzqXa5toYf8+FaLNyUKJEUtngVRWP
	 +nvVyTZQYRctFUCmzR9go2YdtuT+XIxQxG/N7ike5ut3rNFQBpHSdHgCtDCdviEzgN
	 HFBWBBtrZX7YlKD5ZGqgq/xojsJwUqPu09zD5rfwWv1brLpFekf1gQY40TbSk9pfqy
	 FOl3Ks5a7JpJU69zEHo8/phRA+bIgmiNP622dRgBo0po12lTxISrImCGz2PbrcOTnV
	 Y9eBBU7zfdPMi+YWi8U7qhgtXJsveIPa2ttJUpuDAzyStrwxpi4lvnxle8yTHADjL/
	 2nYtPSDAc0uYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D700353893;
	Mon, 14 Dec 2026 02:56:11 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:05 -0800
Subject: [PATCH RFC 04/21] selftests/mm: add partial unreserve HugeTLB
 accounting test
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
Message-Id: <20261213-hugetlb-accounting-v1-4-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2932;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=PnJ3T7zU4neiwNF6j1ZP+opxmg+IvSUzxvVN79uSFdM=;
 b=s/rIK9EC5uDRwxljuSpMpA2e2mWstZLRWQ+5lTZV6ggB0mZdkZFTG0+kzKqHsHVi+9x5pXwiP
 epJAKTLDMV/Dj2ak+0fVPjbRmNVexv5mme5VBN1xEAJT5E8hrkndxXT
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Add a test covering partial unreservation across all five subpool mount
configurations: reserving above the minimum-size floor and then dropping
part of the reservation while some pages remain reserved.

When a subpool has a non-zero minimum size, partially unreserving pages
while other reservations remain must cap the subpool reserve refill to
the remaining deficit below the floor instead of refilling up to the full
minimum size and leaking global reservations.

Suggested-by: Jinmeng Zhou <zhoujinmeng@bytedance.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@bytedance.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-used-v3-0-38aae9b5ccdd@google.com/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 415ee4ccc4002..678b500788d90 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -258,4 +258,41 @@ TEST_F(accounting, reserve_extend_and_destroy)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test partial unreservation across all subpool variants. Dropping part of a
+ * reservation while pages remain reserved must cap subpool minimum-size
+ * refills to the remaining deficit rather than leaking global reservations.
+ */
+TEST_F(accounting, partial_unreserve)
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
+	/* Reserve 3 pages (draws above min_size floor when min_hpages == 2). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 3), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Partial unreserve of 2 pages leaves 1 reserved and refills floor. */
+	ASSERT_EQ(kernel_unreserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_unreserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Destroying the resv_map releases the remaining reserved page. */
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


