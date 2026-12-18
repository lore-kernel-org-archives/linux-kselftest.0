Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621583;
	b=shsBxawrEybOcJ9CKL4lYjUPdnR1l5ZqHLZY94L5xv7vkgjTsoKrfO3tbzfWEmt7NPwy
	 w7syiZ3OXOSUp52cZmmbjzhxbV7Bidobql2oK3wPub4JMF8PhH2LUZGqSP4amJDztgCCq
	 Q2SDOxvLS1qEv+844Xdhf0Uof3OvMoPyfA2WVE6pfzQ1FtfJkn5LZjx0GwG+ekWhOPQ7H
	 jnYKWkOxneviO/ETxcFWnsGg5I7G/zFT2QrzK2Fnt2NzNJXOuvpze/v4TtRZRvVR/I7rb
	 2egewn55M3+nMZpR2/e65c7xlk7jC+qWYsQBePSP05lELBXxcWiIUhkLidW4cws72nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0xXQinaj4LaNRX4n65a1KZq/hdPN+2a+P41YmBuQWTM=;
	b=JeliCG1esjSPYJg6xIZLx8DCpiintSwhHTa5NscZz0jvCC24gTplMEOLvnTKRdJNdVdA
	 s/+hGGSVyWMH5US8yOvh2nJtEg64mdhh7NHUP1KJf95QaNYenZEYjTDMqbsOvwOhfNHkZ
	 cEx1VuGXriEcdSxgrZM6TLrxrd8X9sRuoBovCCe+u8xhfZRe4b3UbO3lRhMKF2C5ZNSNM
	 gU8/zq9xBbG3xW0gy5DaQyBbgKaVHQwNSkdtv5UYTKxE+Ip3Ux2nsaCEmOTwjnDw89hv2
	 OUKw6595nOHhrX7l/rn2syHAqsMrDizmdjZ7j3EeO6LDIpgBCVIXUWkqz+EqYN8DEEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foNEx64E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D2B60A262B
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foNEx64E
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621583;
	b=0fDc+yJuWN8Vm9mWMSMAl3KO/+OrA7gRJdAkZueUAIiDqR9PzTj0oww1rACyap+oXqRI
	 6Wgd8h+10TTjM/msIpc59HzP/YhMSXLasBQ82PyGUo7fiVvLTwqmFCY5eeSQSM37j/66N
	 u7PghNvNpN5HW3ay5p47Eo/DoUGfubtO7V2oR9T4r/Ckx9vONrAal+fd/3zq0uOJxktCe
	 NKyE5tbk7Hgcbn1bvdpv4wPUgj48cswVEQopkR7trbPM9uCw1nTlcsZlhulS+nVqUCq15
	 7rnb2StaEBJxAqv10U7bZ0/X7GZo9kxUKcObObYQcQzzcITdjFKRlLlSHSz5oF8bPbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0xXQinaj4LaNRX4n65a1KZq/hdPN+2a+P41YmBuQWTM=;
	b=u638iMFyuWREZqhatC/qci20ApTRxKKxrGsv2rGJ82dugV2onRUrYFEpz1mI10PgNcP2
	 6u9qm+6R6fgDI6ZPl025OKTTBJsnuXhH6I1Vpcw2+1OM2ytmrZMhR9+vVTttuTZZvrMJz
	 Lr4XeCrhxtP5f35xBPsT4xUYO2PJv9FITkQPRRLkOoAdt0PCYYIAwni5Rhef/U1vG/jw2
	 UtalwZ+qzMgIatd4+zwDG4/PbphDfOUfM1Uiu/b9AXc0Xp117HmqglzjtuKGsNGHk0qmS
	 z4m1cF3+Pe1o2DlEsApcGfhCQq7adGgc2mtYjGhZv2XWQBQYfSmODlLc55Be713d6Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 598631F000DC;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621583;
	bh=0xXQinaj4LaNRX4n65a1KZq/hdPN+2a+P41YmBuQWTM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=foNEx64Ea2RE1eGSRZbXH+oEkJMzJLLeCqKFlYUBnEPTw0kJa3BOBLwpWv5TCnHW0
	 tDR6TJpSON6P1up9KxYiLwRYdgJdoezMQQNk9ILBVDu0xcHJpPwrT3UxWQIT1QJNdf
	 eam9g6Ecehe9gmscKwvQXvZYLowF0u8PCzhGks1knm3xlzmW6qQrSKRWWzKbQ5uMvq
	 Z4dqayLQjiKhzN59ihayHMK0kgQIraRuI6BRh/53r1/a9oYlO3OlB5QRghJ2b3lWtw
	 0h0kJK2Y8EmnQJLF3JGyF4wbNKYebMtb2/DvC3h7PFggUlXCh0lYhss3kr3PFQP/dc
	 XP+hABpp7KuWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD66D5549A;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:30 -0800
