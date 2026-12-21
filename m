Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830131;
	b=MmJs23gGvFuxV32UuSVitYiZaw7TOfk5QudDcMM9+so4N4kU2qZRZFoSjpNAvUSy497+
	 2c9d1MWI0Tn60Kw4OCNVggjmxNiQg+SQDWxulN5rKN5O6hqcmlsG67+i2WMBh4zDxS3yw
	 q6D9cpf/pXHiHPigcF/CFkxyxgVzydzKjDPN9DQIlG+8hgTxcDYUkpbeyi/KiaWy4h2TT
	 MxJV94bE4LIwCCu8+i/5G/nGlljJdHqMBiUX7XoRMTdoUMgFG/QRWlgABM1hJihqN/vUw
	 ZOw1m7dkgyfBFz/GYOyjSNfSxdLVp0ux0rVVDK+P0kwF4Vch0uKO+Rdmm3Y+VUxffEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830131;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GGDFWEUosgCE2PoaX5vtuUdWrSRpXYqD/PdyyJERnfc=;
	b=DOFMfzJGdr8Ez/FWZUsuRqGbPHxwlTxOcx8gEeQ0sQ6QbZ/Jy5EhiBCYa702w6roEc5+
	 g3BcxMQ/pFsQZhBH68XNZhLkAwNQyTx9hWa35iFsMYqD2K69aKIIWemBXHFq6krzqXHXT
	 b1WpqxvOwDpjrtKabcZmT1nB6BjbrUytkdexfvhZDPNvrp2imnndDCQUnJrL6FqgYF4a/
	 N4f3GbFjRiD1GKjvL1/iP8xeii9J4mG3AcLetqYIVrnTXgLFNqK1AfFEfRFiAotBd/3F+
	 jL5Mkk5HDr1Lb/R/XHGi3twXNiBCnTRmZIoON8jJ/cuxjwr3/KwmzdoPeVj/XDMhMyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiOjqJKN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86931606A337;
	Mon, 21 Dec 2026 05:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiOjqJKN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8E61F000D9;
	Mon, 21 Dec 2026 05:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830131;
	bh=GGDFWEUosgCE2PoaX5vtuUdWrSRpXYqD/PdyyJERnfc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JiOjqJKNIHHCKNJWgfToJ9zp6loW8/8wS2V21qcEhhQ7DwmJHqFDyrsN66eDXvgmZ
	 UJv+hhn5cmiiAV8YCMVpFJKpXuITaq0hIyhTD1zJWgIoK6zTzeZoc4sMq8kU8uprzo
	 4h5x3hesy524o0nN5yQg3R64ROTjyu/eaTFaaGpr2wGoTlJTf3Wcsz9HMd6Tv9/mhO
	 TcOOPkP8bTCqjMOYh3vtyxn6FHMww9m9p8liYTehQEvqoeFhKP2Hj2fDXzbOiDn1x2
	 nI6n3bfQx5b71sSASBSHdz8GZfetXHDbSzsQd2u/sHARIVvLgkTWV3XetQFBJjE+O6
	 MbNArAV2APIvQ==
Subject: Re: [PATCH net v9] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, matttbe@kernel.org
Date: Mon, 21 Dec 2026 05:15:29 +0000
Message-ID: <179783012988.3147.8266209281648507340@kernel.org>
In-Reply-To: <20261217-tls-peek-rmem-v9-1-26f5a9307f28@certik.com>
References: <20261217-tls-peek-rmem-v9-1-26f5a9307f28@certik.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A blocking recv(MSG_PEEK|MSG_WAITALL) on a kTLS socket can now
  return fewer bytes than requested with no signal, error, EOF, record-…
- [Medium] The new window-stall exit in tls_rx_rec_wait()
  (net/tls/tls_sw.c:1173-1179) returns -EAGAIN even on a blocking socket…
- [Low] The patch adds `struct wait_queue_entry *rx_window_wait` to
  struct tls_context at include/net/tls.h:245.
