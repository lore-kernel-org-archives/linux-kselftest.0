Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348445;
	b=1/7I92cu+03K0KIXgQjGXgzkq2pNrnGbU0wmCtKDYUDw21lXomUb3umWfqbt9mjJ48Ua
	 X7x09dbHol4xl+o6VFtxQhy6GZo1/UpXUsvCKdL6MR2hxFSBTyxQkZQaPkzVOe31Bwd3h
	 H6piJVlY1KIpUe3AzapCJnMUmur4VSqmY+EoQbKsv1wh5NbV6X4UsVB1yrBcmLqwv3r+a
	 4S0eCAcUtyc6r+SnJWris6LS1dpw1GMnLsG+tugd9t637aLDBkF8qfvWxQ6SCgr1p3zrs
	 nHVoAGBuAB4XcJoQimaZGr2Zfrz7dyRnc2R66CgswsoUvbyLGP+hdha5C+pUaT7YLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b2EnYXt2KPIwlJt+46aZMoOoQeB5HFBUTYokxJhYDp8=;
	b=oSAKvCDevH8/wffEz18e6chtMqNF9igxHZBovJgpR3PU0yUKiOqmssXTmCX+XQ13It+M
	 sW7i5sMRU6g/5WIWjpm1L+LvTvtQNQ2X+ekO1KUp+mHB3+LnpZrQ+czaER8Ng2X5F7Ihg
	 srVXAPbS6nihGE2MbM9UaLlRAYyQEDH4s64scr2R9pPSmj+NZVGZl7s0+KlfubBnlNmJe
	 0NitiD/bvqK36dKb3cC++Ls0nh6jHfE0OZMtAeEDfgL9xZKHjX3gyeo+8OeaV1qt5nIgv
	 ru9XAKzKOKW9lxMLWnzeyegKxeykJSW7vJ73/ZlwWw0vRy08HAzP98cjGzPdxC+hvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXlfFWVl;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B77606A31F
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 05:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXlfFWVl
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f22cb83019so2055973b3a.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 21:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348444; x=1798953244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2EnYXt2KPIwlJt+46aZMoOoQeB5HFBUTYokxJhYDp8=;
        b=PXlfFWVlmBdm6H6FtAB7WByLAX26+JXUSI5Cu0svMXM2YSf+gXUwEVlz5rwpCiYh93
         3lbQXugiM6z+be3GTItyBlUvy/AEnkJoE/HI/2zIaVAIiGvv6bl5R4VOOyWDRmgJ8GQB
         NxNJWu89BzcfaUPYNcAjzfZ/GZAKyL7tApPkIQOftpzgFFbIfnAZrITck0Oibqp0cosH
         v8rklSPHPaircgRrDjJkqiIEx3WcRqsvPLKcmUv7Q42kblcDJFUZa7AhrAuyCXqhm6a9
         oyVVL2/QdkaV2Z+TGh3VE69ItPYdFYDFxbzrYBufuO7Pw+A9/8ekVG6VUHIef08AHYfg
         BDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348444; x=1798953244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2EnYXt2KPIwlJt+46aZMoOoQeB5HFBUTYokxJhYDp8=;
        b=y0GQwWp65ieJNKJVQovMvVxnONLmIVjW0TZdKuIoNr88AncO4hNICf6m5BJkWb6o9F
         KBM3rdYH8H2P11tLS/1ShCVEyUhnvZAuijEn8bRUnQQ7Ir/D+t75P65ee3IA041TxMg5
         0ruMDGQ9+YGr5RC/v/Tp+0iKE51lyPeyhvCX2iST+HbWM69XIHaSu5jOXXJkHXnNeXLZ
         bK2Wr0TWheaeWB0omgBkGM3Gf5cRNxPdk7bQpz2mZxNiuwmJaK2JqtBhh59doxe7/an5
         bKvivvWDYNhffSVqVBAh2hF+pwGfWx4RqNZMWNAEH/AAeNKm2oaEkLg4H+oRWqAGDHfn
         TLlA==
