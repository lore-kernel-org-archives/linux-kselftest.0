Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257837;
	b=0lsfalOsqMx5qjQ8AsvjbkMbFrpWk4g/k0xDizAFpT5Cg4bTFxhbzNFJy/YqijA89bTo
	 QhjUbR43qC36JUf7wRZmiqbxXhNG/LlLmiFzt6pyShkb+jw/ROYp45JxYjJ2FK99gl0Mr
	 sOmQ0YugYNOWq/SLTIqg9tHdKVIVyL7vVdQDaoH30FV9e1e0KoLZnasth/Xcj35RbOzA5
	 tPhfQmIIvEu7h15kqZXoPfwX7kEyBVGbip9Ozf/Mcyzq0lzEdSd2/HfscDsUIe0lSr3e8
	 bcHrYGO07KfL2inpdNsxrDZGo8LoENQwL68OGrbMrm37GgiMopfXRAesQVHKxqKVQfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257837;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BPCsIHcyK0KbsALBCt/CmDcGUrowQDpkF9JmCzvuErg=;
	b=mT3ZhuBDGqrjlZgH+AISUCzQ01BvG5QX4Bb5KnmpN7n1QGQhZH0APHI9ILH3RqnW8e6n
	 w+sTOAWQ/tRpe1i64CV/E+ZKSTRWb9Av9rZ2GGktZAmKPA3XQlWw+mQLz5fAVI6PZzbXo
	 aqwUiucg3N4AX4tiXEQKrzzDDABgleR6hnV9im9WzV4ndeITgRi3Vsa5qORAuHd7U2k3n
	 MD+f5j9suAW1lNYpRoe1KlDnqsa/iyh+AbtCC1ywXe7f/wTduuBt6YeXPJ/nImYAf4s0o
	 39vVTC8cxkrzjPQscovrtLw5xpQfqKt9iq1u5ecFuIcxddeI7ewAVaR45xCD50EQEng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvD8ALr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291A7606A31D;
	Mon, 14 Dec 2026 14:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvD8ALr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2827E1F01563;
	Mon, 14 Dec 2026 14:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257836;
	bh=BPCsIHcyK0KbsALBCt/CmDcGUrowQDpkF9JmCzvuErg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AvD8ALr9KUg8wnlJd1VIg3sf9+YyTdxNG3NNK7ulVXaFT7VFJk1aRFvmAvxx4D5TT
	 9hn2UZf4wGbFg8igcbSItY/2uiNK79cRGcsZDCDdd0/It7nmPqyNmeiegt11gJuCC4
	 qnzc2uQtgVfJP/cbz2KHX2QC0axN5tBHI1JewrGnf02Xr3pNrpHmq7RqfhAinprr93
	 yrPeIeFS9mKX+n8m7ZX4iX9ezoNJPA3ylil2hxxLELSev7Ld/2RIQ05rnZNUqEth8u
	 G5s72ofjk6WqRkatnsQso6QnlmUq4wrbB4pVfMlwOu5OoCUpKJIwq2deCPKERprY+5
	 pokXmQRbbPj2g==
Subject: Re: [PATCH net-next] selftests: net: nat6to4.sh: clean up network
 namespace on exit
From: netdev-bot+sashiko@kernel.org
To: sstamou@redhat.com
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org
Date: Mon, 14 Dec 2026 14:17:15 +0000
Message-ID: <179725783567.3136.4912690925780467509@kernel.org>
In-Reply-To: <20261211170758.91995-1-sstamou@redhat.com>
References: <20261211170758.91995-1-sstamou@redhat.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/selftests/net/nat6to4.sh, the patch adds `ip
  netns delete "${NS}"` as the new last command (line 17) without first…
- [Medium] The commit message says the script "does not clean up the
  created namespace on exit".
- [Low] The patch fixes a namespace leak that has existed since the test
  was added, but the commit message has no Fixes: tag.

--

selftests: net: nat6to4.sh: clean up network namespace on exit

This patch adds an ip netns delete of the test namespace at the end of
tools/testing/selftests/net/nat6to4.sh. The namespace created by the
script then no longer remains after a normal run.

> Signed-off-by: Stella Stamou <sstamou@redhat.com>

[Severity: Low]
This isn't a bug, but the leak has been there since the test was added in
commit 567766954b2d ("selftests: net: add test case for NAT46 looping back
dst"). Should the commit message carry a tag like this?

Fixes: 567766954b2d ("selftests: net: add test case for NAT46 looping back dst")

> diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> index 0ee859b622a4b..e0e10a8a7e421 100755
> --- a/tools/testing/selftests/net/nat6to4.sh
> +++ b/tools/testing/selftests/net/nat6to4.sh
> @@ -13,3 +13,5 @@ tc -n "${NS}" filter add dev lo ingress prio 4 protocol ip \
>  
>  ip netns exec "${NS}" \
>     bash -c 'echo 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789abc | socat - UDP4-DATAGRAM:224.1.0.1:6666,ip-multicast-loop=1'
> +
> +ip netns delete "${NS}"

[Severity: Medium]
Does this change the result the selftest reports?

nat6to4.sh has no set -e, no checks and no explicit exit. Its exit status
has always been the status of its last command. Before this patch, that
was the ip netns exec ... socat pipeline. Now it is the status of
ip netns delete, which normally succeeds.

nat6to4.sh is listed in TEST_PROGS in tools/testing/selftests/net/Makefile,
so the kselftest runner uses this exit code as the verdict. These cases
used to fail and would now report ok:

  - socat is not installed (bash -c exits 127)
  - the multicast send fails
  - the oops kills the socat task while panic_on_oops is off (this test
    was added to catch the multicast loopback / stale dst crash)

In the last case, the dead task drops its netns reference, so the
ip netns delete still succeeds.

Would it make sense to save and return the status? For example:

    ret=$?
    ip netns delete "${NS}"
    exit $ret

Another option is the trap described below, which keeps socat's status as
the exit code.

[Severity: Medium]
The commit message says the script "does not clean up the created
namespace on exit". Can the namespace still leak when the script never
reaches its last line?

The namespace is created near the top of the script:

    ip netns add "${NS}"

The trailing ip netns delete is the only cleanup. Bash exits without
running it in two cases:

  - the kselftest runner's timeout sends SIGTERM
  - SIGINT arrives while the foreground ip netns exec ... socat is running

Other scripts in this directory use an EXIT trap for this.
udpgro_frglist.sh uses the same ns-peer-XXXXXX naming and does:

    cleanup() {
    	...
    	[ -n "$ns" ] && ip netns del $ns 2>/dev/null
    }
    trap cleanup EXIT

lib.sh also provides setup_ns() and cleanup_ns() for this purpose.

Could this use trap 'ip netns delete "${NS}"' EXIT right after
ip netns add, or lib.sh's setup_ns()/cleanup_ns(), instead of a trailing
command? That would also keep the reproducer's exit status as the result
of the script.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211170758.91995-1-sstamou%40redhat.com
