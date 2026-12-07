Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645345;
	b=KugjYjCGlvMbPb+Naf9/ex4fKa3vA4nev5la1Dl2xPuK8cVnOGBlxWWC0nyLDCWoHLyf
	 BH6vMSrQAKD5xhyMZqAMfYRuoIZBdlmFW1Eh0VYesgO3fA88E3cjtAuTjkfwQEpnCyafP
	 lSmHK0Pr6iBrFP9g3YVmKHIa5Juj/6+VZltqKfNGd3TO1eYs8+nAjChYPKa2ueQheKKvd
	 F72kCgkR0NXzEfd/3OBNfIqyhnrzz2walD7/fD/TinrQj+Ga7nsi/rKLiJMhq2sfDnQ6Q
	 rGB5xxzXdzhLVCUbdpk2L6W4xNR+/Rqplmt0YtfzSQuHj8NMhUvzmz6NfuEjYM+CbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645345;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=w1iW8xexc0yHslr51SVlcigJUyNiUwdeOEE5clO0q0g=;
	b=PXu3wlPgtE5L33/QYQJeP5zClGiFs59rFwZLYgTFS3f2/Ul5uHEqeq8efLTwBjw6x3XE
	 +/zftWqHvSFkDoKMA1+ilATSAEjz7eGTYlGjxjnh0+RThqcd89nX1+PBpsH9xQlTXwIOv
	 TJqxvpkdxVKWDLXKGAZWtc4J2e0+8Pw4UgKRO6OVrmr04xcTbGOwWFJYeC1s4MUUD7gwQ
	 gcoSceKhalMId2MT6O44tbZ8TQvhDt8Q3hJg0USYv6GsmuYR08cL+OVGzORCSIB00FPk1
	 R+LToQ7M2Uf2/Cg1D12Y1SnYEOAyvMFgJpg1iz/A4s3+m/YG8hfGp9jFQgLRYj2IlGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DipEd9hI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC7D606A31F
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 12:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DipEd9hI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796645344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w1iW8xexc0yHslr51SVlcigJUyNiUwdeOEE5clO0q0g=;
	b=DipEd9hIDu8PLqE2NES2UYDvkl5HhvEcn5wAk7PgmmUl1P51uW63NKhD2OsuljLKAazHWa
	25VySCICvVDz0NhHvx+kq2KEoWBDkkrakWHYtUo79PnMpZk99hRwY9x28Lkmi+3bBP6jTl
	zN8I09XqiK+jhOrlQo2kyikHS5yPsL4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-662-V1ujho78Ofah6zCJR063dw-1; Mon,
 7 Dec 2026 12:08:56 +0000
X-MC-Unique: V1ujho78Ofah6zCJR063dw-1
X-Mimecast-MFC-AGG-ID: V1ujho78Ofah6zCJR063dw_1796645334
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 59C931944D08;
	Mon,  7 Dec 2026 12:08:54 +0000 (UTC)
Received: from pabeni-thinkpadp1gen8.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 69C791955D9B;
	Mon,  7 Dec 2026 12:08:50 +0000 (UTC)
From: Paolo Abeni <pabeni@redhat.com>
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org,
	john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	vakul.garg@nxp.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	security@kernel.org
Subject: Re: [PATCH net v2] tls: charge decrypted records held on rx_list to the socket
Date: Mon,  7 Dec 2026 13:08:45 +0100
Message-ID: <20261207120845.50000-1-pabeni@redhat.com>
In-Reply-To: <20261128-ktls-peek-v2c-v2-1-93d0d386a693@certik.com>
References: <20261128-ktls-peek-v2c-v2-1-93d0d386a693@certik.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
Full review at: https://netdev-ai.bots.linux.dev/sashiko/
---
--- Patch [1]: [PATCH net v2] tls: charge decrypted records held on rx_list to the socket ---
commit 436780cdbcbb452ef7c743a391b67b0a94ecb244
Author: Dickson Wu <dickson.wu@certik.com>

tls: charge decrypted records held on rx_list to the socket