- [Low] After this patch, decrypted rx_list plaintext is counted in
  sk->sk_rmem_alloc via skb_set_owner_r() in tls_rx_list_charge()…

--

tls: charge decrypted records held on rx_list to the socket

This patch charges decrypted records retained on rx_list (for example by
MSG_PEEK) to the socket's receive memory, and bounds those charges by
sk_rcvbuf with one forced record allowed. Before sleeping, it also makes a
blocking recvmsg check the TCP receive window, adds a TCP ULP callback that
fires when TCP advertises a zero window, and charges records requeued by
splice and read_sock.

> diff --git a/include/net/tls.h b/include/net/tls.h
> index 0b001b8ab1c3b..38c0a7a8ac455 100644
> --- a/include/net/tls.h
> +++ b/include/net/tls.h

[ ... ]

> @@ -240,6 +242,7 @@ struct tls_context {
>  
>  	void *priv_ctx_tx;
>  	void *priv_ctx_rx;
> +	struct wait_queue_entry *rx_window_wait;
>  
>  	struct net_device __rcu *netdev;
>  

[Severity: Low]
This isn't a bug, but the new field lands in the part of struct
tls_context marked as read-only:

	/* read-only cache line */
	struct tls_prot_info prot_info;
	...
	/* rw cache line */
	struct cipher_context tx;

rx_window_wait is written with WRITE_ONCE() twice on every armed wait in
tls_rx_rec_wait(). Should it go in the rw section instead, next to the
other fields that get written?

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..78bb9feb6b008 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1165,14 +1170,33 @@ tls_rx_rec_wait(struct sock *sk, bool nonblock, bool released, bool has_copied)
>  		if (!timeo)
>  			return -EAGAIN;
>  
> +		if (window_stalled && has_copied && ctx->rx_list_rmem &&
> +		    (!tcp_receive_window(tcp_sk(sk)) ||
> +		     tcp_sk(sk)->rcv_wnd <
> +		     (1U << tcp_sk(sk)->rx_opt.rcv_wscale))) {
> +			*window_stalled = true;
> +			return -EAGAIN;
> +		}

[Severity: Medium]
Can a blocking recv(MSG_PEEK | MSG_WAITALL) now return short well before
rx_list reaches sk_rcvbuf?

This check only needs rx_list_rmem to be non-zero, so one charged record
is enough, plus an exhausted offered window. It never compares
rx_list_rmem with sk_rcvbuf.

During a peek, the retained data reduces free space, so
__tcp_select_window(sk) drops below tp->rcv_wnd. In that case
__tcp_ack_snd_check() delays the ACK instead of sending it right away:

net/ipv4/tcp_input.c:__tcp_ack_snd_check() {
    ...
	    (tp->rcv_nxt - tp->copied_seq < sk->sk_rcvlowat ||
	     __tcp_select_window(sk) >= tp->rcv_wnd)) ||
    ...
}

While the ACK is delayed, the peer can use up the rest of the offered
window, and tcp_receive_window() reads 0 even though most of the receive
buffer is still free. tls_sw_recvmsg() then goes to recv_end and returns
copied < len for a MSG_WAITALL request. No signal, EOF, error or timeout
is involved.

Once rx_list_forced is set and the list is non-empty, this new block in
tls_sw_recvmsg() also sends every ready record straight to recv_end:

	if (is_peek && ctx->rx_list_forced) {
		...
			if (ctx->rx_list_rmem >= rcvbuf ||
			    reserve > rcvbuf - ctx->rx_list_rmem ||
			    ...)
				goto recv_end;
	}

After that, every blocking WAITALL peek returns the same prefix without
sleeping. Would an application that loops until a full message is
peekable then busy-spin on the CPU, where plain TCP would sleep?

The commit message says "A fixed-buffer peek can return the same short
prefix at this bound". The window check above, though, does not seem to
be tied to that bound.

[ ... ]

