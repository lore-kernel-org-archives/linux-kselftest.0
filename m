Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429735;
	b=ak65kMMG3MYLMZZ1nO65333XywAfbPUr/v4bd4JfOi4EoCWRz6FJV9HPwPffSqpV009f
	 35Z4gadsqU7KtpkkSrQXaqX8yEiKmLvkB5CsiJVM6YxIVFwGctv178KqZ47r9KwELZD2b
	 lwFuS9c/T7fQ8PkziIrWzkdQi+HYYvqnACLwRqKosIscs73BlgMjPvN95jav/CcKj8agy
	 xLoqhnGJYMO44CXejckaUxwjRIG8oGRNTMlY8rfzOfrrDGS9dN16ljwZP7VHa3gGLem5I
	 BOESccDP30hlY3UJGZixYAp+qATQPArgNRTMREu9tsYc9lAeBv0CLGJFMZjj6b+rwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429735;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kTluc2ESffwk2dHT/7cX689/7hzZBfbYYQ1piHP2FVs=;
	b=25SFk2KM8fgOlB0a0IXGWOpsuC8Gx/hq/95KvkH1bp0rRB+k7WN/QJduDoVvoQhsVOCK
	 QKanBidVxOB+Wma5fNpRryA8Zo9xN8TPqN+HbEVvBHppS+STroWpVUzRSJPnB0D4HkC08
	 IJ8vIaG+5lYRoQBa5DTlFPjf/9UmYSKPMqboEG/ll3EoN4NT8jMYJPAEapv5+GLy/B8vw
	 006R2AGLhsJ3ail3nYcbddQabCKCaiC6dQp70chY2Hi+WlT9W6TQC3UaEj4wEW5zi/7NR
	 msYHmbhWT3Lh4gZedHUS7e/mXpePnnPBIG4YoFzwm2sFJqjNKxK+kj1Bp7w+oyTL3bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvGmalFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E566360A2601;
	Sat,  5 Dec 2026 00:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvGmalFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11ED51F00A2B;
	Sat,  5 Dec 2026 00:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429734;
	bh=kTluc2ESffwk2dHT/7cX689/7hzZBfbYYQ1piHP2FVs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dvGmalFCMgrU35d8tTKvwX8Br9gSAregZt8eartWxEjPZ+k05SZ7XLRnR57yEgkw/
	 Id9UgqW0m5r8h4Btx22AHZBjfI6rTqce3Cav3xIIxR4compefIHK/tjcujP7eWYP0B
	 OprO7jRyJo+fSCe9WcoGo56ZJlJQa0PXDPD8aFm/6mYfFGASYoEBra4BpB9FxChham
	 mZEvLGpnyDFRqWaUWhr9xrG+pKhfMdkIV0EApbfITotcPrskkesmtdLEAlVlWlmZb4
	 bW7/5sVOH2kHUVIxp2ujid4hKXKx4voTQfKKgY9cRk8TEU8zitywiWOrCpU2WVoJ73
	 CZZWHdpz4Gh1w==
Subject: Re: [PATCH net-next 08/11] selftests: drv-net: tc_flower_police: Test
 rule removal
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 05 Dec 2026 00:15:33 +0000
Message-ID: <179642973365.3146.3377821441754134962@kernel.org>
In-Reply-To: <20261204000521.3396802-9-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-9-mohsin.bashr@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The Signed-off-by chain is inconsistent with the recorded author.

--

selftests: drv-net: tc_flower_police: Test rule removal

This commit adds a police_delete test to tc_flower_police.py. The test
installs a policing filter, deletes it, and then checks that iperf3
traffic is no longer rate limited.

> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>

[Severity: Low]
This isn't a bug, but does the Signed-off-by chain match the recorded
authorship?

The author is Mohsin Bashir, but the first Signed-off-by is from Jakub
Kicinski, and there is no Co-developed-by: tag.
Documentation/process/submitting-patches.rst says the SoB chain should
reflect the real route the patch took, "with the first SoB entry
signalling primary authorship of a single author". It also says each
Co-developed-by: must be immediately followed by a Signed-off-by: from
that co-author.

If Jakub wrote the patch, should the author be Jakub? If it was
co-developed, should "Co-developed-by: Jakub Kicinski <kuba@kernel.org>"
go directly before his Signed-off-by?

The other patches in this series, from "selftests: drv-net:
Iperf3Runner: Support UDP and server side results" through "selftests:
drv-net: tc_flower_police: Test policing with RSS contexts", have the
same trailers.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204000521.3396802-1-mohsin.bashr%40gmail.com
