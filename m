Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467404;
	b=JlnaWUx6xC9ncAjgOa02CTlgPfMNZkkcyUShqfoPpjLPphTOZakspEqw7Zz/O3WUmYaJ
	 TlCxuFeyyHPU4EPJZl5DcgKywp1mw1ZQYa3yohSt0wzYorTBalSuDjnMsV6EdJVOiZw6w
	 JsKIVzOVlZz7z5tfVfNWxhCS5XO4xnKTL0yATlNwlXTCx1CJa1HIDg0cTIsTHYlQwVwow
	 t4nQDTMAuID2WG3oHuYZGIf9yRJpMpfWVCUI/8/9u8G4trN8XHPFGFrU40sO2/wHJ2Po2
	 m7nfYvpIuclyWbCR1P2WmquU7Hn9XIg7AOTgsDKZDv7TlwNnHEfAFE3s2315R5wPb4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467404;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=L9VsmtyPEJ4vcOlfMQYFKhg0/j3NKv0aUrwa1oxAsMM=;
	b=ZOFM4Jjm1GN8524ymQNQTp/XJ81rokFuMLLo6czN2Y0aHuM5niXJgs6vyOgldEKCfnJU
	 xSRv01SA/h/xnDHImQ3lpNiWjXhQ9k+X95uNFlWM9qUPQ0gFqkR/pNYob2ZL0SXJKl335
	 v147/3OI8m8uclAD18Wmjszg8ihC7Gwc18CX0aMmFy6hnLP4rhHjXZSDrtID1ra/oDv0+
	 HKUCiivymUJ0szydhS0VwPuV39HtiKNhCp1q9kK2QmKL012cd/vtHWDbJwDEb6LQdIkZu
	 LFv6S5z1pxnX/NeQexGd61P2w6ia32D1PEZnjWDa7Ku4bYLB9tDwE4tQkwxjA2f1+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lrw/AhJL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7E9606A33B;
	Thu, 17 Dec 2026 00:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lrw/AhJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200101F01566;
	Thu, 17 Dec 2026 00:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467403;
	bh=L9VsmtyPEJ4vcOlfMQYFKhg0/j3NKv0aUrwa1oxAsMM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lrw/AhJLt7Hq6TagvJ3nvUbVuaGtYXWZ4+26ywV8fd5t3VlZEPBi65KDlbwTTAF1H
	 swC2dYkpEBtRY81Zg9J4054sLEy8VW7seWc2PlOivu6QVs5bcx3cRH6Mb1T/HHEk6d
	 LJDNbkhuQR1ftUvhRr60D+E7IBsHZq0twYmwP93k0uwGx0FhA+ipyNK9beTuFUt33J
	 DhcWg0yUx9TmrfcobANTdof+MgqwP4FLJy4R4eZuTndxPxAFTjznt+bD773rXWHOgJ
	 zSBzr9leZFsmCV4LV0vc8ytPZdlqf3BjqTTFH2T9IIawZQJqe5dTgClMEQ1uorfgmA
	 DOCcLHjdq7tgg==
Subject: Re: [PATCH net v7 RESEND 2/2] selftests: net: add a test for vxlan
 snooping moving a MAC
From: netdev-bot+sashiko@kernel.org
To: ilskdw@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuniyu@google.com, mschiffer@universe-factory.net, nicolas.dichtel@6wind.com,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 00:30:02 +0000
Message-ID: <179746740266.3147.2475547361357345179@kernel.org>
In-Reply-To: <20261213152746.1354-3-ilskdw@gmail.com>
References: <20261213152746.1354-3-ilskdw@gmail.com>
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

- [Medium] In tools/testing/selftests/net/test_vxlan_snoop_move.sh, line
  217 sets `CPU=$(taskset -pc $$ | sed 's/.*: //; s/[-,].*//')`.

--

selftests: net: add a test for vxlan snooping moving a MAC

This adds a selftest for a learning VXLAN device that snoops a known MAC.
It has three cases: an IPv4 move to a remote behind a router, with pings
pinned to one CPU to hit the per-CPU route cache; an IPv6 move from a
global to a link-local remote; and a dynamic entry that keeps its "via"
device.

> diff --git a/tools/testing/selftests/net/test_vxlan_snoop_move.sh b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
> new file mode 100755
> index 0000000000000..e1f0ebb196a62
> --- /dev/null
> +++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
> @@ -0,0 +1,222 @@

[ ... ]

> +ping_pinned()
> +{
> +	local ns=$1; shift
> +
> +	taskset -c "$CPU" ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" \
> +		&> /dev/null
> +}

[ ... ]

> +require_command taskset
> +CPU=$(taskset -pc $$ | sed 's/.*: //; s/[-,].*//')

[Severity: Medium]
Can CPU end up empty or set to text that is not a CPU id here?

This line parses the human-readable output of util-linux taskset,
"pid N's current affinity list: 0-7". That message goes through gettext,
and the script does not set LC_ALL=C. A translation without an ASCII ": "
separator, a taskset that prints a different format, or a taskset that
rejects -pc would all leave CPU empty or holding prose.

require_command taskset only checks that the binary exists. Nothing checks
the result of the sed pipeline.

If CPU is not a valid CPU list, ping_pinned() fails inside
taskset -c "$CPU" before ping starts, and the output goes to /dev/null.
test_move_behind_router() then records it through:

	ping_pinned "$ex" 192.168.0.10
	check_err $? "ping before the move failed"

and the same thing happens for "ping after the move failed". So the one
case that exercises the stale route cache reports a hard FAIL that looks
like a connectivity regression. It should be a skip.

Other selftests set LC_ALL=C or LANG=C before parsing tool output, for
example ftracetest, livepatch/functions.sh, wireguard/netns.sh,
hsr_common.sh, mptcp_connect.sh and nft_fib.sh.

Would it work to use LC_ALL=C taskset -pc $$, or to read
Cpus_allowed_list from /proc/self/status? CPU could then be checked
against ^[0-9]+$, with the case skipped if it does not match.

> +
> +trap cleanup EXIT
> +tests_run
> +
> +exit "$EXIT_STATUS"

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213152746.1354-1-ilskdw%40gmail.com
