Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078273;
	b=4a7CNiO44B8l2B3cJabIfAmT1K5/PAyAX96+lQW0JqQ/VS11tE2D+PsHDRhLsbGdgyYt
	 zo/nJzIela6bLMUWXhHhfF0U6hZYcffczpdY3uf12un8RpR6EcJoBLKInAPOdi/i4dlpj
	 5Rj8FyeHkcP6/VU/wcaKBTbbl19L3v91+g/nAcpsDEvdifRxhfhnUaBkVBG6mFStLcaTm
	 ZwB/An6V6RG56nz7Molx8IHSbxqdU8KeIeMzstGI/xeaTNz2xXMzlmfwi0EuxktVeP+nb
	 iyTlnLRvq2BSbplN00Gfk7gBDWt9wxTOeJtiJcydfl5xrXLWeG5vAAxxFx3EsXwHexQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078273;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+FNz7hFz2WPUiNTn5ZIFMBUSvUXowbloTrwqpL/aXd8=;
	b=oxDEi5KiZA3XzwkCoSNdZvUGKE3eVj5FrNZeVla7SpRnbpS/EOaLV8J24ljJFiNDFAHO
	 eeitpPjTcqjtEwnW5E21SH2xR9K3+6qTy0VyO8tgmOnEEDo8bOLr3nbIDV/l7mi1M1ZMW
	 x7ji3HZZbP79Y+mnQiS55GPBvV5HW3sXK809ozelGbiJuqn0zmFHPqf7+Sq791ix016rR
	 f/3HkYmk5z48qzKQYuNhyCuDIIcebBDFA5WwI3SLdF0nMpyu6A9sb+3C597mxUaRTiXe2
	 N2ychTIl8g8dCba+o0Ehg6Y/42ITFCYZOri7ybDDrg05M3KL7QoWgjoJ9bolosInRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNfC0QMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1872606A31A;
	Thu, 24 Dec 2026 02:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNfC0QMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4EC1F000D9;
	Thu, 24 Dec 2026 02:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078273;
	bh=+FNz7hFz2WPUiNTn5ZIFMBUSvUXowbloTrwqpL/aXd8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iNfC0QMyywII2grq7MSgFeDzDCa3CwG8xMSjKDNpI/CXBRZnjKtG9Hm9H7fdk3G8g
	 LcUwaEujQQ8x/xWM3Vssr9nJsRrrcYzfbxjT7ppLxeQTZlQF6bNita6aUt0mIWQnZi
	 /n8fgNk9nKrFPrmMb9NEePY4K/MGOT4BjJ/gS42oTsqt/CSkoM9KRoBKVG0Gfhlqdh
	 ChNvTLRsyNCWNMRN/KSpgbL/7p3adtqicfuGTAgywwS3SIBQN7IlmukpLBkWHdmtXy
	 sA65hrbXD/jHEZUT6Dpn1eHxOm03gFUdznFxCd1HrH/RfJebAzS4MKm2C4dM7eOgQq
	 Md+x5RKMVu2Bg==
Subject: Re: [PATCH net v10] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, matttbe@kernel.org
Date: Thu, 24 Dec 2026 02:11:12 +0000
Message-ID: <179807827216.179043.5400848708747879315@kernel.org>
In-Reply-To: <20261221-tls-peek-rmem-v10-1-8536984c0308@certik.com>
References: <20261221-tls-peek-rmem-v10-1-8536984c0308@certik.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 3 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The repeat-bound blocking MSG_PEEK|MSG_WAITALL wait in
  `tls_sw_recvmsg()` can miss its wakeup.
- [High] tls: NULL deref and UAF in tls_set_rcvbuf() during
  tls_sk_proto_close()
- [Medium] A repeated blocking MSG_PEEK|MSG_WAITALL can block
  indefinitely after the first peek was cut short by a temporary memory-…
- [Medium] tls: int truncation of wait_event_interruptible_timeout() in
  tls_sw_recvmsg()
