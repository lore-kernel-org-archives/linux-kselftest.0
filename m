Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277132;
	b=l6uBPN/QV8E2Mk7xCRNGPIxK1c+JxGDcs1zg8Oe11u4TqmhfppSEIAMZ+AvqeL2M+DzF
	 Bqss9y2DcQBjzovXCqx/Gd2NSPZ2Tpta8X4Z2FB8rDbWDBE1o8lgKjEuvuo6f4ILSAQEp
	 byh6y4+IY5687SBfIlCi4JRuvG59r3cQQlZEBPYC0ZKTS2CjkBrKyQPJpIakRM29rnaIg
	 TK7o4HR8x3FytF6VIlieApKC+eRA3Nu16Ciuw3RpakBpRsG3+RccGob4nTlztkGbZDfmt
	 ZvAwl+p/kkTNjLLyJsw6+a9GmYQ8W9q7CFEZgEFDLD9HaXVAnJmCg2c4PFLKC7V4mdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277132;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SRIqG9jfS4ouZ2YMBfBG6+/SSfUQnIwS5SD261CQlyk=;
	b=xUquv4xY5yBaYJI0o3E/XsRSeQQP9ScKTiJrDDolbjUWX7rpx/kZHlWD1zAcO2vspsbx
	 4SwuyenXtVX+mN07WtY3jw71wVh1qZR+P9Az4DTe6bMAolB5ETadeGcxLNX6aQogGMqCm
	 jNnked4sN+NDMegiQ5M99MVXj2Oav+Z/bocT+HB/srSDhr+qb0LmkYnFbvulOXZSZgAvi
	 BZFEUdxvQwdFDcmKu4Ii0XR8zgHY8BunccMqZIni6JGaGXpMJpEN4Zmtdy/9GFS3yMw2o
	 NkLnIO5Nyy6GWDkLt8dfxvRZgo2lov2xy2J42KUgo5rovpoQ32hjuRRDtWXVBsOKqGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeJQYNgB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84942606A321;
	Mon, 14 Dec 2026 19:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeJQYNgB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18EB21F0156D;
	Mon, 14 Dec 2026 19:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277132;
	bh=SRIqG9jfS4ouZ2YMBfBG6+/SSfUQnIwS5SD261CQlyk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZeJQYNgBGHM203WHU7ajyKWkzz8uVxM1VVPARQ3I1tIGR1Fc1a4F9KWn9g+Yakk2Z
	 rSOesXYIpX7gVHnvK/iI1np6qxnDNFI4lvvnyQrTX4+79w9U89aUBGA6XoYGjtbS5g
	 RuIejX2gJThyjWdY7Lur6syMrJ33EDrao8jCnows5DMdej/VFB7I837LRGU8M7ANI7
	 56qVTpaFXi1cZhz/oiK+fa8iHACIbhtn4NF4vQNFoMgncaRkBI13sSyUf3jN11e+DO
	 a+pSjA9LzKkLRI2EGRzZEfPHhGK6JXTANjIUWeUIqSk7Wj2+XeaTmR/y2dHmQ2tVac
	 XuIGwD7pd/uRQ==
Subject:
 Re: [PATCH net v5 1/8] tcp: don't add TLS offload data to an unmarked skb
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Mon, 14 Dec 2026 19:38:50 +0000
Message-ID: <179727713064.3136.12115995762479520896@kernel.org>
In-Reply-To: <20261210184843.1791918-2-rjethwani@purestorage.com>
References: <20261210184843.1791918-2-rjethwani@purestorage.com>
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

- [Medium] The commit message names the case where the plaintext racer
  gets in "midway through a TLS push", but the new check in…

--

tcp: don't add TLS offload data to an unmarked skb

This commit makes tcp_sendmsg_locked() start a new skb when the
MSG_SENDPAGE_DECRYPTED flag and the tail skb's decrypted mark disagree.
TLS offload data and plaintext from a racing send() then never share an
skb. PSP sockets are exempt because PSP marks its skbs without the flag.

