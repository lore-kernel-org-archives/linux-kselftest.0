Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218327;
	b=yYCCqhjGlW0eAIzaOzMVoEehww/YQLbv6VpofmLHq2+ThK7uf0VURUNkFfnxoPUy7qdf
	 +JBxPHjM5K5HGhI/Ed4llZwbdEWuXl6NO0z7b0f+0F3jgmzAsKeJEF6jriGrux82CkuCP
	 f5bUYUYdzkJfG0crDE8xgmwGSYmDuteV02dLN+o0+jyvU6FJvKqILev4kHFxJoU6906qY
	 pxCafc9EpJxSmu4Qz9YR3GsQLm3yV+F7zP40fgNI06BScmi8+lY7WOiJLYI+vHbHpGVTb
	 H04dBIqd7iNv0RsioRfBoLhgMAn+R261MwyBcXLoGj2Sx/c7VMPSQ+7rTi/RNbt3zWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=PLqN7FgeXGPKxIEOJaZHObiwq69AaNEEvnTpSusaz68=;
	b=NuNWbdy2gLx9YgoHLZ2TOiCU0p9yEj3v15Wt7cn98RUTnD2/h3Htrn4vFBdDx/99yMu1
	 2T48az9bm7vQSZ1z9lfJhrclIwXiwPpXip13cxf29/Q/cmuoXK/GcRt/9CZw8Xfo9GIq4
	 zy3S+/v9ygmuNiwGlxH8KD0AhNzkrXs1HHsbHZM67vVCjF0MZTWmjiYjEALIW26aEdVJb
	 QeJOkMn5kEz3Bx+M4z9lyT8IM/xU+W4Hc65AJ+/5kY9Gq8QG7QEAqeNsh16ieJASI5pnO
	 jhsF3pN4TdkPQTnYvsrvlpz8xmgI4fRYvCKbjfkUr4kxcawOqcX3YAhGfvnt55/wn7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Be9TS0Av;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DDC606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 17:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Be9TS0Av
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75f10so727494985a.3
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 09:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798218326; x=1798823126; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLqN7FgeXGPKxIEOJaZHObiwq69AaNEEvnTpSusaz68=;
        b=Be9TS0Av1qpbygGYhNgsQLZkmTezK/BLgmbruvGxNrulZJWIO+E2iQvwlCnwXJjROH
         bNFoy0+yrhF9BCA+FfhNtfWk1SIKn9kEVXVrzd6qoCeE8uNHh/zWsG40El0sBSPduPpC
         DjPyWour0hDqG86x/la6ZW2yWxoSoio5tzKxd5cY9JB6U21cF6eevuMx7pd3F+ke2zxa
         VZCH0+GDjvy8bryCbGVqKPH7vBfUOyuusMdPnb2BLn17hrSzLQem+Fz/2XeWqnY5P7z7
         UtVS3Nj/W38asScHh/7NBWZJHbG4Lamni0GpFnvJrV2wgcV+kSilZ2SrMnn+GhBKSlTi
         o5Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218326; x=1798823126;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLqN7FgeXGPKxIEOJaZHObiwq69AaNEEvnTpSusaz68=;
        b=wLZKvfs167GU8aMy1CZb0spZlO5p2VHAvfM3fLOe/qz2dQEw/UJkTp0ifIyP1P6f48
         DAlAXmncXep9yYKYv2BWX41pqlZ83KoYBenVXmKidJRBh9k5BFo+5565mJaaPGf3oFFL
         xqN87S2kGnlB2IqhQHLwMUhTaeLSWgkeKhrjsLiPH//eMGdHSoVyJLlyYL7WXgwFgLO8
         A1tF5ZVe5phFYFDSYS8yNgt6HLjTgaibnBs1mCkAgugWjTCXZB/DOKkeAREoIXogmMWF
         gjLgwg8KCpNky/3IZECYVLZRmg78+/WxyucYn9AoHNmbyD0iKf4oGUMXHZOKAEZ2j8OQ
         kQ2g==
X-Forwarded-Encrypted: i=1; AL+hErEa9F8ZnNMh4OMhCDSRjBlJRif4TGcEnLJC4l6bW99+WPXZq4xw9abvkD4lOIp5aNHM4mx34PrlGkwMPtu/z3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIMv2lgbGJ2OY/EjLWqUUS0xpoYetY+z3ekco5BNOYFSmsUWlZ
	RCFaVvphaEab7BwF89Z1oph2TYehwIrVE4Xv/ohqQFbCr5rzPb4h3DdDL1usFX5dWNKxU9wDjou
	txsKsj51sGQ==
X-Received: from qtri2.prod.google.com ([2002:ac8:7642:0:b0:560:7697:c7ee])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f4d:0:b0:533:3bd5:b6e0
 with SMTP id d75a77b69052e-5608f49dcb3mr204128881cf.59.1798218325941; Fri, 25
 Dec 2026 09:05:25 -0800 (PST)
Date: Fri, 25 Dec 2026 12:05:25 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
Message-ID: <willemb.16757a26cb7c@google.com>
Subject: Re: [PATCH RFC net-next 00/10] Add support for software timestamping
 using auxiliary clocks
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> Please provide feedback on the proposed socket interface and
> timestamp implementation. The patchset adds support for
> software timestamping using auxiliary clocks. The primary users
> are time synchronization daemons like PTP4L or Chrony.
> 
> POSIX auxiliary clocks (CLOCK_AUX0..CLOCK_AUX7) allow user space to
> maintain independent time bases. AUX clocks are unrelated to
> CLOCK_REALTIME and use an independent timekeeper.  Auxiliary
> time-bases are typically used with PTP and propagated using a
> non-default (!=0) PTP/gPTP domain.  The PHC interface currently
> supports AUX clocks with hardware timestamping, but software
> timestamping with AUX clocks is not supported.  The standard API for
> software timestamps generated via SO_TIMESTAMPING, SO_TIMESTAMP[NS],
> SIOCGSTAMP[NS], and PF_PACKET rings support CLOCK_REALTIME only.
> 
> This series adds SOF_TIMESTAMPING_BIND_CLOCKID and struct
> so_timestamping_clockid to bind a socket's software timestamps to
> CLOCK_REALTIME or one of CLOCK_AUX0..CLOCK_AUX7:

Very initial high level question, can you give more context on the
justification: what problem is this series aiming to solve?
