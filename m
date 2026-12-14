Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277135;
	b=uHpwpqjAOSBTdNEoWIBOP7b0tbTZQDM6G348MLFTTIroDV2s99inpjXTYuqZNO5NKxg+
	 LIfnhLg60hRvlcDZ/cESRgVQwDa1NFdMOsIuRsiGXkK787luUVQiqjQ7m0PVGQA6CQzPP
	 BIWbLedzXyZp8CdpstVLv9gtPdKwvpTgcH/cEEINl16KCIRXNoVCC/ybTH2F+JAIxTQWZ
	 9dwRhaHnaingsIQ53wST+iWpC/LXG9fkX8i9QMlh3A62LRMweyEZeaB3ETkG2F1LcunNL
	 Zj+oScawWqeVUo2be/dNhSw62eX/c7u60iQIT2mo6+0k3kE3dTy1TVxzxmCXd6sz4VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277135;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wpOC5Uf5AztEMLCav/GW8qvEudLcbctku6QaZX9UdbY=;
	b=DMhNE+Kq6vLPNHSUrPEt4PiDhuiDpK7wRH8D4S5AflrBJGfdVb6G01nijc9MxVtcbx63
	 LPNI7f8RgitY1sDejRAqSK/JJm2X2wgWWKd2+d2GXtCMRrWZ+qgobhutKeEpZGxgLrKy7
	 +af1EaMjPrUOqVoaMTPpLf4p4PKc2o7eo/RE85CmSPaglaRTiQHTyY68qpA2IhpBPQjnt
	 2WNxjveFOp162ATzZ9h0ZKSYwJTb2YYAvDAI70UAx/SZaukgtxX1Y4Tk10tBgbf/Ien5j
	 YnXdmfDwK/MkGVuHZGmz1+ttcOHWc47nqAyoEZB2awSGH7uvd8d4VETeg0tUDgMoAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfOztdbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78499606A69A;
	Mon, 14 Dec 2026 19:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfOztdbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8081F0156F;
	Mon, 14 Dec 2026 19:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277135;
	bh=wpOC5Uf5AztEMLCav/GW8qvEudLcbctku6QaZX9UdbY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TfOztdbuNjMu5IKaj6olRaJDfs7csD+FwLC5APl7Trp/rG2CsMCa95ORkzbguSY5c
	 r1wzjxzpWpV2OG5obWebVsSBtQDKQV+HMsSqbXWut4OWYOxs4lf3t43yZwF65vaYpW
	 HsWr8/eYlUE5glOHzQ+8hTcDU/Go5UEJE5ET9AYSkl/zKrmKE20EE4v85TKyAKGN1H
	 HC4wK2Fo20hByom5Fjlb8+o8XOjFqcmLPIbkz+mDv4fVvlflh8+XRcVdy0wojYJmzQ
	 7lrUECUoG7iCs/omWVbX4vuUczLKa14/ae7xYUGMYERE8cK2ySvsjo/WzP6y7NQ3y6
	 AOHp7X+s8G9aw==
Subject: Re: [PATCH net v5 3/8] tls: device: don't let the NIC encrypt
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
Date: Mon, 14 Dec 2026 19:38:53 +0000
Message-ID: <179727713389.3136.7102682377466809800@kernel.org>
In-Reply-To: <20261210184843.1791918-4-rjethwani@purestorage.com>
References: <20261210184843.1791918-4-rjethwani@purestorage.com>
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

- [Low] Since this patch, tls_is_skb_tx_device_offloaded() in
  include/net/tls.h returns true only when skb_is_decrypted(skb) is set.
- [Low] Bonding and cxgb4 used to steer all packets of an offloaded
  socket the same way.

--

tls: device: don't let the NIC encrypt fallback output again

This commit adds a skb_is_decrypted() check to
tls_is_skb_tx_device_offloaded(). With it, drivers no longer apply TLS
offload to software fallback output or to pre-offload data on an
offloaded socket. The tls-offload documentation and the comment in
tls_set_device_offload() are updated to match.

> diff --git a/Documentation/networking/tls-offload.rst b/Documentation/networking/tls-offload.rst
> index cf0e599c06a12..1c4becb6d3ea3 100644
> --- a/Documentation/networking/tls-offload.rst
> +++ b/Documentation/networking/tls-offload.rst
> @@ -138,6 +138,10 @@ through the driver and which belong to the offloaded socket will be after
>  the expected sequence number and will have kernel record information.
>  In particular, already encrypted data may have been queued to the socket
>  before installing the connection state in the kernel.
> +Such segments do not have ``skb->decrypted`` set, and
> +``tls_is_skb_tx_device_offloaded()`` returns false for them, as it does for
> +the output of the software fallback. Drivers must not apply TLS offload to
> +them.

