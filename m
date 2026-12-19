Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715787;
	b=IhxRcsSQzU9kQyHq1yU851ZjTL4MAhGTOiSoOg9x5dfkYFrIVvCm58jfecmSrHCi3N7i
	 ufjkwKhdAUsdoVgPOEFaqaZ1dvqtmI7xRJgfNlMl6wgPAlSoajkT5AcL95JU3cK38Cto3
	 1uOWiYgYewVkWM1/Mjl9DDa0E4fqcV3G/wNbJJ6N0EeJtkKxILMxXKgPFlpRiRGrUxvyf
	 0SskMzTh4B2227rJJBFVrVlAo+fuBu2W+EDQIdgVuXWozFROTKNA+iTQ/tkgHB1cOFHnU
	 EXEsLXgMgv9Un09kSAwKOEG26nme7swtSQrtGN3XuVPhOC63ZYckE2WYfh/Q4NAJH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715787;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a3P9qU3PnofN/Zk1wl4D5gVCGQgXC5J+Jx3ZvxMTxl0=;
	b=tk6N1Vt1ydeQ8XL3m9PoQixHps/ypIVsfRiHmuiuwtkUqgOqhCgz39KbtyiOarurOtqy
	 TNZhXxmbGn3dhJaNnmUf7hMkLskRZQGPqlUzYkyWty8sBdkwuVsBZCH58PsmfFuFDO7aX
	 K1kjc9YJp2huxmXjphyFTwqfq1s9fkECENXcixXKs7ixLDsMj4It8AKreSKi9l11ecv+I
	 85VcPAxl43Ggkz5KdmXcLzIhrmoPO7O0n57niLjtypoMTbNxMwnw0Y25dkYs8y93KnY4B
	 DvuJXytJJ6Xn3lbkjqBFZd3bKw1VpbELaXfA8lJ7V4SnNK5eg0Gp2EGTTsrQhVSXJ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HysPBlyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DE1606A686;
	Sat, 19 Dec 2026 21:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HysPBlyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BBF71F000D9;
	Sat, 19 Dec 2026 21:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715786;
	bh=a3P9qU3PnofN/Zk1wl4D5gVCGQgXC5J+Jx3ZvxMTxl0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HysPBlylZzCO408EhFZQp+SZ0Z12DKBUFua1CjvvQKVPfP3DYyJfnrwxHiywss8pJ
	 aD5YAkk15MFbTpg9haUoRwks4QWi1U0IyzlZaFwYXc92oXd65zIRsneYVIg0h8Qb+5
	 F3sMoP4wiOZC9v1QVC/Va0IOOtPNbqAAB96GjVwhXLjBPHJ4sNgG+Wpp2bvrbCUqoL
	 0r1mcMmLiOhnseMbm0fA8hvjSLo58jti48A/68LffJF9PyYy28hCaD04MIzKyP6uBL
	 tH7hhdOvuJY/jKsyo7XUoa8jqgUBIdt9z8b5mzHXGiQy+NPx6cG+N2QsqyeKf4K1Om
	 k3UsL+oE+lo1w==
Date: Sat, 19 Dec 2026 13:29:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Omar Ramadan <omar@blockcast.net>
Cc: Taehee Yoo <ap420073@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan
 <shuah@kernel.org>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Willem de Bruijn <willemb@google.com>, David
 Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>
Subject: Re: [PATCH net-next v7 00/12] amt: add an IPv6 outer transport
Message-ID: <20261219132945.453757f9@kernel.org>
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

On Mon, 14 Dec 2026 23:34:42 +0000 Omar Ramadan wrote:
> The amt driver runs AMT (RFC 7450) only over IPv4: the relay and the
> gateway bind one AF_INET UDP socket and every message is routed and
> sent with the IPv4 helpers. RFC 7450 defines the protocol over either
> IP version, with an IPv6 form of the Relay Advertisement, so a gateway
> on an IPv6-only access network cannot reach an amt relay today.

Don't think we'll have time to review this in time for v7.5 
and since the base spec patch was merged it this series should 
also extend it.
-- 
pw-bot: cr
