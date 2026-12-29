Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506787;
	b=GEmj+hwBOaLHfAhs5ohv0DkfBqYefEcONHNa4/nld3RW5Ga7BMrMuwRYpCwNaCls4Ok/
	 HYyfbPj11S70yY8KHB9nvkj8Vs0AMlR/DXrkIGSIx9rVlzs0uatRVTRlxx9c7Q3vSshMv
	 AG1Z69HVy+LHuq8Xs5WfVLp/0tdZFzIMYZxBLP1fIFppIckBDUHiYqwRsX31w13yVcvbe
	 FtvY8tvzWjf5DJkF6W24kpDx1C83U557YT0mwHECNufFiqG3cdtA9n3ul73rZQXBlpPtz
	 28PNimF8im25Nt49B6SFG71shlZivwvVbXa1i9O4tUOLp2LBOi+/Bi/6gJejY9H9EEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506787;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jfq7cn7hDlBE6aeaIJFcGp+WkwdiEEVCeItTrurme0w=;
	b=M0Yyi/Z7QCYtF0oiW3Aq5ft2ggV+kQUmnpNmUVf/JCv+elA3arNOic5ywg0Mv/pf43Rw
	 9g+03cpduBbq112Ob93DHeXqNhzV8zXcgE0IRHFsiaU9Z6ekQE0A5l99wB1CCws7gBfOB
	 sN2aYlCZn1DepJsAWDyhDOcLF42xrdrrQwISp3EhA8Yq3cWv1jjy+N7ey/R8HfvzIJBsf
	 mya4YuoKS+XBjqmYJamfCo4Nw2aNXDrD8z0FFR+jmo7Z5sjsz/F7HgHlbl5F4itYnMwn7
	 HKYlXC9ysX+J7Zt5PoIKTaBM3q5PVWrxM7xTeuFmALtXvPevY8HtbpymhwYyfgkCZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSfX6n9a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1EA606A31F;
	Tue, 29 Dec 2026 01:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSfX6n9a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721621F000D9;
	Tue, 29 Dec 2026 01:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798506787;
	bh=jfq7cn7hDlBE6aeaIJFcGp+WkwdiEEVCeItTrurme0w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HSfX6n9aLk5AkPOueIBceyi4u4GpPiVBDVpwy0jYDImMX5R81OLDEzWEiRhlbg25n
	 M8pyQls/S7uSPAB7Io1tuUyaP1Ui48x0wUelxcGA9l9b+ms+15voLXS36jfww1s0Rk
	 uEVZsWf2NC4rEHK2M93exm+JxrXV9egUPc5S6JLG6hV9xgw9jqTo/zJpv0e7fEkzV5
	 9q0PwJHXItsyZiVWCSA68H+DjHj9nonwhOu4q6vaTDcHxaaeO1ZLjZtXEKf0IXrw0b
	 lX9WrhjB962QNRQXD6vSKmz1iPXVnPGVXyesNuklV91EPdnBbAxRiXAfpaGz+1ll5a
	 N+4R/2IJlFVqA==
Subject: Re: [PATCH net v11] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, matttbe@kernel.org
Date: Tue, 29 Dec 2026 01:13:05 +0000
Message-ID: <179850678599.2435140.9169087005220362230@kernel.org>
In-Reply-To: <20261225-tls-peek-rmem-v11-v11-1-f2f0400f0f54@certik.com>
References: <20261225-tls-peek-rmem-v11-v11-1-f2f0400f0f54@certik.com>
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

Thank you for your contribution! Sashiko AI review found 16 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 8 (3) · Low: 5 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] tls_rx_rec_wait() ends a blocking MSG_PEEK (MSG_WAITALL or
  SO_RCVLOWAT) without sleeping, based on a worst-case estimate for a…
- [High] The retention-bound test in tls_rx_rec_wait() runs once before
  sk_wait_event() drops the socket lock and is not part of the wait…
- [High] A TLS peer can cheaply put a receiver that uses a blocking
  MSG_PEEK (MSG_WAITALL or SO_RCVLOWAT) into a state where every peek…
- [Medium] The commit message presents this as a MSG_PEEK fix and does
  not say that the non-peek recvmsg() path with async crypto is reworked…
- [Medium] The existing peek_and_splice selftest fails on 64 KiB-page
  systems with this patch.
- [Medium] An ordinary non-peek partial read can use up the single
  forced-charge allowance (rx_list_forced).