Subject: [PATCH 3/5] selftests/mm: replace FALLTHROUGH comments with
 fallthrough pseudo-keyword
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mm-selftest-cleanup-v1-3-cbd99a2afcaa@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=3074;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=C24Jh+uE+ke40z1xev26sK/eRz1sDBIt6RBOo9nXeGw=;
 b=GaWsjDYjUa219UthvN0rtOfxEJe1RDX7yad2qHAEk/Z9aGqnsoYLfW2YW515dr7n9nGfcksfr
 47VONwS5TVFBD+6P2julGhrlC/3YZcqO1cqDjawvj9ud4ITr1l2PnFH
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com

From: Lisa Wang <wyihan@google.com>

With the shared tools headers now in the include path, memory management
selftests can use the standard fallthrough pseudo-keyword instead of
relying on comment annotations for intentional switch-case fallthrough.
Using the compiler-attribute-backed pseudo-keyword matches kernel coding
conventions and avoids checkpatch warnings on fallthrough comments.

No functional change intended.

Signed-off-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Link: https://lore.kernel.org/all/8a99f753-0713-4194-8eb5-90da0724e647@kernel.org/
---
 tools/testing/selftests/mm/cow.c            | 3 ++-
 tools/testing/selftests/mm/gup_longterm.c   | 3 ++-
 tools/testing/selftests/mm/memory-failure.c | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
index 3264a828575bd..ae2b6a49643c4 100644
--- a/tools/testing/selftests/mm/cow.c
+++ b/tools/testing/selftests/mm/cow.c
@@ -19,6 +19,7 @@
 #include <sys/mman.h>
 #include <sys/ioctl.h>
 #include <sys/wait.h>
+#include <linux/compiler.h>
 #include <linux/memfd.h>
 
 #include "local_config.h_gen"
@@ -1380,7 +1381,7 @@ static void do_test_anon_thp_collapse(char *mem, size_t size,
 			wait(&ret);
 			goto close_comm_pipes;
 		}
-		/* FALLTHROUGH */
+		fallthrough;
 	case ANON_THP_COLLAPSE_FULLY_SHARED:
 		/* Collapse before anyone modified the COW-shared page. */
 		ret = madvise(mem, size, MADV_COLLAPSE);
diff --git a/tools/testing/selftests/mm/gup_longterm.c b/tools/testing/selftests/mm/gup_longterm.c
index c9d8b44912638..ae5db7eccaeee 100644
--- a/tools/testing/selftests/mm/gup_longterm.c
+++ b/tools/testing/selftests/mm/gup_longterm.c
@@ -18,6 +18,7 @@
 #include <sys/mman.h>
 #include <sys/ioctl.h>
 #include <sys/vfs.h>
+#include <linux/compiler.h>
 #include <linux/magic.h>
 #include <linux/memfd.h>
 
@@ -161,7 +162,7 @@ static void do_test(int fd, size_t size, enum test_type type, bool shared)
 			result = KSFT_FAIL;
 			goto munmap;
 		}
-		/* FALLTHROUGH */
+		fallthrough;
 	case TEST_TYPE_RW:
 	case TEST_TYPE_RW_FAST: {
 		struct pin_longterm_test args;
diff --git a/tools/testing/selftests/mm/memory-failure.c b/tools/testing/selftests/mm/memory-failure.c
index 135a2e8069ba5..e24146086ac9e 100644
--- a/tools/testing/selftests/mm/memory-failure.c
+++ b/tools/testing/selftests/mm/memory-failure.c
@@ -8,6 +8,7 @@
 #include "../kselftest_harness.h"
 
 #include <sys/mman.h>
+#include <linux/compiler.h>
 #include <linux/mman.h>
 #include <linux/string.h>
 #include <unistd.h>
@@ -165,7 +166,7 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 	case MADV_SOFT_DIRTY_SHMEM:
 		/* The page content should remain unchanged. */
 		ASSERT_TRUE(check_memory(vaddr, self->page_size));
-		/* FALLTHROUGH */
+		fallthrough;
 	case MADV_HARD_CLEAN_SHMEM:
 	case MADV_SOFT_CLEAN_SHMEM:
 		/* It is not expected to receive a SIGBUS signal. */

-- 
2.98.0.rc2.307.g244b56dba8-goog


