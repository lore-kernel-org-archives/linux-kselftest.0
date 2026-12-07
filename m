Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654533;
	b=Kbm99ESSH31mPtrxNq56dO8Jft2pKl7Gr1968sVkOcB3Xab/Zez7giqhaFXX9BAYMrzo
	 4O5H/cHmyaQo5Kj9OHvzRZ8mzt/TLbcddl+v15mgw5Oy4kIV7wmVGyteTO9lEWpdIX1xM
	 TtCj3WLsbOrkDJ7bC6QRVTVo2Hrj3IW6HbT93L2t1G1+pCcfneuYKHksbuYfX+VR2Oda6
	 9nEx7TNHwIEZECSAf3c/eM9WV35zztDsrELqOOo3rtZmmrP7QFn2N+8fVpUo79uvhb0vd
	 n0lSbiRO8RD5HaIC2DyiB6ea8NnwHKnk5YvutxJhj5H8iipB4eO8L3Oi/SSuDjlEC2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M/bMGAsfpLcNQkHS62jscySwp/nKPZYke9n4iXYG6GY=;
	b=lZb0xoaQ5DjaeN6O01cJ8vchpgAyMPAxgEvDywjPK/CC4tfkl9pEp0VtOzFT2VJCM8t9
	 ClS+RFtQU7QCwERN7kx1lR4mbhBbrMkcHRuCIgje8WheMC5MLT3lU5TLp+YnceaRjQLCM
	 EAWuIkKW5+zxECG937YTjeUMER6EKjCAm3e69biyBKKtVHe/7nBb7uKn3miEWEGwwdk0t
	 3afxIACOaS8GVa43/ZJN/URQUB2ILSFcERsj9PT6QlGin6Hjfm/Jb2HiLqi6fYYgdF4oR
	 i0NnKGvdT0iy0zcTS4e8TeuDYVbeOO7Jx5z9qoUVojk+8lY4g/i2nROLnwavz4wMB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JlmZtVAk;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E78606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 14:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E78606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JlmZtVAk
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so45424275ad.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 06:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654532; x=1797259332; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/bMGAsfpLcNQkHS62jscySwp/nKPZYke9n4iXYG6GY=;
        b=JlmZtVAkKJyo9Vy2AhhHhS2oby9D4GB77IL9N6qaNHBAdvusBNQyoWyk8Qn3fqR/Vg
         U3eE29RgUJuzY4YBF01SwqWRtrFXlEgEucpbFOVVbZ6ZyXvCTJfOkWtEzrQDv7MYm2qH
         Op3dzELUkmBl5jpzOUz4Ldh+GPH1g8OQ+k9TOBRfYPB8f5vIeLAizYOSE64d0imr7fMu
         wz78JjfpZAz7aKT//Jg7J5mfewzaAx0dkVfTIyGE4q2EMHp6sTLZxIKSJhqNJddFaFcM
         Co9txNTafqS93q02A2Xs65ntEn95TF0AsoReXAsD8RjX+WkTPgimTaRuRQjE1+qOQx0v
         BsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654532; x=1797259332;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/bMGAsfpLcNQkHS62jscySwp/nKPZYke9n4iXYG6GY=;
        b=iXExCTz4GGU94oQj6G0JElK7fnLinW/7dBnG0DDCdZK1WtVohP/b+LSaxvRESJPyG7
         33L6A6CJwkJLoq0CtT9C4dejZhv/IDxBnXZG2n29WPuAI/nbxtioFou9PubuOmdw/nWO
         42XobM5Vt9zv9vfdnpAmYz0n7JxR0R2y7qfGFCmNzlViW1BjWCVpaPGWqXu0pUG7vhAi
         k37H7lq454mAhkqp1qYJWmUd2eBnPgvV/8/p7Ur3tby7gyDfTkv9F74Ln/u/44Lpx0od
         NI3STU+2oYmruZBux1RyWcHoq3vr6OA/NrHjCN9okvBsIdEs93NtnW61GhgRiAcJzihy
         zuGw==
X-Forwarded-Encrypted: i=1; AL+hErGPxcQOmY1R90HvBq1fRvMeAcE+WoSTFJS2zSOgeBa3wjva8aw7qbDldIO/DEWoLME64USBxpExXnWuTLMjrEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeHFXf/tsg3Jw99MbSsbfP7sUASU21ht0x6aCnIdg1SeadvDPM
	pseSKTaBC1RXSIMj8B8YXdNzmXv+Kpc0Y15NJstmN3U4yt8ejAq0ku5L2a5nPpWeApvwmvUzQPh
	aaHv7eA==
X-Received: from plblo5.prod.google.com ([2002:a17:903:4345:b0:2e8:bfd5:b889])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:3c68:b0:2ef:e25e:e13c
 with SMTP id d9443c01a7336-2f1b9e789e2mr106013065ad.5.1796654531886; Mon, 07
 Dec 2026 06:42:11 -0800 (PST)
Date: Mon, 7 Dec 2026 23:42:11 +0900
In-Reply-To: <20261204054107.96092-2-tavip@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204054107.96092-1-tavip@google.com> <20261204054107.96092-2-tavip@google.com>
Message-ID: <axbDfJb__Kxu53M9@google.com>
Subject: Re: [PATCH net 1/3] tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 05:41:05 +0000, Octavian Purdila wrote:
> In tcp_zerocopy_receive(), zc->recv_skip_hint tracks the remaining unread
> bytes in the current skb while mapping pages into the user VMA. When the
> mapping loop finishes because length reached zc->length while at least
> PAGE_SIZE bytes remain in the current skb, zc->recv_skip_hint still holds
> those remaining bytes rather than an unmappable skip length.
> 
> Because tcp_zc_handle_leftover() runs before zc->recv_skip_hint is
> cleared for length == zc->length, a caller that supplies a copybuf gets
> copybuf_len bytes copied out of the next mappable page. That advances
> copied_seq into the middle of a page frag, forcing subsequent
> TCP_ZEROCOPY_RECEIVE calls on the same skb to fall back to copying. This
> commonly triggers when GRO, coalescing, or BIG TCP produces skbs larger
> than the user's receive mapping buffer.
> 
> Skip tcp_zc_handle_leftover() when the requested mapping length was
> filled and at least PAGE_SIZE bytes remain in the skb, while preserving
> sub-page tail straggler copying when fewer than PAGE_SIZE bytes remain.
> 
> Observed while investigating low TCP receive zerocopy rates in
> throughput benchmarks with BIG TCP and copybuf enabled, and confirmed
> via code inspection. Reproduced on an unmodified kernel with a BIG TCP
> loopback reproducer and the new tcp_zerocopy_receive selftest added in
> this series, and tested against both as well as tcp_mmap.
> 
> Fixes: 18fb76ed5386 ("net-zerocopy: Copy straggler unaligned data for TCP Rx. zerocopy.")
> Assisted-by: LLM

nit: this tag is obsolete.

> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
