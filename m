Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427724;
	b=YU6NJJ9Xa4+La/ycXCXrtp2wT9QmKx7om7fNFVd4vuyG3t60wDOmTAiN9dUGYmsn7Ohk
	 Cru2xR1dCDSewX7f0Ko3jdV+WtICUrBWazpV28xHg4X2nfbGNcLfDsIpVo6w649IafiFk
	 f0nmwQAkGzfe/FmNi41tjCAgG7tGI3qt7Zwz64nB6nukKAx/ylU1qS3gjpCCfpldZX2PE
	 ndfcVFIPFnCiZLjs9qqFUPQuGQFPPwACnFjAkHyLYAwrxeJGAKQNJ8ldf5bQka/3pWV2V
	 gM2kF2I0AM4cJxjsZhpVJIjyDuK3lKGlWOhkoS+Q5ylnwTsnTdTuPXREP9wg3yL/P7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nyiKI0x1yXX43BUODINHI39/XQw+54Ig8zCwLVoznQQ=;
	b=CZNVfhO/O49dnEXVNP37c6KVF83WFHSc9Esl8NVvd4ZVBiNx7GXmM7Q/k9J6drSIy6/F
	 u+1y9eSpIPGow6GpghzOVgKG/xPISDTbXfI4I2c7/AqLVR5cjsFZc0Cxzgqu0B5oUtO5C
	 nrIsyJpaycEhtdOfyjgR+8xLbE8s+OAPak8AJCSJUM+GpOp8TJDXvhkhFdLCh9y+9YxN5
	 H8Zz7orAqmbDMM2VPQsKhCkxD3tAMnLLrufuUJpwTP8C3BDKr7FaaRAEmEh6kOTFRNyeZ
	 ztxBYKO8PBYi4ibGJBlpj9vWK1kmTB3MchPbIzuFoBTEW51YvLcV+BNvRzcd3bl/xZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DI3QovDA;
	arc=none smtp.remote-ip=91.218.175.172
Received: from out-172.mta0.migadu.com (out-172.mta0.migadu.com [91.218.175.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AA6606A682
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 03:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AA6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DI3QovDA
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o5Zbg5dOTB+O3A7HnD372xw9pQVTdNN8tULBbxHA8cc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798427721; v=1; x=1799032521;
 b=DI3QovDA0mkWQjKALLz3bb/KjTEPorljDekeEQwGRFfn+dPrVVhQCPgheJDfJNw16iNdDXq2
 083S0vI+d/fpzvfx7zZS7EhNDVDeKwwl2fHZG0beP6DUCSdG5Gjs+/5NcgbSdmAIX48vM6rg7bj
 TU65yhBdIuWdr1dzNH+ZhdTA=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 88442d0e1367c64a;
	Mon, 28 Dec 2026 03:15:20 +0000
X-Mizu-Trace-ID: 88442d0e1367c64a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 11:15:12 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net] selftests: net: udpgro_bench: use IPv6 arguments for
 TCP
Message-ID: <azHUFJtV2BIYmrjX@fedora>
References: <20261225093925.1144-1-goodmandqp@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225093925.1144-1-goodmandqp@gmail.com>

On Fri, Dec 25, 2026 at 05:39:24PM +0800, Qipeng Ding wrote:
> udpgro_bench.sh runs TCP, UDP GSO and UDP GSO with GRO benchmarks for
> each address family. The IPv6 block passes ipv4_args to run_tcp(),
> repeating the IPv4 TCP run and omitting the IPv6 TCP baseline.
> 
> Pass ipv6_args to run_tcp() in the IPv6 block.
> 
> Run the original and fixed zero-argument scripts with a stubbed
> namespace driver recording the arguments. Only the fourth of the six
> calls changes, from the IPv4 to the IPv6 TCP command. The other five
> calls are unchanged. This checks dispatch, not benchmark performance;
> the actual network benchmark was not run.
> 
> The issue was identified during data-driven white-box reconciliation
> of structured protocol data with open-source code using AI. ChatGPT
> assisted with source review, the fix, the changelog and the isolated
> dispatch test.
> 
> Fixes: e87f53b4fab7 ("selftests: add some benchmark for UDP GRO")
> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
>  tools/testing/selftests/net/udpgro_bench.sh | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/net/udpgro_bench.sh b/tools/testing/selftests/net/udpgro_bench.sh
> index 54fa482..2efc1cd 100755
> --- a/tools/testing/selftests/net/udpgro_bench.sh
> +++ b/tools/testing/selftests/net/udpgro_bench.sh
> @@ -79,7 +79,7 @@ run_all() {
>  	run_udp "${ipv4_args}"
>  
>  	echo "ipv6"
> -	run_tcp "${ipv4_args}"
> +	run_tcp "${ipv6_args}"
>  	run_udp "${ipv6_args}"
>  }
>  
> -- 
> 2.55.0.windows.3
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
