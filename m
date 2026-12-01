Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108786;
	b=CL24eOkkR2ALm0I4ILZKApfGqETy9Yrl0aXYO7cJB+Ax4IKz2eWBFoF1mC2Au9o9QN6R
	 RcW0Vb05e5AsR7XkXE22T2Zs8VWSNIqzrBt4TM3IZBgsb6qkj/X4/jr0CbSAIrrx9V0UG
	 fC4x/RhphHd30jBktgIlraS985wmLzmJFqMqPia7O8CZue36fFib3es60WKkzw7PJGkhg
	 w8+hrihX0WBXyYnM+H6gevxcK+UXKe/G14Zo6sg06+iAvc6zahpQ1FVmstCjYNOPs/Qn0
	 ZDWOZXvyHIIni8sA7xY0Ra16NuHot+CzDQf6/dWnO/5JRKSnih1khm7jJ9F3VZODKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108786;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OHYAEpJ2OuCCILbBVI0jVkSD+gC5Pox9MAndUosxiwM=;
	b=MeWm5i5u8qKXchNI1M+HFZcyrKcaXcX0sFs0zQJggK2mlkf1bH6do+UMC7gjIMP00FvX
	 sRstOaMc/jyTzW+5xyvixbZwz3X6NwlVz2ZeIpa0vmkM+T+zYN03dE3TRzsyZWIKkctpR
	 j4dp+3WVUHFLaTpur39aGftjdWaiAtVi0wFVp6WO9Eiyg5PNhvmaQpyB7FPHETFmCljSD
	 KAsFgkZIfStkmuU0lR6mBDe3mg7DGZTgSljAm/A8vjlafZZvIiCBrVgcrZ3uGvj6hlLUG
	 6OTSrnGccLz9OgjrPnJUYK+1HVsmNXcb27xB58xF2Tq22D+rN9OhENGWq7gr3HlTciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IdMsDqjJ;
	arc=none smtp.remote-ip=91.218.175.246
Received: from mta0.migadu.com (out-246.mta0.migadu.com [91.218.175.246])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1764C606A320
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1764C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IdMsDqjJ
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZyOU735lYU3ovIYXRq+2W7LI4ewU6Yu53JkzfuuViu0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796108784; v=1; x=1796713584;
 b=IdMsDqjJ2WztjreeY7bXXd8NO1yMxGQlbnZzmemdtLidHKPpqkZ9EQVZx/9lKBWyaTPFxfOj
 HF2GcoAyDwzFXjwp6UUQQ2ocvGPd1MTYv2TiQzKTkA4iMNEwR7+ZTq2e7OjUcrxPHvsfcW9QECE
 HVfyfroZWC0+Ce3kV/fStzl0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 2e727f4e6a06cc5d;
	Tue, 01 Dec 2026 07:06:23 +0000
X-Mizu-Trace-ID: 2e727f4e6a06cc5d
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: ndokutovich@gmail.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	shuah@kernel.org,
	vbabka@kernel.org,
	Xu Xin <xu.xin@linux.dev>
Subject: Re: [PATCH v3 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:06:12 +0800
Message-Id: <20261201070612.517724-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130173950.41003-3-ndokutovich@gmail.com>
References: <20261130173950.41003-3-ndokutovich@gmail.com>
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

> mkdirty writes through /proc/self/mem into read-only PTEs and expects the
> kernel to force the write.  Under the default CONFIG_PROC_MEM_FORCE_PTRACE
> policy that is only allowed when the writing task is tracing the target
> task, which is not the case here, so the setup write fails and the test
> reports a failure instead of skipping:
> 
>     not ok 1 write() failed
> 
> Check the permission at the entry of the two ptrace write tests and skip
> them when it is denied.  A kernel built with
> CONFIG_PROC_MEM_ALWAYS_FORCE or booted with proc_mem.force_override=always
> still runs them for real, so a genuine failure is still reported.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
> mm/config, which applies once that fragment is merged into the kernel
> configuration; this skip additionally keeps an installed binary from
> failing on a kernel that was not built that way.
> 
> The remaining subtests do not depend on the forced write and keep running.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
> index 68dd447a5454..333d450d4ff3 100644
> --- a/tools/testing/selftests/mm/mkdirty.c
> +++ b/tools/testing/selftests/mm/mkdirty.c
> @@ -91,6 +91,11 @@ static void test_ptrace_write(void)
>  
>  	ksft_print_msg("[INFO] PTRACE write access\n");
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +
>  	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
>  	if (mem == MAP_FAILED) {
>  		ksft_test_result_fail("mmap() failed\n");
> @@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
>  
>  	ksft_print_msg("[INFO] PTRACE write access to THP\n");
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +
>  	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
>  	if (mem == MAP_FAILED)
>  		return;
> -- 
> 2.43.0
> 
