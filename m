Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133345;
	b=BphQifSEsZPyOhVgH5ZPyWF9DghsVK5iaL5aAOsMnczFtqxtKveRymYS4OTAtm5PEXyx
	 lstkSVOctP3qpfIW/fN7bJQ6yOXc/7a725W3JWiUwA8Ya61Vbw9yIdpEyqQvnKqN3svxR
	 3UP0SBv7/Dtd+mzZ5bLtAX0I5MwwVI8Awqtc7uB4yHvyNJkK+gQNB+sboxXKRoUXsIcLK
	 K0kgLy4b8B2eVUkKVyIwhmomyJMLuAgBbC1XSJwvqxCjs4xpu+9/KYXzrktKDevM5qS45
	 7yFxMQ4kQbiYRS2PzKeGaLXsBKhhIRd+ufokcd+qJVG61i+R9eO8psT5pKDVy5E1REA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133345;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2RGtKlX9nP5T/OTGUhjJOrtUyx1hn4dVRlI0CUeJ7Fk=;
	b=OTenrcZhZ/nCRk4gWs+ZH+LmNdMdztIuh16ioUWOpForOcsusmFnfJL+l84e8NedXT/w
	 PnAPTbVIUS2a2xThTh9NX54LD8e9pKxbsZmpxJm6a9wjxfooLBFFtNUr2si+26q130tO/
	 uCjhbEjd3AHUAYTP6aPN/D7UhaOAIhcnuTgfjgtgZDoPcKYob/4OQQBSnxnnGwhwDcJ4q
	 0hOuwphNF0WbQWkciqg2E5t0sPmFRb9QAqYU9K7M7XvrKEKOL1klGj6C3Bk9nFraviSIa
	 5OWlvYVRDWLWadzrQnj4ecxRD3mR74qoG975+4fWiC8ZQRJXT5nY49I983oOLvr8yyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiWsntPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEAA606A31D;
	Sun, 13 Dec 2026 03:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiWsntPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC061F01562;
	Sun, 13 Dec 2026 03:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133344;
	bh=2RGtKlX9nP5T/OTGUhjJOrtUyx1hn4dVRlI0CUeJ7Fk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fiWsntPBO1qZuvMKOI15GjgiyCQutOelAignUCHPB+Y+z6j9rURM6AJ42LDlpfaem
	 Y/gPraqfpMZDs6596ggXzLhdvRyVjpCL3HmE23E5ZKx1+0gwUtQgS7vMI2S2DVl4G4
	 YKKs2TgU21hndhR4FH5CcdwuuyR8c4L/mNA4NEmZHo6ZjbOZ514glKxZjFMUwXYOTj
	 XbkXzkG8sbvx191EVnynJqisyBf5HJgiYRTxmWoc9RpdSY6vkjGohHXxNVtTtq21WE
	 c5AMC/cG/vrGG0eef+Stj923a6ixm5Jobjg8X4W5IbfvvXY7I2YBXxBtlxTrQ8LPWv
	 x8o15sCUvEamw==
Subject: Re: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from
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
Date: Sun, 13 Dec 2026 03:42:22 +0000
Message-ID: <179713334298.3136.18171487453288627151@kernel.org>
In-Reply-To: <20261209030310.1207320-2-rjethwani@purestorage.com>
References: <20261209030310.1207320-2-rjethwani@purestorage.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] tls: unmarked skb appended with TLS plaintext bypassed in
  tls_sw_fallback()
- [Low] The commit message understates what the bug is and where it comes
  from.

--

tls: device: keep tls_sw_fallback() from encrypting its own output

The patch makes tls_sw_fallback() return skbs that are not marked
decrypted without changing them. It also clears nskb->decrypted in
complete_skb(), so a second fallback pass doesn't encrypt the ciphertext
again with the same keystream.

> After the TLS device goes down, tls_validate_xmit_skb_sw() runs
> tls_sw_fallback() at both the bond and its slave. The second pass
> encrypts ciphertext with the same keystream and can expose plaintext.

[ ... ]

> Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")

[Severity: Low]
Is this description narrower than the bug the code change fixes?

