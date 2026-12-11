Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959475;
	b=jL+7fXxIPW3K75lulkxJHUtYGjv6GpysoVh53P1HU7hDpN76hButLFqZoJ7+fY1zAkj1
	 tZ1GEZxlaCdxw5xFR608Wp/mfmlDosXX/EhZRayeP5h9t3bEc9JDPde0oIEe61urgRIN1
	 8EUSIBalymlHoctTeU4fZHM/2O0/U13KHOJHY8Xu9tmBtJ+mhHlNbQOnw/LIIN5Ix4pvf
	 gLph7sJNDhFLHpzUZ+Ps4pfGHt3CEE5HPpfdxpMJui8MWg0RXjLT0hBZYCt80dLCeIsUn
	 7h2PBu1nJFO6pcsxef+bu/LK9nI9GBG5lHBQocxlOwqo+Eih5Tsnzx5ZTtUDo5LauGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959475;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J/v6wmn45LmTsVVjaaajvoIc0i34l3keUW4aqKQLf2A=;
	b=aJ8RnpIu/xBkFegxI//g1b4d2qL9oorTUnjlk0ktErr9sPnuwUAcOZTuJsVlJ6w82tbN
	 qWmaYD6rqc2fDPQXUkCpams+fL8U8FYaj/tCRZxb+P7vq3A0/aNkuIP1sMpBFrkqlJpiF
	 Gwl/Jh09CV4Qg8YWRVT7qxkLWi8ceMR9vVEQ8ofcGyZas94jEPEu1HRkHfiRWvfbGV+OT
	 DM1pZ+Km63+f1bcQ8mhpfavMPUrUAgMmbaIbBxamd6BTOeRcVPKBy5k3RCPE8kBMOB3AW
	 V4GTsEWkawnDK1rLWTJTscUQzn4afN81JwkEC9sBdv5L6gmgVOjhwzDfmb5Z6fRIhWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kmLRykcW;
	arc=none smtp.remote-ip=95.215.58.151
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571B5606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 03:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571B5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kmLRykcW
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DMbxwl9P2rNAIkYtLzXfJzXgStA+SDRxzeSqCmektfM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796959471; v=1; x=1797564271;
 b=kmLRykcWxvCl9R83zujMyuKvTBOvWXfmF/NbD1sgg2GLNzUUQsa+x1ikwMxVI4B9CMCQckgF
 4AKGodEcBYF2PpjFEK2ExvgL1qfyqawN/Qq/WSe4aCQVdAgRVGVlx4QH+sVZH3aFZWr1X7sjDaZ
 66boEMKsEytvgcpHXTl7HNwM=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 178e9abf7c551ed7;
	Fri, 11 Dec 2026 03:24:31 +0000
X-Mizu-Trace-ID: 178e9abf7c551ed7
X-Migadu-Flow: FLOW_OUT
Message-ID: <2efc76f8-ebd0-477a-a144-b8f4ed0013f8@linux.dev>
Date: Fri, 11 Dec 2026 11:24:23 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v1 1/2] tcp: do not queue post-FIN segments in
 tcp_rcv_state_process()
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S . Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208085242.826100-1-xuanqiang.luo@linux.dev>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261208085242.826100-1-xuanqiang.luo@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:52 PM, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
> received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> past it.
> 
> tcp_rcv_state_process() currently only ignores segments with
> !before(seq, tp->rcv_nxt) in these states and falls through to the
> TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> 
>   after(end_seq - th->fin, tp->rcv_nxt)
> 
> An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
> payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
> tcp_data_queue() then treats it as a partial overlap, queues it after
> the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> 
> Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
> non-zero after EOF and causing __tcp_close() to see unread data and send
> an RST (LINUX_MIB_TCPABORTONCLOSE).
> 
> Per RFC 9293 section 3.10.7.4, also ignore segments with
> after(end_seq, tp->rcv_nxt) in these states. Call tcp_data_queue()
> directly when seq < tp->rcv_nxt && end_seq <= tp->rcv_nxt so pure
> retransmissions (such as retransmitted FINs) still trigger D-SACK and an
> immediate ACK, without falling through to TCP_FIN_WAIT1/TCP_FIN_WAIT2
> (where subtracting th->fin is still needed for the peer's initial FIN).
> 
> Note that overlapping segments carrying new payload past tp->rcv_nxt in
> these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> seq >= tp->rcv_nxt segments.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> ---
> This issue was flagged by Sashiko as a pre-existing bug when reviewing
> an earlier posting ("tcp: avoid a stack canary in tcp_rcv_established()"):
> https://lore.kernel.org/netdev/20261124130631.1886963-6-xuanqiang.luo@linux.dev/
> 
> Reproduced on an unmodified kernel and verified fixed with the packetdrill
> selftest in patch 2.
> 
>  net/ipv4/tcp_input.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index 50c0da17923e..5215d99a5e54 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -7485,7 +7485,11 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
>  	case TCP_CLOSE_WAIT:
>  	case TCP_CLOSING:
>  	case TCP_LAST_ACK:
> -		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt)) {
> +		/* A FIN has already been received; ignore segments at or
> +		 * extending past tp->rcv_nxt.
> +		 */
> +		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt) ||
> +		    after(TCP_SKB_CB(skb)->end_seq, tp->rcv_nxt)) {
>  			/* If a subflow has been reset, the packet should not
>  			 * continue to be processed, drop the packet.
>  			 */
> @@ -7493,7 +7497,9 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
>  				goto discard;
>  			break;
>  		}
> -		fallthrough;
> +		tcp_data_queue(sk, skb);
> +		queued = 1;
> +		break;

I think this hunk is redundant.

With the new condition, a segment that gets here must have
seq < rcv_nxt && end_seq <= rcv_nxt, so in TCP_FIN_WAIT1/TCP_FIN_WAIT2

	  after(TCP_SKB_CB(skb)->end_seq - th->fin, tp->rcv_nxt)

is always false, and it ends up in tcp_data_queue() anyway.

So we can keep the fallthrough, right?

>  	case TCP_FIN_WAIT1:
>  	case TCP_FIN_WAIT2:
>  		/* RFC 793 says to queue data in these states,
> 
> base-commit: 39920e20d7e3adea0ae70955bd7984d7f54c9c16

