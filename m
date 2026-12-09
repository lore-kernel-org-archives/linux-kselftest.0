Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785864;
	b=IOw2Vd19aSRksaF+BtxO6jzp4GMfmnWI8ZK+6gXNVWzCqnf9ZLuCHK7AO7HCmIeARrDw
	 d3tyn+o8M5fP93ohDkUuU/ZATI+nBu/dON94aTMHsKAB5/A+hczMGCVlvOSbXEVSbzrmT
	 gadwpr1OZx1X34OuBtC/vVu7iK9ptdDWjdknr2BNU3d1y33vVtHzNohpRv4bq9+xU9Xdl
	 NbwJNI72tkquVkU54zZ2THqP1rVCVzDdnzBTr87qpY0CWOsMJhNeJXUjZ6igyDXxZR53R
	 liqh9Twpt+kQG4JqgPpiKARBLFn+CLyuFo0K7AG+PFf2O+d7cfYDzNaQfsiSfMjCrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785864;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aqs42tjrX5FiMmbk2cyLV3UPz0DcwGI7tecEe/r57TQ=;
	b=W7VAPShYVXqhlbjeEYjC/yDpKxd32FqA+tbWijK2LjJpl7S1JcUlc4Ot8dDaJiXOMQ0u
	 irPq0Z6IJMqkIJqpnIy90tE7EJ0G/2ffnUDQlHDYeuTeSeFXBq4HAcmBO9VwiveiZ83n7
	 WtcGHQBuezb0iDbUVtXQxk/ULdtAdPZOCWVY717Tkw55IvZrkmTTtfliqhwzUGq3HjNUN
	 TLcw8MLkygU5NBkoeXcUDTrzHF4ZVgX6+JoCW/ZozN2iKK0rdyFryaAHDlVHnLlQ3/+eK
	 7+fGVKd/8pOf1aaLjAgAV1IkNM3hY1FCs+UgDFREocBmNWw1RKUxXp1WDWsiQzNhxaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cZ7TuBYX;
	arc=none smtp.remote-ip=91.218.175.63
Received: from mta0.migadu.com (out-63.mta0.migadu.com [91.218.175.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49399606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49399606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cZ7TuBYX
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WuyNA1iwhEd5tIy1Wr5VVTs+ftvM+IImO4gGr0V4ST4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796785861; v=1; x=1797390661;
 b=cZ7TuBYXPgWouITj78vyucJcka/AcLTXkoqYT4ZJLftuqrZQUfV0O6BZOHRi3sh4lFhHADmn
 sK84ytWl5sSgTuOEXdosZl31tC1rSB34Vh2RgftMS5pPhfskxmp8iKoh7dg/eQq3hZM6/lcixnI
 EpTuDLNwioyJWnyoGfSQlPXk=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 97c21cbddf0bdc3a;
	Wed, 09 Dec 2026 03:11:00 +0000
X-Mizu-Trace-ID: 97c21cbddf0bdc3a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 11:10:48 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Wang Yan <wangyan01@kylinos.cn>
Cc: shuah@kernel.org, broonie@kernel.org, akpm@linux-foundation.org,
	david@kernel.org, thehajime@gmail.com, rbm@suse.com,
	davem@davemloft.net, dsahern@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: kselftest/runner.sh: return early when netns
 creation fails
Message-ID: <axjGuHJZpAIx_s6X@fedora>
References: <20261209022949.45494-1-wangyan01@kylinos.cn>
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
In-Reply-To: <20261209022949.45494-1-wangyan01@kylinos.cn>

On Wed, Dec 09, 2026 at 10:29:49AM +0800, Wang Yan wrote:
> run_in_netns() calls ktap_test_fail() when 'ip netns add' fails, but
> does not return, so execution continues into in_netns() and the
> trailing 'return $rc' reports success. run_many() then counts the
> failed test as PASS, leaving a 'not ok' line in the output but a
> pass=1 fail=0 summary. Add 'return $KSFT_FAIL' right after the
> ktap_test_fail() call so the failure propagates.
> 
> Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
> Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
> ---
>  tools/testing/selftests/kselftest/runner.sh | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
> index 45fb8ec38493..fe2e768ff7ba 100644
> --- a/tools/testing/selftests/kselftest/runner.sh
> +++ b/tools/testing/selftests/kselftest/runner.sh
> @@ -183,6 +183,7 @@ run_in_netns()
>  	if [ $? -ne 0 ]; then
>  		ktap_print_msg "Warning: Create namespace failed for $BASENAME_TEST"
>  		ktap_test_fail "selftests: $DIR: $BASENAME_TEST # Create NS failed"
> +		return $KSFT_FAIL
>  	fi
>  	ip -n $netns link set lo up
>  
> -- 
> 2.25.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