sk_validate_xmit_skb() in net/core/dev.c calls the socket's validate
hook for each device the skb passes through. After device-down,
tls_validate_xmit_skb_sw() calls the fallback with no device check:

net/tls/tls_device_fallback.c:tls_validate_xmit_skb_sw() {
	return tls_sw_fallback(sk, skb);
}

So any stacked device, such as a VLAN or macvlan, would get two passes,
not only a bond and its slave.

With offload still up, tls_validate_xmit_skb() exempts only ctx->netdev
and bond masters:

net/tls/tls_device_fallback.c:tls_validate_xmit_skb() {
	if (dev == rcu_dereference_bh(tls_get_ctx(sk)->netdev) ||
	    netif_is_bond_master(dev))
		return skb;

	return tls_sw_fallback(sk, skb);
}

A VLAN or macvlan on top of a physical device other than ctx->netdev
would then get one fallback pass at the upper device and a second at the
lower device. Before this patch, skb_copy_header() in complete_skb()
copied decrypted=1 into nskb. The second pass's fill_sg_in() would find
the record again and encrypt the ciphertext a second time.

That device-up path appears to come from the original fallback design,
not from c55dcdd435aa.

The code change handles all of these cases, because the first pass now
clears decrypted. Could the commit message and Fixes tag be updated to
cover the non-bond stacked device cases and the device-up trigger? That
would help stable backporters and anyone judging exposure on setups
without bonds.

[ ... ]

> diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
> --- a/net/tls/tls_device_fallback.c
> +++ b/net/tls/tls_device_fallback.c
> @@ -371,6 +374,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
>  	s32 sync_size = 0;
>  	u64 rcd_sn;
>  
> +	/* Pre-offload data or tls_sw_fallback() output */
> +	if (!skb_is_decrypted(skb))
> +		return skb;
> +
>  	/* worst case is:
>  	 * MAX_SKB_FRAGS in tls_record_info
>  	 * MAX_SKB_FRAGS + 1 in SKB head and frags.

[Severity: High]
Can this early return send TLS record plaintext out in the clear?

The check treats decrypted == 0 as proof that the skb holds no offload
plaintext. That only holds if tcp_sendmsg_locked() never appends
MSG_SENDPAGE_DECRYPTED data to an unmarked tail skb. Its reuse test
does not compare the decrypted state:

net/ipv4/tcp.c:tcp_sendmsg_locked() {
		if (copy <= 0 || !tcp_skb_can_collapse_to(skb) ||
		    unlikely(skb_frags_readable(skb) != !binding)) {
	...
}

A sendmsg() that races setsockopt(SOL_TLS, TLS_TX) on the same socket
can create such an skb. inet_sendmsg() and inet6_sendmsg() read
sk->sk_prot with READ_ONCE() before taking the socket lock. The sender
can therefore resolve to tcp_sendmsg() and then block in lock_sock().
Meanwhile tls_set_device_offload() sets start_marker_record->end_seq to
tp->write_seq and calls tcp_write_collapse_fence() on the queue as it
is at that moment. It then installs tls_validate_xmit_skb, and the
socket's sendmsg is switched to tls_device_sendmsg().

Once the first sender gets the lock, tcp_sendmsg_locked() queues a new
skb at that write_seq with decrypted = 0 and eor = 0. With MSG_MORE,
TCP_CORK, autocork or cwnd limits it can stay at tcp_write_queue_tail().
The next tls_device_sendmsg() -> tls_push_data() -> tls_push_sg() then
splices record plaintext into the same skb, and decrypted stays 0.

Before this patch, fill_sg_in() looked up that skb's seq and got the
first data record with a negative sync_size. It returned -EINVAL, and
tls_sw_fallback() dropped the skb. Now the skb is returned unchanged,
so the record bytes go out on the wire unencrypted.

Would it be better to have tcp_sendmsg_locked() start a new skb when
skb_is_decrypted(skb) doesn't match MSG_SENDPAGE_DECRYPTED? Then the
decrypted bit could be trusted here. As far as I can tell, none of the
later patches in this series adds such a check.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030310.1207320-1-rjethwani%40purestorage.com
