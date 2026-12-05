Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429731;
	b=LQyyRNx1BvJt4LZ4ItiXbgr1e9wCtGWyRJDpF6Pxbv7E9ixkGJ3xeBSBe+UwqVDv5EfM
	 M5SOTrg6XOGAlGfB9WTWsPHvD7XTzZA+0Fwtp2CCxGjqi0gBX3KHXTRUdoiiyIvy2vC/i
	 64ilXZZ5Ri7SECKWwbXLqDxEQIH/nQa0XSf/MOBY22Gvhr/3LAryd2hVIRFeRjIGNmGPV
	 NR6KbYCeOdVmdP4gABx51/79W4JWgB44A9U0LfHeC2h7IdJDPnFopxRWGIIbGJWmv5vgL
	 ZIdYlFj5LWJ5JKEDP8U2YXWGqcLRQDcYS1Vw2f2gu2yLZ4EX2Ngb1VdjraUkhSDnzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429731;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zfFAUFNM1xJp5nqrLejVf/8hvpqh6o+MIRJ3tEzotck=;
	b=1ZJaQNCynEoxrpnV7x5OfcPLvnc7eeOXoOh0ylyMKjdj1LDq/H1H3YKvqTCS/z3PvY4e
	 mekGJT2fP6UuqeB2UTOERqhVKMQi7qwBGsqj9tM5YHBC21uQEt3l2DKC1FKmbbpFHy6wY
	 utk7SrC9xR5ZZ0LOg3TJDyv8BTPgJrodCPj7FS2mt60w9KgQ30/GTDYcZWijoXjgjjRG2
	 ZRs+l6eXimanTOWvEY4qa7DnuMlgiYxoE9dJ/bnHYp4MLbzqI7dE/vCTALYxTQ2TD3Y42
	 T+q1BQ2kSyP6b9aqEjtSAaXqxl6kTC1AVTJ0bG2cmS3fwDsqcEn13eOc4qGKPKbGCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNtnb7sj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC0D606A6A1;
	Sat,  5 Dec 2026 00:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNtnb7sj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DD201F0092B;
	Sat,  5 Dec 2026 00:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429731;
	bh=zfFAUFNM1xJp5nqrLejVf/8hvpqh6o+MIRJ3tEzotck=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PNtnb7sjnCR/WspE5+BpbXD6/VtEs4OSm79VS3wJh2dAdY1n4NZRJScWp02NFAnYf
	 AY8mNOe++tndOJC+vUa+kxqAsHY5YAfcHrA85vA1Qaw1imoHeBg+v3yEMqMzCyagMU
	 OmQv3Nq8LcbqwWEcviRnTbhwbT0EOEREnSsSZK49LARfMAvwtZjwiQSgMBDygEp+pb
	 GCE6cWQ1DItcrxM/VQLe5pkgIqFQjx0M+Ix8Rchu154MoCFPQzCDRlFAiQmmg9O6GR
	 VL5AnORJ8ufII2i8I/hKnxNGnwOB5ZST1YqivE0trBwkIwVeJaJ3ZkJh6AqUs3Hf7B
	 xCtEHHuYGfh+Q==
Subject: Re: [PATCH net-next 05/11] selftests: drv-net: tc_flower_police: Test
 destination prefix rules
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 05 Dec 2026 00:15:30 +0000
Message-ID: <179642973013.3146.6263312927154946953@kernel.org>
In-Reply-To: <20261204000521.3396802-6-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-6-mohsin.bashr@gmail.com>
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

- [Low] The Signed-off-by chain in commit "selftests: drv-net:
  tc_flower_police: Test destination prefix rules" does not match its…

--

selftests: drv-net: tc_flower_police: Test destination prefix rules

This commit adds a police_dst_prefix test to tc_flower_police.py. The
test checks that a flower dst_ip /120 rule polices traffic to an address
in the prefix and leaves traffic outside the prefix alone. If
LOCAL_PREFIX_V6 is shorter than /120, it also checks an address just
outside the /120.

> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>

[Severity: Low]
This isn't a bug, but the Signed-off-by chain doesn't seem to match the
authorship of the patch.

The author is Mohsin Bashir, but the first trailer is Jakub Kicinski's
Signed-off-by. The author's Signed-off-by comes after it, and there is
no Co-developed-by tag.

Documentation/process/submitting-patches.rst says:

  Any further SoBs (Signed-off-by:'s) following the author's SoB are from
  people handling and transporting the patch, but were not involved in its
  development. SoB chains should reflect the **real** route a patch took

Should the From: line name Jakub, if he wrote the patch? If he co-wrote
it, should there be a "Co-developed-by: Jakub Kicinski" tag directly
before his Signed-off-by, as the Co-developed-by section of the same
document describes?

The other patches in this series have the same trailers. That includes
"selftests: drv-net: Iperf3Runner: Support UDP and server side results"
through "selftests: drv-net: tc_flower_police: Test policing with RSS
contexts", so the same question applies to them.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204000521.3396802-1-mohsin.bashr%40gmail.com