> +static bool tls_rx_list_charge(struct sock *sk, struct tls_sw_context_rx *ctx,
> +			       struct sk_buff *skb, bool retain)
> +{
> +	unsigned int rmem, rcvbuf, size;
> +	bool failed, overflow;
> +
> +	if (skb->sk)
> +		return false;
> +
> +	rmem = atomic_read(&sk->sk_rmem_alloc);
> +	rcvbuf = READ_ONCE(sk->sk_rcvbuf);
> +	size = skb->truesize;
> +	overflow = size > INT_MAX || rmem > INT_MAX - size;
> +	failed = overflow || ctx->rx_list_rmem >= rcvbuf ||
> +		 size > rcvbuf - ctx->rx_list_rmem ||
> +		 !sk_rmem_schedule(sk, skb, size);
> +	if (failed) {
> +		if (!retain)
> +			return true;
> +		if (ctx->rx_list_forced || overflow) {
> +			ctx->rx_list_forced = 1;
> +			return true;
> +		}
> +		ctx->rx_list_forced = 1;
> +		sk_forced_mem_schedule(sk, size);
> +	}
> +	skb_set_owner_r(skb, sk);

[Severity: Low]
With rx_list plaintext now counted in sk_rmem_alloc, does
tcp_rmem_pressure() report TLS's own retained data as TCP queue pressure?

include/net/tcp.h:tcp_rmem_pressure() {
    ...
	threshold = rcvbuf - (rcvbuf >> 3);

	return atomic_read(&sk->sk_rmem_alloc) > threshold;
}

tls_strp_read_copy() relies on that check:

	if (likely(qshort && !tcp_epollin_ready(strp->sk, INT_MAX)))
		return 0;

A blocking peek or a large async read can now charge rx_list above 7/8
of sk_rcvbuf. Once that happens, every partly arrived record seems to
push the strparser into copy mode. Copy mode moves the ciphertext out of
the charged TCP queue into strp->anchor pages from alloc_page(), and
those pages have no socket owner.

The result would be about one record of ciphertext per socket moving from
charged to uncharged memory, plus an extra copy for each such record. Is
that intended?

[ ... ]

> @@ -1891,19 +2011,54 @@ int tls_sw_recvmsg(struct sock *sk,
>  
>  	zc_capable = !is_kvec && !is_peek && ctx->zc_capable;
>  	decrypted = 0;
> +recv_again:
>  	while (len && (decrypted + copied < target || tls_strp_msg_ready(ctx))) {
>  		struct tls_decrypt_arg darg;
> +		bool window_stalled = false;
>  		int to_decrypt, chunk;
>  
>  		err = tls_rx_rec_wait(sk, flags & MSG_DONTWAIT,
> -				      released, !!(decrypted + copied));
> -		if (err <= 0)
> +				      released, !!(decrypted + copied),
> +				      &window_stalled);
> +		if (err <= 0) {
> +			async_retry = window_stalled && async && !is_peek;
>  			goto recv_end;
> +		}

[Severity: Medium]
Can a blocking recvmsg() with no SO_RCVTIMEO now return -EAGAIN instead
of an async decryption error?

The window-stall exit in tls_rx_rec_wait() returns -EAGAIN even though
timeo is non-zero. That jumps to recv_end with err = -EAGAIN while async
decryptions may still be pending.

Suppose one of them fails, for example on a record with a bad MAC. The
existing recv_end code does not replace -EAGAIN with that error:

recv_end:
	if (async) {
		...
		ret = tls_decrypt_async_wait(ctx);

		if (ret) {
			if (err >= 0 || err == -EINPROGRESS)
				err = ret;
			goto end;
		}

The goto end also skips copied += decrypted. So when nothing was copied
from rx_list on entry, the caller gets -EAGAIN rather than -EBADMSG (or
whatever the crypto error is). The real error only shows up on the next
call, through ctx->async_wait.err.

Before this patch, a blocking socket with no timeout could not reach
recv_end with -EAGAIN. Should -EAGAIN be overridden by ret here, or
should copied be preserved?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-tls-peek-rmem-v9-1-26f5a9307f28%40certik.com
