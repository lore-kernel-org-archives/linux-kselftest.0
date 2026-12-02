Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190912;
	b=O+sXDyqj+9tXhH1ViwmJ14rvjF+HOOA2yzu13qkF1rWONurXTQ06/X1Y5iymRkSodISh
	 p9janyFrjzp7fIEDotN87/Fr+SHKqcsSfjhBChBicLvFVBnl5OOSXjSuOm1Wd1uPEOUm6
	 KwfyqLRmCk7R/Tz53r9ju1kOQklG3imu/yBWlVj5XJHwA8MWDDZeyqv/IqV9t+kafdyKw
	 SPH5eZNVvE6hJHfkxm7qDhPfyTRdfONUZ65hAInGC94FDHwzf9qYKKaHJPaGZDRbD247a
	 KtPY+VxjPzErP0R2DOMmPAcR4h6+RuJCIqMpAg+pSoPL15Llp8orrgmJOU+evZH1uEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
	b=0jIHdH22KARrUnyrWbU1XqekvR9ctUlWDaL+b9KsriNSFm95QFpIfyTBLfBy2TsVfncA
	 w7mzCZDEq3PrTesxNTpzZcjkPuHxEGqrv7TrmUbTuJ/EJY+omUhqskno72+Xt3ZOBWxI4
	 7Ik+K/r/nhioPcly8G+0DHobrciCv4IBHhQmV7KloNDYOiTaDtnxsZUAygS1X2E5aDqbN
	 3SuyIuPFAXHayXTM9AZa2FBEGpeEGzzhNI7ltZ9yVPTjFKD58wlogEj3jbe6ws3waNCCy
	 QYKJDZfmN5tsvcXV7N0IQ9+72mj/fv2PBiHFpA3lBWQBJCdWcTASZsF/XdYR40U2j9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlQQzHZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CAF606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 05:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlQQzHZk
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso17031380a12.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 21:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796190910; cv=none;
        d=google.com; s=arc-20260327;
        b=Y3/UGk5oCFE923l0D1ozaYRqlY70sWlX8Wpr2r+AJ+KAB4hM/pD1jMqc4rdoiaLBvG
         Q87X6TKs55KZdyp7XI7x4QVJZmZvnQSRxZ8XJBC/b4c50aYXa97zYWj6y6QLY/bH0O/+
         QhQuznyZ8NzNHNn9YWncyIF3jiLblBrzNMKvUxML4ulceSbtxhvTPkBpaLg1pr8VJfv8
         pLHdDVqSeYbP6axX/HRQk/zjYNRZyLLbntoQKC3O1eQnGA6unESJn7zeslu1hxIiwVTR
         JGB7O9ioOryKQfMQRA/cimGltIMoPEYS6bukyseuhhfDIyHjAy0GwY3w/SvmQriKP6Fq
         nt1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
        fh=/vyRsnDMLC0IxAD5a31sZDfTv6apFChGJQjD7LZ9uO4=;
        b=fZ8r5YniPvP4+GO2KU36ergMae8H1pr/RS0CZWMUmumviYM6GcDxbqZf4yACUeFXKP
         xJI2nsr8oDv1EIE8Di7AXAOhh0FgYE/Y8PmiAAAtlNgb/ZHiTl9ofzeZuYNq+3igX9VF
         4wSCJ8CMto2OMiMMBLoA6frfPnf1SyvExNITVe4rFb4SHWvAavuDIHPUhHROtwsnA+rR
         yCRtgqm3VbnPB+E+KAAt8gSifzvXWST/m20d8AJf1/lVK2WJvxT7E88Shu/1n7u0UIvu
         pMwq1rViM6XP2pZ81DxvlxqiKxbFxjAAQA0LNVL6YjX8cAJS2lTKB+sJENpjuG+42oac
         Geiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796190910; x=1796795710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
        b=XlQQzHZkm0ebKrl2VtplF/L6MyHmlfax78PiaXy11okT/Tjdb8JVQtFYwLEiaWsUva
         RSVKh3AS9L4FzIao3zEUaBgLG3vVEZLE7s2ccvQy0ctEo6vkwGtc2iJTDDE3VmO7E5Tf
         HDGq7iUoe057P1DQhyLIGm2jSByUt2tAf0psziGLjZHiqR1BfBR82BL2V1rJSAi4IXzf
         fAiIQPhVmQfgMyMICpXk8dlzhcx58eBZNOJorVA02iMdPgmnOZE+/Vc2pgIl1nFzS3xy
         pv63B+2x27TtXVpvRutsLlXmA9LGAc3GzsyoVqsvxAePF0DzAMOelY8arEVbVa0sH5Xj
         +i4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190910; x=1796795710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
        b=gm4tgivadr5j6wbONTSC8rohC2Z0RyO3qalPwOHaw3Ks5+Lv9n02NXOUCgcQiFRNGh
         4YcamrR1SObQ5N3AVExJTFyQi5WITYqitZ1vCtasaRP0tOM5n3ENf0z54Qc69BFiVcV0
         qXYFHMPcnTpRsKdp6rIHswzcOUoZulGnEH90YBq6T/rJZeP9SBRLj4x0dcwmMGmmXBR2
         oLrsfksaMKQJ0OHWB2rYB/yG4+6+UF6kz6sqcirOD6mHfsWHtHO3IljiHN8WTvcpO0fg
         5jbfD6Mp7fIHGbqs0ICHgwzQH3Wqmn1Uo+Zzx4YvblJ9gDP10e0K3G5y36wZR8qjSeHj
         wEXA==
