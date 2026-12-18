Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621582;
	b=q9XEJmEBMw3vWiDXjs25rIPRrnsORFN/kVMS/ItrvGTHvVv93qArPTMQvHkiWUjY+3U5
	 40TKM6UVxRB0Qh7Cr4vGdAgrLfQVklAaRu0nB3XN5VIXH2Tely558v0z5xrXI1/HLWSVH
	 ixeD9EYdyQyymk9uLGeUAtZSfqRrGbSwjf0yg58Pz+zfC9AzRBp604WclSUxkkPoCXV+5
	 Fr8pLim0k1ilCrhA1i3WVeyinnQEu5yFxdAFioiGb3HsYSupYXJXT9RwsP1Ec1A+zvweN
	 WenPOrO5V1LUuK6w+RDf+C90i0WZK7eNQE7ZJ1W9AAGvs1MP5V90hCExvsMdw41/Yjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621582;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6tstmUa/KvU4SfWu8b77IptB2st9AJnPkO89LLT0Nmg=;
	b=KG3ozJwYd+2imuklq1vtlJWsi65CfRLYigXqe0P9epGrkf+bFJ/95Tm9YyELaMrwUazT
	 WEZ57rKseNtqPrELOnq14b32nPZcwXbStqXGD/xzzSsJY0XEvgRrAVDAMHibq2pBisw/b
	 zV4ZfInezMWlJI5AnAkiuRHPYUUt4q8hzFS9UeUswaG9eBw6F0Qx22hx0a9cjndvPcuWg
	 fu4D1KwcVI7Ur3iF2b0iiBcZpf/VbR+oMo9ZxfH2pZ6YhegTQnT3017Z6L+wL954XRIB9
	 NKUHA9ReV6LTkUsDg4EQLS63oEzjhblamsECy+0QkJQ5IyAxJYPmLk7xG9hgenv0bvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPr1kXg7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FED60A5BDC
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPr1kXg7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621582;
	b=c4crc7qUg9JA8+aJPUos+7LOaz3TYyi9KqVkVuAPbPmgy+54WndtpiG4CVporCv5bEnH
	 oMLZOwazMz12HoF38axOt9V3VvIo02d/EEGx8o6i/4zR+FQhkhvRulPGLt2ssyATw51kR
	 PpB7LpkvALLzYXzrFbTeNsb/eXQ6ejTJ5l3C+X0JMwC8zp/f1eKTIE3KM5fJT9gKIAVFG
	 0VeSjylUkcoKCO8Pm5PTcIMH5cpGoF9lqpzfkgwyDsPhlirOOt9ZHA5Z0b4ATHJznKrhb
	 7rGIni7zqRgu5mvKFGniQvusdOMW7c5RN8dPdr8H1VazG4TubNT6yM7mjV23FrUV6cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6tstmUa/KvU4SfWu8b77IptB2st9AJnPkO89LLT0Nmg=;
	b=sz0TcrtB2lMX6oNUooyP54RBG/JWUWXBFgmNR++HJOpogvUGql4v88Cpisx44t1WMhZd
	 6SspijaobgZntQ8fh9ksH7jmbfU6ljtW7Hibq4ywMTC7OmY92mJ5g5/KU6AGJS55wc880
	 JAZWczLfIwYRYJI9Zcpku8Whw1kTSMPozz1VtcIq0UcnpCnzqT7QgnfmDCfezc7a1Neqn
	 qbpf5zMqMUGwPm/Mv3BlWEu1M+H2lZQERZL5rQYkvWpisO9lceL+lI75kUG6nAlinkSl1
	 MFxbmDhLy06iGqA6JEerPZomzAZWs6+M/2zJZ2snkiHDj7zrB3/1e+dKMBCwmXS/udw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 247221F000D9;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621582;
	bh=6tstmUa/KvU4SfWu8b77IptB2st9AJnPkO89LLT0Nmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mPr1kXg7j5vPb8Uf04Sys1TxzFdB8+XgTkGxRh6I3kNQ7fj8oge3DJMggDBfvd47N
	 V6cF1vcUevZQlYuuQjbxSe+GRFSLyYfnce3umhP1jBNuLJZksN0v8crh2ME0YNgq19
	 81UmkDSYOe5yDfQj8SL3WuJ2BIMUh0FUxLHAfmXARcI0wMNkQIQCNP3Q8TsWUUW41a
	 ncpoEbtvYGT6SKooPU8elNyES6U59nOC7aVAXfS7cwfDD2NW1NIrfIOcsLw3qPl9Uw
	 9fBZ8JDfcyDoIOrBpHTIn6wTgyC1Agp444IuwgZY30C+YQcRQf3V/K7Wp0G+vQLCRd
	 B99R+WNiFdvUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A73E255496;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:29 -0800
Subject: [PATCH 2/5] selftests/mm: add tools/include to CFLAGS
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
Message-Id: <20261218-mm-selftest-cleanup-v1-2-cbd99a2afcaa@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=1826;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=S7MegH4wB2T/gKpmDM1DmLvwv2+W9RpAO8pExwh+BXM=;
 b=BSJHyJLKeEvjpyTnLnnD0ElRat49oxdnO4T6gd2zCK1pFOQJUvOpvcIKvSMzx7dv1eRW7FMdq
 9lLvTg8Km8KCE3hbiE+atSvF74d+KhWY31LXt2xSQ+uE9Im2nHTFJ+P
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com

From: Lisa Wang <wyihan@google.com>

Include the shared tools header directory when building memory
management selftests so tests can reuse standard kernel-style helpers
such as min, max, error-pointer macros, and compiler annotations instead
of redefining them locally.

Remove the now-duplicate local integer typedefs from the protection key
helpers since the shared types header provides them.

No functional change intended.

Signed-off-by: Lisa Wang <wyihan@google.com>
Co-developed-by: Ackerley Tng <ackerleytng@google.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/Makefile       | 2 +-
 tools/testing/selftests/mm/pkey-helpers.h | 6 ------
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 0ea72e9979347..4caa8f85f94aa 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -37,7 +37,7 @@ endif
 # LDLIBS.
 MAKEFLAGS += --no-builtin-rules
 
-CFLAGS = -Wall -O2 -I $(top_srcdir) -I $(top_srcdir)/tools/lib
+CFLAGS = -Wall -O2 -I $(top_srcdir) -I $(top_srcdir)/tools/lib -I $(top_srcdir)/tools/include
 CFLAGS += $(EXTRA_CFLAGS) $(KHDR_INCLUDES) $(TOOLS_INCLUDES)
 CFLAGS += -Wunreachable-code
 LDLIBS = -lrt -lpthread -lm
diff --git a/tools/testing/selftests/mm/pkey-helpers.h b/tools/testing/selftests/mm/pkey-helpers.h
index 1531e1364b6d4..25909e3b9f7d5 100644
--- a/tools/testing/selftests/mm/pkey-helpers.h
+++ b/tools/testing/selftests/mm/pkey-helpers.h
@@ -19,12 +19,6 @@
 
 #include "kselftest.h"
 
-/* Define some kernel-like types */
-typedef __u8	u8;
-typedef __u16	u16;
-typedef __u32	u32;
-typedef uint64_t u64;
-
 #define PTR_ERR_ENOTSUP ((void *)-ENOTSUP)
 
 #ifndef DEBUG_LEVEL

-- 
2.98.0.rc2.307.g244b56dba8-goog


