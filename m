Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108897;
	b=Gf1wcPJbYkCaHdwAniBRbXPL+QysC+fhxrRCqsZ61LlQmVE9uOoaukGnnr+vk3hNJa47
	 cGjtl2JWaYTJLaNhgaM+w+NEMavZ5ZlRWp64IWJGgaD0NRGjrTK7IH1z4Aw2VqgUHyX4N
	 5Fy2174X8I3nWgIxsZfvYK3bzf1qP9F1hSgrxHJMzt/NqeDu3MxNb6/YwttgCcO49jEZg
	 12gGYe4tTUEwsBwq2/RMiqRX/+o8SHhlelKxb3Pusmzrz4/7td0IZkbFEOZMe6BgmDsLP
	 XBBGDdtG0ijRnD6pBahytdUAji2unuTqr6HtLzQ0Np3eyfYcO6IHqLO6P4mcU7SmC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108897;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e/5J0vfv2CO0FhnEt7YsNBITmsvnc++RYav8F3gBubI=;
	b=FQkwT9u9Cd2aYU7+KWoIGXoer6U4gQo9dxha04iaOpG4oS5VtH0iN2W5Sz0/pwQBpT8Q
	 RofYIozh5ZsLEOrLEddXcHWyS6fTJ6T0u/wTDZAzwhLCaa21ezEzSCxej5mMpEJ22HBAS
	 +2Ak+Qr2wfJKtDcY5+60wjvmyEvF0GLksFFfeiYJDu7e+DlDeWxnlhdLVMpu2tlinGVlz
	 66Gk912KydQeQ6dLgbizMva/pa6fbyaHILSwReVzo5Wmf7zLejLSJwkoHQIjW3jQGO2Dq
	 ltup9LGLVthuIy0CBRzAgTJj26i7hMNCwL1W/RCMgfZJbtWOQUPWMxr9aExA2vZIC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QR9fqV0T;
	arc=none smtp.remote-ip=95.215.58.174
Received: from mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E10060A2602
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E10060A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QR9fqV0T
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U4yW6dzXXiTAnFtHvCmub/OaDcRsgPA79o8w8Icsahk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796108892; v=1; x=1796713692;
 b=QR9fqV0Tds1JPIoLO9r1u9gCd0L9I1NGAzTbvOnhIN9oU2P1/j5cswpxcC9aLkZG2hxs150d
 oCvIVr4CNgb3WTC1y3meRxtkVk9QmR9OMzDdpahfAXFBl80cd+TeGJ9VJhOJXL69KoHl/L/tuJx
 gcBbBQF6+XrHLS7LspTYdDW4=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id cf95ef76ac9b300d;
	Tue, 01 Dec 2026 07:08:12 +0000
X-Mizu-Trace-ID: cf95ef76ac9b300d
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
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:07:58 +0800
Message-Id: <20261201070758.518354-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130173950.41003-4-ndokutovich@gmail.com>
References: <20261130173950.41003-4-ndokutovich@gmail.com>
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

> test_prot_none() stores a unique value in every page of a PROT_NONE mapping
> through /proc/self/mem, which is a forced write.  With the default
> CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports
> 
>     not ok 5 ptrace write failed
> 
> instead of skipping.  Check the permission at the start of the test and
> skip when it is denied.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
> mm/config, which applies once that fragment is merged into the kernel
> configuration; this skip additionally keeps an installed binary from
> failing on a kernel that was not built that way.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
>  1 file changed, 5 insertions(+)

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
> index 31c06c72203f..ffb25b250d2f 100644
> --- a/tools/testing/selftests/mm/ksm_functional_tests.c
> +++ b/tools/testing/selftests/mm/ksm_functional_tests.c
> @@ -629,6 +629,11 @@ static void test_prot_none(void)
>  
>  	ksft_print_msg("[RUN] %s\n", __func__);
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +
>  	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
>  	if (map == MAP_FAILED)
>  		goto unmap;
> -- 
> 2.43.0
> 