X-Forwarded-Encrypted: i=1; AL+hErFvIVEnrplN/NApOE5G78/i3k854dkxRyhPkR/Fp6pbceYSA0jBO0D6bdfkRYI+tqGb1U2LUSzY8TCb/KuX+nw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GpP/qd9D29g21qbbvIeBqDwhs1/fJq5xSArRrKoYHRYObH47c
	PqbkvycvhugFANoPDjel66U2D++jjVwfJx7D37IcCLvZ/FF+4M5JKc637uPkuW/o42IZjyJ12Vb
	PHB9D5CsQPQ9EtDyM2ZeaWJe9QKca7DI=
X-Gm-Gg: AZFdTZfWqhmH+8cbQ8lKM1t6vsphJpTU6NAh+F7SW37MbYtTiFJbilfhyu/E0Hr5AHm
	lxCbuXIA4w5wEVpqmreFFtXmCdT/DvcIDFSCOGlUbcD0mmtB2KDdrtLyk+DY70NNdhwaEsdzgVP
	Efcwxbki1vLE0JnYIQncNSrmHIdRBtULyhMQn2uXIBvu6PmhnyWh7aI+cT8b1CtIfyUvxhAZgTO
	FZ6d4ruktc9R0LkQizSgwuMlUxxeJ9mTfUoN9TPJ41OigjA63pjljLGERaeFmA4S9/qE8ZxMBX+
	ra/+huJZlqUPrJDqsCscpstw1drO0AOsbw6PWBdrZk4W1/lTWpsxLLLRn3DaaWKx5pj81PUgSen
	0iAeX26Sc5+2fDQvBXGZ/2YvdVEqTa6b6HAXk7NESypVuGzCa5M3wpT4H5MqtukKRHpZZ7w==
X-Received: by 2002:a05:6402:b81:b0:6bb:1309:f0b6 with SMTP id
 4fb4d7f45d1cf-6bb1309f175mr13729226a12.1.1796190910359; Tue, 01 Dec 2026
 21:55:10 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130050729.893-2-juanagusnicco@gmail.com> <179610295120.3146.5772948202560480809@kernel.org>
In-Reply-To: <179610295120.3146.5772948202560480809@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 2 Dec 2026 00:54:58 -0500
X-Gm-Features: Aa3M54pkRmsuKqrssoepdl1bp4tPO_AS6Ep1Ngoa0KaZS4ckgJow5tCMaH6CFk0
Message-ID: <CACQ4Ach-_wy+JuekmYoWixNgSHbuJKmQjsOoA472GvGv0EFR-w@mail.gmail.com>
Subject: Re: [PATCH net v2 1/3] udp: Keep the bound device on disconnect
 unless connect() set it
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com, 
	shuah@kernel.org, tpluszz77@gmail.com, brauner@kernel.org, 
	alice.kernel@fastmail.im, kylebot@openai.com, joe@dama.to, leitao@debian.org, 
	xudu@redhat.com, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [High] After the whole series, disconnect can still widen a
