Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621583;
	b=3TeyY/0hWeztLwA97mQF7ZPTgQOkRahwLiDjk2p68P4whMQgnnuOqk3+W9tMvb6TLpqM
	 JppGCtkOUHoGxmhwHEiOrUvoLEnNWKENkb+vYWJgl4bZ7V0powU6RP+y1msD7ykkBg06a
	 MONubsw4n32lvYFLq3TaKcme/kW+ETDUx+P6kyJD8DTSc/a+IaxwX1iJYnH+GyOukkDz/
	 nMPe6fyQVynbpHRXNIBq63pXqfNxodIDYOJvOoV6OeOe35cSKplniaCQnaRx/gOeRi4UL
	 Jpa3F/it4vn23rxTWCSaEoXi7mhLLnPgRjDoFHxZ+6EuJq8Xm7KIt29BYxDjlD14dPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZlIl2vkEgo2wUaKoUeVsOfd1DdgFuFUc/3kpTRnNPgc=;
	b=W9+fdjH7DCzBnZCpibIK2UjOTP0/UJf6xN2IaiZ2hBCgM+GDjuEbJm0ie/4bsSsaQAWv
	 WposqLfvT6MinN1WLzB5v0EnDHq+1cMdxsdrBtMBA7zOwmRqfvPFQEtD2ntM+RCdIVch4
	 XpNJ8bxMHsVZLLu3Q8eWK11KDQBUviUwE/uASKlwx5GuOLutBNfm0vuXTbRWtn6Vsl98Y
	 9XDU3dflRPbrfCA3zfmz8rMI4ewiWXvKLyi/qWB5ixFF72zh0+yxh9PgFU6xMIaw1YlOR
	 lMuuxK899sT4BbYuutU2mzCEl4A4FRYqTBgc7zajeFM5Kf7jj9bsnEGoCWShir6sXMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvWgxpCP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC1860A5BE9
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvWgxpCP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621582;
	b=YBrw++QE3zHM/8DGbJGFV/qlUDsu/uxhk48pVjgiGHpZuMOV4HX0pEiPF3d55Y5ez/zh
	 Ea+OOr/hlQe0tnrIKe40xP1UndfnQ+TW/sAFepO36MWlKpbRlm/IcYjR1R2Fy36WDh97L
	 7B7GtltF/QV6Lwljzo30WAnBsC9BC+nKh6y/YTdcmMteTGib3THN13hth20HjxYruka6S
	 DuOiWxGES52Bken1y+RaeWzAJAm+EiAmbU0GsbXAua0qW3O3moSdczLS6KjZO3I/cDrkV
	 /NYbcrOmREP+zc/YnlxbgG3SIlBbBeaF7B8u2vcByuEVQxe4MrHxLS/5b+Y4gz2zx+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZlIl2vkEgo2wUaKoUeVsOfd1DdgFuFUc/3kpTRnNPgc=;
	b=TdHloMfQ7OjM1jQeXyQcDRMfzOnaVjHMBL9XItJye8BQHaaw+TdusoXvrGHxAxxvSSUc
	 eJ7Q7gIl+4/2Kq7+K/nqWC6fcyZ2Y3+K0q45MRZ8Xac0yhJjKiRFdEqZ6tV2Z9KLpixqN
	 lEsDo29FyNS4cnIhk4wL02l1ViUWghWVrL1xpkSocnuIcx8GRQH3UC7LlWsxtstLviPRi
	 kGMwancis/55ZNTJxo1iKY2s3WToiTfr5gxwZM+zLlpox3nxQwdPtqC4MhQz1R25wnrOu
	 CDUvO50G03ZzlsVXuKv2Tyfd0YnFMi3SRGmdlqrZ7gNQXMq1+t1CKLkp5lxCLM8sa7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 938CF1F00AC4;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621582;
	bh=ZlIl2vkEgo2wUaKoUeVsOfd1DdgFuFUc/3kpTRnNPgc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YvWgxpCPVYnqzJjOvXgs+lkKahK24QPEw8Afg7pbt+a8ycYdPbKn86CiU9qFHlwOR
	 97wy68htszttO5K6Ed7pdfiRoMTlbtBHV2LqQkoZOnThHEg+AhS9Iu2CH1QaWPS+rg
	 ZySsK9BIMPFNC9uuH1jPkY2KrSWXxc1mHui0OobAVOh7hCXXESJWlZv99BRjn4RS0i
	 JD6Ys6vkWQiJtuBfBCYGKR6fWR/0bLk6ep0RbuMfXvpRP/cBfbLLchDYvzSprJ8ws0
	 CGbe5Obmo2G0jnZYEFnDjVDueIsoZqYXTA8qSWnaYxULtmtsYopu8Il5YpW9dBrgcP
	 bOl9vTZaAMX0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2018C5549E;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:31 -0800
Subject: [PATCH 4/5] selftests/mm: use barrier() and noinline from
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
Message-Id: <20261218-mm-selftest-cleanup-v1-4-cbd99a2afcaa@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=1296;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=hp/XBw+JYyOwN9Q6uu4DPG1Gk0bgUHHQB+ePevG93tc=;
 b=Nd4CDkPgEBpFR0EEQ2HneY4inhkJ1Sb8PKPtl6NX8zLhJwjoR/XnEX/fAYahm/ewDnmg+6us/
 wPhoOal4UJ5Dr1Kwi8mjOBU3+Mqt5nOTVEbywiBo8OM8PLxrtaULiPH
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

With the shared tools headers in the include path, the protection key
helpers no longer need to define their own compiler barrier and noinline
macros. Include the shared compiler header so these definitions stay
consistent with the rest of the kernel tools tree.

No functional change intended.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/pkey-helpers.h | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/tools/testing/selftests/mm/pkey-helpers.h b/tools/testing/selftests/mm/pkey-helpers.h
index 25909e3b9f7d5..6e8fe06dbf7b8 100644
--- a/tools/testing/selftests/mm/pkey-helpers.h
+++ b/tools/testing/selftests/mm/pkey-helpers.h
@@ -14,6 +14,7 @@
 #include <ucontext.h>
 #include <sys/mman.h>
 
+#include <linux/compiler.h>
 #include <linux/mman.h>
 #include <linux/types.h>
 
@@ -78,11 +79,6 @@ void abort_hooks(void);
 	}								\
 } while (0)
 
-#define barrier() __asm__ __volatile__("": : :"memory")
-#ifndef noinline
-# define noinline __attribute__((noinline))
-#endif
-
 int sys_pkey_alloc(unsigned long flags, unsigned long init_val);
 int sys_pkey_free(unsigned long pkey);
 int sys_mprotect_pkey(void *ptr, size_t size, unsigned long orig_prot,

-- 
2.98.0.rc2.307.g244b56dba8-goog