- [Medium] tls: set_rcvbuf and rx_window_wait overflow tls_context cache
  lines
- [Low] The commit is titled "tls:" and describes the TCP side only as "a
  TLS-only callback" and "TCP receive cleanup", but it also changes core…
- [Low] Several ordinary TLS receive paths now call
  `wake_up_interruptible(sk_sleep(sk))` with no condition.
- [Low] The comment in `tls_strp_read_copy()` (net/tls/tls_strp.c) still
  says "Without pressure threshold of INT_MAX will never be ready." The…
- [Low] tls: repeat_bound peek wait gated on MSG_WAITALL instead of
  SO_RCVLOWAT

--

tls: charge decrypted records held on rx_list to the socket

This patch charges decrypted TLS records kept on rx_list (for example by
MSG_PEEK) to the socket's receive memory. The charge is bounded by
sk_rcvbuf, with one forced charge allowed. It also adds a short-prefix
return and a repeat-bound wait for blocking MSG_PEEK|MSG_WAITALL readers,
a new tcp_ulp_ops hook called from tcp_select_window(), and two new TCP
symbol exports.

> diff --git a/include/net/tcp.h b/include/net/tcp.h
> index d08e309265101..aba83e0a8f8c2 100644
> --- a/include/net/tcp.h
> +++ b/include/net/tcp.h
> @@ -2894,6 +2894,7 @@ struct tcp_ulp_ops {
>  	/* clone ulp */
>  	void (*clone)(const struct request_sock *req, struct sock *newsk,
>  		      const gfp_t priority);
> +	void (*recv_window_closed)(struct sock *sk);
>  
>  	char		name[TCP_ULP_NAME_MAX];
>  	struct module	*owner;
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index f4a0afa862ba9..48201905a0643 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -925,6 +925,7 @@ void sk_forced_mem_schedule(struct sock *sk, int size)
>  
>  	sk_memory_allocated_add(sk, amt);
>  }
> +EXPORT_SYMBOL_GPL(sk_forced_mem_schedule);
>  
>  struct sk_buff *tcp_stream_alloc_skb(struct sock *sk, gfp_t gfp,
>  				     bool force_schedule)
> @@ -1623,6 +1624,7 @@ void __tcp_cleanup_rbuf(struct sock *sk, int copied)
>  		tcp_send_ack(sk);
>  	}
>  }
> +EXPORT_SYMBOL_GPL(__tcp_cleanup_rbuf);
>  
>  void tcp_cleanup_rbuf(struct sock *sk, int copied)
>  {
> diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
> index f65637f6be566..f1e8e6033efc2 100644
> --- a/net/ipv4/tcp_output.c
> +++ b/net/ipv4/tcp_output.c

[ ... ]

> @@ -287,6 +295,8 @@ static u16 tcp_select_window(struct sock *sk)
>  		tp->rcv_wnd = 0;
>  		tp->rcv_wup = tp->rcv_nxt;
>  		tcp_update_max_rcv_wnd_seq(tp);
> +		if (old_win)
> +			tcp_notify_zero_window(sk);
>  		return 0;
>  	}
>  
> @@ -327,8 +337,10 @@ static u16 tcp_select_window(struct sock *sk)
>  	/* If we advertise zero window, disable fast path. */
>  	if (new_win == 0) {
>  		tp->pred_flags = 0;
> -		if (old_win)
> +		if (old_win) {
>  			NET_INC_STATS(net, LINUX_MIB_TCPTOZEROWINDOWADV);
> +			tcp_notify_zero_window(sk);
> +		}
>  	} else if (old_win == 0) {
>  		NET_INC_STATS(net, LINUX_MIB_TCPFROMZEROWINDOWADV);
>  	}

[Severity: Low]
This isn't a bug, but the subject is "tls:" and the commit message
describes the TCP side only as "A TLS-only callback" and "run TCP receive
cleanup".

