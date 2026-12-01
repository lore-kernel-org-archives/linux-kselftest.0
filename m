Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114941;
	b=kxdQb3bX1OzwS/f5Q/y5OPdBxPNED+qqg0BquxMn8zd4euArCEVuOFdCl4QWuhMXrFHM
	 vFHvtLMIrffGdzcozl06cwD4By0BLNWY30Yo7HzlnMW/ZtXxsuFornGb6cfIXOwHC9JzG
	 o5iFxmXLBt7FR77Xm9gOj6y/abBWOGcePFjVkGbCmhjnTEKOkLNCUx9sinAmrU/flX/mP
	 qnSzVvq5KO1+otAyv9wujygXP5QhjFS2C4+Jb8rHjucCLjTWxOeQHZ6+/irhwZ+KbfGhQ
	 8MSkvuxLWYAq3qSyIqcbdZxq1D1gmeLLbWKwKtTrXTdCJMze70nYLmyvKxGUvqGmLng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114941;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aS7TeQM97Lpg1uL4wkBEii51wEmXh7Lt9qf+IKhcVUk=;
	b=ICeqMvU7ZwMV6oHGglNFUV8iRcyrtRZeHN7eMgYQz0sk3FqypWlJ3RxosfOrqsApxaAN
	 RhKDHTRFqDkQKMAtxpDc3NIofxpre3S6sfUr+5XoJQWQyBDs7IksyvggZgrihAeA6QvZ7
	 VVM1u/2cTA7MfZp0fhqrsEMHBLAt7HWZZYatKEKPecsPl8JaoVR2kyyVTkSAsj2k8kMwS
	 /VYi5wfWjCnomvOThvnFpDLHFlWVXnKS8+zleaa4+LUiHu3eIjk3h1HCqEclMsKxlX0zw
	 1rLmGWlfJrk4XM/7MylSMetG2i5SNc0PqcVTfJUpIJkh+kdkHLcvq4W1QLs20gBuvWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I04H2FOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE12606A32E;
	Tue,  1 Dec 2026 08:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I04H2FOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D541F000C1;
	Tue,  1 Dec 2026 08:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114940;
	bh=aS7TeQM97Lpg1uL4wkBEii51wEmXh7Lt9qf+IKhcVUk=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=I04H2FOik76Mhb79KfZ4CUdS0tXSABna2MhqsW7cKWPSDxYxL7gNlCzxJW5l9lbtG
	 eZf1WYKAYfLru/dwT+4g9zsOtQqmjr+lsxzTVH7rtpX+LFReZsJb+rOzxaXgsV1pvt
	 U62iRXStw3hkoQXbS5VRkv80LP3fFjptrW3LkgJTvCriPJvE9I67uRLkePh+xZb0xO
	 9Q6VyoX6Cf3rlnH7nTWM8IpLdlaMocrd1nM5KoJJ+AinNBQrzupc+bkQUZQZeS9JLk
	 yFFTjtnTGMT9GxxcrqUAYDL+pYECwZcodoKL5ihLCXHKLLguu+seQi+pLvK6pvUfMi
	 nVpsrPbgPVhGg==
Message-ID: <34c66d15-bb8b-4f64-88ce-16a09a35b4e1@kernel.org>
Date: Tue, 1 Dec 2026 09:48:54 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v5 00/12] amt: add an IPv6 outer transport
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Omar Ramadan <omar@blockcast.net>
Cc: Taehee Yoo <ap420073@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Willem de Bruijn <willemb@google.com>
References: <20261130064249.1874523-1-omar@blockcast.net>
 <9454d280-d0b0-4474-897a-4625c6312dee@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <9454d280-d0b0-4474-897a-4625c6312dee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Omar,

On 30/11/2026 18:27, Matthieu Baerts wrote:
> Hi Omar,
> 
> On 30/11/2026 07:42, Omar Ramadan wrote:
> 
> (...)
> 
>> The iproute2 support is a separate iproute2-next patch, now at v2:
>> https://lore.kernel.org/netdev/20261126004258.2133805-iproute2-omar@blockcast.net/
>> The selftests skip when iproute2 or the kernel lacks the attributes.
> Thank you for that. Please next time also include a patch in this series
> with the update of the UAPI headers: this patch can be removed after the
> sync, but at least it is easier to test your modifications while the
> kernel modifications are still WIP.
> 
> @net maintainers: the CI should now stop skipping the new tests.

It looks like the new tests are very unstable on the CI side:

https://netdev.bots.linux.dev/contest.html?remote=virt-net&executor=vmksft-net&test=amt-v6-sh
https://netdev.bots.linux.dev/contest.html?remote=virt-net-dbg&executor=vmksft-net-dbg&test=amt-v6-sh

Please have a look and fix this.

pw-bot: cr

(side note: you might need to tell your LLM to avoid long/useless
comments, and very long descriptions in the changelog, commit message,
cover letter, etc. → straight to the point, and comments only when needed)

Cheers,
Matt
