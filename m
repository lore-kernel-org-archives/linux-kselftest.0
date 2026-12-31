Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679890;
	b=oZM7eWUNOopIPVw9SYKmpjkBe0Ltd2lBW+cpGparVg55kSC1iEVZcxPv9yfeSPZOmQhk
	 2fGmUG5YYnkbb7w7IF8nIeX8hPhTmhWMSvp42ED5De3KLb/8HE5kcQkj2EUu/CO8QiBgd
	 Nq1CMZhb3I+8oxVughIQ9jzc5GxE2IUB95Fp1c/ENETQy5G+NK1Kl8YrtXU0HAZNAlJqT
	 /vkOIsAu4FpGXADYOpKj8slnaeA3+xi+5k6er/c8I4eAncwuqbp7Aga25kEE7/K/hoc1i
	 ka7RJoSfGLeu/JAC8Oot+b+5JejJLday1wxJL5BYaHgNWBd2DzR9hXHeBlMKQlrXe6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679890;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rG+SISka/sEIllqQ572SJWFwHMWojKFI1AZKcEttUcs=;
	b=DS5ZV9NuY3XlZWJskyHK0q42VyKJZJ2eU8VEyb9xcDC59JTSZTy43LF1VayuQRR7hh73
	 MpTC3wv8ZzKDPQzwCmp7CWNaz4Oy2Dvs40AVyUwTWmC0Kzpc17UWghXwLM9lU/0RJ1kcT
	 +LYTDoQ2ez3V1/aOVw2KTj+OYIlZAu45bccySvQJxCdmFLspWGJHxFBMqI09aTxzlK/Af
	 FAcqoPEAcPEWVqTH8e7lzhpJiGza8Q/HD5ulbAiJoYGTXR0zcOHW6sxm57OQbJqwNoirS
	 nP3D7gzhd6LGc8zBoCe41wXbWatqyKUK7JeBz7p9ExE3kozKiweEVZq0PVTeQYoLxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cmaYMlZj;
	arc=none smtp.remote-ip=95.215.58.219
Received: from out-219.mta1.migadu.com (out-219.mta1.migadu.com [95.215.58.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEA3606A695
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 01:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEA3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cmaYMlZj
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HbwJS6Q8H0tesHRf/7Dn/Z9Z5n4w5f0EXnZkdjnSJvg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798679886; v=1; x=1799284686;
 b=cmaYMlZjdpOTAo2z9I1xHfo8E+eM5APS06er+mqj8lYz9MMxPG89AvtbSMnLRlspEEmdDD7u
 ZbL88QmkE5X52FDYLEyXPKa8W+Ei8voyuiMsKGcXdK821ENVYd1lzRBHNnIZXUGKCBRK9n7z4IG
 edqZTDwNXmprO7hrhAtjnOZU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id dee3bdc885ae9df2;
	Thu, 31 Dec 2026 01:18:06 +0000
X-Mizu-Trace-ID: dee3bdc885ae9df2
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 09:17:50 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net v3] selftests: net: propagate arp/ndisc test failures
Message-ID: <azWtPgUi7kYdpllS@fedora>
References: <20261230023534.1853-1-goodmandqp@gmail.com>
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
In-Reply-To: <20261230023534.1853-1-goodmandqp@gmail.com>

On Wed, Dec 30, 2026 at 10:35:34AM +0800, Qipeng Ding wrote:
> The ARP and NDISC tests print [FAIL] when verification fails, but
> the script can still return success. The kselftest runner then
> reports a pass.
> 
> Record verifier failures in EXIT_STATUS and return it after all
> requested tests have run.
> 
> A later setup abort or the help selector can bypass the final exit.
> Use an EXIT trap to give a recorded failure precedence on those paths
> and preserve the original exit status when no verifier has failed.
> 
> Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
> Changes in v3:
> - Preserve verifier failures across a later setup abort or help.
> - Drop the v2 Reviewed-by because v3 changes the exit handling.
> 
> Found by comparing structured protocol data with the selftest code.
> ChatGPT assisted with the comparison, patch, tests and changelog.
> 
> An isolated fixture forced each of the eight checks to fail in turn.
> The original script returned 0 each time and v3 returned 1. All eight
> unmodified test cases passed in a QEMU guest with real namespaces.
> 
> In separate runs, an ip wrapper injected an ARP verification failure
> followed by help, an NDISC setup skip or a setup command returning 2.
> v2 returned 0, 4 and 2 respectively. v3 returned 1 in all three cases
> and retained 0, 4 and 2 without the preceding failure.
> 
> v2: https://lore.kernel.org/netdev/20261224065001.652-1-goodmandqp@gmail.com/
> - Shorten the discovery and test notes and move them below the
>   separator. No code changes.
> v1: https://lore.kernel.org/netdev/20261223020359.543-1-goodmandqp@gmail.com/
> 
>  tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> index eef5cbf6eeccab48acdb08842b9c763893980b7b..fcb6d2c5ce97f961b4886296b39dc567533d774d 100755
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
> @@ -268,6 +270,11 @@ if [ ! -x "$(command -v arping)" ]; then
>  	exit $ksft_skip
>  fi
>  
> +# Preserve a verifier failure if a later setup step or help exits early.
> +trap 'if [ "$EXIT_STATUS" -eq "$ksft_fail" ]; then
> +	exit "$ksft_fail"
> +fi' EXIT

Usually we use a callback function for trap. Maybe 

cleanup()
{
	local ret=$?
	cleanup_all_ns
	EXIT_STATUS=$(ksft_exit_status_merge "$EXIT_STATUS" "$ret")
	exit "$EXIT_STATUS"
}

trap cleanup EXIT

The cleanup and cleanup_v6 could also be replaced by cleanup_all_ns.

Not tested, please re-check with your AI bot.

Thanks
Hangbin

> +
>  # start clean
>  cleanup &> /dev/null
>  cleanup_v6 &> /dev/null
> @@ -281,3 +288,5 @@ do
>  	help) echo "Test names: $TESTS"; exit 0;;
>  esac
>  done
> +
> +exit "$EXIT_STATUS"