The patch also changes core TCP code:

  - adds a recv_window_closed member to struct tcp_ulp_ops
  - calls it from both zero-window branches of tcp_select_window()
    through tcp_notify_zero_window()
  - adds EXPORT_SYMBOL_GPL for sk_forced_mem_schedule() and
    __tcp_cleanup_rbuf()

The v3 changelog mentions the __tcp_cleanup_rbuf() export. That text is
below the --- line, so it is dropped when the patch is applied.

Could the commit message name the new ULP hook and the two exports, so
that TCP maintainers can see these need their review?

> diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
> index 53d3256d0114a..2a42f878da219 100644
> --- a/net/tls/tls_strp.c
> +++ b/net/tls/tls_strp.c
> @@ -389,16 +389,27 @@ static int tls_strp_read_copyin(struct tls_strparser *strp)
>  
>  static int tls_strp_read_copy(struct tls_strparser *strp, bool qshort)
>  {

[ ... ]

>  	/* If the rbuf is small or rcv window has collapsed to 0 we need
>  	 * to read the data out. Otherwise the connection will stall.
>  	 * Without pressure threshold of INT_MAX will never be ready.
>  	 */
> -	if (likely(qshort && !tcp_epollin_ready(strp->sk, INT_MAX)))
> -		return 0;
> +	if (likely(qshort)) {
> +		rmem = max_t(s64, 0, (s64)atomic_read(&strp->sk->sk_rmem_alloc) -
> +			     ctx->rx_list_rmem);
> +		threshold = READ_ONCE(strp->sk->sk_rcvbuf);
> +		threshold -= threshold >> 3;
> +		if (!tcp_under_memory_pressure(strp->sk) &&
> +		    rmem <= threshold &&
> +		    tcp_receive_window(tp) > inet_csk(strp->sk)->icsk_ack.rcv_mss)
> +			return 0;
> +	}

[Severity: Low]
This isn't a bug, but the comment above still says "Without pressure
threshold of INT_MAX will never be ready."

That sentence describes the tcp_epollin_ready(strp->sk, INT_MAX) call,
which this patch removes. The replacement check has no INT_MAX target.
The comment also doesn't mention that rx_list_rmem is now left out of the
pressure calculation.

The new check open-codes tcp_epollin_ready() and tcp_rmem_pressure() from
include/net/tcp.h, so the two could drift apart if those helpers change.

Dropping the avail <= 0 check looks harmless, because tls_strp_read_sock()
already returns early when tcp_inq() < 1.

Could the comment be updated to match the new logic?

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..95e4594adfd78 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1840,6 +1899,112 @@ static void tls_rx_reader_unlock(struct sock *sk, struct tls_sw_context_rx *ctx)
>  	release_sock(sk);
>  }
>  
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
> +	return failed;
> +}

[Severity: High]
Can tls_set_rcvbuf() run after tls_sk_proto_close() has torn down the
TLS context?

tls_sk_proto_close() clears icsk_ulp_data when free_ctx is true and
restores sk->sk_prot. However, sk->sk_socket->ops still points at the
TLS proto_ops, so ops->set_rcvbuf is still tls_set_rcvbuf.

It then calls tls_sw_free_ctx_rx(), which frees priv_ctx_rx without
clearing the pointer, and finally ctx->sk_proto->close().

__tcp_close() changes the TCP state before sock_orphan() clears
sk->sk_socket. A sock_ops BPF program with BPF_SOCK_OPS_STATE_CB_FLAG
set can call bpf_setsockopt(SOL_SOCKET, SO_RCVBUF) from that state
callback. __sock_set_rcvbuf() still finds the socket and calls
ops->set_rcvbuf(), which is tls_set_rcvbuf().

When free_ctx was true, tls_get_ctx() returns NULL, and both
tls_sw_ctx_rx(tls_ctx) and tls_ctx->set_rcvbuf dereference it.

