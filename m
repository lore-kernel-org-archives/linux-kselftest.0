Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927314;
	b=UwoRkG9PRs6C6x/33OrYXCaBuhWH7WQhf/SwRf145WzEv1wi3D48jAZcWf2lXJ0uisD/
	 +/XR9dizmZ6klwh1D3Idw1uKjALKqQEYZL7Kmqnt+vU6vTuBBvO7mdEOpZbVfyTVMFRJY
	 ZUhLLx9izVks97dejXpJ9X8fYHurl8GzWv5gJ4uwuFYIP3o9+M27BoQufVMVZS5M01Pwy
	 IDa36EwZrLO43tkih3nDwqaAk9euzkEi9VmuHy5pQqlal/Dwh2X56bcnLxPEU9IQx42jI
	 09Om63w5ZwQsHCeewk1Sd3M0hypiy6oNV+OFkfWsfpEkBQ2UE5bcdGs7hIvc6/Jk1Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
	b=InNrFaIUxaeMzpx+sQdEdPZvSzetl7A6Y6hFEJuUH1gUWVH1N+uJGDciOCYLSTT+d1Yh
	 7aPWkotaGVvPIGqOcaxmaiKeJevtm+7+ruy+/DNe0fc6y2AS+lr9uuNlL2cWsSPQyJgfN
	 84v31LIQRCRW2ec90zxLBFfzJ98+mr6VrsMCpF9g45Bo2fesEKXEY0iwQDqSYb8B7pmes
	 1gjqAtlUzQzMxEXdlLB0lFkQLBHZ7ifsBV7Rc8R6FtQbaWx27U2SNgktyHK0u/wyQiV93
	 6RIh3KWV8fMbO4XOumrvSUbpLMW309+RnXJZWj8WbXIVgB6r0FOBVtQf1M0NCCcCIKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612FD606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e2fcc300so667997b3.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:28:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927313; cv=none;
        d=google.com; s=arc-20260327;
        b=kGb48YU3DnVBHrWeycFAnjW9WIFch+/axpwdWHMTxVawleZlQXY4mDWv4Vd2lTw1hh
         wH2AVHAiBZvFsgd9gV5iiR6IPr409YhalN7XUzpxkgcntzNrRJkzVFAXz4qDNNyq4/N5
         W1EVd5uiegMilzYxKWyAVWT4UY0Z8QwBrVX3kJ7jVoPrlQDmmnTrnwGM1HwzpjzB7o1S
         eTsuqX6eNGrpsaIkO54mkFNnAicOMH4DUzGOiG7XB1hOKwT3cCJNFb9a+NYn5keVfASJ
         DKjmPNNhwxbO39eNV2k4WCTL/3pmRLCz1bxMYs+Uf2ktbrGoqbGb67ZL1VOoLfrVfLHN
         pmmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        fh=mdJs6/hn5DTOg1H+KOX5k4bUjoH5t2/sv9AWg4pyZJY=;
        b=Qj67jB3kL/XxcLDwFGmYq719UWpE7SGW3iEbLL/Bjt3hk5mVzkfZCrIOkTkrizgbjA
         erMxVpYDiQSk9PYpPDPRAo5+5Q31wheZKcdza2vcBTILiRFjH1M2tXRoZbXHzoBJtnIw
         fSoy+QcV576msxtQqFWVOTo/aZcYwlcH6h4RLkVjRoefK0UJLUADo0XSAEVlYnCxp7k6
         ybAXZtV0+ZBD60NAYcWbExkw+XuZU59jMFBkq7lrCBcmr9Ayc18UxW21zYT5cs1D7ZY/
         JA/4xHtZk8RVkdt+j4UbX+bv2/qdfmfr1tvckNyqg/SW79bPmzCFW4HRTd2PxIP/3zT3
         H9ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796927313; x=1797532113; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=hQTeL4BNWO4G0aHhy8NUOPGzG6Yulva+wYm6G/19QekBYxu0Xnh5TKa1oHYG8BxcXg
         Y6HV+Lc8sSvAcLmzRaL0OM4lULBs9+ePzwUFE6vkp69z2QJFvg01M9MGgs6OuylcXVe4
         8VPr0plJrXtheZMde/E00UPzvbO9vA6qrQhjMhs9F0p0pw1f8fF93Lx1mUkhlvSgldRo
         NyGkLjVotyoDy0N0e2gt8FRQAxyr6xhz2ct1aN+c5aX8vzFmbaVg2Au1cPrul7v19prC
         sX+qWAwPvYEMouyp/RD3cykKz7BrKQ1bC4XyypqhT7j0vGjnTWhTXKtxedMoPi5XPE3v
         awxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927313; x=1797532113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=R9KiEBEJejqhfz4v1RmXzOs4moXTOJB4up/PHIK0L4rTD0Si6PaWzds49UVc8uWTyy
         85K4TG4QFQh3UHJif5LM7XWAVX7bp2g0VFZg/LDMzsQcJup07P4zacy3Qidt2dxZO0pD
         HzmJ09FnoB5q2V65ID8ldi7r+rFM5l98eY3+Z0nViO+D2KKpIjF9GyQNiq4knrdn9Qq5
         VaXuD95Ds1RrA0FTfd+wVq42tyunwnUe7VYjUXQwDqarht5Ah3Qr/q8YeaZins0huvuG
         GPa9Wc0dMlPt/9qKeKnM5pxiQvEKJhSXxcUtWqePxJn43YJ04OWzy9URMtks7zU1/koq
         aAcg==
