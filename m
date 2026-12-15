Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797305608;
	b=cobkblVnNjqg1rfLK1BhkBTbc9mX8kSBEjEfghDTeLzeE39BbVqPJaha+b6genN309Ix
	 ZC9DxGiR7KBR7jG65sRhC+DgdyChtR9bGXFOGd8zMhZqXSjmFE20Hefne5a3qRn8f81ND
	 Q/GHrnUlwb7kkd1EjQYwzSCoS4yfUTLgW3rZKUFF1eHGU4rw4rZ/pmEw0pXxwXiHo0eZ4
	 77mLpz5GzWreQfFu/dSQoPJonWH/DLhuQRuNLRFqKT34rq+jeicl15yVNDjGlOY3VYGIk
	 bBgeAc+j5sv3YxjDp9CCRO7jzrgpcI3kD4R6FuDhG7BqFXKztiKzCoDToM5OTQxVzGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
	b=hBcE7sucrIglYPPIdek+S4ZElbMQroRANndGeFzlRIOUPuU14ms6gDjK22T3yHfWddjP
	 C//UWwJ2S9gsiWmdW+62btTtFve1MXBNYh6CgzeIapP/MB5NnqI+2BmlFoSnJD9qbW6yy
	 tvOlnL0a3nSv1lamOPVjAsPWe9bOpiot8Jie5w0Y2riFsNpBm0qMzels+cL1KGif7UqTn
	 Z9XVVenws65Ziyb1itx9s94R/gMDm17rv0ToYNB6nUbkEU3ag4lhNW1OaGUop0eLPPM/t
	 k6SAvKq0wCeITRS+HlKbv5GJPE7ftpHCsdXVxJiWtfY31TDzMy5WlV8sCMGcD3xTwdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Js6o9FHl;
	arc=fail smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDD6606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 03:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Js6o9FHl
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso3131997b3.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:33:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797305607; cv=none;
        d=google.com; s=arc-20260327;
        b=nXYcVZu/YkDt0C++1Echhjb1pZEsjnQGiBu9Y6WHLtpGZnat0Xkb/rV1wA+Sc2K7lm
         LApRsgdJ+l1/vTR7mM31w2aG1NgYWMAZkaVUewDkcfdpZls+S1WP9BcpaHj739cuywH+
         zPSyZGaXjwvH2BM69Eyt+SabYW/7UHr6Xx31iW9Upnyv6N8kD1INE4iBnhxBQ7V3fqGp
         D3KHrGXfQqSNXxxJu8p4EVwcyONvgDVep1xHEE3JrkqBpjTTNpoyUuX18p6SimWeCY1V
         T4DCNORo84/KR+r1FLAK5QXcyr2lgV+TPcW55shndtQDmJo17o87ol1R8B/rDIKBUAr0
         x8ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
        fh=jH+baP0ktv7yZRHmrp8h2su5NWVVVD0xfHJ4PHGVCwA=;
        b=DosXPyAaiw/72mPmC9xlSWH71zOg6gG+8e5SNl2DMJrgaiUNUroKEx0K4yJfa0vlgK
         D4rqPQxW+2ph1oi7hzeUMWC/9t/fpmYTjCgORQG2efKM6XmuFmGMhhVAM2FKYyh5Ef2r
         QozZQt4iEjbqoK+NBnXp2WmzehEsPE580vECbOz9bqd3gcLl/5MKULdLME/mYCM9hrF5
         DY4pJfz8mZx0nbV9VAK8KQtNGWXHlZJLMHMF2EIu0Yt8XbMO9El3FbfetNeDhekrN+Q2
         RKDNCmB8t3NYyXisMd9Ko/Qw6QekMyYMyZktFJKTnPM/z353UaNhthUKRIsy8fVPS65z
         9hpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797305607; x=1797910407; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
        b=Js6o9FHl2P/IXFeXHyygrc9u+wq6foEhaqZ4EzM6gK/6Jam528u7Q6/4MPwB4aB6ro
         IRhGOG/6A9vgqd6GzIBt/ysTRFYlKuk3+9G3RjOoyhxiW++VC8x50SjA1pRQuqKtXUSF
         b0jxlYAx5OuslsF4itw9ZRuleKF9GF2jh2lzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305607; x=1797910407;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
        b=KAYOQbdE5AaxWB6GJamBxaTrWBJ5ZkeouIGElKo5J+QY1vsv6Jr1vl8DqW3IeX2gCB
         jcz3diTu/xCP3hPjaMPmAwHs4gzCj5Boz3cLzd7KBsBJZm177gSgAxAlqKhLPdDOFLyL
         arCxO/EhBXkOogzxhcsPEBywB197vDtWCnUthxjALcCK3sS10fBOAZt0z/L6/+kGQTZT
         DyP/mK5ljPghMYKwF4vbPVcP5ZQJhAPt6ZHW9v5r+VfH8wjRscqmLUZd5erTZSwSdWm9
         i5dFxcj9RKcDaZJG5TdfzUOjfYOT603XTker2ebyH4rqUYWVxhyY+ImmY8S8ZO2gT4W7
         pseQ==