> connect()-narrowed device back to 'all devices' with no conflict=E2=80=A6

Preexisting issue and already known. Maintainers can decide
if they want it addressed as part of this series.

On Tue, Dec 1, 2026 at 12:29=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] After the whole series, disconnect can still widen a
>   connect()-narrowed device back to 'all devices' with no conflict=E2=80=
=A6
>
> --
>
> udp: Keep the bound device on disconnect unless connect() set it
>
> When __ip6_datagram_connect() sets the device of a socket that had none,
> this commit records that in sk_userlocks as SOCK_CONNECT_DEV.
> __udp_disconnect() then clears sk_bound_dev_if only when that flag is set=
.
> IPv6 ping, raw and L2TP sockets now use a new ip6_datagram_disconnect(),
> which takes the socket lock around __udp_disconnect().
>
> > diff --git a/net/l2tp/l2tp_ip6.c b/net/l2tp/l2tp_ip6.c
> > index bdaae1b64d25a..36f79b098113b 100644
> > --- a/net/l2tp/l2tp_ip6.c
> > +++ b/net/l2tp/l2tp_ip6.c
> > @@ -441,7 +441,7 @@ static int l2tp_ip6_disconnect(struct sock *sk, int=
 flags)
> >       if (sock_flag(sk, SOCK_ZAPPED))
> >               return 0;
> >
> > -     return __udp_disconnect(sk, flags);
> > +     return ip6_datagram_disconnect(sk, flags);
> >  }
>
> [Severity: High]
> Can L2TP/IPv6 sockets still be used for the takeover that the commit
> message describes?
>
> This path clears a device set by connect() without a conflict check. That
> is only safe if every bind conflict check ignores devices set by connect(=
).
> __l2tp_ip6_bind_lookup() still compares against the live device:
>
> net/l2tp/l2tp_ip6.c:__l2tp_ip6_bind_lookup() {
>     ...
>                 bound_dev_if =3D READ_ONCE(sk->sk_bound_dev_if);
>                 if (bound_dev_if && dif && bound_dev_if !=3D dif)
>                         continue;
>     ...
> }
>
> IPPROTO_L2TP sockets are SOCK_DGRAM, so CAP_NET_RAW is not needed. Could
> an unprivileged user run this sequence?
>
> 1) Attacker A binds L2TP/IPv6 conn_id C with no device.
>
> 2) A connects to fe80::x with scope_id=3Deth0. The call chain
>    l2tp_ip6_connect()->__ip6_datagram_connect()->ip6_datagram_connect_dev=
()
>    sets sk_bound_dev_if=3Deth0 and SOCK_CONNECT_DEV.
>
> 3) While A is connected, victim V calls SO_BINDTODEVICE(eth1) and binds
>    conn_id C. l2tp_ip6_bind() calls __l2tp_ip6_bind_lookup() with
>    dif=3Deth1. A is skipped because its live device is eth0, so V's bind
>    succeeds.
>
> 4) A calls connect(AF_UNSPEC). The call chain
>    l2tp_ip6_disconnect()->ip6_datagram_disconnect()->__udp_disconnect()
>    sees SOCK_CONNECT_DEV and sets sk_bound_dev_if=3D0.
>
>    l2tp_ip6_unhash() only touches sk_node, so A stays in
>    l2tp_ip6_bind_table. Without SOCK_BINDADDR_LOCK, inet_reset_saddr()
>    also turns A's local address into a wildcard.
>
> 5) A connects to a non-scoped peer P. No device is set, and A moves to th=
e
>    head of the bind list. On receive, __l2tp_ip6_bind_lookup() then retur=
ns
>    A ahead of V for conn_id C traffic from P, on any device.
>
> A later commit in this series, "udp: Ignore a connect()-set device in the
> bind conflict check", fixes the UDP side. It changes udp_lib_lport_inuse(=
)
> and udp_lib_lport_inuse2() to use udp_bound_dev_if(), which returns 0 for
> a SOCK_CONNECT_DEV socket.
>
> I couldn't find a matching change to __l2tp_ip6_bind_lookup() anywhere in
> the series. Should L2TP/IPv6 get the same treatment, given that this patc=
h
> moves it to the new disconnect behaviour?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261130050729.893-1-juanagusnicco%40gmail.com
