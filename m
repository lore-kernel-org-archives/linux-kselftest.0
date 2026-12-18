Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600329;
	b=ExIdLNg/Vy7Np4M4v+VNIMYRVLTdzUkqgkDBBSMyinp5dp8uW8xRK/PghIAaadPpKKjz
	 1Sv+NHPeVZA8kf7p5WQUXYXTvbDRJMaWFp9Upa3Q+lERCowDyEwPXP/Se6DaGe7atROG1
	 xStPySrvUMo+E6ZW+GYKGoRgScLomWG7UhJqWcj1HM86OA9jUv49HToyRD6MxZWAW5p86
	 hRFosIZRNLKod3tHIll3iBMhs4O659bq9RQcMtOcQJ4q7EvrBRfo6Gtbq/PSC/pvavus0
	 JNBbp2B0uG7wKn/EbDBxmGi7G+f+3IOmOz5tr0EjtvLdCkWI/W5RHz9PjP/oUPntpfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
	b=s/VKmQ5Mqyq0FYPR0/2q7gmlWleIIPkrWd7UoWlCZS5uBEe/HAQz41+/7L6YubwVcJpB
	 /87vjTaOqCm+Ij6/1utQK1sjavsspoUhsrNK770t57oyfL2kzOJFCSwcKjaLzLIT156zH
	 LhXVX5/KKlVMq85c7ZVtbBAs3Wq2/RoTbYHiMMBGnZTGQOoPzPpAXjfS0YkmM1ZsT2IdW
	 quZLxENg2B3pvc9C7fSZu2KQvwWmp9Cj1TSk8i3ng0Gq/ddCnk4/iKSP1Y0IiOU70pC25
	 XN/OHjCZnuwcDxyVq8JyGj5stChfK6BmVaQGvxu/mY5jdwGOyiu9T8HOrNn4NIUgXMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C5sdf0Bh;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F0A606A331
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F0A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C5sdf0Bh
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f540ba08b3so17538375ad.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 05:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600329; x=1798205129; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
        b=C5sdf0BhUjc0my0bxqW0XGPlp1GUEo00OC8SFKdZJHAsN3d5aLFLyyQFWvpgu5yW3w
         /fihTS3BT/8YPrRY89xciZ1o/PE3Rbo8XJo+k+cgAfZ324QttRNGqPnn5KwE5mMvQkha
         rwkv99S4pc6Z8O6vy1SseukukhgyT8zaQFsDwyfkYp1craKdgf/9SRX5eYqL/BVnQkWH
         7SOcLqJ6gEP6NEopFbN/tWyP/RUpOL32n+P1gYf+KqNgS93LvIinwRClDZ2g9c+gwOK4
         YBAW1Kp7kP7U6XZ+x/ewYcZRmqOLWsZx4aILSC5kBf94hKgvemBSGgMbh8kN3n8GquRJ
         ixfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600329; x=1798205129;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
        b=0FtUSf37NqheiCTFiJ47bgYL71UuMathGRxXa0FC/9pSeoqIDvPDYFU9+703DS6tOp
         De/SLLD+QZTJBrZ7j53dw6nTlVgQRHX2kt4XcSOOiLbwi2b4Kams349QbcZENl/llsRy
         6sud9OgQ8Uyc9eXKLBU/bfk4vN5t98pf5TwQc7TYcdjkKGWaTHPtHi7wyMM0bNjGA4no
         SiemYvnEXLGGs2ZwCeen3SF42pjXK7fwul9QeBDXlYcCzsZ+/ocNiuxiWdQZPWfpiQ82
         E/JhnMZNWZTM7DUVRW1qUDkh6QQr6kd/SJZiKUz6xV6x6dd6qQyw3KUsHoIvZxLjS9TF
         /vew==
X-Forwarded-Encrypted: i=1; AL+hErE0iwJr1mTsFMXc1F2nH3mzCPGyQuITEsAQlZezL5n5sFPO+pTHj5eL5huG8bHo0TZrTtWuudhZ1kbabC/pryg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Mc4I/41iUZDTbzacAuMTbI5UJTiBdXK24yECUMIpV8VnTRyg
	Mf+54U28vo8G3+V5ciNKHpYQZsbFawabUoPp5YW1TJNL1CDcPwVFFry2AtqYXDEO1JVtYr+4XFZ
	dCrJmOQ==
X-Received: from ploz23.prod.google.com ([2002:a17:902:8f97:b0:2ef:dfba:4d60])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:32ce:b0:2f0:4168:fb35
 with SMTP id d9443c01a7336-2f548eb9274mr50810715ad.11.1797600328468; Fri, 18
 Dec 2026 05:25:28 -0800 (PST)
Date: Fri, 18 Dec 2026 22:25:28 +0900
In-Reply-To: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
Message-ID: <ayU0PZXA9siWI-gE@google.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, 14 Dec 2026 15:20:27 +0900, Xuanqiang Luo wrote:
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
> after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> (seq < tp->rcv_nxt and end_seq <= tp->rcv_nxt, such as retransmitted
> FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK and
> an immediate ACK.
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

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
