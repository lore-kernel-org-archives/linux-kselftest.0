Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654654;
	b=wDyIWdjTgwsrQUWhDZxOi8XLvsIqQnJdo8k3Xq0qwhlKPtWKRo3ZlAywzpPDbL6WNrE9
	 tu9TpHifrxlxPILEFlLhTlcEMIjyqhHQCUvqY+mJx3b8dHgKRxJRVJh68hKVIUGm6KFhO
	 rO6/7A2eDKr8eiFZ4IqnPviTHA97cEmM0TY8vmD6fzVveso9/XDukYRBNdCBqwUKjba9/
	 wYx2Ib5KWNYDu/sekf4FKy39Rz95uJ3r2ShywmhwBasDMNJu5xb7z4MI7MVBh8C2Brp7W
	 ImF8IgstemmEf6H9+BMsShjObBV+DwRqUf6iGgW37MPG4F4oJ1pBhbPHz4Ga7W0lZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654654;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zmnygsToDPbduxPoKMpUifRpR1MstHlh0C3UtpMv/zI=;
	b=m2UX9SBV7gVuo17bOUQtBGX2K4F2bf1y+JLacH18ftFP/X4oStR1xnaxqGgh3j0p8p3a
	 LOOaS3GfquYGsfemc4b/lbtmokWql7MwkBN+l7Nq7ylRfqUOSHwDKqG49ZkqbB0ub1qr+
	 BdN17/T+QzV7i2vrp9VqhDnVe2RgVFLJ8IwNwbvH8q38jaSoY4eBN8YUvnLaQIfV+I5Ws
	 Qgh5HRCk40rUTDedxrTrCf5rb1fHrgBB8CLR5fIUSarn91eIgKr9Rgj4OLzsnC+0ORW9I
	 ToSNPajCwnfF5JgNp80i16xjfSd+K9xNC+apatJOEb3UV8D9K80qua90IBKu64lkznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVyrOXGd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57BB60A260E;
	Sat, 19 Dec 2026 04:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVyrOXGd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB83D1F000E4;
	Sat, 19 Dec 2026 04:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654653;
	bh=zmnygsToDPbduxPoKMpUifRpR1MstHlh0C3UtpMv/zI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WVyrOXGdT5q94iNry1v1/RRC5YQH84vXT+sL4OsDLUNuMP8hpHIYoSV8pDFV6jiC+
	 PuvJoSYotwNPSUr8OsRgRGRN/i3Ig2vYhAunIP+3RiuotyV3yCJryXcAoRe6rLaOwi
	 UnRlU0+28c4647rTZgqe2+qeuuHCaNGbob758Nm9extUckbwzV7N/4z794aeNEg2Tt
	 vNIQY9JJ8uMCowRkXnvqxGMbDrqBtI5ZcKfGeP9weo4u2bnoZZJa3V5ekuEKrO5g3u
	 OvVyfcr7wZsCm9hzpMfweHMRBuyjcStv3CK8rAf2Pz0SGtWvRcCbbn7FteFcNoTpFM
	 3gzlf45Bxj0MQ==
Subject: Re: [PATCH net-next v7 11/12] selftests: net: add amt_v6.sh for an
 IPv6 outer transport
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:52 +0000
Message-ID: <179765465231.3147.142082428073053141@kernel.org>
In-Reply-To: <20261214233455.666983-12-omar@blockcast.net>
References: <20261214233455.666983-12-omar@blockcast.net>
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

- [Low] In test_frag4() (tools/testing/selftests/net/amt_v6.sh, line
  337), the comment "13 bytes that repeat: 1328 data bytes fit the first…

--

selftests: net: add amt_v6.sh for an IPv6 outer transport

This adds amt_v6.sh, a variant of amt.sh in which the gateway<->relay
link uses IPv6, with a second gateway on that link. It covers relay
discovery, IPv4 and IPv6 multicast forwarding, per-/64 tunnel caps,
tunnel MTU handling for IPv6 and IPv4 payloads, and filtering of
Discovery messages by source and destination. The script is added to
TEST_PROGS.

> diff --git a/tools/testing/selftests/net/amt_v6.sh b/tools/testing/selftests/net/amt_v6.sh
> new file mode 100755
> index 0000000000000..d1aee76e8a69d
> --- /dev/null
> +++ b/tools/testing/selftests/net/amt_v6.sh
> @@ -0,0 +1,806 @@

[ ... ]

> +# An IPv4 datagram above the tunnel MTU. With DF clear the relay fragments it
> +# to the tunnel MTU before encapsulating (RFC 7450 s5.3.3.6.2.1), so the whole
> +# datagram arrives, and the AMT datagrams stay within the MTU. With DF set it
> +# is dropped. The route MTU of 1400 gives a tunnel MTU of 1350, below the 1408
> +# byte packet, which fits the 1440 byte MTU of amtr.
> +# test_frag4 <clear|set> <description>
> +test_frag4()
> +{
> +	local df=$1 desc=$2 len=1380 tries=5
> +	local out want pid drop frag fragfail msgs
> +
> +	RET=0
> +	ip -n "$RELAY" -6 route add "$GW6/128" dev br_gw mtu 1400
> +	out=$(mktemp)
> +	# 13 bytes that repeat: 1328 data bytes fit the first fragment, so the
> +	# second one starts off the period, and a misplaced one shows.

[Severity: Low]
This isn't a bug, but is the 1328 in this comment off by the UDP header?

With the 1400 byte route MTU, amt_tmtu() gives 1350. Then
amt_send_frags4() passes tmtu - hlen = 1330 as the fragment limit:

drivers/net/amt.c:amt_send_frags4() {
    ...
	ip_frag_init(skb, hlen, amt_ip_hlen(amt) + sizeof(struct udphdr) +
		     sizeof(struct amt_header_mcast_data), tmtu - hlen, false,
		     &state);
    ...
}

ip_frag_next() rounds a non-final fragment down to a multiple of 8,
which gives 1328 bytes:

net/ipv4/ip_output.c:ip_frag_next() {
    ...
	if (len > state->mtu)
		len = state->mtu;
	if (len < state->left)	{
		len &= ~7;
	}
    ...
}

That is 1328 bytes of IPv4 payload, and the first 8 bytes are the UDP
header that nc adds. So the first fragment carries 1320 bytes of the
pattern, and the second fragment starts at pattern offset 1320, not 1328.

The check still works, since 1320 is not a multiple of 13 either. Could
the comment say 1320, so that later changes to len or the MTU are
not based on the wrong offset?

> +	want=$(mktemp)
> +	yes 0123456789abc | tr -d '\n' | head -c "$len" > "$want"

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
