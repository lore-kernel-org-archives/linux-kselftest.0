Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109353;
	b=2kUfKgf0G4pTxqy2SWrCz4yFSaq3TPEWyHWQY67ritvwTxmx5OVv8Uz/d1cFdWh92wW1
	 0+c7MDeUrUIiOHqrOsTlgzLef8SG0NgJhsHXhkpdUqO2Y1caSe1a2Ujoyr7do+Bt8YzMi
	 N+nhGB6NC68dukB0AXcQeEy6ddPdpjYVCznmzvrR0RtcxT3dK1wn2/BTgT82YnL9E6WaR
	 Ft2dBi6FwIoaMixqjlsnhbiyH36H2gsgpeiQdebDqE8BZ2l7VCR/5WGUawMqT6Qer0raS
	 1lLm2hpi7nngBY99fuONztq4CSON3+sjE3mqhzw89qD0HZVEf6Pj/EY5IdHzQ64hFCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109353;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8keu8x35l2agbEShdmi0RXcX2PMJv7yp7D5GzdiUK4=;
	b=wGiaa5s06KZC95XbxeF9XcjELNYDRCo21tab6pDCyxsA/dsrp73GBf0xvYEEzgTSq50t
	 ulTxtULevq/FuEn86Uy300wILTEz55mqvWCiSx7KRljMNSu2wzibsr+qw7lP46oWAiFnB
	 hkF73KNYcNDDWLZw8kjwdJDJHLPwChTXKDOHL6R9ZWQD0Q7RpTTwxmV9EV8rtr12K90VI
	 istJ8qInHFd+trLjauUzShvFerpRc5BqH18LJwboF5AGznpyg+G9SV3pz99rUrXgMEuNv
	 z5JpyuOn9pRZAFfK0wSRhgVGBPLnYQOfrUPZC9hQ1E9Ny1ddwoi4hDgcR22AvyFK8tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fFTLljph;
	arc=none smtp.remote-ip=91.218.175.133
Received: from mta0.migadu.com (out-133.mta0.migadu.com [91.218.175.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0777D606A68C
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0777D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fFTLljph
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MiUC6QQDd+bsJEP70mSCxK1GJE7ruFg4RnFUMNbIlfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796109341; v=1; x=1796714141;
 b=fFTLljph1eYZmcN+R2/Qji2pMn7Jv2m0jvR3SCSVEruF5CW5qAJC0V6EW0PCKmPBOavumkrb
 +sTMUOZqA11f+iELS0N/9I6KmzxwsbUMbk6XhnEpTO95ocfcCN+/Vg9F14do6aNQavr7KP2P0kY
 CM5eiUPgQiOuM609SDUEDzco=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 46d7966dbecb82d0;
	Tue, 01 Dec 2026 07:15:39 +0000
X-Mizu-Trace-ID: 46d7966dbecb82d0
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
	vbabka@kernel.org
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:15:30 +0800
Message-Id: <20261201071530.523346-1-xu.xin@linux.dev>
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

How about "FOLL_FORCE write denied (check CONFIG_PROC_MEM_ALWAYS_FORCE)" to give a clearer hint?

>  	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
>  	if (map == MAP_FAILED)
>  		goto unmap;
> -- 
> 2.43.0
> 