- [Medium] tls: tls_rx_list_charge() enters memcg reclaim on
  SOCK_MEMALLOC sockets
- [Medium] tls: async batch throttling and missing ready check in recvmsg
- [Medium] tls: tls_rx_rec_done() uncharges before tls_rx_list_add()
- [Medium] tls: per-record cleanup and requeue churn in
  tls_sw_read_sock()
- [Medium] tls: missing tail charging in splice/read_sock and recvmsg
- [Low] The new selftest tls.peek_rmem only proves that one retained
  record is charged to sk_rmem_alloc and uncharged on consumption.
- [Low] tls_rx_rec_wait() has a TCP-window special case that the commit
  message does not describe.
- [Low] tls_strp_read_copy() sets the copy-mode anchor's truesize to
  SKB_TRUESIZE(0) plus pages, which omits the anchor's real linear head.
- [Low] The patch estimates the next record's rx_list cost in two places
  with different rules.
- [Low] The pre-decrypt check in tls_sw_recvmsg() calls
  __sk_rmem_schedule(sk, reserve, false) to ensure the next peeked…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a blocking
  TLS receive with SO_RCVLOWAT can stay asleep after enough plaintext…
- [Medium] This problem wasn't introduced by this patch, but an empty
  application-data record followed by a non-empty control record makes…
- [Medium] This problem wasn't introduced by this patch, but
  tls_decrypt_sg() leaks the decrypted output skb when…
- [Low] This problem wasn't introduced by this patch, but the
  recv_peek_multiple_records selftest still says 'MSG_PEEK can only peek…

--

tls: charge decrypted records held on rx_list to the socket

This commit charges decrypted TLS records retained on rx_list to the socket,
caps ordinary charges at sk_rcvbuf, and allows one forced charge for a record
that is already decrypted. Charges are released on consumption and the TCP
receive window is updated at that point. It also adds early returns for
receives that would exceed the limit, and a selftest for the retained charge.

> Charge retained records, cap ordinary charges at sk_rcvbuf, and permit
> one forced charge for an already decrypted record. Recheck an uncharged
> record before another peek decryption. Release charges on consumption
> and update TCP's receive window. Account for the base skb in copy mode.

[Severity: Low]
This isn't a bug, but could the commit message also describe the receive
window special case added to tls_rx_rec_wait() in net/tls/tls_sw.c?

