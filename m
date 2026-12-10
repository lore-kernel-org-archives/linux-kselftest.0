Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895053;
	b=HlwNcDayc82Y+BnQUheNhWtmFvm2I99rg8/fdsgO018rjRQivEWdI40gngk0ep5SfsXz
	 pu3scKhePc8WsBHuH/4BD7GTciqhyOoa+78EPEsKfAve4rLyrnGHhQTxDsIIrF0YYAtdK
	 SYZMhpufhDeHvW1ZYM/q4jYAbN44FE/TTn5gonHB7WGA5Iq+G3VCt7rzDo2zyc6e/Tc+e
	 C3Iz735GsU8BhWtuJPJ7qXhZTKm+YSVAr11KOqpGets5M+lJHtQDfIYpeBLhi7FaCovuP
	 JvEOVqFdjd16k9a6E1yVWahwxqdGtcLFJ47nTwVDIbVuvxLDdnPUx0kzIGMSVVes9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895053;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uMj0iCQxcAX6k+ieWllmKV3sWpeW/enuOTwcIzZ4aMM=;
	b=Q7nTyP3kqdeEH1MbrytiXCrUL2On6LUTXOKZ7GjgbxkR7GFgCmcyHBJ2Oa3u6RDUaA03
	 nIlpl7SL1Zw21SmjR0ADASWByUCTx7hVxl+ptYDGmJWGk5bs0wKYfLRtGU5oYVnMOaEo7
	 NLNE8l811UXN/UQ2YET2GMtEHARwqWb/heazGYM7vNQ6DQAmjWhivEPjmMhgd+i8/SPvZ
	 4hHFz9VPUuF7zPq7jIBSkTdvIYgAAh5KLWHLegP3y6fGB7G+W1ez11Fga7pnclNGx5pBf
	 0xCbzy7gn9J5kA0NmRvvqPc+mFfpGSRUH9WjTm2uOCdhAFO/+PBnCnxi+5DXcfCbV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UG7v4xlu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCA9606A68A;
	Thu, 10 Dec 2026 09:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UG7v4xlu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430691F00936;
	Thu, 10 Dec 2026 09:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895053;
	bh=uMj0iCQxcAX6k+ieWllmKV3sWpeW/enuOTwcIzZ4aMM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UG7v4xlujFylbnyRFDKIuHCMAVqNjfz6jykikLE86S3o65ECbb7X8MDl71BHlW3Jp
	 7StcHZcOcH7I0Qi/vo5QmzYJVWrOQVHHANtMbe/0l2zdEKOi/ytJmPCQubEYn1U65T
	 9luC6HhjOWPgleuKeFbAkqqTQGm3B57gzHnIbcerhMe4foSISMM14qTTE+upWOtmv0
	 3PKrNuneYIzfZ7nUHjqleHfYPjNADCcqk2I86sCexAWKuFEnPfb2U+CQYZJFPauy5i
	 1MdgWq+0mjKqmWPEghox3KWN3HZ7QSSXZPTyCLtmSJkJZ2s36V59WhpRC4hcnKpB+M
	 4Xk8HMn3STH7Q==
Subject: Re: [PATCH net v3] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, security@kernel.org
Date: Thu, 10 Dec 2026 09:30:51 +0000
Message-ID: <179689505182.3148.9257328936324322672@kernel.org>
In-Reply-To: <20261207-ktls-peek-v3b-v3-1-f66fecf64a8d@certik.com>
References: <20261207-ktls-peek-v3b-v3-1-f66fecf64a8d@certik.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] tls: tls_rx_list_charge() omits sk_rcvbuf bound during MSG_PEEK
- [Medium] In tls_sw_recvmsg() (net/tls/tls_sw.c), one failed receive
  reservation now stops MSG_PEEK progress for as long as rx_list holds…
- [Medium] In tls_sw_recvmsg() (net/tls/tls_sw.c), async non-peek, non-
  zero-copy records are now charged to sk_rmem_alloc via…
- [Medium] tls: async_retry in tls_sw_recvmsg() loses copied bytes on
  later async error

--

tls: charge decrypted records held on rx_list to the socket

