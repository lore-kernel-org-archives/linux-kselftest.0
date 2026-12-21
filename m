Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831866;
	b=oF/vxANxrsuGPHa1flLnMEOUJKVe+3O8Yw8UlCCmqExV+/WOPplfpK2JpPPdiUYGHm/h
	 GTIwsB7W/mpldG992qVHqMAINu3uTvDpixXeaGBS5FC7Ac5Ot+lF/0Jgq5GVOzYDaTzxb
	 SyTKjs6XLqDDKtqVw5ve2cj2usgkDMEjQRSLMnLsfGojxAW5JUSYNAbzvYzfhiv9a/lUq
	 Hn4axUxv/0eMp6eHl/JuhO44lZau6BpOaq5VJW/kUSBHOJKT9xacb45ogCfrHBnreTiLv
	 /L8P2n/b1wHwHHYISg4LvdTF9QYC9rvcdbGa6lnKdTfFHSXobSGuT237L8OP5HGrmIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831866;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cWt3Vdkfx5W0opYRCK2sQK1XNF2ZPfXmySwwlMVCbrU=;
	b=jH5xzIgmrlRbnGfZ1Oiq5kRmMOWBFifzdP0Co9/Cm9y/ih+D2WOsnExanHcoBASJe5X1
	 yJbyjcpE+1NCusFANNV0JRwJoARUO9jss2ItJ1FRB/jUZKJwfJXIwI2ZqdxGZhe8xHPXL
	 /ZwDgJNeUIM7BhPpyVN8BX1g2B1Kx9JiW6w7JEjPDeZDXFF2RbNDNCOHUYnlO/nRcqRGE
	 LQ+xXH7h3khYEvLtHXL101rVSm+P2zJVrLap0HQz+IBMo2KzH2DwAZhbAoO4ySiw0uABX
	 Ba1eR7Ohaitn0+8nXIP2rOR27uqx0p+0jWLfSu2fBDqSKIz7JpwxbUGhKoNNvdKABNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6SNgNOn;
	arc=none smtp.remote-ip=95.215.58.86
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840BD606A333
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 05:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6SNgNOn
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JmJFOCPAJffMtCBXg9UBBWkmX3Omi8e1RA5rS4+qBTk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797831862; v=1; x=1798436662;
 b=K6SNgNOnjVrgNJ4c4dty6GlOuy9MPDBo75kB15c20VsCt57xp5BbkDVtG5+LqiOV4amqu3OE
 qdrv92ZLeTc05HV8H2e7bzGAB1hU4yWD73AE5is7/abcHE+f4L7ZqS6FjrSPipdSKlrlTd8ncHH
 dlUiIqGXyMl6uvHbk6mc5TUo=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id e0657a995e54173e;
	Mon, 21 Dec 2026 05:44:22 +0000
X-Mizu-Trace-ID: e0657a995e54173e
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:44:15 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
	Brendan Jackman <brendan.jackman@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/run_kselftest.sh: Report failures for missing
 collections
Message-ID: <ayi8r496HaRYyYbG@fedora>
References: <179782863722.34224.13529767765107963232@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179782863722.34224.13529767765107963232@gmail.com>

Hi Taiqi,
On Mon, Dec 21, 2026 at 12:50:37PM +0800, Taiqi Ding wrote:
> The KTAP plan counts every selected test in kselftest-list.txt. If the
> runner cannot enter a collection directory, it skips run_many() without
> reporting any results for that collection. The failure count stays at
> zero, so a job can succeed without running a single test.
> 
> For example, in a temporary kselftest installation, move the
> kselftest_harness directory aside and run:

Why are you removing the test directly? Are you trying to simulate a
scenario where the test directory gets removed? I’m not sure why this
is happening. A test install failure should abort the installation process.

> 
>   ./run_kselftest.sh -c kselftest_harness
> 
> The runner prints a plan of 1..1, reports zero passes and zero failures
> and exits with status 0.
> 
> Report a failure for each selected test in the inaccessible collection
> and continue with the next one. This keeps the results in sync with the
> plan and lets the usual exit status handling honor --no-error-on-fail.
> 
> Tested with dash and bash using installed kselftest_harness and size
> tests, including partial installations, filtering and dry runs.
> 
> OpenAI Codex helped find and reproduce this runner bug, write the fix
> and changelog, and test it in response to a request to check selftest
> coverage and report a reproducible failure.
> 
> Fixes: 2964f6b816c2 ("selftests: Use ktap helpers for runner.sh")

I think this issue exists before this commit, no?

> Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
> ---
>  tools/testing/selftests/run_kselftest.sh | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/selftests/run_kselftest.sh
> index e11b0e93b..c5ec09d05 100755
> --- a/tools/testing/selftests/run_kselftest.sh
> +++ b/tools/testing/selftests/run_kselftest.sh
> @@ -151,7 +151,13 @@ ktap_set_plan "$total"
>  for collection in $collections ; do
>  	[ -w /dev/kmsg ] && echo "kselftest: Running tests in $collection" >> /dev/kmsg
>  	tests=$(echo "$available" | grep "^$collection:" | cut -d: -f2)
> -	$dryrun cd "$collection" && $dryrun run_many $tests
> +	if ! $dryrun cd "$collection" ; then
> +		for test in $tests ; do
> +			ktap_test_fail "selftests: $collection: $test"
> +		done

Reporting only that the test failed does not provide the reason.
A report stating that the collection directory is missing would be more
accurate.

Thanks
Hangbin
> +		continue
> +	fi
> +	$dryrun run_many $tests
>  	$dryrun cd "$curdir"
>  done
>  
> 
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> -- 
> 2.47.3
> 
