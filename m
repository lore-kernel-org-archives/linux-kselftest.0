Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621583;
	b=5Fn4EelpZz6AFU59DFx1mQA/6UeRRuXIzFtuU0P+PpYdhDLrESkdOqcYbEJNOUscQpOB
	 quxo3n2Q0pdzUVsW28wXcvm/d++wCTAd/24hMLKBAOJDdOIUY0JvfX2lOSySRyROMJYPg
	 89u/A0Nx/oBQBoftv1JSj1Fx5waPFZb0ufkGN3jK7rBFZv4JAc7cVXwa1bUpFs9DKtLbt
	 99KL91Xx+djSGWMBZaSgU5vcoIMj9CKNoB8yY32OmoZ9oCHQVNv4zIpBJ10EI/5huBJgJ
	 wyXFEyky21C9RROVR5rM+vAOi8AL1f71IdNvfARGo18ZhZMAo49fLjemGj/5Jbg4xnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JcZacahRouDbo2oWaqWbTV79+oOWTK7DqG0KU3tqV6g=;
	b=zFHdFXt3RdoJpotqQBdHW5rwvFF63kR8OKQN1lkKXcJ9Cyxs5j/T7TwLf+z83ullKQmt
	 qpbL4yKnfkK3kVnp+NMEJpuG8e68JWyMIGrLQj89bErI/7jbBjUvhmEKtlljBIj/jsxTM
	 raEm42KC2zNnQDj3eiYs2GzFErC79JMmCoiGf+p9N5KXX2+yJSP+opmG7Fktv1Q2Nv4y2
	 VNoAbk5rmE1PR/B1i4ut6Nh93qo5h9Xx6dLFr0CxGZZuq2YYHtCG8pHMsocMtdUfuC8Ru
	 0GfG4Q/tyXc/Dgj7x6KDj6m+DW0wm09sQS98lwbvLzYzgQcqakjKoMvOkJO7d7MQVDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGCPZmtt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC6260A5BDC
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGCPZmtt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621582;
	b=lt30a53QZRhO1oYo9qSdru/Iz7cz0djHR4vc5p/JBd7PHAWrKqNa2MFvD6QujZJs5tV7
	 8QMtn1R+7RYznIrEeh55tpb42Z31nW6hRNdyczH/hXdqJ4Bm/vHPx1VC1f2X8EOxffjw4
	 Gbk1wmnsS5l455IMNBPX+Z0RVK48Yto+L8+HWfAN3EBbNfcxPp4iBgCUTeao9D0tVfd8W
	 bDa5jB++1pVeHmjgXnRoOognNF9QjZ9wU3qlC448bmYKLW3hUKHG42VR/w+2X2uSmEsPk
	 /b9xKraNEWv8UClk3inB1n7xsKNrNyedQygnve8t19NfPxYgUODtXaYYrQ8bUiGXFTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JcZacahRouDbo2oWaqWbTV79+oOWTK7DqG0KU3tqV6g=;
	b=uRyco466QEhPhZLHe/kJ2+oPLIhCQrksApYi7Pl1ucE/tViR1kuthV7X9EmWO7sepbQn
	 vRNnMbdpZAm1bo1/bY6TZr8FUmWVbiPvtC865E67wfeS6iE+pv4Z8w6SciRfk6zLKPvtF
	 7sTIDifwdLJXsaItYIR2rHBHDEzvlSfnD0tRhSm1HRp08UX65PCsUMpBwOiBovUBXVZiY
	 hpxawEJg01EJKlIc5DhREd2jERFOuVQAShSM8NQSCOs38XxgER7pZbe8jFaSLI8TVcppg
	 L7w9LAltd2pPTaBAPKqsvcyuA37MLfidbQRSzZuQDREEwswcavj56ccS59fheHdSScQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 011AE1F000E8;
	Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621582;
	bh=JcZacahRouDbo2oWaqWbTV79+oOWTK7DqG0KU3tqV6g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DGCPZmtto0yVsUwFsgUSXfMfimATx2o30wyfXtOV0xByM/HNMNgQO99TPcRZBSBxP
	 /a/lP0sr9WhWhXjVUklkPYzJX/JvDKRiA971R4jo5pM0ZjZmG6Kd4I/przEJr1bfJd
	 IVyy62KOb+hb4j7+sM2GXo7EX7VNyuftADHY9sNH+qxMX//UjKA95nc4bok5CR3dXh
	 uGcvEBtUnPJlyJJc1wIPFaINS/qKuKxjemZjcX5hmwTLp3uA2pAdMtedn3729028qW
	 Y5ci06E+2ertAqSG0lfA/VC3B57M1dPpfCxKJ26LwAdQeckfGDYPeIsJI5ehwprOZ1
	 MyjIFnxfEtoXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59748554A2;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:32 -0800
Subject: [PATCH 5/5] selftests/mm: use compiler attribute macros from
 linux/compiler.h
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
Message-Id: <20261218-mm-selftest-cleanup-v1-5-cbd99a2afcaa@google.com>
References: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
In-Reply-To: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Lisa Wang <wyihan@google.com>, 
 Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=1794;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=zZE6A33CLGDj73dPd1CWZsPZme2lMEJh82J0tYZWaO8=;
 b=8s70BPn/VaY9uCG2M38BCg2OZ78w8wAGxMWrc5Jpkv8T9z/GqrGxjlYXeWYe4SRocgvxpnNWH
 UTQXGXXI8DiDlb7VWu7Os0zXuP47ghb1lfJWmkB6pVL6CQZUPHS1gtA
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Replace raw GCC attribute annotations for unused parameters and alignment
with the standard kernel-style attribute macros provided by the shared
tools compiler header.

No functional change intended.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/pagemap_ioctl.c   | 3 ++-
 tools/testing/selftests/mm/protection_keys.c | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/pagemap_ioctl.c b/tools/testing/selftests/mm/pagemap_ioctl.c
index 03898b4f6cdab..ae07d91c570ef 100644
--- a/tools/testing/selftests/mm/pagemap_ioctl.c
+++ b/tools/testing/selftests/mm/pagemap_ioctl.c
@@ -7,6 +7,7 @@
 #include <sys/mman.h>
 #include <errno.h>
 #include <malloc.h>
+#include <linux/compiler.h>
 #include <linux/types.h>
 #include <linux/mman.h>
 #include <linux/memfd.h>
@@ -1641,7 +1642,7 @@ static void zeropfn_tests(void)
 	munmap(mmap_mem, mem_size);
 }
 
-int main(int __attribute__((unused)) argc, char *argv[])
+int main(int __maybe_unused argc, char *argv[])
 {
 	int shmid, fd, ret;
 	size_t mem_size, buf_size, i;
diff --git a/tools/testing/selftests/mm/protection_keys.c b/tools/testing/selftests/mm/protection_keys.c
index 42675ab6f4ea0..b7e18afedc445 100644
--- a/tools/testing/selftests/mm/protection_keys.c
+++ b/tools/testing/selftests/mm/protection_keys.c
@@ -70,9 +70,9 @@ noinline int read_ptr(int *ptr)
  */
 #if defined(__powerpc64__) || defined(__aarch64__)
 /* This way, both 4K and 64K alignment are maintained */
-__attribute__((__aligned__(65536)))
+__aligned(65536)
 #else
-__attribute__((__aligned__(PAGE_SIZE)))
+__aligned(PAGE_SIZE)
 #endif
 static void lots_o_noops_around_write(int *write_to_me)
 {

-- 
2.98.0.rc2.307.g244b56dba8-goog


