Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444389;
	b=pjFliVQDjliGA2ybidibEyPoUquOt8j6VOpiCzWOwVN4STplIt7Lh2OEq7r68J69kYaM
	 7qZNyEz8AbipkBjmM2p862y2vn4rokjuB174HFS/tlu15uJUaMkTw4W6v370t8StxSq2k
	 mkmbRfnt4H+1cQTbKaA4WHCgu/nqtdQLzaBvWH4nMqTYciXMDN/DJkxOV9jhHar7eH20n
	 1TOouMidx1sT7biCwNylc0/QK1H06kk+ch96IAtaIRL13p4zx9lZSd7Pi5zwW6rFgP9/I
	 BKKeFDNR/V6ZCTLmUljTJlb4GjC1kedMdo0gIk/jMS+VAHX9o44wXaMS63h83ZKHT5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444389;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9JwVM5NU3JnvavhPVmfD1k0zaaUXi65lTsBWdhXd/1I=;
	b=I8KzxGRZN8Hcxi8Ja0wvvS/YVaBaGZ4jWeqii1L8CySqv6gicH4OsNpYExRHUrx+7i0t
	 F5JlpHFE8RQC/IqA8vhU+QOUm3nqowv9NPjMVUFgqH/hFcQ434cWpb2/k4MOcIZ95wjBU
	 nLJfAvK35ZJXQbOHAjJWjOX5OWCCglB1MJz2Rn1vClliDp2xKR8WvohvU/tg2GvRGWA2q
	 Hlh7MBtORYeM2E1v9VPPQapXpi6/IGqtHZyO0LgZ7DesG6O1+HMQIQoBv4TOORPbqPKLd
	 hQKlCobDO/hLBE9xim1SH4m4+Wh4wm/C2YAOZpOC1xz60V9i9UYNqSzaYk3E3HO9MJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHDaXdzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA7D606A689;
	Wed, 16 Dec 2026 18:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHDaXdzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6421F01562;
	Wed, 16 Dec 2026 18:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444389;
	bh=9JwVM5NU3JnvavhPVmfD1k0zaaUXi65lTsBWdhXd/1I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mHDaXdzX5uS0Dd8NXm0Ne6icyKakxJGpfliX6um7XQMR5x01oWZ08XeR8MqkaGKVd
	 EGgGD6bUTLQE++c7M4OB/z3unbqT1p94SAlJ5u84l55KiAi+6emzBjXoJsNGGKLVTn
	 GTme7SoGipSvFTgelIIFCKSHJbguJ26P7sPAfnI96DBAL1rBOMzOwpchOtBwEqBE53
	 H6IQ10ofki/QFv2d6LkKfj5Zs1VNLTwgwE6HsGHRqWYAno2wufOWSWysZupzZOYruA
	 PbVVZE8c1dxPBsQ2g+1FoLN9eSEAvtzpasQhzDykzjI8h04aNyErFXDxAeCsIyzb07
	 h2a8ZjXkHXQbA==
Date: Wed, 16 Dec 2026 10:06:28 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Junyoung Jang <graypanda.inzag@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang
 <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Gwanhyun Lee <gwanhyunlee@gmail.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v3 0/4] tun, tap: bound vnet header and skb copy
 lengths
Message-ID: <20261216100628.2531c362@kernel.org>
In-Reply-To: <20261119144241.360238-1-graypanda.inzag@gmail.com>
References: <20261119144241.360238-1-graypanda.inzag@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 19 Nov 2026 23:42:35 +0900 Junyoung Jang wrote:
> There are two independent length mismatches in tun and tap TX paths.
> Since v6.15, __tun_vnet_hdr_get() has compared hdr_len with an iterator
> count that still includes configured virtio header padding. A 512-byte
> header, hdr_len of 256, and a 14-byte Ethernet frame pass that check
> even though only 14 payload bytes remain after the padding is skipped.
> Commit 2506251e81d1 ("tun: Decouple vnet handling") introduced this
> ordering for tun. Commit 6a53fc5a8770 ("tap: Use tun's vnet-related
> code") brought the common parser into tap.

Looks like this fell thru the cracks while I was out.
Applied, hopefully I'm not missing anything :S