With device TX offload and SW RX, free_ctx is false and tls_ctx is
still valid. But ctx points at the freed tls_sw_context_rx, so
reading peek_bound_reported is a use-after-free.

Attaching such a program needs privilege. Once one is attached,
closing any kTLS RX socket in that cgroup is enough to trigger this.

Could tls_set_rcvbuf() take the base callback from the saved base
proto_ops instead of the TLS context? It would also need to check
that the context and its RX state are still live before touching
them. Or should close restore the socket ops before tearing the
context down?

[Severity: Medium]
Can a temporary memory accounting failure here make the next identical
peek block indefinitely?

sk_rmem_schedule() can fail on a memcg charge failure, or at the tcp_mem
hard limit, while rx_list_rmem is still well below sk_rcvbuf. With retain
set and rx_list_forced clear, the record is force-charged and true is
returned. tls_sw_recvmsg() then sets bound_short = is_peek and jumps to
recv_end.

The !__sk_rmem_schedule(sk, reserve, false) check in the rx_list_forced
block of tls_sw_recvmsg() can have the same effect.

At recv_end, any bound_short with MSG_WAITALL and copied < target records
the marker:

    if (bound_short && is_peek && flags & MSG_WAITALL &&
        copied && copied < target && err >= 0) {
        ctx->peek_bound_reported = 1;
        ...

Now suppose the next call is the same MSG_PEEK|MSG_WAITALL and the peer is
idle. The saved revision, rcvbuf and rcv_nxt are all unchanged, so
tls_peek_ready() is false and repeat_bound is set. The prefix is copied,
and the thread sleeps in wait_event_interruptible_timeout() before it
reaches the decrypt loop.

Memory recovery doesn't change any of the predicate inputs. The thread
therefore sleeps until a signal, SO_RCVTIMEO (infinite by default), new
input, or an SO_RCVBUF increase. If it ran the normal path, the forced
block would now succeed and return the remaining data.

This seems to contradict "A stale forced charge cannot cut a later peek
short when the buffer has room" in the commit message. Should the
repeat-bound marker be recorded only when the sk_rcvbuf limit caused the
short peek?

[ ... ]

> +static void tls_rx_list_free(struct sock *sk, struct tls_sw_context_rx *ctx,
> +			     struct sk_buff *skb)
> +{
> +	bool charged = !!skb->sk;
> +
> +	consume_skb(skb);
> +	WRITE_ONCE(ctx->rx_list_revision, ctx->rx_list_revision + 1);
> +	if (charged)
> +		__tcp_cleanup_rbuf(sk, 1);
> +	wake_up_interruptible(sk_sleep(sk));
> +	if (skb_queue_empty(&ctx->rx_list))
> +		ctx->rx_list_forced = 0;
> +}

[Severity: Low]
Is the unconditional wake_up_interruptible() here meant to run for every
freed record?

tls_rx_list_free() replaces consume_skb() on the normal fully-consumed
paths of tls_sw_read_sock() and tls_sw_splice_read(). That includes
records just returned by tls_rx_one_record(), which were never on rx_list
and never charged.

process_rx_list() also wakes for every non-peek unlink, which covers every
record in async decrypt mode:

    if (progressed)
        wake_up_interruptible(sk_sleep(sk));

These wakes seem to exist only for the repeat-bound MSG_PEEK waiter.
Unlike the wake in tls_set_rcvbuf(), they aren't gated on
ctx->peek_bound_reported.

Each one takes the wait queue lock once per record. The wake has no key,
so ep_poll_callback() queues every epoll item. Edge-triggered epoll users
and sleepers in sk_stream_wait_memory() can then see spurious wakeups.

The commit message says "Plain TCP sockets receive no additional wakeups"
but doesn't mention the new per-record wakeups on TLS sockets. Could these
wakes be gated on a waiter being present?

[ ... ]

> @@ -1869,41 +2040,119 @@ int tls_sw_recvmsg(struct sock *sk,
>  	err = tls_rx_reader_lock(sk, ctx, flags & MSG_DONTWAIT);
>  	if (err < 0)
>  		return err;
> +	if (is_peek && flags & MSG_WAITALL && !(flags & MSG_DONTWAIT) &&
> +	    len > ctx->peek_bound_bytes && ctx->peek_bound_reported) {
> +		state.revision = ctx->peek_bound_revision;
> +		state.rcvbuf = ctx->peek_bound_rcvbuf;
> +		state.rcv_nxt = ctx->peek_bound_rcv_nxt;
> +		repeat_bound = !tls_peek_ready(sk, ctx, &state);
> +		if (!repeat_bound)
> +			ctx->peek_bound_reported = 0;
> +	}
>  
> +retry_rx_list:

[Severity: Low]
Does a blocking MSG_PEEK without MSG_WAITALL need the same handling?

tls_sw_recvmsg() computes target with sock_rcvlowat(), so a plain
blocking MSG_PEEK still uses min(sk_rcvlowat, len) as its target. If
SO_RCVLOWAT is larger than the plaintext that fits under the rx_list
bound, tls_rx_rec_wait() sets retention_bound and the call returns a
short prefix with bound_short set.

This check also requires MSG_WAITALL, so peek_bound_reported is never
recorded for that call. The entry check at the top of tls_sw_recvmsg()
has the same condition.

The next identical peek therefore copies the retained prefix from
rx_list, hits the same retention bound in tls_rx_rec_wait(), and
returns at once. An application that loops on a blocking peek until
SO_RCVLOWAT bytes are available then spins instead of sleeping.

__tcp_set_rcvlowat() allows up to half of sk_rcvbuf. With small
records, the per-record truesize lets the charged memory reach
sk_rcvbuf well before that much plaintext is retained. Shrinking
SO_RCVBUF after setting SO_RCVLOWAT makes this easier to hit.

Should both checks test copied < target, and compare the target with
peek_bound_bytes, instead of keying off MSG_WAITALL?

[ ... ]

> +	if (repeat_bound && copied) {
> +		timeo = sock_rcvtimeo(sk, false);
> +		state.revision = ctx->rx_list_revision;
> +		state.rcvbuf = READ_ONCE(sk->sk_rcvbuf);
> +		state.rcv_nxt = tcp_sk(sk)->rcv_nxt;
> +		tls_rx_reader_unlock(sk, ctx);
> +		err = wait_event_interruptible_timeout(*sk_sleep(sk),
> +						       tls_peek_ready(sk, ctx, &state),
> +						       timeo);

[Severity: Medium]
Can err hold the value returned by wait_event_interruptible_timeout()?

err is an int in tls_sw_recvmsg(), but the macro returns a long.
sk_rcvtimeo defaults to MAX_SCHEDULE_TIMEOUT, which is LONG_MAX on
64-bit. When tls_peek_ready() becomes true, schedule_timeout()
returns MAX_SCHEDULE_TIMEOUT and the macro passes it through.

Truncated to int, LONG_MAX becomes -1, so the err <= 0 check returns
copied on every wakeup. The reader lock is not reacquired,
peek_bound_reported is not cleared, and the peek never continues from
prefix. A finite SO_RCVTIMEO whose remaining jiffies don't fit in an
int is affected the same way.

With the default receive timeout, an SO_RCVBUF increase or new input
therefore just returns the old short prefix. The next call sees the
changed state and takes the normal path, so nothing hangs. But the
continuation described in the commit message never happens. Was the
receive-buffer growth test in the changelog run with SO_RCVTIMEO set?

Could the result be kept in a long, for example by assigning it back
to timeo, before testing it?

[Severity: High]
Can this wait miss its wakeup even after tls_peek_ready() has become true?

The waiter drops the TLS reader and the socket lock, then sleeps on
sk_sleep(sk). Several writers of the predicate inputs never wake
sk_sleep(sk). There are four cases.

First, in process_rx_list(), a non-peek reader that only partly consumes
the head record bumps the revision and then breaks before progressed is
set:

    if (chunk && rxm->full_len)
        WRITE_ONCE(ctx->rx_list_revision,
                   ctx->rx_list_revision + 1);

    /* Return if there is unconsumed data in the record */
    if (rxm->full_len - skip)
        break;

That skips the wake_up_interruptible() at out:. tls_rx_reader_release()
wakes only ctx->wq, and release_sock() wakes only sk_lock.wq.

Second, in tls_sw_splice_read() and tls_sw_read_sock(),
tls_rx_list_dequeue() bumps the revision. A partly consumed record is put
back with tls_rx_list_add(sk, ctx, skb, true, true), which never wakes.
Only tls_rx_list_free() wakes.

Third, tls_set_rcvbuf() wakes only when:

    if (ctx && ctx->peek_bound_reported &&
        READ_ONCE(sk->sk_rcvbuf) > ctx->peek_bound_rcvbuf)

The waiter compares against its own state.rcvbuf. That value can be
smaller than ctx->peek_bound_rcvbuf if SO_RCVBUF was lowered after the
bound was recorded. An increase that lands between the two values
satisfies the predicate but sends no wake.

Another MSG_WAITALL peeker can also clear peek_bound_reported at the entry
check above. After that, no SO_RCVBUF increase wakes this waiter.

Fourth, new input from the peer advances rcv_nxt. The data path wakes only
through tls_rx_msg_maybe_announce(), once a full record is ready, and
tls_data_ready()->tls_strp_data_ready()->tls_strp_check_rcv() returns
early when a record is already ready:

    if (unlikely(strp->stopped) || strp->msg_ready)
        return;

So a partial TLS record from the peer moves rcv_nxt without waking
anyone. tls_recv_window_closed() wakes only tls_ctx->rx_window_wait,
which tls_rx_rec_wait() arms; this wait never sets it.

In each case the thread sleeps until SO_RCVTIMEO (infinite by default) or
a signal. That seems to contradict "New input or a receive-buffer
increase wakes the peek" and "Consumption by another reader ... returns
the copied bytes" in the commit message.

> +		if (err <= 0)
> +			return copied;

[ ... ]

> diff --git a/include/net/tls.h b/include/net/tls.h
> --- a/include/net/tls.h
> +++ b/include/net/tls.h
> @@ -235,6 +243,7 @@ struct tls_context {
>  
>  	int (*push_pending_record)(struct sock *sk, int flags);
>  	void (*sk_write_space)(struct sock *sk);
> +	void (*set_rcvbuf)(struct sock *sk, int val);
>  
>  	void *priv_ctx_tx;
>  	void *priv_ctx_rx;

[Severity: Medium]
Do the two new members disturb the tls_context cache line layout?

On 64-bit, the read-only cache line currently ends exactly at netdev.
prot_info is 20 bytes, followed by tx_conf, rx_conf and
tx_max_payload_len, then five pointers ending with netdev at offset
56.

Adding set_rcvbuf at offset 40 pushes netdev to offset 64. There it
shares the rw cache line with the tx and rx cipher_context, whose
rec_seq and iv are updated by tls_advance_record_sn() for every
record.

tls_validate_xmit_skb() reads netdev for each transmitted skb on
device-offloaded sockets. On a full-duplex connection, the line
holding netdev now bounces whenever either direction advances its
record sequence.

Placing rx_window_wait after the rx cipher_context also moves
partially_sent_record from offset 120 to 136, off the rw cache line.

set_rcvbuf is only used for setsockopt(SO_RCVBUF), so could it move to
the cache cold section next to sk_destruct? Could rx_window_wait go
after partially_sent_record, or into the cold section as well? A
pahole comparison before and after would confirm the layout.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-tls-peek-rmem-v10-1-8536984c0308%40certik.com
