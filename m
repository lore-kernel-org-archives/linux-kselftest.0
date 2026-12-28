Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421590;
	b=zpQBhJfID0551HHdkMkAxUqQu2ck3W2YZroaFXNUqpUvK+8HS1r9/ZkTmdIOhsnuYLV/
	 Z2jRtxw0UgA52xHjG51Q06vvCGPpWBA6PGCVZ/B6VA8FpMgAK6yfrfbzN3iaf6B9ASUxq
	 8YWA9hFzqk6frXWzc3IrLbd3OCzP3UEodQzvvUn2Jc6LbZf7Yg8e+W8QaEMs/jXY0gYW9
	 i57amL+YiDPnqfzIP7zfxvOpBWqxOEmJe4L7xb6MSIJEsAPeBw2JTExF13Ck14hjtJmiJ
	 UA8jzuZraMzUuinG+pdDeGXLmMhaaUJ5//TXy9kl2h4qHiRCtKet/QoMJqTtySAqVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421590;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mzwPxc/13ET0FmLiOGfgYtoXfon05y7uk7/Gr3BHgSI=;
	b=4V6l/8FWSvqxl2S9SkWOovqR0KQ4yTgGt9FoRtUD+xhbGvpxHj2io49mJI/iG9EuWi9+
	 Nidxn+bEgrhuNXxxnyq9jegZB78/U3DcQ+1mdmXUijIBVCHR+fOiBfdnV/D67ZMyU3JJf
	 jcg34NQ4+2sTVmJ3016v7qlqAxxSL+pkMQYNcDgG/zvRZ5DrbGJE0MdmVVNAUehLjYKlA
	 wHVGa/t9lwghub0WZp7elFFH9PzCdKejFyPgXk0kieaHaFzX5AO5Qzp+d/b4E+oz8+LRP
	 sDdfr9/mMYOWzEvqTaMsvgGNzvuIWGagoWlkZRH0UNAenV/MpL36wBh25a8R7HzRUOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MZD0Q+c+;
	arc=none smtp.remote-ip=95.215.58.199
Received: from out-199.mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2705B606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 01:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2705B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MZD0Q+c+
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qGY1uRYjuZS3rSAPqFElYT2Y5paX7Y+vzbcB8fCs7oo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798421587; v=1; x=1799026387;
 b=MZD0Q+c+ckUshpJaRZEwQ1QQ4dPgxIwLw635CocqA5XkDi0g3H11og/B3kHb+UBoZ3ryAgHZ
 wU/VSykmexmvqn6rFQJ8G+aMvmbsw9aGaY9J39Wk48d1bYbEWzfN3v0YZlh0kfCl5e6XykDBJKd
 E4nUJZmDPjhpk8iPi/YT2kEg=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id d3c7dd3d229c0910;
	Mon, 28 Dec 2026 01:33:06 +0000
X-Mizu-Trace-ID: d3c7dd3d229c0910
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 09:32:42 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, shuah@kernel.org,
	fmancera@suse.de, kuniyu@google.com
Subject: Re: [PATCH net-next] selftests: net: fib_tests: preserve failures
 within route count groups
Message-ID: <azG8OiL4ZLm4ZtL3@fedora>
References: <20261225073156.968-1-goodmandqp@gmail.com>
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
In-Reply-To: <20261225073156.968-1-goodmandqp@gmail.com>