[Severity: Low]

tls_is_skb_tx_device_offloaded() now requires skb_is_decrypted(). Can the
driver branches that were written for these non-decrypted segments still
be reached?

In mlx5, mlx5e_accel_tx_begin() calls mlx5e_ktls_handle_tx_skb() only when
the helper returns true. The SKIP_NO_DATA case there does:

drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c:mlx5e_ktls_handle_tx_skb() {
    ...
		case MLX5E_KTLS_SYNC_SKIP_NO_DATA:
			stats->tls_skip_no_sync_data++;
			if (likely(!skb->decrypted))
				goto out;
			WARN_ON_ONCE(1);
			goto err_out;
    ...
}

The likely() path now looks dead. Any skb that still hits SKIP_NO_DATA
would take the WARN_ON_ONCE() and be dropped.

chcr_ktls_xmit() is reached through the same helper from the cxgb4 sge.c
path. Its start marker branch was written to send pre-offload bytes as
plaintext:

drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c:chcr_ktls_xmit() {
    ...
		if (unlikely(tls_record_is_start_marker(record))) {
			atomic64_inc(&port_stats->ktls_tx_skip_no_sync_data);
    ...
}

A decrypted skb should always start at or after the offload start
sequence, so this branch also appears to be dead now.

The statistics section of tls-offload.rst still describes the counter
like this:

 * ``tx_tls_skip_no_sync_data`` - number of TX packets which were part of
   a TLS stream and arrived out-of-order, but skipped the HW offload routine
   and went to the regular transmit flow as they were retransmissions of the
   connection handshake.

The mlx5 counters.rst description of tx[i]_tls_skip_no_sync_data is
similar. These packets no longer reach the driver. Won't the counter then
stay at 0 for exactly the case it documents?

Should the statistics documentation and these mlx5 and chcr branches be
updated to match the new contract described in this hunk?

[ ... ]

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

[Severity: Low]

Bonding and cxgb4 use this helper to pick a slave or a queue. Now that the
check is per skb instead of per socket, can one TCP connection be split
across two links or two queue classes?

In __bond_start_xmit():

	if (tls_is_skb_tx_device_offloaded(skb))
		return bond_tls_device_xmit(bond, skb, dev);

Only decrypted skbs now go to the tls_netdev that __bond_sk_get_lower_dev()
chose at offload time. That choice is bond_sk_hash_l34(sk) % count over the
usable_slaves array as it was then.

Other segments from the same socket fall through to bond_3ad_xor_xmit().
That includes pure ACKs, FIN-only segments, pre-offload retransmits and
fallback output. bond_3ad_xor_xmit() rehashes with bond_xmit_hash(skb) over
the current usable_slaves array.

In steady state both hashes pick the same slave. The array can change
after offload while tls_netdev is still enslaved, for example when another
slave gains or loses carrier, or a new slave is added. Could TLS record
data then keep leaving on tls_netdev while the ACKs and FIN leave on a
different link?

With TC-MQPRIO configured, cxgb_select_queue() does:

		if (xfrm_offload(skb) || is_ptp_enabled(skb, dev) ||
		    skb->encapsulation ||
		    tls_is_skb_tx_device_offloaded(skb) ||
		    (proto != IPPROTO_TCP && proto != IPPROTO_UDP))
			txq = txq % pi->nqsets;

Only decrypted skbs are now forced into the regular queues. Suppose
netdev_pick_tx() returned a queue >= nqsets. The non-decrypted segments of
the flow would then go t4_start_xmit()->cxgb4_ethofld_xmit() into the
rate-limited ETHOFLD queues, while the TLS data uses the normal queues.

Documentation/networking/tls-offload.rst says "pure ACK packets should not
be reordered with respect to data segments". The commit message says these
packets "take the normal TX path", but it doesn't mention that the flow
can be split.

Would it make sense to keep a socket-level check for the bond and cxgb4
selection paths? The lower driver xmit checks, such as
mlx5e_accel_tx_begin() and the ktls tx_handler check in cxgb4 sge.c, would
still require skb->decrypted. The double encryption fix would therefore
stay in place.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210184843.1791918-1-rjethwani%40purestorage.com
