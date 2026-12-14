Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277133;
	b=WmenqiwZ0OzcRCi2t76wwEpbkbDH49nlTHUCpTo2GExUfjzUuzq52ilMuaCkGn6wah1a
	 mIQET7PuYA4Pv4CqM4YP7086UcINrRG4LRyaYu1pugZakl7xGvDCJzIaPdUS6HvMoBCRZ
	 m/LhAnr+smwNiVtoTi9HsNKIaJrQO9mCjRDR1BA0WDOc/47ZQEfb97PLpJgFFt3xKLQ2B
	 lzzb1csuAOSKoMC9JRTaqr3GtZyVLXHJI7AM4i/BwOqFtUJfnFikztKAanHbvBlrVe0pp
	 hAMqAO1NUKEenv+q1U0B2zKGc5YNnq0wSDLt6sTnZZX8BZvhr/UjkuneerKhJJ4FQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277133;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ll/J07bxR+ywet4drc/kHDIfBfD3lsC3q/a0R0tpyAs=;
	b=GqINaXr+YUaiO7BqQ5WqLBmWSEmFdFGw9vwX2QS/oWafGYjhGmtDRPRSfmW/7KmNCLRd
	 NOyZ3vQ/hhsJUqO8oZ5NkitwsC3sBU8hQGfmcg5E4qABQehOg6ils5DoF+EHnHgxHVDTi
	 VsD0UgLnEC7rvgc7I9W8UUCsA0msDyUUadB+wQUepZpW5Al2SdrU615mJHnfLWO68Hutm
	 /A0DsP3T0MgZDZrndCcWupklzFQvx08N4RszKoh+7t6NR9eYuCZwFRRBz/+5W3aO0cfmU
	 M2L5FTbv7FMFpQdCDEnCUfuajzvWcTkZiKQvogxOMZRVMdrgpoZBWB+15sL6T5fiHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyPsym75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81EC606A33B;
	Mon, 14 Dec 2026 19:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyPsym75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB2A81F0156D;
	Mon, 14 Dec 2026 19:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277133;
	bh=Ll/J07bxR+ywet4drc/kHDIfBfD3lsC3q/a0R0tpyAs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QyPsym75d0Bz5s42uWieqFqFubuwfBLX/vrD037Ssg6S1rxleKPk/5BMQxioXjPvm
	 JdJBhsDJI8dHz58wBu8bY4DgIgYB7u6rizmaBjoru5kpIUEN5d/6ipzBJ29VTcQf+b
	 WzBC32kVILlU4S9QnsWEgattqxmDc4rUJFLSd30g52rZ1dghT6+I6xoCScot18mtom
	 XOkMG/qWR0y+DiTa9+8nl9XHFokeo51qs2XOhYvUiWmZoaTIl99sfwvJu5o15n3q2e
	 5L2k/aRxarewwlsymM42Kcz7uBsNdorGauuO31XfacA7Py+C3OVEAkE4h3ZXRNXR5G
	 MYn2aHaWo7P9Q==
Subject: Re: [PATCH net v5 2/8] tls: device: keep tls_sw_fallback() from
 encrypting its own output
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Mon, 14 Dec 2026 19:38:52 +0000
Message-ID: <179727713228.3136.12331926405787023867@kernel.org>
In-Reply-To: <20261210184843.1791918-3-rjethwani@purestorage.com>
References: <20261210184843.1791918-3-rjethwani@purestorage.com>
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

- [Low] The commit message of "tls: device: keep tls_sw_fallback() from
  encrypting its own output" gives two different prerequisite lists.
- [Low] The patch adds an early return to tls_sw_fallback() with the
  comment "Pre-offload data and fallback ciphertext need no encryption".

--

tls: device: keep tls_sw_fallback() from encrypting its own output

With this patch, tls_sw_fallback() returns skbs that do not have
skb->decrypted set without touching them. complete_skb() now clears
nskb->decrypted on the fallback output. The goal is to stop the bond and
its slave from both running software fallback on the same skb after the
TLS device goes down.

> Backport "tcp: don't add TLS offload data to an unmarked skb" and
> commit 7a4b2f431908 ("net: don't fragment decrypted skbs") first. Both
> are needed to keep offload plaintext marked.

[ ... ]

> Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
> Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue

[Severity: Low]

Should the body also mention fc6d80eb5044? The body and the trailers give
different prerequisite lists. The body names the in-series tcp patch and
7a4b2f431908 and says "Both are needed". The Cc: stable trailers list
7a4b2f431908 and fc6d80eb5044.

Without fc6d80eb5044, tcp_retrans_try_collapse() or tcp_shift_skb_data()
can merge an skb queued after the TLS_TX switch into an earlier unmarked
skb in the rtx queue. The message of that commit says "The merged skb
keeps decrypted = 0 from the earlier skb".

Before this patch, fill_sg_in() failed on such an skb because sync_size
is negative against the start marker, and the skb was dropped. With the
new early return in tls_sw_fallback():

	if (!skb_is_decrypted(skb))
		return skb;

the merged skb would go out without encryption, and the TLS record
plaintext would be on the wire.

Mainline already has all three prerequisites, so this only affects
backports. Could a backporter who reads only the "Both are needed" list
in the body ship that plaintext leak?

> diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
> index b547027cc879f..80732be9a6ba9 100644
> --- a/net/tls/tls_device_fallback.c
> +++ b/net/tls/tls_device_fallback.c

[ ... ]

> @@ -371,6 +373,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
>  	s32 sync_size = 0;
>  	u64 rcd_sn;
>  
> +	/* Pre-offload data and fallback ciphertext need no encryption. */
> +	if (!skb_is_decrypted(skb))
> +		return skb;
> +

[Severity: Low]

This isn't a bug, but is the older bypass branch later in
tls_sw_fallback() still needed?

net/tls/tls_device_fallback.c:tls_sw_fallback() {
    ...
	if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs)) {
		/* bypass packets before kernel TLS socket option was set */
		if (sync_size < 0 && payload_len <= -sync_size)
			nskb = skb_get(skb);
		goto put_sg;
	}
    ...
}

After the new early return, only skbs with decrypted=1 can get there. On
a TLS socket, only tcp_sendmsg_locked() sets decrypted=1, for
MSG_SENDPAGE_DECRYPTED. By then tls_set_device_offload() has already
placed the start marker at write_seq.

tcp_skb_can_collapse() and the check in tcp_sendmsg_locked() refuse to
mix marked and unmarked data. PSP and the TLS ULP rule each other out via
sk_has_decrypt_user(). So a marked skb never seems to lie entirely before
the start marker.

Both comments now say they handle pre-offload data. If the old branch
were ever reached, it would return an skb that still has decrypted set to
1. That contradicts the rule this patch adds in complete_skb(), which
clears nskb->decrypted on fallback output.

Could that branch be removed, or its comment updated?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210184843.1791918-1-rjethwani%40purestorage.com