This patch charges decrypted TLS records kept on ctx->rx_list to the
socket through a new tls_rx_list_add() helper. The helper uses
skb_set_owner_r() and falls back to sk_forced_mem_schedule() when
sk_rmem_schedule() fails, and tls_sw_recvmsg() then stops decrypting
for that call. It also exports sk_forced_mem_schedule() and adds a
splice selftest.

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 226e0f176fdc8..3b8ab2106c429 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c
> @@ -1826,6 +1826,25 @@ static void tls_rx_reader_unlock(struct sock *sk, struct tls_sw_context_rx *ctx)
>  	release_sock(sk);
>  }
>  
> +static bool tls_rx_list_add(struct sock *sk, struct sk_buff_head *list,
> +			    struct sk_buff *skb, bool head)
> +{
> +	bool forced = false;
> +
> +	if (!skb->sk) {
> +		forced = !sk_rmem_schedule(sk, skb, skb->truesize);
> +		if (forced)
> +			sk_forced_mem_schedule(sk, skb->truesize);

[Severity: Medium]
[Finding: main-2-2]
[Sources: opus-5-5]

The comment above sk_forced_mem_schedule() in net/ipv4/tcp.c says:

 * In general, we want to allow one skb per socket to avoid hangs
 * with edge trigger epoll()

TCP's own receive-side caller forces only when the receive queue is
empty:

net/ipv4/tcp_input.c:tcp_data_queue() {
    ...
			if (skb_queue_len(&sk->sk_receive_queue) && skb->len) {
				reason = SKB_DROP_REASON_PROTO_MEM;
				NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPRCVQDROP);
				goto drop;
			}
			sk_forced_mem_schedule(sk, skb->truesize);
    ...
}

tls_rx_list_add() forces whenever sk_rmem_schedule() fails. It does not
check whether ctx->rx_list already holds records. tls_sw_recvmsg()
stops after a forced add, but only for the current call.

What stops a MSG_PEEK reader from simply calling again?

On the next call, process_rx_list() peeks without consuming and the
loop decrypts the next ready record. sk_rmem_schedule() fails again,
and another record is charged with gfp_memcg_charge() | __GFP_NOFAIL
past memory.max or tcp_mem[2].

If that repeats, the overshoot per socket looks bounded only by the
window closing once sk_rmem_alloc reaches roughly sk_rcvbuf. sk_rcvbuf
can autotune up to tcp_rmem[2]. That is about sk_rcvbuf per socket
rather than one skb, and it grows with the number of sockets.

The patch is meant to keep this memory within the reader's memcg and
the TCP limits. Should the forced path apply only when rx_list is
empty?

> +		skb_set_owner_r(skb, sk);

[Severity: Medium]
[Finding: main-1-0]
[Sources: opus-5-5]

Can rx_list now close the TCP receive window with nothing to reopen it?

skb_set_owner_r() adds the record's truesize to sk->sk_rmem_alloc.
tcp_space() subtracts that from sk_rcvbuf when it computes the
advertised window.

When rx_list is drained in process_rx_list(), tls_sw_splice_read() or
tls_sw_read_sock(), the memory comes back through consume_skb() ->
sock_rfree(). That only decrements sk_rmem_alloc and uncharges. It does
not send a window update.

In net/tls, tcp_cleanup_rbuf() is reached only through tcp_read_done()
and tcp_read_sock() from tls_strp.c, for example:

tls_strp_msg_consume()
    tcp_read_done(strp->sk, strp->stm.full_len)
        tcp_cleanup_rbuf(sk, len - left)

Those paths run only when the strparser consumes data from the TCP
queue.

Suppose a large MSG_PEEK pins enough records on rx_list for
__tcp_select_window() to compute a zero window, and a normal recv
follows:

tls_sw_recvmsg()
    process_rx_list()
        consume_skb()      /* sock_rfree(), no ACK sent */
    tls_rx_rec_wait()      /* sk_receive_queue empty, sleeps */

Wouldn't the reader then wait until the sender's persist timer sends a
zero-window probe? That takes at least one RTO and can back off
towards TCP_RTO_MAX.

Before this patch, rx_list memory did not affect the TCP window. The
commit message covers socket, tcp_mem and memcg accounting, but it
does not mention the receive window or a window update.

Does something need to send a window update when charged rx_list
memory is released?

> +	}
> +	if (head)
> +		__skb_queue_head(list, skb);
> +	else
> +		__skb_queue_tail(list, skb);
> +
> +	return forced;
> +}

[ ... ]

> @@ -1953,7 +1972,8 @@ int tls_sw_recvmsg(struct sock *sk,
>  put_on_rx_list:
>  				decrypted += chunk;
>  				len -= chunk;
> -				__skb_queue_tail(&ctx->rx_list, skb);
> +				if (tls_rx_list_add(sk, &ctx->rx_list, skb, false))
> +					goto recv_end;

[Severity: Medium]
[Finding: main-1-1]
[Sources: opus-5-5]

Does this early exit also affect non-peek readers that use async
crypto?

Once async is set, every non-empty record takes the
"if (async && chunk)" branch and ends up at put_on_rx_list. If
sk_rmem_schedule() fails, tls_rx_list_add() returns true and the loop
jumps to recv_end.

For !is_peek, recv_end drains those records straight away:

		else
			err = process_rx_list(ctx, msg, &control, 0,
					      async_copy_bytes, is_peek, NULL);

So the record does not stay on rx_list, but decryption still stops.

Under memcg or tcp_mem pressure, a blocking recvmsg(MSG_WAITALL) on an
async-capable TLS 1.2 socket would then return short after one record.
There is no signal, error, EOF or change of record type to explain the
short read. Is that intended?

The same path also forces a __GFP_NOFAIL memcg / tcp_mem charge past
the limit, for a record that is freed before the call returns.

The commit message says:

    With async crypto, a record can be queued and charged
    briefly before the same call drains it.

It does not mention the short return.

Could the forced/stop logic be limited to records that actually stay on
rx_list, i.e. is_peek or partially consumed?

>  				if (unlikely(control != TLS_RECORD_TYPE_DATA))
>  					break;
>  				continue;

[ ... ]
-- 
This is an AI-generated review.

