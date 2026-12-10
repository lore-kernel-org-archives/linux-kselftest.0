Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863543;
	b=mYyGNcNbwXCK5qFWvQD7wE3TZ/vub4yPmfdLOPpdaxCofGweyaOphHk2bk1cSMLJoBml
	 a3PGYb9pLgn04b3eUi469is3jjn2cOvzBCO4LooN8JSe3ClbMeW7Jx0Qwvmeqr1Vr9JM+
	 5PkrmrswCB8LzSj5tYki9L8kM5W2PclViU/eaS6A8BHpgecbMpRgkrHO3D2nZyY+gmBFX
	 PsbmQ4L7tSHtLSRKs+BrdxbYjZPu3QShs5tzgi4kiViEBI78N+pLPKNxfrO76/6iE53wH
	 LLyBz2zDacmBNtUUAHO6H7r5Wkxjoaqbeu5V1DDTCO1xtKLwsuX8oCVYvV/5QsneuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863543;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PQRwqi6diHuKjDeu4IK2KnnSKIPPQfE+ku1mWx04HZI=;
	b=faUSH6pLp59B88mZ6M41XgKamf9QsJ4yQmiImYl7V76G5ciUiTYoKcI1ygxC3UwvCyr0
	 SqzarZIHgFycxgY60/wHZAVR5b0EXpdqDdrnNYFCNk0JHGoxEofVQmZyGQTeSkEi3DERz
	 nXCoIjbbjWBA2Wnq9rPt008gZqPhKQxPdh0UHcP6S8bIpLWpqIACoUo5986duZRmYh+Uf
	 kFh5AQ7bAq8qvZaTNBC0P2cegDrQs740BXDCHCNBr7kalQOZ9WNAUI8EuIWZzqFLYo2MP
	 +Fc60L5aAy5B3hfYP31quI55SXT7q/CmcGHTm1exyVXoWIWcpSVN53FMrWrndu2JCDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbcaR2j2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D26B606A31A;
	Thu, 10 Dec 2026 00:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbcaR2j2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302041F0092B;
	Thu, 10 Dec 2026 00:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863542;
	bh=PQRwqi6diHuKjDeu4IK2KnnSKIPPQfE+ku1mWx04HZI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PbcaR2j28lSmwdlNZM73cDVsliuuk9Ke0bXHVWXrzxAb733LtcYA9GWHgeRIrLaF4
	 NEEYiLNWHdpEylVSLvWnLYUBn0oAQ0bi+qDda5gWMPY10S4M0mpEl2Yn4bC4bzcwY7
	 6vcCZ5ouausy+Tfy7muDgKb8dTJVovm5C2d9VfRoiD62ETxNTsFbEzmNPNYr6RMj+I
	 u16Qveiqp9++3ulgLcFrLSl2elw9NFRmiVuQyKmmxr/ay7owr16IggPqxJrQkitY7P
	 q40/8js2bIT8RjNx0w79Ygs+y1bCQN77tZo/ebGLe+8xmr+XkNUw3CXEoMRQA3T6Sm
	 uC34y0yFT3SiQ==
Subject: Re: [PATCH net] selftests: fib_nexthops: Reset rc before the no valid
 neighbor tests
From: netdev-bot+sashiko@kernel.org
To: tmenninger@everpuredata.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 00:45:41 +0000
Message-ID: <179686354167.3148.10421241615953483058@kernel.org>
In-Reply-To: <20261206154325.791727-1-tmenninger@everpuredata.com>
References: <20261206154325.791727-1-tmenninger@everpuredata.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch has no effect, and its commit message describes a
  bug that does not exist.

--

selftests: fib_nexthops: Reset rc before the no valid neighbor tests

The commit adds rc=0 before the "Multipath selection with no valid
neighbor" sub-tests in ipv4_mpath_select() and ipv6_mpath_select(). The
commit message says those sub-tests otherwise report the result of the
"Use valid neighbor" sub-test that runs before them.

> diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
> index adbec51917eb8..264ac202d188a 100755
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

[Severity: Medium]
Is the new rc=0 overwritten before log_test reads it?

The commit message says:

  The "Multipath selection with no valid neighbor" tests in
  ipv4_mpath_select() and ipv6_mpath_select() don't set rc themselves,
  so they report the result of the test before them.

In this file, run_cmd() declares only cmd, out and stderr as local. It
assigns rc without a local declaration:

tools/testing/selftests/net/fib_nexthops.sh:run_cmd() {
    ...
	out=$(eval $cmd $stderr)
	rc=$?
    ...
	return $rc
}

ipv4_mpath_select() and ipv6_mpath_select() both declare "local rc".
Bash uses dynamic scoping, so every run_cmd() call writes the caller's
rc.

Here that means the two "ip neigh add" calls and the "ip route get" call
each overwrite rc. When this runs:

	log_test $rc 0 "Multipath selection with no valid neighbor"

rc already holds the exit status of "ip route get", both with and
without this patch.

So the rc left by the "Use valid neighbor" sub-test, including the
rc=1; break path, never seems to reach the second log_test. If that is
right, the added rc=0 is a dead store, and the Fixes: tag on
c7e95bbda822 points at a misreport that commit does not cause.

There is also a side effect if run_cmd() is ever changed to use
"local rc". The new rc=0 would then make this sub-test pass every time,
even when "ip route get" fails.

Was a wrong PASS/FAIL actually seen here? If so, could the cause be
elsewhere?

If the goal is to report the route lookup result explicitly, would
something like this be clearer?

	run_cmd "$IP route get 172.16.101.1"
	log_test $? 0 "Multipath selection with no valid neighbor"

The same applies to the rc=0 added in ipv6_mpath_select().

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206154325.791727-1-tmenninger%40everpuredata.com
