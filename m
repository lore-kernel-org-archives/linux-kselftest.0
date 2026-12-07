Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633131;
	b=mu6MmyDfrk18xP5mrIugXVF8yOeBlULAiIgsEzsf172b+rrRN/ynn+5YKJGBIH3vITNL
	 AnwWsjzfHeAxQgj5FrPgkuc+KzxYOn+nbhELyz+M2JxtVjNSS5LUQUNS+RoDSlJrTJeJf
	 6KiLDziwuF5uKU4ZS73X2bstM9ftzDETmxqwA0HYMNGE5LfbKmgWqYg11q2Dub4E7nCqj
	 C5qk0j2AosBTaBGC3d5kJp93kLZhl/k6W/wup1eBKm9FV5+3I95En044LfL++KH1cFTgH
	 flhDdfL4volVpf/tDhKYa8HQoLNMmrhvZJfvUrx+gfXalThstNgImTB4yZLnH1VhF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633131;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wN8nHfQx1tvor92w/wKFnpWY3CZGpTs0HFb9sRuwRJY=;
	b=F3riouCAhJzflw8r/rXfYzgWP3uUGUQiPfaX9spIsnaZsVfAFNXp8614rPmMbp+Omzko
	 G4ebLPkbo4xC+/wUPPdCdOJom49eONyx6BOwCYdYgu2MkEj9vlE7dCcMp/3vcDImFcZd8
	 DV8aB+lJZ6pedQbz1oyHnEW4hVP/CESYXSE7O8FYeBmieHEOwWRlcuXFX2G2BCD5fL5qw
	 3exBsc7gRLpteSBTux4Xe0n9i8fpVYSTZzPx7UIPSqgTVzVy0R9yveamf8K9qtcIefruZ
	 Zu5GwHTAgQto1Z1zQk0u3+j3aQngZwSncSMKJ1e4jXhx/Ph2qZ6hbyjm6gQWU0c9VuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CqJe+u9G;
	arc=none smtp.remote-ip=91.218.175.150
Received: from mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68D1606A326
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 08:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68D1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CqJe+u9G
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U4e40SKd0DZfDRi49mJfFDL7qyU2QLQm0iUhjCGYVKI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633128; v=1; x=1797237928;
 b=CqJe+u9GYdnBlse7NX1dzlftDy4FInrbyuA4xKlRwERZ0wog4uxGplSENeQUHTtzoutR+2dU
 0lHXB0s+ngBS4GcWpT5ok8jh8AI1LG+tSEW63k+x8qUQu7TPoVO3Lm2xgfz1JVGAiQLApGUD3wV
 f4fSVY2aiv3478LXP2nYS+eA=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 6cb5baf9202e15d6;
	Mon, 07 Dec 2026 08:45:26 +0000
X-Mizu-Trace-ID: 6cb5baf9202e15d6
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 16:45:16 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Tim Menninger <tmenninger@everpuredata.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] selftests: fib_nexthops: Reset rc before the no
 valid neighbor tests
Message-ID: <axZyHMpvjvy_9WuA@fedora>
References: <20261206154325.791727-1-tmenninger@everpuredata.com>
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
In-Reply-To: <20261206154325.791727-1-tmenninger@everpuredata.com>

Hi Tim,
On Sun, Dec 06, 2026 at 03:43:25PM +0000, Tim Menninger wrote:
> The "Multipath selection with no valid neighbor" tests in
> ipv4_mpath_select() and ipv6_mpath_select() don't set rc themselves,
> so they report the result of the test before them. Reset rc first.
> 
> Fixes: c7e95bbda822 ("selftests: net: Add test cases for nexthop groups with invalid neighbors")
> Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
> ---
>  tools/testing/selftests/net/fib_nexthops.sh | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
> index adbec51917eb..264ac202d188 100755
> --- a/tools/testing/selftests/net/fib_nexthops.sh
> +++ b/tools/testing/selftests/net/fib_nexthops.sh
> @@ -814,6 +814,7 @@ ipv4_mpath_select()
>  	done
>  	log_test $rc 0 "Use valid neighbor during multipath selection"
>  
> +	rc=0
>  	run_cmd "$IP neigh add 172.16.1.2 dev veth1 nud incomplete"
>  	run_cmd "$IP neigh add 172.16.2.2 dev veth3 nud incomplete"
>  	run_cmd "$IP route get 172.16.101.1"
> @@ -867,6 +868,7 @@ ipv6_mpath_select()
>  	done
>  	log_test $rc 0 "Use valid neighbor during multipath selection"
>  
> +	rc=0
>  	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
>  	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
>  	run_cmd "$IP route get 2001:db8:101::1"
> -- 
> 2.53.0
> 

Each run_cmd will reset "rc". The later checking only make sure the
system works good.

        run_cmd "$IP route get 172.16.101.1"
        # if we did not crash, success
        log_test $rc 0 "Multipath selection with no valid neighbor"

Thanks
Hangbin
