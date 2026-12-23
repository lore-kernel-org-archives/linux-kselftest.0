Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064219;
	b=FXknMSDjYJECrQcLfV1zL4jvFqK9WwUBg3JCu7DwkhPvxX0Nzlo4PZsLeoe/wnlxA28P
	 AmH95i5BE3k6MMiht+Cs7SId1cAT3rrGXnwu39mEm1vdZ9ouxBgZy/bFGgLL6021IJWTq
	 ej6Qxi2G7YnLAwBrOa9rj68S1JeiMkjIKQZN588SiJEW6H5d2LD9i++9lF87L+aLLhCEP
	 /fI94lu1DyFRpI7bRLbFb9fsE4T4vu4MMB9NqK+KblzDy09/jutzmihqRqmpEX7tuJukD
	 qF9RREtarUqZhp32UDq6S0CtwTvGEe9WCaMcDHW0hneeBX9BOc99pDKh9rpn1lE3gcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064219;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m2mWBC0zmSmDQHE2XJhZ1T0G+sp8vZ/2vfK2l4tjiQE=;
	b=ucwZIRZ3eVyp1Lv+WmXpk0Hwp0t0nqt2A1uZxZHsYBC+/Q4qDyTPS58S7au45ZorSooP
	 ews7hDKOqNnlOGs7Q8DbCHjqngB/eAQrzw1wIvjhrYm4eKi2iuUOjzF/Gw73TW2Hx7p+W
	 fiyMsTNPNAyrpPzlidFYxxBPIvi4MGBB4gqG6W3gTUq8Kfp1yA2s2FSTDmAo45zuFz1Y1
	 zEadhxvoDbvABXISuIN8zq3oDRtwNbdohSVf4GjvkW+fI4qpGVoE8Dve01xQlE1+9bGWl
	 nSrB3inXyfwRMu/Mx+/yf+nuhMo5+uYI90+gaNfoAw6WrL9OeJMg2DmE+6D/2Ura6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCKYtXh1;
	arc=none smtp.remote-ip=91.218.175.104
Received: from out-104.mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBB1606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCKYtXh1
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uqIBoQj90/XbuD3H/n4UGjPLmsMPgGH9NJE6rep/hCE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798064217; v=1; x=1798669017;
 b=xCKYtXh1AtYA3bJXHnk8mwF9rnmzdC9cQEyujA9OymTWszw504hg8tSAl/Edyc+/kB9UGzAx
 k8Ql3IVVsuEWPn1EAf3c9kRlCXzpbV+s6FBlyTMBp9pQ6huPeiopYIyLofZw1bCtNZhvYqbLJaZ
 vvMt8or24SJkgWFqaoGMW39c=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bab43c06f0a48665;
	Wed, 23 Dec 2026 22:16:56 +0000
X-Mizu-Trace-ID: bab43c06f0a48665
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf v2 2/2] selftests/bpf: Avoid an int overflow in verifier_arena_large with 64K pages
Date: Wed, 23 Dec 2026 14:16:35 -0800
Message-ID: <20261223221635.551202-3-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223221635.551202-1-vineet.gupta@linux.dev>
References: <20261223221635.551202-1-vineet.gupta@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With 64K pages, the bpf_gcc flavour of the selftests does not build:

  progs/verifier_arena_large.c:113:43: error: integer overflow in expression of type 'int' results in '-2147483648' [-Werror=overflow]
    113 |         addr = arena_base(&arena) + 32768 * __PAGE_SIZE;

__PAGE_SIZE is an enum constant from vmlinux.h, so its type is int, and
32768 * 65536 is 2^31. clang compiles the line without a warning and
wraps the product to -2^31, so free_reserved() uses an address 2GB
below the arena base. The test passes because the kernel uses only the
low 32 bits of the address to find the page, and both addresses give
page 32768.

Make the constant unsigned long. The product is then 2^31, and the
address is 2GB above the base, inside the 4GB arena. With 4K and 16K
pages the product fits in int, and nothing changes.

On arm64 with 64K pages, test_progs-bpf_gcc now builds, and
verifier_arena_large passes in test_progs, test_progs-no_alu32 and
test_progs-cpuv4.

Fixes: 9f9559f0acc4 ("selftests/bpf: add selftests for bpf_arena_reserve_pages")
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 tools/testing/selftests/bpf/progs/verifier_arena_large.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_large.c b/tools/testing/selftests/bpf/progs/verifier_arena_large.c
index 67c16993227b..f8a6f8209f1b 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_large.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_large.c
@@ -110,7 +110,7 @@ int free_reserved(void *ctx)
 	int ret;
 
 	/* Add an arbitrary page offset. */
-	addr = arena_base(&arena) + 32768 * __PAGE_SIZE;
+	addr = arena_base(&arena) + 32768UL * __PAGE_SIZE;
 
 	page = bpf_arena_alloc_pages(&arena, addr, 2, NUMA_NO_NODE, 0);
 	if (!page)
-- 
2.53.1-Meta

