Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103210;
	b=vUydcV0OB9EMk9heku7lHONnbmbwICk9A3ANJtcH5uvwPKCwJstyFygz0Jnk+sGWLPQf
	 5YnMu8uMmxqiq08kjjUYBgHMm8VWI/EPEyNB3v4hT+12veUHgqU1U7BprFrk65gZ78NGV
	 G0kid3L/Ahk3ydSlUcS1bcvw7hyOWL30QBw6uOwWMlV5fslMjrKlztpGO5HdT/otWvR9K
	 YlZqz2raQ+H/3gBc5jP9Ot83VE70AdS136EXVFaqm65h0NWN2ovYnB5/APwclQXY/2h3A
	 ukEDi4sdo1SIo52wVri8PbhhIw30B9Ci2osN9ICLDNrR9vrq+VuLgnpy+w8+9v9m4VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mtoJ3c+pSXijLTGSHZvUQcFV+PYPZvH+qhPiUm8aAh0=;
	b=K2AHttx6KU3SoB0Ga+4XEOsxZ3kVbOfK//VRpn1FKXXuhyl+iHyD50UiGyJGdf38FMI1
	 Lbtb84HunxnObPV1y0D0eRyGCfBex2q7Esah6EG1U9jmF7VQ3mOjA3v5U+omqnd51+EuL
	 Ih1KOqsHRDql3eexxyr2diR8iFkQM7KrLbDl7CcnQgwm8MgxtgvDSLxVZIhSL7dEiPkyL
	 lcQ8jTlW+YJZQb7ifDyWfkceo2iXwIGdbn31GbPbINnKX8Ye7uD+mr1YWYq6H4yE2mraF
	 OXd0642rPPkr6cRYfYheBLKMuQW8HNjIBXSBRm8IWTmxzxmx458pom1CzkpEiAVzXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bzldT+0k;
	arc=none smtp.remote-ip=95.215.58.76
Received: from out-76.mta1.migadu.com (out-76.mta1.migadu.com [95.215.58.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D14B606A336
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 09:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D14B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bzldT+0k
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yYlDkrIQi8K1qOnpENFWC/39lAeKQGKslh8cHe+BU8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798103207; v=1; x=1798708007;
 b=bzldT+0ke7XI72spnFnMmm8wBlcOolBJKz+ZYJwwQodyTeD1o9po7sm40XQJhlHXmvfLHUWe
 1KHLI7rFiTGsWdBhNU7qDa1YQL/VdKrsW7jSPjmwTw1jyykp8zKl3yaGPGSFT/DrogdduwspBQu
 PSG6DHVgm1Npg4zb/H6hnBF8=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id a604cfb1884efeea;
	Thu, 24 Dec 2026 09:06:46 +0000
X-Mizu-Trace-ID: a604cfb1884efeea
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 17:06:35 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
Message-ID: <ayzgm8O3v1Dr4KZn@fedora>
References: <ayx9Xleg8a1r-CaI@fedora>
 <20261224065001.652-1-goodmandqp@gmail.com>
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
In-Reply-To: <20261224065001.652-1-goodmandqp@gmail.com>

On Thu, Dec 24, 2026 at 02:49:52PM +0800, Qipeng Ding wrote:
> arp_test_gratuitous() and ndisc_test_untracked_advertisements()
> print [FAIL] when their verifier rejects a result. Neither records
> the failure in EXIT_STATUS. Both functions then clean up and return
> success, so the script may return zero despite failed tests. The
> kselftest runner consequently reports the script as passing.
> 
> Set EXIT_STATUS to ksft_fail on either failure path and return the
> aggregate exit status after running all requested tests. A later
> successful case must not erase an earlier failure.
> 
> Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
> Changes in v2:
> - Move the shortened discovery and test notes below the separator,
>   as requested by Hangbin Liu. No code changes.
> 
> Found during data-driven white-box semantic reconciliation of
> structured protocol data reconstructed from standards with open-source
> implementation and test code, using AI to perform the comparison.
> In this case, tracing both [FAIL] paths showed that neither updated
> EXIT_STATUS and the aggregate status was not returned. An isolated
> reproducer confirmed a false pass in the kselftest runner.
> 
> Offline reproducer (from tools/testing/selftests/net/, before and
> after the patch):
> 
>   d=$(mktemp -d) || exit 1
>   cp arp_ndisc_untracked_subnets.sh "$d/test.sh" && cd "$d" || exit 1
>   printf '%s\n' 'ksft_skip=4' 'ksft_fail=1' 'EXIT_STATUS=0' \
>       'setup_ns(){ :; }' 'cleanup_ns(){ :; }' \
>       'slowwait_for_counter(){ :; }' >lib.sh
>   printf '#!/bin/bash\n[ "${0##*/}" = id ] && echo 0; exit 0\n' >mock
>   chmod +x mock
>   for cmd in id ip arping tcpdump tc; do ln -s mock "$cmd"; done
>   PATH="$PWD" /bin/bash test.sh; echo "rc=$?"
> 
> Four [FAIL] results, rc=0 before and rc=1 after; kselftest runner:
> ok -> not ok. Both pass bash -n. No live namespace tests. ChatGPT Dot
> assisted source review, the patch and the offline fixture.
> 
> v1: https://lore.kernel.org/netdev/20261223020359.543-1-goodmandqp@gmail.com/
> 
>  tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> index eef5cbf..f8f0202 100755
> --- a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> +++ b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> @@ -151,6 +151,7 @@ arp_test_gratuitous() {
>  		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
>  	else
>  		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
> +		EXIT_STATUS=$ksft_fail
>  	fi
>  	cleanup
>  	set +e
> @@ -211,6 +212,7 @@ ndisc_test_untracked_advertisements() {
>  		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
>  	else
>  		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
> +		EXIT_STATUS=$ksft_fail
>  	fi
>  
>  	cleanup_v6
> @@ -281,3 +283,5 @@ do
>  	help) echo "Test names: $TESTS"; exit 0;;
>  esac
>  done
> +
> +exit $EXIT_STATUS

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
