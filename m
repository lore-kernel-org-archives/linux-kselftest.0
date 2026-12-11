Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982254;
	b=4TmtMjzlHbP8J5I492AS19eJDsYxeBRhrP5ieZXXaQ1ENYNP/VJbmNQ2l2X093vrwdSl
	 nayP44oCOevB0lgJjXuK2t/6HIZfY49Onm19FwQO2FffZC/6QGe4S25ppUNLKYXMDt7A/
	 n3nJlI23uaPuwfTu5gaR5mp01YcBFNTAvWYSuhbep61kk2vPHuKQM5AftAZ9m1xsGkn9+
	 IRuXPsOFHTUTX/fOPu0dRI9DL3x30ZcqqNMpSnpGbjNS+vDSGHkoc7FToHJRSYtZIyBYF
	 Uu6GPNILCmCO6Idw9mCcAlbn1fFmhZm9rjEJKeGbPe+b426wSaM8SyR2rhogkblstSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982254;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IePrKJxYDwnPoB3IQa1j+DVHb6eY4Dn71qpXc1ULT4c=;
	b=RY4RTDmK7tzitTtSE7K93Og8j7yQ4kRmdqCL1qduwacnFNSUpgC2mUEloTq6QJD1ASlG
	 zcPGIcLVkmrcZ0K/V138/NgZKDWmjKd971QnKUCgt3h0SxljHWaCRtkG50yUhCYR9Zszn
	 RHhg+HlzCrDg+drEY8iAhGd9TUCj3SG0EiUVjB9kU9UkAeGYK+RhL5SQ7NnuNfeoatSkb
	 Kv/4ByL1aCbs2trf9vrPPx3Mi9cmrXcsVLNSt30BSlD+16cWUglEhML+GcHsagh+8wQcx
	 kz0T+UCosGqsNZY6WKXPb7sMlyhvaFYiQS+7rbjtma1FIuOcrnrTeR3MSp2iED5kXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZHmblxB;
	arc=none smtp.remote-ip=95.215.58.57
Received: from mta1.migadu.com (out-57.mta1.migadu.com [95.215.58.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F86606A69A
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 09:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F86606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZHmblxB
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6bZ6EwwJqKnMzVrtVpnN5xsUBsn0zngcSxzTyjbbfgg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796982242; v=1; x=1797587042;
 b=tZHmblxBdc1Ed7M23ovkCtKcfL8pq8KtaavIrpVkfDGEuq7Ru8PNluRGdlxKYlWhrs5FpB5d
 VwnkuCohIkXdMiiuTSl733a0jZDsP4oEe4kBbvwgQrdLTV/AZR5JBVvXz6/QE8/lBDgF+VbekSZ
 MFSnW07gPemtgil7BGttMIxI=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 935a3a2a7a6b13ba;
	Fri, 11 Dec 2026 09:44:02 +0000
X-Mizu-Trace-ID: 935a3a2a7a6b13ba
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 17:43:49 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Mariano Baragiola <mbaragiola@linux.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net-next v3] selftests: net: hsr: reject duplicate ping
 replies
Message-ID: <axvF1SBktkS_joxj@fedora>
References: <20261210101706.2637760-1-mbaragiola@linux.com>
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
In-Reply-To: <20261210101706.2637760-1-mbaragiola@linux.com>

On Thu, Dec 10, 2026 at 07:17:06AM -0300, Mariano Baragiola wrote:
> The output normalizer in do_ping_long() discards ping's duplicate
> counter. A summary with ten replies, one or more duplicates, and no
> loss can therefore pass even though the test says that it rejects
> duplicates.
> 
> Gemini 4 Neon in Antigravity CLI found the issue during code review. It
> was not observed during a normal HSR test run. Reproduce it by using
> netem to duplicate replies on a live veth pair, without changing the
> kernel:
> 
>   ip netns add a; ip netns add b
>   trap 'ip netns del a; ip netns del b' EXIT
>   ip link add va netns a type veth peer name vb netns b
>   ip -n a addr add 192.0.2.1/24 dev va
>   ip -n b addr add 192.0.2.2/24 dev vb
>   ip -n a link set va up; ip -n b link set vb up
>   ip netns exec b tc qdisc add dev vb root netem duplicate 100%
>   cd tools/testing/selftests/net/hsr; source ./hsr_common.sh
>   do_ping_long a 192.0.2.2
> 
> iputils reported 10 received replies and 9 duplicates. The unpatched
> helper returned success. Reject a positive duplicate counter separately
> for both iputils and BusyBox formats. Keep the existing normalizer for
> other ping summary differences, and include one more field so an
> explicit zero duplicate count remains valid.
> 
> The same live reproducer failed as expected after the change. A clean
> veth run passed. Live BusyBox duplicate and clean cases behaved as
> expected. Eighteen format fixtures passed. hsr_ping.sh, prp_ping.sh, and
> hsr_redbox.sh passed against the host kernel; hsr_prp_redbox.sh skipped
> because that kernel lacks PRP RedBox interlink support.
> 
> Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
> ---
> Changes in v3:
> - Target net-next and drop the Fixes tag because the issue was found in
>   review and was not observed during a normal HSR test run.
> - State that the live reproducer deliberately injects duplicate packets.
> - Move the duplicate pattern to a local variable to keep lines short.
> - Start a new thread as requested.
> 
>  tools/testing/selftests/net/hsr/hsr_common.sh | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
> index 1dc882ac1c7..dcffc40b43d 100644
> --- a/tools/testing/selftests/net/hsr/hsr_common.sh
> +++ b/tools/testing/selftests/net/hsr/hsr_common.sh
> @@ -37,6 +37,7 @@ do_ping_long()
>  	local netns="$1"
>  	local connect_addr="$2"
>  	local ping_args="-q -c 10 -i 0.1"
> +	local dup_re='[[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?,'
>  
>  	if is_v6 "${connect_addr}"; then
>  		$ipv6 || return 0
> @@ -50,9 +51,10 @@ do_ping_long()
>  		return 1
>  	fi
>  
> -	VAL="$(echo $OUT | cut -d' ' -f1-8)"
> +	VAL="$(echo $OUT | cut -d' ' -f1-9)"
>  	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
> -	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
> +	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
> +	   [[ "${OUT}" =~ ${dup_re} ]]
>  	then
>  		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
>  		echo "Expect to send and receive 10 packets and no duplicates."
> -- 
> 2.52.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