X-Forwarded-Encrypted: i=1; AL+hErGVc4POaENWFfwUqrSBl/AcncJsZMPdixDB/bczIXBi9U8m7fd+Gd0UNWgyl/l7vsiqruKO1Jja1MHenriDkaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV/GHdqOxyd4rewES1sknlgtcQ1iTEuX0sbl4rsgBhTJ9UL1u8
	MiNcnruS8YDRTd+3z+W54FqR/KyRyTjCT1skArnfqfIJLW/MVs7kNUJhm/2IISMcQYE3QXX2CNl
	q71KaWGIQvtf6wiUJKsYJVCu+HAGSTTTV2WEp1AIK3A==
X-Gm-Gg: AZFdTZdvW/BokpNThLLbGZObVkfUwafeq5IXblc87dEPtYpqwlZ23FheCt+se4e4TNL
	pkgHevzlxsbnAn8+ngagY6slVR9lJuAAwc8Ae2QJgZwk7sGY8k9PzR8/vch2dj3Scuo4VLOOYal
	o2vCg5Z+zwnNDTsx7YWzR8ut1mBwPBvYkwDP4CGXv/mZyGEcNeJ3Mw6s++U06FAFdUOzjFS/qzP
	8Ei3iquhJvMnwfx5VFhACp88ZxptjybdDzzgF9h5itEO/99Uw0JL73ih5rqkkXUkMaVvjCQ/8Jm
	PcvgwKw5RRh5ez4Y8C6nuV+cZv0FbiuWMWs29YJuv4b/nH1skL9eCK6oA8qgcSe6N3DF4iOCJ/H
	napwT/LzzfREFMcHtyqvsbd+KzU6a82DTAXVFuL46gGXuKO4o3ApIKqNdDYuQSeptd1kkgxdIVa
	bHNm35mjc9e26KSsyEFTsCL4oCfSjXVdrebMHMQSCh8OGa9bwxIKMN2XIxnFIUAQ/DBOKe9fG+d
	gzgnkcQIVF3CwBHkgey7QMHzwi3oHbghzBv
X-Received: by 2002:a05:690c:103:b0:8b5:6a83:5e09 with SMTP id
 00721157ae682-8b7a5503ff0mr5061697b3.51.1797305606873; Mon, 14 Dec 2026
 19:33:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 19:33:26 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 19:33:19 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 19:32:54 -0800
In-Reply-To: <CAAVpQUCOxsSQNjsBVkK9LfeyRavNPSVvAdGv2DfTHoi_c1bxtw@mail.gmail.com>
References: <20261211-tls-rxlist-rmem-v5-1-eae844a31dff@certik.com>
 <c430ccf4-f8e5-4994-a49d-4536b8b5384c@kernel.org> <CAAVpQUCOxsSQNjsBVkK9LfeyRavNPSVvAdGv2DfTHoi_c1bxtw@mail.gmail.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 14 Dec 2026 19:33:26 -0800
X-Gm-Features: Aa3M54p9jKfGi3iJf8vR6cDihy2xmmu842z6DOQswATf-Ogoq99expKwfSoz_5w
Message-ID: <CAFaZ9eotTtL=eKRdohsWT7HMjjcUaOzf-FKth1R3QHtB5SbC2g@mail.gmail.com>
Subject: Re: [PATCH net v5] tls: charge decrypted records held on rx_list to
 the socket
To: kuniyu@google.com
Cc: Matthieu Baerts <matttbe@kernel.org>, netdev@vger.kernel.org, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 11:47, Kuniyuki Iwashima wrote:
> On Mon, Dec 14, 2026 at 1:54 AM Matthieu Baerts wrote:
> > It looks like the new peek_window_update test is a borderline timing
> > check: 250ms wait hit exactly the 250ms limit.
> >
> > Can you fix that please?

Thanks Matt. v6 waits for a fresh zero-window probe reply and then
polls up to 500 ms for an open window or new ACKed data. It passed
50/50 normal and 50/50 CPU-contended runs on a debug UML kernel:

https://lore.kernel.org/r/20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com

> Also please do not CC security@ for a public patch.

Sorry about that, v6 drops it.

Thanks,
Dickson
