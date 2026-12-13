Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133346;
	b=5csZ2HUuMvW1EAh3smbn9LLQLv4539R1Y6D74c4H0lrC9V6PZcLyU+1WEKOQ2UNrSaSt
	 ZyYBQZlV75Ye8uKsWOSvVqJuGODjQZ/AjnO/oe1hN/+Lj7A4ZsBKQFYV/UK7dno/zKxJo
	 r+60M6/9uzayztGbe1QdbG0DA3sfoAHxB6BFrHf5/1Sdlyx8dzEYB/MLyWeVA6LLrziLO
	 jKGILiJBx4+wGGqWZwmOOuzR2mxStJCz1WcEA8x9Oqgkw0bmP1cfkKpyTzyTO0s9paUd6
	 PwFAsJi1eu5O8su4k5rvYt5l/pxEfUfCqgEz3Z1weJ8DYtdkln0TM7uZO1QYtJ25dug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133346;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xOX+zTZBb/guJ7YEAzSNUKG4/ev/Bq8YcHmzcwCLiz4=;
	b=kHJPh5M+qKUO1xtGSy3qP0MsdLUS2tvoI9gljzLD2rUfOSNgvpkJMCj6GuTCDb5Ac2re
	 aPg/XA7Mh27Jc4+HDs40xIXbI6zv4gDIFmh9RW/xehUmlOUJvxX6v4KHOcoGk5+cEz8yU
	 HckoJlfFvY61dlPlrR/yU30DGXrPaeliqWH2JBkIPST14qVDjFS6Ys9DeDXnBWmeaQ/lb
	 wPliyQMXKtaqG4FfzLKu+TH7DDzBQojkR8GE80CWkZf9EthYf1pGjlgOxnNcDrl8r5H4e
	 PIClhssRL6MYJxaBks6vreD3IBpUtV52MdXw4t+BX3nNpEbN9CSMqmdRsd2VjQvLndg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxQUuZhz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4746606A329;
	Sun, 13 Dec 2026 03:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxQUuZhz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BDA1F00936;
	Sun, 13 Dec 2026 03:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133346;
	bh=xOX+zTZBb/guJ7YEAzSNUKG4/ev/Bq8YcHmzcwCLiz4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bxQUuZhzhLscM1Ffg+pjdpD1ODVeO1DvvMVgzAt21RB2JVKHzU6clhTKkpJKwYoXi
	 LMkrQPJFLBnp+JvrnBg86FykdpurB4QWgDWcxeT7jiPO/5CsWrLQmxS1E0IpcihBUP
	 WsIo8zcLUL6gURc2lTebrR6YeuVi6n/JckKZB/Z+nKlT2WntSV7BRV/JKUac4suu8d
	 tzdFRItaWbKm41MpPjjSZ+JWK7jjPVtOapKO2ThlES2qfuQn36APAbn24Ki1CEo1Zt
	 b+p7oSElP94DlRjQ5iRnkORQl0YV9GcvOYkMdXZd7qlRyPCwcJRBPQryria/elkDyF
	 mT7XyM7oSsKiQ==
Subject: Re: [PATCH net v4 2/7] tls: device: don't let the NIC encrypt
 fallback output again
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Sun, 13 Dec 2026 03:42:24 +0000
Message-ID: <179713334492.3136.2593646258495821618@kernel.org>
In-Reply-To: <20261209030310.1207320-3-rjethwani@purestorage.com>
References: <20261209030310.1207320-3-rjethwani@purestorage.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds `skb_is_decrypted()` to
  `tls_is_skb_tx_device_offloaded()` (include/net/tls.h:361-370).

--

tls: device: don't let the NIC encrypt fallback output again

This patch adds a skb_is_decrypted() check to
tls_is_skb_tx_device_offloaded(). The NIC then no longer encrypts
software fallback output, or data queued before TLS_TX was enabled, a
second time. The patch also updates the helper's description in
tls_set_device_offload() and in tls-offload.rst to match.

> diff --git a/include/net/tls.h b/include/net/tls.h
> index 0b001b8ab1c3b..9998b55820919 100644
> --- a/include/net/tls.h
> +++ b/include/net/tls.h
> @@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
>  
>  	return sk && sk_fullsock(sk) &&
>  	       (smp_load_acquire(&sk->sk_validate_xmit_skb) ==
> -	       &tls_validate_xmit_skb);
> +	       &tls_validate_xmit_skb) &&
> +	       skb_is_decrypted(skb);

[Severity: Medium]
This fixes the double encryption. However, cxgb4 and bonding also use this
helper to pick a queue or a slave. Can this split one kTLS offloaded TCP
flow across two TX paths that are scheduled independently? If so, a pure
ACK or FIN could overtake earlier data.

For cxgb4 with TC-MQPRIO channel offload, cxgb_select_queue() does:

drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c:cxgb_select_queue() {
    ...
		txq = netdev_pick_tx(dev, skb, sb_dev);
		if (xfrm_offload(skb) || is_ptp_enabled(skb, dev) ||
		    skb->encapsulation ||
		    tls_is_skb_tx_device_offloaded(skb) ||
		    (proto != IPPROTO_TCP && proto != IPPROTO_UDP))
			txq = txq % pi->nqsets;
    ...
}

cxgb4_mqprio_enable_offload() places the mqprio queue ranges above
nqsets:

	qoffset = mqprio->qopt.offset[i] + pi->nqsets;

t4_start_xmit() then sends those indices through the rate-limited
ETHOFLD path:

	if (unlikely(qid >= pi->nqsets))
		return cxgb4_ethofld_xmit(skb, dev);

Before this patch, every skb of an offloaded socket was moved to the NIC
ring. Now only skbs with decrypted set are moved. These skbs would stay on
the ETHOFLD queue instead:

  - pure ACKs from __tcp_send_ack()
  - FIN-only skbs from tcp_send_fin() via tcp_init_nondata_skb()
  - pre-offload data, where tcp_sendmsg_locked() sets
    decrypted = !!(flags & MSG_SENDPAGE_DECRYPTED), which is 0

Those skbs would get the mqprio class shaping, while the data of the same
flow would not.

For bonding, __bond_start_xmit() still pins decrypted skbs to the TLS
lower device:

	if (tls_is_skb_tx_device_offloaded(skb))
		return bond_tls_device_xmit(bond, skb, dev);

That slave was chosen once, at offload time, in
__bond_sk_get_lower_dev():

	hash = bond_sk_hash_l34(sk);
	slave = slaves->arr[hash % count];

The flow's other skbs now go through bond_3ad_xor_xmit() and its per-skb
hash. The usable slave array can change after offload, for example when a
slave is added or removed or a link goes up or down. Could those skbs then
leave on a different slave than the data?

The "Out of order" section of Documentation/networking/tls-offload.rst
says:

  Introducing extra processing in NICs should not cause packets to be
  transmitted or received out of order, for example pure ACK packets
  should not be reordered with respect to data segments.

The commit message says these skbs are "steered like other TCP traffic
rather than pinned to the device crypto path". It doesn't mention the
reordering within one flow, or the new shaping of ACKs on cxgb4.

The later patches in the series don't touch the helper, cxgb4 or bonding,
so this seems to remain at the end of the series.

Would it make sense to keep the socket-only test for queue and slave
selection? The decrypted-aware test could then be used only where the
driver decides whether to apply crypto.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030310.1207320-1-rjethwani%40purestorage.com
