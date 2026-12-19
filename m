Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715290;
	b=o4DpTopZy5kN7omLohPEkcQN0X15dwtn8AV4qnnCk1yATov9X4ut3AWfXtSLA/h9cj4u
	 07KAyYkjXZbZbcmNB2SYHi56m8Z1PaEP06FU7ogKkNzg2QGhE8G/PxslMulLzDk8dBAEY
	 iNMLgp3PXc9r54QLE9CHwNoBZiYLjALIQh92UxLaG2SEBjMenDmT0oQzpaZ5uA+Nh3S7K
	 hz3rC05eMOB8Iw159IjeSbGcKy6BjpWZzIaNOR8MlBj1PdkY0mwBOfezoZZpI0D8Ku75B
	 uXJFZ/S1+Ie/nN4J+hlNbKR4niTPqje21FFfSxN8MWOmFVHu2p8rVjUL7tA+aBpRbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715290;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vtb4sBBUy9VoTzUO45gsoJKOLEiMxs+DGoZkz4HMDNg=;
	b=ukZcmMjBEM6hP+uVra2avgwaLooxTk05kjJN23MuQIyWZYWxdbkXH0cF+Ur8wewND8Ok
	 LQx64CTSwlPayfb4lV+e7Yo1GjT38ZVqn1+CwyKiZMZALPV6bvSv65Oxtl5jj7ORX+qXb
	 fSvahpW2is5T0wE8EH4lPiFxubFSNwvmpaYhgEOppKiLkWdneAM9hsTib5JjZGZFrlzIe
	 ahpOXkztK7DkWSKptH9e3KVhe3frrNQcsKKwn0a+U7Co/LfFPpnVGoclxgo5A11gyvCbV
	 jVULA5sIjwqX3PmXaGv4mKlcZ+j43RqMsX503kNMcSsj1EZV6c7bb55jUP/4LetlF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrlayyXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB6D606A32F;
	Sat, 19 Dec 2026 21:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrlayyXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F004D1F000D9;
	Sat, 19 Dec 2026 21:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715290;
	bh=vtb4sBBUy9VoTzUO45gsoJKOLEiMxs+DGoZkz4HMDNg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jrlayyXUFwgH4v+ighcZNbR6mVq5pqOB4og8ovK4Rl0IQ1HBIvjHNypdaMctDGVb4
	 EvXZbnn7jaqDD/Yp1P3gzBr/kSdktySJbkqfJj8Ty8OnKXCtB0t8Q72VSoek0mDH6S
	 s4o7enD0D4cd9MRKRsv/V7Sc33NyYsUnuAVNYJl0etbcTP4otQJI04zj/ipRH8Ll8I
	 6+RQFRAGX1zJBROhcC4NZnpN6quzM9B664dY8w3BJuOrB6hVeXzTAmCfrTz1SKkbMa
	 D6+SSH+7lZeNQVd79m3o16qOpCwotlZuQTN9TrqBLTPS6mJF9jgVxjKJCQuociI3eB
	 pyETgl0DLBD7w==
Date: Sat, 19 Dec 2026 13:21:29 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Vladimir Vdovin <deliran@verdict.gg>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan
 <shuah@kernel.org>, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v7 0/2] ipv6: Cache pmtu for all paths of a
 multipath route
Message-ID: <20261219132129.321ffa6b@kernel.org>
In-Reply-To: <20261214093428.38906-1-deliran@verdict.gg>
References: <20261214093428.38906-1-deliran@verdict.gg>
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

On Mon, 14 Dec 2026 12:34:26 +0300 Vladimir Vdovin wrote:
> Commit 7d3f3b4367f3 fixed an IPv4 PMTU issue that caused packet loss
> on flows behind two ECMP uplinks in production. This series addresses
> the IPv6 case deferred at the time [1]. The IPv4 change from v4 was
> merged separately [2].

very likely that im missing some context here, but this no longer
applies so out of patchwork it goes:
pw-bot: cr
