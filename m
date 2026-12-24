Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077807;
	b=S4MaH5v1Oix8rn7T6RpzHVV3Yib5I9ac69q96lcixlqOVROrFEys+MXs94h0iBOybo2M
	 hU0DVsWEjs7KqCULJ/UtRrPtFrtkqSefhza0h9qSG40U9C86Fll7N7TCFtULpCQJ1O6g1
	 1euvm8NxQcQE797BTCQFqjj7Mkkf98/cZCdv2wrieQWq4O3MLqAaLQLXT04KtP/xhcti4
	 K9TCjb8/mx28TeI0AsmnOAIKeUsI/iDlfpVZwpT4xuW9xVmli5ylNa6S4dPKg24RDliEt
	 e/O6vyJ/PPBO3WfodAh97u8P3gyoS1iIQYoVLhyQCzHh3tKr21Y+YwpEyTWcg8eeBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077807;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OYhE7YKXUQbmW2dOA6HYgdkGMCi2G57V3r1y1su+w+I=;
	b=l9Y8JfCKRvyn7v7cm1ofPQW4LrTJq6cr58GAmUbEcB8vbJnAbeKwNO/n+7PcToTlVeet
	 9T/vRVDzwyDw63dIPu62a14YwKD3PeMcqrgRDGShdnh+CVyAQqdgB57vJ6FiBQqO7QyP9
	 pJ19KAeE+ItZqnLBDKeEamrxicBpBbqeA3oLFObuB+N5TdEiHuIoeDjCDJkapBXrJPmkL
	 JprgAXxz+FrJm85x6rF7Lopzag84d7xkfCPgbd3bVri1vrpM3hXN7qnwGJMHfgLR4NYjn
	 uEru6S2SM3tkCAL4mJDze+4hsXq5xRbXfQyKYgAHJNxB0l30chZNnUeJ5deBosRun5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Z/BwkAhi";
	arc=none smtp.remote-ip=95.215.58.163
Received: from out-163.mta1.migadu.com (out-163.mta1.migadu.com [95.215.58.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451D9606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 02:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z/BwkAhi
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tCktFQOQ8Y9nOuIuwdR4Ec7BXYwB8rteGrsuH5Px4Hc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798077803; v=1; x=1798682603;
 b=Z/BwkAhi5VXrZAnps6aS1Gp3eor/j0mKRNRd1Vz8mPTA8V/mwzaQRZVG5yfyah4O/2/9KeTv
 4XmmXyAdQQFzMQolwyhWBUcG6b2UuwVCEHv5dljiFL/FlSnwxEkDSrUGyIDiouw5a+kUrIcz6vS
 m7GISsg2+8kHpHeelWUcdIH0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 60a5d37f56358006;
	Thu, 24 Dec 2026 02:03:23 +0000
X-Mizu-Trace-ID: 60a5d37f56358006
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 10:03:10 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net] selftests: net: propagate arp/ndisc test failures
Message-ID: <ayx9Xleg8a1r-CaI@fedora>
References: <20261223020359.543-1-goodmandqp@gmail.com>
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
In-Reply-To: <20261223020359.543-1-goodmandqp@gmail.com>

Hi Qipeng,
On Wed, Dec 23, 2026 at 10:03:56AM +0800, Qipeng Ding wrote:
> arp_test_gratuitous() and ndisc_test_untracked_advertisements()
> print [FAIL] when their verifier rejects a result. Neither records
> the failure in EXIT_STATUS. Both functions then clean up and return
> success, so the script may return zero despite failed tests. The
> kselftest runner consequently reports the script as passing.
> 
> Set EXIT_STATUS to ksft_fail on either failure path and return the
> aggregate exit status after running all requested tests. A later
> successful case must not erase an earlier failure.

This is a clear change and the commit description is enough from here.
Please shorten the following text to cover only how the issue was found
and how to test it (to satisfy the ai checking), then place it under the
`---` separator.

Thanks
Hangbin
> 
> An offline Bash fixture replacing network operations with controlled
> test doubles exercised the eight cases individually with an injected
> failure, all-pass, all-fail, ARP-only, NDISC-only, and non-root skip.
> The original script returned 0 on every verifier-failure scenario;
> the patched script returned 1, retaining all expected case results.
> Both scripts passed bash -n. Live network namespace tests were not
> performed.
> 
> The issue was discovered by AI-assisted source review. The following
> offline reproducer uses an isolated temporary directory and replaces
> all network commands and namespace helpers with test doubles. Run it
> from tools/testing/selftests/net/ once before and once after applying
> the patch (no real network operations or kernel changes):
> 
> d=$(mktemp -d) || exit 1
> cp arp_ndisc_untracked_subnets.sh "$d/test.sh" || exit 1
> cd "$d" || exit 1
> printf '%s\n' 'ksft_skip=4' 'ksft_fail=1' 'EXIT_STATUS=0' \
>     'setup_ns(){ :; }' 'cleanup_ns(){ :; }' \
>     'slowwait_for_counter(){ :; }' >lib.sh
> printf '#!/bin/bash\n[ "${0##*/}" = id ] && echo 0; exit 0\n' >mock
> chmod +x mock
> for cmd in id ip arping tcpdump tc; do ln -s mock "$cmd"; done
> PATH="$PWD" /bin/bash test.sh; echo "rc=$?"
> 
> Both versions print four FAIL results; the original exits 0 and the
> patched script exits 1. Running both under the unmodified kselftest
> runner with the same doubles also yielded `ok` before the fix and
> `not ok` after it. ChatGPT Dot assisted in preparing the fix, test
> fixtures and changelog. Live network namespace tests were not run.
> 
> Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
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