X-Forwarded-Encrypted: i=1; AL+hErFd72ud/CWhWz0EVKJA0cmdVpuJItIr3M7ZT8Ljezu9QrcIH3abM6sNW2xV+7tnPUOjpngBw4yxlYe9EegfO4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bLhe6mJVnL5E0e6JHV659m7H7LwqQWvhYyi9SddwEL0u5rIVd
	hIUn5BGbZ2DismyiEjL+3x61Ob6nv17fFE6xhvPjqfYWtuy/9TrpsBkP5nhnX2LrN3myjTFGV8Q
	gt6H8HbFPOlV0A1hfqpPteA+AUjBjXIO8Vau7VZiRGQ==
X-Gm-Gg: AZFdTZd0PdKNL5OkbKF6rRTJZlJvn+jDA/+isVyb4FLMP2+gBwlrvubX8oxgqvMM5L8
	defvd24T0WYGRhZXcWzmOzbMqHNQC+JkUVQGXYEKhzjGJfwmllbRS7e8bmqMIqyf44/6Mh/QJL8
	/dOODyLxe7vxls2gl2i+quYu0sARJxFt0Fieww9XZa0TaLt+BVVmVme8gIFcdZA4uhE/CkjowEx
	ueRQjQPBI1esVsE3mSVr/kpdUi5KRQZg3tYOy1ndIlNeWmcmpF3xDel6ZRKGAd68DJ6AfqXviMv
	pcFUIpFvE/5bR+DuG/rH1a+wDFiq5IoI2hiYPZVoqkbdk3+C0mezt1vQ4qJQQF8zfVmzuTRSHoV
	MfpgdfuFQQwe4edkRUzT19NnA15O1s8NAnf1PY3HIu5SxRWfTq/QxwaNR7eW7N63NzUI8uGcUTo
	XexSgRcNqRnroYOHq8rj6zF7qpvkp0sns0vyh/moRoNNMSsgFCNRhB2XK77XY9Dx51yWOPO+aLP
	HsnOPADd5vN3HvEvn4HGxWYJpQ6mg==
X-Received: by 2002:a05:690c:7442:b0:8b5:9561:c874 with SMTP id
 00721157ae682-8b735af1e1amr28078987b3.59.1796927313236; Thu, 10 Dec 2026
 10:28:33 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107184437.2783174-1-omar@blockcast.net> <20261201003458.3731956-1-antonio@mandelbit.com>
In-Reply-To: <20261201003458.3731956-1-antonio@mandelbit.com>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 10 Dec 2026 10:28:21 -0800
X-Gm-Features: Aa3M54pFwtAX26TbWqBnid-aVugqNx5dplBqrMUVqSTi3uytjptWxHKfQIgpxqk
Message-ID: <CAEx2XGz_Us1PAX61ikuw74UYXh=5rG+mQYUy8yVN5d746zJbnw@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/9] amt: relay replication offload provider
 contract (RFC, not for merge, seeking a provider)
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: Taehee Yoo <ap420073@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com, saeedm@nvidia.com, 
	leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com, brett.creeley@amd.com, 
	sgoutham@marvell.com, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org, 
	Ido Schimmel <idosch@nvidia.com>, Satish Kharat <satishkh@cisco.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 01 Dec 2026 01:34:47 +0100, Antonio Quartulli wrote:
> I'd shrink it to "member added/removed" notifications plus an
> offloaded state, and leave retry and capacity decisions to the driver

Agreed, and thank you for building it. I checked your points against
the branch: all held, in whole or in part.

v2 will be rebased on net-next once the amt series it depends on
(limits and IPv6 respins, on the list) have applied, so that NIPA and
Sashiko can review it. It will:

- put an ops pointer in struct net_device, no registry: bind, unbind,
  member_add, member_del and xmit (consumed or fallback);
- drop epochs, generations, op_timeout_ms, the op budget, the ENOSPC
  hysteresis, replay, ingress and the punt rule;
- go netlink only: NLA_POLICY_MAX on the mode, read-only state, counters
  in IFLA_STATS_LINK_XSTATS and OFFLOAD_XSTATS, health in the driver's
  devlink, no sysfs or module parameters, with the rt-link.yaml entry
  for amt as a separate first patch;
- move the selftest to drivers/net/netdevsim with lib.sh and YNL, and
  KUnit to its own file. The AMT=y, KUNIT=m link failure is only in v1,
  not in the posted series.

One part is still more than you asked for. So that a joining gateway
is not left without traffic, amt serves a group in software while a
member change is queued, which needs a small relay-owned object per
(family, group) and a bounded per-relay event queue. Is that too much
for the core?

> Please explain in the cover letter why neither fits.

I will. v1's claim that nothing models one-to-N replication was wrong:
TC flower with N tunnel_key and mirred does it, and so does the VXLAN
MDB for VXLAN. What they do not model is membership learned in-band from
IGMPv3/MLDv2 inside authenticated Membership Updates and expiring on a
timer. Only that is fundamental, and I will say what building on flower
would cost.

Two questions, since there is no real driver yet:

- amt has no changelink, so switching a relay to offload recreates it
  and drops its tunnels. Acceptable for v1?
- For a stream_dev that is a VLAN, bond or macvlan over the capable
  port: forward the ops pointer, walk the lower devices, or no offload
  in v1?


--
Omar