This patch charges decrypted cleartext skbs held on rx_list to the
socket. If the normal receive reservation fails, it forces one
reservation and stops further MSG_PEEK decryption until rx_list drains.
It also charges records requeued by splice and read_sock, and sends a TCP
window update when charged rx_list memory is freed.

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index efff7a02aef2f..8730bca9c11c6 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1873,14 +1932,18 @@ int tls_sw_recvmsg(struct sock *sk,
>  		goto end;
>  
>  	/* Process pending decrypted records. It must be non-zero-copy */
> -	err = process_rx_list(ctx, msg, &control, 0, len, is_peek, &rx_more);
> +	err = process_rx_list(sk, ctx, msg, &control, 0, len, is_peek,
> +			      &rx_more);
>  	if (err < 0)
>  		goto end;
>  
>  	/* process_rx_list() will set @control if it processed any records */
>  	copied = err;
> +	if (skb_queue_empty(&ctx->rx_list))
> +		ctx->rx_list_forced = 0;
>  	if (len <= copied || rx_more ||
> -	    (control && control != TLS_RECORD_TYPE_DATA))
> +	    (control && control != TLS_RECORD_TYPE_DATA) ||
> +	    (is_peek && ctx->rx_list_forced))
>  		goto end;
>  
>  	target = sock_rcvlowat(sk, flags & MSG_WAITALL, len);

[Severity: Medium]
Can a single failed reservation stall MSG_PEEK for as long as rx_list
holds data?

tls_rx_list_charge() sets ctx->rx_list_forced whenever
sk_rmem_schedule() fails with retain set. That covers the peek path,
non-async partial reads, and the splice and read_sock requeues. The flag
is cleared only once rx_list becomes empty, and a peek never empties
rx_list.

While the flag is set, every MSG_PEEK takes this early exit. The exit
runs before target is computed from sock_rcvlowat() and before the
decrypt loop. Records that are ready in the strparser are never
decrypted, even after the memcg or tcp_mem pressure behind the failure
has gone. Nothing retries the reservation either.

Wouldn't a blocking MSG_PEEK | MSG_WAITALL, or a peek with SO_RCVLOWAT
set, now return short at once and keep doing so? Plain TCP, and TLS
before this patch, would block or keep decrypting until the target was
met.

Take an application that peeks until a whole frame is available. It would
never see more data than rx_list held when the reservation failed. With
level-triggered epoll it would also spin, because poll still reports
EPOLLIN whenever rx_list is non-empty:

net/tls/tls_main.c:tls_sk_poll() {
    ...
	if (skb_queue_empty_lockless(&ctx->rx_list) &&
	    (!tls_strp_msg_ready(ctx) ||
	     READ_ONCE(ctx->key_update_pending)))
		mask &= ~(EPOLLIN | EPOLLRDNORM);
    ...
}

tls_sw_sock_is_readable() behaves the same way.