Closes: https://lore.kernel.org/netdev/1796814038.1.18709.0@kernel.org/#t

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..63b91b8403e4f 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
>  
>  		trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
>  
> +		/* TLS offload data needs an skb of its own. PSP marks its skbs
> +		 * without the flag.
> +		 */
>  		if (copy <= 0 || !tcp_skb_can_collapse_to(skb) ||
> -		    unlikely(skb_frags_readable(skb) != !binding)) {
> +		    unlikely(skb_is_decrypted(skb) !=
> +			     !!(flags & MSG_SENDPAGE_DECRYPTED) &&
> +			     !psp_sk_assoc(sk))) {

[Severity: Medium]

The commit message says TCP can append TLS records to the unmarked skb
"even midway through a TLS push". Does this check fully cover that case?

The racer's bytes now stay out of the TLS skb. But can the racer still
take TCP sequence space inside a TLS record that is still being pushed?

tls_push_record() fixes the record bounds before any byte of the record
is queued:

net/tls/tls_device.c:tls_push_record() {
    ...
	record->end_seq = tp->write_seq + record->len;
	list_add_tail_rcu(&record->list, &offload_ctx->records_list);
    ...
	return tls_push_sg(sk, ctx, offload_ctx->sg_tx_data, 0, flags);
}

tls_push_sg() then calls tcp_sendmsg_locked() once per fragment. Each
call can go to wait_for_space and release the socket lock in
sk_stream_wait_memory(). That can happen on a full sndbuf, a
tcp_wmem_schedule() failure or an skb allocation failure.

A thread that read tcp_prot in inet_sendmsg() before TLS_TX swapped
sk_prot can be sleeping in lock_sock() in tcp_sendmsg(). Nothing
re-checks the TLS state once it gets the lock:

CPU1 (TLS sender)
tls_push_record()
  record->end_seq = write_seq + len
  tls_push_sg()
    tcp_sendmsg_locked()
      sk_stream_wait_memory()   <- lock dropped mid-record

CPU2 (stale tcp_prot sender)
tcp_sendmsg()
  lock_sock(sk)
  tcp_sendmsg_locked()
    tail skb has decrypted=1, no MSG_SENDPAGE_DECRYPTED
    -> new_segment, queues P plaintext bytes at write_seq

When CPU1 resumes, it puts the rest of record1 into another new skb.
Those bytes now end at end_seq + P, but record1->end_seq is unchanged.
Record2's start is computed later from the advanced write_seq. The range
[end_seq, end_seq + P) therefore holds record1's tail but belongs to no
record.

Would the peer then get P plaintext bytes inside record1 and fail
authentication with EBADMSG?

For the orphaned range, tls_get_record() would return record2 with a
negative sync_size, or NULL. fill_sg_in() then returns -EINVAL:

net/tls/tls_device_fallback.c:fill_sg_in() {
    ...
	*sync_size = tcp_seq - tls_record_start_seq(record);
	if (*sync_size < 0) {
		...
		if (!is_start_marker)
			*sync_size = 0;
		return -EINVAL;
	}
    ...
}

Would the software fallback then drop that packet on every retransmit
and stall the connection? mlx5 would likewise return SYNC_FAIL and drop
it.

The later patches in the series seem to change only
tls_is_skb_tx_device_offloaded(), tls_sw_fallback() and complete_skb().
None of them touch record sequence accounting or stale-proto senders, so
this gap would still be there at the end of the series.

Splitting skbs alone does not look like it can close this. Could one of
these be done instead?

- Re-check the TLS/proto state after lock_sock() in the stale
  tcp_sendmsg() path.
- Block non-TLS writers once TLS_TX is installed.
- Fix the record bounds only after the push completes.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210184843.1791918-1-rjethwani%40purestorage.com