If any charged record is retained and the window is zero or below one scaled
unit, the function calls __tcp_cleanup_rbuf(sk, 1), rechecks, and returns
early if the window is still closed:

	if (retention_bound && has_copied && ctx->rx_list_rmem &&
	    (!tcp_receive_window(tcp_sk(sk)) ||
	     tcp_sk(sk)->rcv_wnd <
	     (1U << tcp_sk(sk)->rx_opt.rcv_wscale))) {
		__tcp_cleanup_rbuf(sk, 1);

This is separate from the rx_list_rmem versus sk_rcvbuf test. With a large
rcv_mss, __tcp_select_window() can return 0 well before rx_list_rmem reaches
sk_rcvbuf, so a peek can return short for a reason the message doesn't list.

The v11 changelog says the "TCP zero-window ULP hook" was dropped, which could
be read as meaning that no zero-window handling remains.

> A blocking MSG_PEEK can return a short prefix, and then the same one
> again, when MSG_WAITALL or SO_RCVLOWAT asks for more than fits under
> the limit, even without SO_RCVTIMEO. Consuming data or growing
> SO_RCVBUF allows progress. Pending async ciphertext is outside the
> limit, and an unlocked TCP charge can race the INT_MAX accounting
> snapshot at a privileged near-INT_MAX buffer.

[Severity: Medium]
Should the commit message mention that the non-peek recvmsg() path with async
crypto is reworked as well? The only async statement here is "Pending async
ciphertext is outside the limit".

In net/tls/tls_sw.c:tls_sw_recvmsg(), non-peek async records queued on rx_list
are now charged to the socket. The batch ends when a charge fails or when
rx_list_rmem reaches sk_rcvbuf:

	if (tls_rx_list_add(sk, ctx, skb, false,
			    !async || is_peek)) {
		async_retry = async && !is_peek;
		goto recv_end;
	}

After process_rx_list() drains the list, the new async_retry test can jump
back to recv_again. tls_rx_rec_wait() can also end a non-peek async batch
through retention_bound.

This mainly affects async receives that are not zero-copy, for example kvec
readers where zc_capable is false. Previously these records were queued
without a limit and there was no restart loop.

> diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
> index 53d3256d0114a..4e4cacd6531f7 100644
> --- a/net/tls/tls_strp.c
> +++ b/net/tls/tls_strp.c
> @@ -423,7 +423,8 @@ static int tls_strp_read_copy(struct tls_strparser *strp, bool qshort)
>  
>  	strp->anchor->len = 0;
>  	strp->anchor->data_len = 0;
> -	strp->anchor->truesize = round_up(need_spc, PAGE_SIZE);
> +	strp->anchor->truesize = SKB_TRUESIZE(0) +
> +				 round_up(need_spc, PAGE_SIZE);

[Severity: Low]
Does SKB_TRUESIZE(0) in tls_strp_read_copy() leave out the anchor's real
linear head?

The anchor comes from alloc_skb(0). In net/core/skbuff.c, kmalloc_reserve()
gives a zero-length request a full small-head object:

	*size = SKB_SMALL_HEAD_CACHE_SIZE;

and __finalize_skb_around() accounts for that capacity:

	skb->truesize = SKB_TRUESIZE(size);

The assignment here overwrites that value with a smaller base. When
tls_strp_msg_detach() returns the anchor as the decrypted record in the device
offload path, tls_rx_list_charge() then under-charges it by the usable head
size, a few hundred bytes per record.

Software decryption allocates a separate skb and isn't affected.

Would SKB_TRUESIZE(skb_end_offset(strp->anchor)) match the allocator here?

>  
>  	tls_strp_read_copyin(strp);
>  
> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index a1c31398d763d..23f8fe53305d5 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1169,12 +1172,38 @@ tls_rx_rec_wait(struct sock *sk, bool nonblock, bool released, bool has_copied)
>  		if (!timeo)
>  			return -EAGAIN;
>  
> +		rcvbuf = READ_ONCE(sk->sk_rcvbuf);
> +		reserve = SKB_TRUESIZE(0) + PAGE_SIZE +
> +			  PAGE_ALIGN(ctx->strp.stm.full_len ?:
> +				     TLS_MAX_PAYLOAD_SIZE +
> +				     tls_ctx->prot_info.overhead_size);

[ ... ]

> +		if (retention_bound && has_copied && ctx->rx_list_rmem &&
> +		    (ctx->rx_list_rmem >= rcvbuf ||
> +		     reserve > rcvbuf - ctx->rx_list_rmem ||
> +		     (ctx->rx_list_rmem >= rcvbuf / 2 &&
> +		      atomic_read(&sk->sk_rmem_alloc) >=
> +		      rcvbuf - (rcvbuf >> 4)))) {
> +			*retention_bound = true;
> +			return 0;
> +		}

[Severity: High]
Can this end a blocking MSG_PEEK in tls_rx_rec_wait() even though the next
record would fit?

tls_strp_msg_consume() clears strp->stm, so full_len is normally 0 between
records. In that case reserve assumes a maximum-size record plus an extra
page. If that exceeds rcvbuf - rx_list_rmem, the function returns 0 before
reaching sk_wait_event().

With 4K pages, reserve is about 25 KB. An effective sk_rcvbuf of 16 KB holding
one small record of about 5 KB would then never sleep, although a second small
record would fit.

With 64K pages, reserve is about 131.6 KB, which is already larger than the
default tcp_rmem[1] of 131072. Would any blocking peek that has to wait for a
second record then return short with default settings?

Each repeated peek gets the same prefix immediately, where the old code went
to sk_wait_event(). The commit message limits this to requests for "more than
fits under the limit", which doesn't seem to match.

The reserve calculation in tls_sw_recvmsg() also adds a full extra PAGE_SIZE,
for a record whose length is already known.

[Severity: High]
Can a TLS peer use this early return, together with the rx_list_forced check
in tls_sw_recvmsg(), to make a peeking receiver spin?

The limit is applied to skb truesize, not payload. A 1-byte data record costs
at least one page plus the skb head, about 5 KB with 4K pages. With
sk_rcvbuf = 131072, ordinary charges fail after fewer than 30 such records.

If the application peeks for a 64-byte header with MSG_WAITALL, the following
calls would do this:

  record ready:
    tls_sw_recvmsg()
      is_peek && ctx->rx_list_forced
        reserve > rcvbuf - ctx->rx_list_rmem -> goto recv_end

  no record ready:
    tls_rx_rec_wait()
      reserve > rcvbuf - ctx->rx_list_rmem -> return 0

Neither path sleeps, so SO_RCVTIMEO doesn't slow the loop. Peeking never
lowers rx_list_rmem, so this lasts until the application consumes data or
raises SO_RCVBUF.

The effect is limited to applications that retry short peeks without
consuming. The commit message notes the repeated prefix, but not that a peer
can cause it with a few dozen bytes of plaintext.

> +
>  		ctx->empty_run = 0;
>  		released = true;
>  		add_wait_queue(sk_sleep(sk), &wait);
>  		sk_set_bit(SOCKWQ_ASYNC_WAITDATA, sk);
> -		ret = sk_wait_event(sk, &timeo,
> -				    tls_strp_msg_ready(ctx), &wait);
> +		ret = sk_wait_event(sk, &timeo, tls_strp_msg_ready(ctx), &wait);

[Severity: High]
What wakes the reader in tls_rx_rec_wait() if the limit or the receive window
changes after the checks above have passed?

The checks run once, before sk_wait_event() drops the socket lock, and the
wait condition only covers tls_strp_msg_ready(). Two sequences look possible
for a blocking MSG_PEEK with MSG_WAITALL or a large SO_RCVLOWAT and no
SO_RCVTIMEO.

In the first, another thread lowers SO_RCVBUF below rx_list_rmem.
__sock_set_rcvbuf() stores the value and tcp_set_rcvbuf() only adjusts the
window clamp, so there is no wakeup.

In the second, a small non-zero window passes the checks and the peer fills it
with part of a record. __tcp_select_window() can then return 0:

	if (free_space < (allowed_space >> 4) || free_space < mss)
		return 0;

The reserve and 15/16 checks don't consider rcv_mss. The partial record
doesn't wake the reader either, because tls_rx_msg_maybe_announce() returns
early:

	if (!READ_ONCE(strp->msg_ready) || strp->msg_announced)
		return;

The retained charge can't fall while the reader sleeps, so the window stays
closed and the rest of the record can't arrive.

The sleeping reader also still holds reader_present. Other blocking readers
wait in tls_rx_reader_acquire() and can't drain rx_list to reopen the window.

Can this hang until a signal, socket error or shutdown? Before this patch
rx_list wasn't charged, so retained plaintext couldn't hold the window closed.

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
this wait in tls_rx_rec_wait() also miss a wakeup when SO_RCVLOWAT is set?

net/ipv4/tcp_input.c:tcp_data_ready() compares only the unread ciphertext with
the full low watermark:

	if (tcp_epollin_ready(sk, sk->sk_rcvlowat) || sock_flag(sk, SOCK_DONE))
		READ_ONCE(sk->sk_data_ready)(sk);

It doesn't know about plaintext that tls_sw_recvmsg() has already decrypted
toward its target.

For example, with SO_RCVLOWAT = 100 and TLS 1.2 AES-GCM, an 80-byte record is
109 bytes of ciphertext and triggers the callback. The loop then has 80 of 100
bytes and sleeps here.

A following 20-byte record is only 49 bytes of ciphertext. Without memory
pressure, and with a window larger than rcv_mss, sk_data_ready isn't called
and the reader stays asleep although enough plaintext has arrived.

>  		sk_clear_bit(SOCKWQ_ASYNC_WAITDATA, sk);
>  		remove_wait_queue(sk_sleep(sk), &wait);
>  

[ ... ]

> @@ -1895,19 +2020,55 @@ int tls_sw_recvmsg(struct sock *sk,

[ ... ]

> +		if (is_peek && ctx->rx_list_forced) {

[Severity: Medium]
Can an ordinary non-peek partial read use up the single forced charge that a
later peek needs in tls_sw_recvmsg()?

The partially_consumed path reaches tls_rx_list_add() with retain set, the
same as a peek does. With an effective sk_rcvbuf below one record's truesize:

  recv() consumes part of record A
    tls_rx_list_add(..., retain = true)
      tls_rx_list_charge()
        ctx->rx_list_forced = 1

  recv(5, MSG_PEEK | MSG_WAITALL)
    process_rx_list() copies the last 2 bytes of A
    record B is ready, tls_rx_rec_wait() returns 1
    is_peek && ctx->rx_list_forced
      ctx->rx_list_rmem >= rcvbuf -> goto recv_end
    returns 2

rx_list_forced only clears once rx_list is empty, which a peek never causes,
so each later peek returns the same 2 bytes. Previously record B was decrypted
and the peek returned 5 bytes.

An application that needs to see a whole header before consuming it wouldn't
make progress unless it consumed the retained bytes or raised SO_RCVBUF.

> +			struct sk_buff *head = skb_peek(&ctx->rx_list);
> +			struct sk_buff *tail = skb_peek_tail(&ctx->rx_list);
> +			unsigned int reserve, rmem, rcvbuf;

[ ... ]

> +			reserve = SKB_TRUESIZE(0) + PAGE_SIZE +
> +				  PAGE_ALIGN(rxm->full_len);
> +			if (ctx->strp.copy_mode)
> +				reserve = max(reserve,
> +					      tls_strp_msg(ctx)->truesize);

[Severity: Low]
Should tls_rx_rec_wait() apply the same copy_mode adjustment as this check in
tls_sw_recvmsg()?

If tls_strp_read_copy() runs before the header is known, the anchor is sized
for a maximum record:

	need_spc = strp->stm.full_len ?: TLS_MAX_PAYLOAD_SIZE + PAGE_SIZE;

That gives a truesize of about 21 KB with 4K pages. If the header then sets
full_len to 5000, tls_rx_rec_wait() computes a reserve of about 12.9 KB while
this code uses about 21 KB.

When the remaining space is between those two values, the wait path decides
the record fits and sleeps, and the check here then refuses the same record.

The anchor itself is only retained through the device offload detach path.

> +			rmem = atomic_read(&sk->sk_rmem_alloc);
> +			rcvbuf = READ_ONCE(sk->sk_rcvbuf);
> +
> +			if (ctx->rx_list_rmem >= rcvbuf ||
> +			    reserve > rcvbuf - ctx->rx_list_rmem ||
> +			    reserve > INT_MAX || rmem > INT_MAX - reserve ||
> +			    !__sk_rmem_schedule(sk, reserve, false)) {
> +				goto recv_end;
> +			}
> +		}

[Severity: Low]
Is anything holding the memory that __sk_rmem_schedule() reserves here in
tls_sw_recvmsg() until the plaintext is charged?

Between this check and tls_rx_list_add():

  tls_read_flush_backlog()
    sk_flush_backlog()       can use the same forward allocation

  tls_rx_rec_done()
    frees ciphertext
      sk_mem_uncharge()
        sk_mem_reclaim()     can return it to the shared pools

Under memory pressure, sk_rmem_schedule() in tls_rx_list_charge() can then
fail with rx_list_forced already set:

	if (ctx->rx_list_forced || overflow) {
		ctx->rx_list_forced = 1;
		return true;
	}

The decrypted skb is still queued, but without socket or memcg accounting.
tls_rx_list_charge_tail() at the end of recvmsg can fail for the same reason.

This looks bounded to about one record per socket, since the next peek
rechecks the head and tail before decrypting more.

>  
>  		to_decrypt = rxm->full_len - prot->overhead_size;
>  

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can the
tls_rx_one_record() call that follows here in tls_sw_recvmsg() leak the
decrypted output skb?

In net/tls/tls_sw.c:tls_decrypt_sg(), ownership moves to darg->skb before the
hold, which can fail:

	darg->skb = clear_skb ?: tls_strp_msg(ctx);
	clear_skb = NULL;

	if (unlikely(darg->async)) {
		err = tls_strp_msg_hold(&ctx->strp, &ctx->async_hold);
		if (err) {
			err = tls_decrypt_async_wait(ctx);
			darg->async = false;
		}
		return err;
	}

If tls_strp_msg_hold() fails with -ENOMEM and tls_decrypt_async_wait() then
returns a decrypt error, only async_hold is purged, and that holds input
references.

tls_decrypt_sw() and tls_rx_one_record() return the error without freeing
darg->skb, and tls_sw_recvmsg() goes to recv_end without queueing or freeing
it.

> @@ -1941,7 +2102,7 @@ int tls_sw_recvmsg(struct sock *sk,
>  			DEBUG_NET_WARN_ON_ONCE(darg.zc);
>  			tls_rx_rec_done(ctx);
>  put_on_rx_list_err:
> -			__skb_queue_tail(&ctx->rx_list, darg.skb);
> +			tls_rx_list_add(sk, ctx, darg.skb, false, true);
>  			goto recv_end;

[Severity: Medium]
Is the order of tls_rx_rec_done() and tls_rx_list_add() a problem for
the receive window in tls_sw_recvmsg()?

When the strparser is not in copy mode, tls_rx_rec_done() releases the
ciphertext and lets TCP update the window before the plaintext is
charged:

  tls_rx_rec_done()
    tls_strp_msg_consume()
      tcp_read_done()
        tcp_eat_recv_skb()
          sock_rfree()          sk_rmem_alloc drops
        tcp_cleanup_rbuf()
          __tcp_select_window()
          tcp_send_ack()        may advertise the freed space
  tls_rx_list_add()
    tls_rx_list_charge()        sk_rmem_alloc rises again

With sk_rmem_alloc close to sk_rcvbuf, the ACK can offer space that the
retained plaintext is about to take. The commit message says the goal is
to stop retained records from reopening the window, so this seems to
leave part of the problem in place. The peer may then send data that
leads to tcp_prune_queue() or drops.

The same order is used for the put_on_rx_list path in tls_sw_recvmsg(),
and for records requeued by tls_sw_splice_read() and tls_sw_read_sock().

There is also a cost on the accounting side. sock_rfree() goes through
sk_mem_uncharge() and sk_mem_reclaim(), which gives back forward
allocation just before sk_rmem_schedule() needs it. Each retained record
can then cause an uncharge and recharge of protocol memory and the
memcg. The end label in tls_sw_recvmsg() does something similar by
calling sk_mem_reclaim(sk) right before tls_rx_list_charge_tail().

Could the plaintext be charged before the ciphertext is released, or
would counting both for a short time cause other problems?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
this path in tls_sw_recvmsg() return 0 on a connection that is still open?

If the peer sends an empty application data record followed by a non-empty
control record:

  empty data record
    tls_record_content_type() sets control to TLS_RECORD_TYPE_DATA
    record is consumed with chunk = 0, loop continues

  control record
    tls_record_content_type() sees a different type and returns 0
    record is queued on rx_list, goto recv_end

At that point err, decrypted and copied are all 0, so the final statement
returns 0 and the caller reads it as EOF:

	return copied ? : err;

The control record is still queued and the next receive would return it.

>  		}
>  
> @@ -1971,7 +2132,16 @@ int tls_sw_recvmsg(struct sock *sk,
>  put_on_rx_list:
>  				decrypted += chunk;
>  				len -= chunk;
> -				__skb_queue_tail(&ctx->rx_list, skb);
> +				if (tls_rx_list_add(sk, ctx, skb, false,
> +						    !async || is_peek)) {
> +					async_retry = async && !is_peek;
> +					goto recv_end;
> +				}

[Severity: Medium]
Can this make an ordinary non-peek async read in tls_sw_recvmsg() return
short while more records are ready?

The main receive loop continues past the target as long as a record is
available:

	while (len && (decrypted + copied < target ||
		       tls_strp_msg_ready(ctx))) {

The async_retry test only checks decrypted + copied < target. Without
MSG_WAITALL and with the default SO_RCVLOWAT, target is 1, so draining a
single data record is enough to skip the jump to recv_again. The call
then returns with len > 0 and tls_strp_msg_ready(ctx) still true.

This is reached whenever the new charging ends an async batch early. For
non-peek async records tls_rx_list_add() is called with retain false, so
it returns true if the record doesn't fit under sk_rcvbuf or if
sk_rmem_schedule() fails. Either case goes to recv_end and waits in
tls_decrypt_async_wait().

Under memory pressure, that can reduce the async pipeline to one record
per wait. Before this patch, all ready records up to len were submitted
before a single wait.

The data is still correct, but TLS 1.2 readers with an async AEAD and no
zero-copy, for example kvec readers, would need more recvmsg() calls and
more synchronous waits for the same amount of data.

Should the retry condition also include tls_strp_msg_ready(ctx), to
match the loop? And do non-peek async records need to be limited by
sk_rcvbuf at all, given that they are normally drained before the call
returns?

[Severity: Medium]
Will the existing peek_and_splice selftest in
tools/testing/selftests/net/tls.c still pass on systems with 64K pages?

It sends four 4096-byte records and expects a peek across three of them:

	EXPECT_EQ(recv(self->cfd, mem_recv, chunk * 5 / 2,
		       MSG_WAITALL | MSG_PEEK),
		  chunk * 5 / 2);

With 64K pages, alloc_skb_with_frags() adds a full page to truesize, so each
record is charged about 66.5 KB. The test doesn't set SO_RCVBUF, so sk_rcvbuf
starts at the default 131072.

The first record is charged normally. The second exceeds the remaining 64.5 KB
or so and takes the forced charge, so tls_rx_list_add() returns true and
tls_sw_recvmsg() goes to recv_end. The peek then returns 8192 instead of
10240, even though all the records are ready.

The posted testing covers x86_64 only, so this case wouldn't have been
exercised.

> +				if (ctx->rx_list_rmem >=
> +				    READ_ONCE(sk->sk_rcvbuf)) {
> +					async_retry = async && !is_peek;
> +					goto recv_end;
> +				}

[ ... ]

> diff --git a/tools/testing/selftests/net/tls.c b/tools/testing/selftests/net/tls.c
> index 59e403b5f12cf..fd85d13d8b8eb 100644
> --- a/tools/testing/selftests/net/tls.c
> +++ b/tools/testing/selftests/net/tls.c

[ ... ]

> @@ -889,6 +900,39 @@ TEST_F(tls, splice_to_pipe)
>  	EXPECT_EQ(memcmp(mem_send, mem_recv, send_len), 0);
>  }
>  
> +TEST_F(tls, peek_rmem)
> +{

[ ... ]

> +	ASSERT_EQ(send(self->fd, buf, sizeof(buf), MSG_DONTWAIT), sizeof(buf));
> +	ASSERT_EQ(recv(self->cfd, buf, 1, MSG_PEEK), 1);
> +	retained = tls_rmem(_metadata, self->cfd);
> +	EXPECT_GE(retained, before + sizeof(buf));
> +
> +	for (i = 0; i < 8; i++) {
> +		ASSERT_EQ(recv(self->cfd, buf, 1,
> +			       MSG_PEEK | MSG_DONTWAIT), 1);
> +		EXPECT_EQ(tls_rmem(_metadata, self->cfd), retained);
> +	}

[Severity: Low]
This isn't a bug, but could peek_rmem in tools/testing/selftests/net/tls.c
also cover the limit itself?

The test sends one record and peeks 1 byte at a time. Each peek in the loop is
satisfied by process_rx_list(), so tls_sw_recvmsg() jumps to end before
reaching the decrypt loop and nothing new is retained.

The test would still pass if any of these were broken or removed:

  - the cumulative rx_list limit
  - the one forced record rule
  - the recheck before decrypting another peeked record
  - the retention_bound early return
  - the receive window update

The final check reads only sk_rmem_alloc, which sock_rfree() maintains, so an
error in rx_list_rmem would also go unnoticed.

Would a case that retains several records and compares the total with
sk_rcvbuf be possible?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but the
recv_peek_multiple_records test in the same file has a comment that doesn't
match the code:

	/* MSG_PEEK can only peek into the current record. */

tls_sw_recvmsg() retains successive records while peeking, and the adjacent
recv_peek_large_buf_mult_recs test peeks across two records. The first peek in
recv_peek_multiple_records is short only because it requests
strlen(test_str_first) bytes.

Could the comment be corrected?

[ ... ]

> @@ -1844,6 +1879,92 @@ static void tls_rx_reader_unlock(struct sock *sk, struct tls_sw_context_rx *ctx)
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
> +	if (skb->sk)
> +		ctx->rx_list_rmem += skb->truesize;
> +
> +	return failed;
> +}
> +
> +static bool tls_rx_list_charge_queued(struct sock *sk,
> +				      struct tls_sw_context_rx *ctx,
> +				      struct sk_buff *skb)
> +{
> +	bool failed = tls_rx_list_charge(sk, ctx, skb, true);
> +
> +	if (skb->sk)
> +		ctx->rx_list_rmem += skb->truesize;
> +	return failed;
> +}
> +
> +static struct sk_buff *tls_rx_list_dequeue(struct tls_sw_context_rx *ctx)
> +{
> +	struct sk_buff *skb = __skb_dequeue(&ctx->rx_list);
> +
> +	if (skb && skb->sk)
> +		ctx->rx_list_rmem -= skb->truesize;
> +	return skb;
> +}
> +
> +static void tls_rx_list_charge_tail(struct sock *sk,
> +				    struct tls_sw_context_rx *ctx)
> +{
> +	struct sk_buff *skb = skb_peek_tail(&ctx->rx_list);
> +
> +	if (skb && !skb->sk)
> +		tls_rx_list_charge_queued(sk, ctx, skb);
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

[Severity: Medium]
Should tls_sw_splice_read() and tls_sw_read_sock() also call
tls_rx_list_charge_tail() before they return?

When rx_list_forced is already set and another charge fails,
tls_rx_list_charge() returns without charging and tls_rx_list_add()
queues the skb with skb->sk == NULL. tls_sw_recvmsg() retries the charge
for such a tail at its end label, but the other two readers don't.

With a charged head and an uncharged tail on rx_list:

  tls_sw_splice_read()
    tls_rx_list_dequeue()      rx_list_rmem drops to 0
    tls_rx_list_free()
      consume_skb()            head is uncharged
      __tcp_cleanup_rbuf()     window may reopen
    return                     tail is still uncharged

tls_sw_read_sock() does the same if desc->count reaches 0 before the
tail is read. The remaining plaintext then stays outside socket and
memcg accounting, although freeing the head may have made enough room to
charge it normally.

tls_sw_recvmsg() has a smaller ordering problem. process_rx_list() calls
__tcp_cleanup_rbuf(sk, 1) after freeing charged records, before the end
label charges the tail. The window can therefore be calculated, and an
ACK sent, without counting that record.

This is limited to the uncharged tail and needs memory pressure or a
full rx_list to set up, but it is the kind of unaccounted plaintext the
patch is meant to prevent.

Would it work to retry the tail charge in one common place, after
charged records are freed and before __tcp_cleanup_rbuf() runs?

[Severity: Medium]
Does a partially consumed record need to be charged on every pass
through this loop in tls_sw_read_sock()?

If desc->count is still non-zero, the next iteration takes the same skb
straight back off rx_list with tls_rx_list_dequeue(). The charge isn't
needed in that case, but it still goes through sk_rmem_schedule() and
may take the forced path, which sets rx_list_forced.

svc_tcp_recv_actor() in net/sunrpc/svcsock.c can trigger this. When a
non-final RPC fragment ends in the middle of a TLS record, it returns
less than the full length and normally leaves desc->count non-zero.

The tls_rx_list_free() calls in the same loop have a related cost. For
each charged skb they call:

	__tcp_cleanup_rbuf(sk, 1);

While the window is at most half of window_clamp, each call runs
__tcp_select_window() and can send another window update ACK. Draining
several charged records can therefore send several ACKs where one would
do. process_rx_list() in this patch and __tcp_read_sock() both do the
cleanup once on exit.

Before this patch the loop only used consume_skb() and
__skb_queue_head(), so this is new work in the receive path for
NFS over TLS and other read_sock users.

Could the charge be delayed until the loop is about to exit with the
record still queued, and the window cleanup be done once at
read_sock_end?

[Severity: Medium]
Can tls_rx_list_charge() enter memcg direct reclaim from a storage
receive worker here?

sk_rmem_schedule() and sk_forced_mem_schedule() both charge the memcg
with gfp_memcg_charge(), which only looks at the calling context:

	return in_softirq() ? GFP_ATOMIC : GFP_KERNEL;

It ignores sk->sk_allocation and SOCK_MEMALLOC, and the forced path adds
__GFP_NOFAIL. Unless PF_MEMALLOC is set, try_charge_memcg() can then
reclaim with IO and FS allowed, or reach mem_cgroup_oom().

nvme_tcp_alloc_queue() sets sk_allocation to GFP_ATOMIC and calls
sk_set_memalloc(), and the socket inherits the memcg of the connecting
task. With kTLS the receive side looks like this:

  nvme_tcp_try_recv()      WQ_MEM_RECLAIM worker, lock_sock() held
    tls_sw_read_sock() or tls_sw_recvmsg()
      tls_rx_list_add()
        tls_rx_list_charge()
          mem_cgroup_sk_charge() with GFP_KERNEL

If that memcg is at its limit, reclaim could end up waiting for IO that
needs this same queue to make progress. nvme_tcp_try_send() uses
memalloc_noreclaim_save(), but nvme_tcp_try_recv() does not.

Swap over NFS with TLS looks similar, because
xs_stream_data_receive_workfn() only uses memalloc_nofs_save().

Before this patch, putting a record on rx_list did not charge anything,
so these paths had no memcg charge at this point.

__sk_backlog_rcv() wraps receive processing for SOCK_MEMALLOC sockets in
memalloc_noreclaim_save(). Would the same be suitable around the
charging in TLS, or should the callers be responsible for it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-tls-peek-rmem-v11-v11-1-f2f0400f0f54%40certik.com