The commit message describes the mechanism ("Keep that stop in effect
across repeated peeks until rx_list drains") but not this change in
MSG_PEEK / MSG_WAITALL behavior. The patch carries a Fixes: tag, so it
may be picked up for stable. Is this behavior change intended?

[ ... ]

> @@ -1964,7 +2028,11 @@ int tls_sw_recvmsg(struct sock *sk,
>  put_on_rx_list:
>  				decrypted += chunk;
>  				len -= chunk;
> -				__skb_queue_tail(&ctx->rx_list, skb);
> +				if (tls_rx_list_add(sk, ctx, skb, false,
> +						    !async || is_peek)) {
> +					async_retry = async && !is_peek;
> +					goto recv_end;
> +				}
>  				if (unlikely(control != TLS_RECORD_TYPE_DATA))
>  					break;
>  				continue;

[Severity: Medium]
Could charging async non-peek records here leave a blocking reader stuck
forever?

With async set and is_peek clear, retain is false. When
sk_rmem_schedule() succeeds, skb_set_owner_r() charges the skb,
tls_rx_list_add() returns false, and the loop continues while
decrypted + copied < target. These records are drained only by
process_rx_list() at recv_end, after the loop exits.

sk_rmem_schedule() checks only protocol and memcg limits, never
sk_rcvbuf. The queued cleartext can therefore push sk_rmem_alloc past
sk_rcvbuf. TCP then advertises a zero window, and tcp_data_queue() drops
in-sequence data:

net/ipv4/tcp_input.c:tcp_data_queue() {
    ...
			reason = SKB_DROP_REASON_TCP_ZEROWINDOW;
			NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPZEROWINDOWDROP);
			goto out_of_window;
    ...
}

tcp_can_ingest() also refuses new data once rmem exceeds sk_rcvbuf.

The reader then sleeps in tls_rx_rec_wait() until tls_strp_msg_ready()
is true. That can't happen until rx_list drains, and rx_list drains only
after the wait returns.

The new async_retry drain-and-resume path doesn't seem to cover this.
async_retry is set only when tls_rx_list_add() returns true, which means
sk_rmem_schedule() failed. Exhausting the receive buffer never causes
that failure.

The preconditions are narrow:

- TLS 1.2 with an async AEAD
- an ITER_KVEC msg_iter, so zc_capable is false
- a blocking socket
- a target larger than the room left in the buffer (MSG_WAITALL or a
  large SO_RCVLOWAT), with sk_rcvbuf locked or at tcp_rmem[2]

No in-tree caller was found that clearly hits this.
nvme_tcp_recv_icresp() reads only a 128-byte PDU, and sunrpc and nvmet
use MSG_DONTWAIT.

Before this patch the rx_list skbs had no owner. TCP memory was released
as the strparser consumed records, so the read could finish. The patch
notes say the async non-peek path was "reviewed from code but not
exercised".

Should the loop also stop and drain rx_list once the charged memory
reaches sk_rcvbuf?

> @@ -2018,19 +2086,31 @@ int tls_sw_recvmsg(struct sock *sk,
>  
>  		/* Drain records from the rx_list & copy if required */
>  		if (is_peek)
> -			err = process_rx_list(ctx, msg, &control, copied + peeked,
> +			err = process_rx_list(sk, ctx, msg, &control,
> +					      copied + peeked,
>  					      decrypted - peeked, is_peek, NULL);
>  		else
> -			err = process_rx_list(ctx, msg, &control, 0,
> +			err = process_rx_list(sk, ctx, msg, &control, 0,
>  					      async_copy_bytes, is_peek, NULL);
>  
>  		/* we could have copied less than we wanted, and possibly nothing */
>  		decrypted += max(err, 0) - async_copy_bytes;
> +		if (async_retry && err >= 0 && len &&
> +		    decrypted + copied < target &&
> +		    skb_queue_empty(&ctx->rx_list)) {
> +			async_retry = false;
> +			async = false;
> +			async_copy_bytes = 0;
> +			goto recv_again;
> +		}
>  	}

[Severity: Medium]
Can the new async_retry path report fewer bytes than it actually
copied to the user?

On the first pass, process_rx_list() at recv_end copies
async_copy_bytes into msg->msg_iter and frees those skbs from rx_list.
That count is kept in decrypted, which is only folded into copied
after the if (async) block. The retry then jumps back to recv_again
with the count still sitting in decrypted.

Now suppose the second pass submits more async records and
tls_decrypt_async_wait() returns an error such as -EBADMSG. The code
sets err and jumps straight to end, skipping copied += decrypted.
return copied ? : err then drops every byte delivered by the first
pass. If rx_list was empty on entry, the caller sees only the error.

That plaintext has already been written to the user buffer and
consumed from rx_list. The application loses it from the stream
without being told. Before this patch, the bytes drained by
process_rx_list() at recv_end were always counted, because nothing
could fail after that point.

A remote peer can cause the second failure with a corrupted record.
The other preconditions keep this narrow:

- TLS 1.2 with an async AEAD
- a non-peek target larger than one record
- a failed sk_rmem_schedule() to set async_retry in the first place

Would it work to do copied += decrypted and decrypted = 0 before the
goto recv_again? is_peek is always false here, so peeked is not
involved. The decrypted + copied sums used by the loop condition,
tls_rx_rec_wait() and tls_read_flush_backlog() would not change. The
error would still be latched in ctx->async_wait.err for the next
recvmsg().

[ ... ]

> @@ -1837,6 +1841,60 @@ static void tls_rx_reader_unlock(struct sock *sk, struct tls_sw_context_rx *ctx)
>  	release_sock(sk);
>  }
>  
> +static bool tls_rx_list_charge(struct sock *sk, struct tls_sw_context_rx *ctx,
> +			       struct sk_buff *skb, bool retain)
> +{
> +	bool failed;
> +
> +	if (skb->sk)
> +		return false;
> +
> +	failed = !sk_rmem_schedule(sk, skb, skb->truesize);
> +	if (failed) {
> +		if (retain) {
> +			sk_forced_mem_schedule(sk, skb->truesize);
> +			ctx->rx_list_forced = 1;
> +		} else {
> +			return true;
> +		}
> +	}
> +	skb_set_owner_r(skb, sk);
> +	return failed;
> +}
> +
> +static bool tls_rx_list_add(struct sock *sk, struct tls_sw_context_rx *ctx,
> +			    struct sk_buff *skb, bool head, bool retain)
> +{
> +	bool failed = tls_rx_list_charge(sk, ctx, skb, retain);
> +
> +	if (head)
> +		__skb_queue_head(&ctx->rx_list, skb);
> +	else
> +		__skb_queue_tail(&ctx->rx_list, skb);
> +
> +	return failed;
> +}
> +
> +static void tls_rx_list_charge_tail(struct sock *sk, struct tls_sw_context_rx *ctx)
> +{
> +	struct sk_buff *skb = skb_peek_tail(&ctx->rx_list);
> +
> +	if (skb && !skb->sk)
> +		tls_rx_list_charge(sk, ctx, skb, true);
> +}
> +
> +static void tls_rx_list_free(struct sock *sk, struct tls_sw_context_rx *ctx,
> +			     struct sk_buff *skb)
> +{
> +	bool charged = !!skb->sk;
> +
> +	consume_skb(skb);
> +	if (charged)
> +		__tcp_cleanup_rbuf(sk, 1);
> +	if (skb_queue_empty(&ctx->rx_list))
> +		ctx->rx_list_forced = 0;
> +}
> +
>  int tls_sw_recvmsg(struct sock *sk,
>  		   struct msghdr *msg,
>  		   size_t len,

[Severity: High]
Does this still let a single MSG_PEEK pin far more cleartext than
sk_rcvbuf allows?

tls_rx_list_charge() only asks sk_rmem_schedule() for the memory.
__sk_mem_raise_allocated() checks the memcg and tcp_mem limits, but it
never compares sk_rmem_alloc with sk_rcvbuf. The other receive paths
that charge through sk_rmem_schedule() do that check themselves, for
example tcp_can_ingest() before tcp_try_rmem_schedule(), and
__sock_queue_rcv_skb().

Charging rx_list does close the TCP window, but it doesn't stop the
decrypt loop in tls_sw_recvmsg(). For a peek, target is usually 1, so
the loop keeps going on tls_strp_msg_ready(ctx) alone.

Suppose the peer sends many small records that TCP has coalesced into
skbs already sitting on sk_receive_queue. tls_rx_rec_done() leaves the
encrypted skb queued, because tcp_read_done() only unlinks it once it
is fully consumed. tls_strp_check_rcv() then marks the next record
ready straight away.

Each of those records gets its own cleartext skb from
tls_alloc_clrtxt_skb(). That uses alloc_skb_with_frags(), so it costs
about a page of truesize, even for a 1-byte TLS 1.3 record that is 23
bytes on the wire. That is roughly 200x more memory than sk_rcvbuf
admitted for the encrypted data. With a 256 KiB receive buffer this
comes to something like 27 MiB of charged cleartext from one peek, and
much more with an autotuned buffer.

Outside a tight memcg, the only remaining limit is tcp_mem, which every
TCP socket on the host shares. One unprivileged reader could push the
whole host into TCP memory pressure. That is close to the problem the
commit message says this patch fixes.

Should tls_rx_list_charge() also treat sk_rmem_alloc above sk_rcvbuf
as a failed reservation? The peek path would then stop through the
existing rx_list_forced logic. Or is there another bound on this loop
that I'm missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-ktls-peek-v3b-v3-1-f66fecf64a8d%40certik.com
