Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362899;
	b=BEb5TGX9dYzwyLporOcH3hsov+/tZDofiy6vl5+9gmg5WNLxtFcf3Xnzbeusb5urWu8p
	 TtCftr4zyXdtHozBwwit729DwkpCDecLp9kloGb3R6TqOmuBuaPVsyqhm4gaUUoYl0xw0
	 4EGibnHGSG6wop9rdtHa5Ger06BYSUtWnwsHBWQgt34zRa+tEVnsHFssI+dfGcURseW4P
	 Q/9cIFk2UJRj6A1i1kmH2X7l2UvN4Cy138gaaJMXgBjUAy0uV6bNkEs3JVpJIPPKk9piT
	 oQ61cdW1+7Zfz5w/9FGtv9e4zho0nFaAcYNMZ/6ew2/A6yL7Mbiqsn5/YTfU5DmK9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mAOTX1O4yQ6TOWdxhrsdP7FpcVYoFYtGolyAQj91iL4=;
	b=paRfLE0CXhJNd7Rep6s8xr8qgXXIXfJi2GcMrvz7VBnOhGfu8p5F5Lv4fANuE04fMEK9
	 xEXqxJvhLdYmXCxAympcuKTiNxaLpDn0pMqyq+B36JEt/EVSeeroaCQG/OXiWK4/37JHs
	 GIu2P5VF8Q7f1Sws4wuZJwBVy/nUFKIbBBl+36XwoorVLhIVnH32GR/fUguOJ1LA2hjIs
	 WgrGXZZp7toho72YKG/kZe85z55TpAGZqKFOOxOv+cZNrWP9KzBGvg0q0kdjZTCbcCVcR
	 Jj3d2kdQil7vygrxy+xfTOx9X5FtxtOmw75G7L3IrksdaNXcLf+QugYmrNLqrgjNGUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dkQne7dv;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EBD606A685
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 05:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EBD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dkQne7dv
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so418799b3a.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 21:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796362896; x=1796967696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mAOTX1O4yQ6TOWdxhrsdP7FpcVYoFYtGolyAQj91iL4=;
        b=dkQne7dvs7DsAYDkLgHH/tJuLB4KhR0SF8Hz7ZArf9f7IN/WttRIX3JaRmTViqZXZT
         wtPt3rwh4epkNMHMhmr2vxI/6pdsl0SHCLOQOIHAlS6vopexPwlAKYWjIorGlLOWfD5z
         kJOmUB8oQb1hjzifd9EE5Gxe16KE2fUZqO+RxUmKIrswRSPwZPtjklYcgIetVBV/pDa8
         3/vc6GtyUxuM+dbh6DI1bZKabyMua3cHldpqVux1KIfyPp+OwRnLyTcHcmEVmBVmVwo6
         pNmsgcgWwt1oLTuQ5rvFMST9n63L0/DbgHKDJCS5kV9obZfCQ+PdxA9SxmOO9kdv9SE4
         hnzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362896; x=1796967696;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAOTX1O4yQ6TOWdxhrsdP7FpcVYoFYtGolyAQj91iL4=;
        b=r6dn/zoPXCEu/HEIM+BMuy5JvVbgv0ZeQoUujiit3hbo6QpFADN1qMMzEEkrxtAtcF
         ZAcNM1Qq52M8ts3Z3W81cpoEOVZmzWHWkTfh7ktPM770CgVM4rCNjxuQ2GKG9s9SloGX
         DXKUEwQevwMUqDXWAx0nQFee0QIejSXVavbNig3bpqLVjHqaaU0IAWPKRYI6w/PgTArv
         HB/aptzajWIc/CaZLrorpdfU9E505M2GUpnLFyNd5o1sRx8sIF9pZFiuD69tXh0bjk7j
         ibAi32O/cIOw8PZUkHNHHwjSyojyCFqzysnwjCFO2VrZNKWTTmxvqMzKruoRLQsVn5rB
         0aeg==
X-Forwarded-Encrypted: i=1; AL+hErFzLfiNdeeh5riRUa6h4YLBI1IyRVU6Jq238BD5UDZPUOM91qDlzUX6+tH99dkSGRfR4w4ZWu/4RGTBUA3tk+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4BMZEqN6s/FKK5Rev5colmge1ZbLlooAdVbrOaJiG1x2OlH4P
	sV9xCMjFpOjz69HbuM74OS+P28QpBtjx0rtG3+FjCQ3kijfEL6VWd4wMwmwQKJcNVkCj8Gbeav0
	gWQ==
X-Received: from pfhc6.prod.google.com ([2002:a05:6a00:cbc6:b0:8a5:89dd:316])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:230a:b0:8dd:b37a:6e8
 with SMTP id d2e1a72fcca58-8de2a799e85mr1123597b3a.3.1796362895766; Thu, 03
 Dec 2026 21:41:35 -0800 (PST)
Date: Fri,  4 Dec 2026 05:41:04 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204054107.96092-1-tavip@google.com>
Subject: [PATCH net 0/3] tcp: fix zerocopy leftover copy and mid-frag recv_skip_hint
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Octavian Purdila <tavip@google.com>
Content-Type: text/plain; charset="UTF-8"

When TCP receive zerocopy is used with copybuf enabled on skbs larger
than the caller's mapping buffer (such as GRO, coalesced, or BIG TCP
skbs), two bugs in tcp_zerocopy_receive() cause sustained fallback from
zerocopy to copying:

1. After the mapping loop fills zc->length while >= PAGE_SIZE bytes
   remain in the current skb, tcp_zc_handle_leftover() still runs using
   zc->recv_skip_hint (the remaining skb length) and copies copybuf_len
   bytes out of the next mappable page, misaligning copied_seq mid-frag.

2. When copied_seq is mid-frag (offset_frag != 0), tcp_zerocopy_receive()
   breaks with zc->recv_skip_hint left as skb->len - offset instead of
   computing the exact bytes to the next mappable frag, forcing callers
   or copybuf to copy the remainder of the skb instead of realigning at
   the next page boundary.

Patch 1 skips tcp_zc_handle_leftover() when length == zc->length and at
least PAGE_SIZE bytes remain in the skb, preserving sub-page tail
straggler copying. Patch 2 calls tcp_zerocopy_set_hint_for_skb() when
offset_frag is non-zero. Patch 3 adds a kselftest covering both fixes
and sub-page tail straggler copying for IPv4 and IPv6.

Octavian Purdila (3):
  tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
  tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
  selftests: net: add TCP_ZEROCOPY_RECEIVE leftover and hint tests

 net/ipv4/tcp.c                                |   9 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/tcp_zerocopy_receive.c      | 428 ++++++++++++++++++
 4 files changed, 437 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_zerocopy_receive.c


base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
-- 
2.56.1.915.g69d5ec7298-goog