X-Forwarded-Encrypted: i=1; AL+hErFN8k5WIkcRyM7me/O2/D2oSDI/sendp45s75S6i9SObf0PwG/43eBP3aXp/cGb8YQkvUkEMkRL/3tE2eE29VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZGb+4P6AL8mdSO0/hpx+OnZOhr4pDZ/kfHlKSVFuBXbVyVbt3
	bCFlbUFPF+3ilEyxObhBrYWrtuu7fryEK6sJZD0cjPSPb2fvQY6fHk8O
X-Gm-Gg: AZFdTZeGsJrglucwMlNHIbqnz5b30eUDAjOuoiMUtmAjnCgaFximoSwU/iS6GhmXnqV
	bI9JJwz70AqFdtwB4fiB8ZOP/hFezcD0kK35jB6zjYQWZsQ6Jx+dXpohgqt0TbhEvj3wB1j6OUL
	NFwoWVOIgeRWwzOtEwBz4hyrBYdfe7NYfP4DVA0tjfmlA62qqOXDBOPSbNu7ywaMam/lLEWv8jF
	0dIKNww1kOgv/mKIH8z5KRgFxg9CYgezs/Xh2lGwJ8InMg4E4H2Fv2eozOZLQMXwYZ2SXIp+HHw
	dvka4zQNJEK2K7qpb+kNejSPa/gy8t++uCQt0pMAhfA3TQ6M1wykcAsxA70K848Lp3EAMxYy0Vi
	JVJwd2BW0QOFoRLvwFyeEKhdLks9AinheMr7xa5pZG4dL76aK+plTMcuBbR2aswZCWziTSof6SI
	l4LzvTllNYSNpauW4mFHVX6YDJo743/AS/38bzIARgxkcH1u+x++CjGITdFT8oAyEYUjX+Qkr4S
	zVAGpfVHpyumpR5NheFwyk3aHZbwXM0ek3huXvKXed7eanMw3pUvl7OwW7hVL8T1JD52Io5ST6q
	nihxlA0U1YgDZDRsl9jb1+a4N0b4jUO2LJuwo8GR7HYgiL2XCblyx2F4q/0/neHb8/nxcbR4YUD
	KbS6F7t39vbJyD1cyVitsWZ27QPJSvICItg==
X-Received: by 2002:a05:6a00:2293:b0:8e3:873e:ccae with SMTP id d2e1a72fcca58-8f274d8730amr11981379b3a.33.1798348443660;
        Sat, 26 Dec 2026 21:14:03 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm17322654b3a.40.2026.12.26.21.13.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 21:14:03 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com,
	wangliang.w@bytedance.com
Subject: Re: [PATCH net v9 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Sun, 27 Dec 2026 13:13:48 +0800
Message-ID: <20261227051348.67098-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179834534255.179043.1543741093118618101@kernel.org>
References: <20261223040634.68930-2-ilskdw@gmail.com> <179834534255.179043.1543741093118618101@kernel.org>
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

> [Severity: High]
> Can a concurrent transmit refill this cache with a route to the old remote
> after vxlan_snoop_move() has reset it?

Yes, and the mixed read of remote_ip and remote_ifindex is part of the
same window. vxlan_fdb_replace() has it too. Wang Liang plans to close
both in net-next by replacing the remote through RCU:

https://lore.kernel.org/netdev/20261224091848.37556-1-wangliang.w@bytedance.com/

This series fixes the case where every move keeps the stale route.

> [Severity: Medium]
> Does this lose the "via" device of a dynamic entry when its MAC moves between
> two IPv4 or global IPv6 remotes?

Yes. v10 changes remote_ifindex only if the old or the new remote is
link-local. The selftest has a case for it.

> [Severity: Medium]
> Can clearing offloaded here leave a stale unicast tunnel record in the
> Spectrum FDB?

> [Severity: Medium]
> Could the driver be asked about the new remote before it is written to the
> live vxlan_rdst?

> [Severity: Medium]
> Can this rollback keep an entry for the old remote alive indefinitely?

These three come from clearing offloaded and from the rollback, which I
added in v2 and v9. v10 drops both, so a move handles offloaded and the
notifier result as it did before this series: the entry follows the MAC,
and a later delete still reaches the driver.

The issues marked as pre-existing are not addressed in this series.

pw-bot: cr