Hi Qipeng,
On Fri, Dec 25, 2026 at 03:31:56PM +0800, Qipeng Ding wrote:
> check_rt_num() resets RET to zero each time a count matches. Some
> callers perform multiple checks before logging a single result. A
> successful final check can therefore hide an earlier failure and
> make the entire script exit successfully despite a failure message.
> 
> Commit 4841fb8f557d ("selftests: fib_tests: use per-test return value
> in subtests") separated the global exit code ret from the per-test
> status RET, but it still resets RET inside check_rt_num().

`check_rt_num()` resets `$RET` based on its result. The later `log_test()`
checks `$RET` and stores the result in `$ret` for the exit value.

So what is the issue with the reset in `check_rt_num()`?

Thanks
Hangbin

> 
> Initialize RET before each independently logged group of checks.
> Do not reset it on a subsequent successful count, so that any earlier
> failure within the same group is retained. Independent groups still
> start with a clean per-test status.
> 
> The original comparison and logging helpers were run with synthetic
> integer count fixtures covering all 38 match/mismatch combinations
> of the eight groups. The fix corrects all 11 mistaken group verdicts.
> An additional sequence with each of the 14 checks individually
> failing, plus an all-pass sequence, improves the final status from
> 9/15 to 15/15 correct. The full networking selftests were not run.
> 
> Found during data-driven white-box reconciliation of structured
> protocol data with open-source code using AI. ChatGPT assisted with
> source review, the minimal fix, the changelog and the offline tests.
> 
> Fixes: d7dbda878920 ("selftests: fib_tests: add fib6 from ra to static test")
> Fixes: fdd973148a11 ("selftests: net: add ipv6 RA route to ECMP merge test")
> Fixes: 3e9e84e92c9c ("selftest: net: Add GC test for temporary routes with exceptions.")
> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
>  tools/testing/selftests/net/fib_tests.sh | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
> index 84d7b5c..c4239bb 100755
> --- a/tools/testing/selftests/net/fib_tests.sh
> +++ b/tools/testing/selftests/net/fib_tests.sh
> @@ -772,6 +772,7 @@ reset_dummy_10()
>  	$IP -6 address add 2001:10::1/64 dev dummy_10
>  }
>  
> +# RET accumulates failures within a group. Callers reset it before each group.
>  check_rt_num()
>  {
>      local expected=$1
> @@ -780,8 +781,6 @@ check_rt_num()
>      if [ $num -ne $expected ]; then
>  	echo "FAIL: Expected $expected routes, got $num"
>  	RET=1
> -    else
> -	RET=0
>      fi
>  }
>  
> @@ -827,6 +826,7 @@ fib6_gc_test()
>  	done
>  	sleep $GC_WAIT_TIME
>  	$NS_EXEC sysctl -wq net.ipv6.route.flush=1
> +	RET=0
>  	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
>  	log_test "$RET" 0 "ipv6 route garbage collection"
>  
> @@ -845,6 +845,7 @@ fib6_gc_test()
>  	done
>  	# Wait for GC
>  	sleep $GC_WAIT_TIME
> +	RET=0
>  	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
>  	log_test "$RET" 0 "ipv6 route garbage collection (with permanent routes)"
>  
> @@ -863,6 +864,7 @@ fib6_gc_test()
>  	done
>  	# Wait for GC
>  	sleep $GC_WAIT_TIME
> +	RET=0
>  	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
>  	log_test "$RET" 0 "ipv6 route garbage collection (replace with expires)"
>  
> @@ -883,6 +885,7 @@ fib6_gc_test()
>  
>  	# Wait for GC
>  	sleep $GC_WAIT_TIME
> +	RET=0
>  	check_rt_num 5 $($IP -6 route list |grep -v expires|grep 2001:20::|wc -l)
>  	log_test "$RET" 0 "ipv6 route garbage collection (replace with permanent)"
>  
> @@ -923,6 +926,7 @@ fib6_gc_test()
>  		-r 2001:10::$i -t fe80:dead::3 -p ICMP6
>  	done
>  
> +	RET=0
>  	check_rt_num 5 $($IP -6 route list | grep expires | grep 2001:10:: | wc -l)
>  
>  	# Promote to permanent routes by "prepend" (w/o NLM_F_EXCL and NLM_F_REPLACE)
> @@ -975,6 +979,7 @@ fib6_gc_test()
>  
>  	# Wait for GC
>  	sleep $GC_WAIT_TIME
> +	RET=0
>  	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
>  	log_test "$RET" 0 "ipv6 route garbage collection (RA message)"
>  
> @@ -1591,6 +1596,7 @@ fib6_ra_to_static()
>  	$IP -6 address add 2001:12::dead/64 dev veth1 nodad
>  
>  	# On-link route won't expire anymore, default route still owned by RA
> +	RET=0
>  	check_rt_num 1 $($IP -6 route list |grep expires|wc -l)
>  
>  	# Send a second RA message with a prefix from veth2.
> @@ -1616,6 +1622,7 @@ fib6_ra_to_static()
>  	$NS_EXEC ra6 -i veth2 -d 2001:10::1 -R 2001:12::/64#1#120
>  
>  	# Routes are not merged as RA routes are not elegible for ECMP
> +	RET=0
>  	check_rt_num 2 "$($IP -6 route list | grep -c "2001:12::/64 via")"
>  
>  	$IP -6 route append 2001:12::/64 via fe80::dead:feeb dev veth1
> -- 
> 2.55.0.windows.3
> 
