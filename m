Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401658;
	b=Uhii9q93AthAFjy3aDWmF3sEp+c1MNuzPYGon70ZHQNS6bx3kX393Ve7VWuqpjpA9z+v
	 NrrnK7glfPnHFiP+GuWrZOEHZdbVB+0Wm8TUOjvuXGmIfUis12ETr1YlR08SAtQYozt2s
	 4V36oMFBfVjTVwbgQhERqbwXmqcOU5gGRWvgCTUsif6964tO0ndmEIWaOldtAIDvGVitd
	 1IkPCLsCWM5/K865eMLB9hPGLzvf+XIFovv6HcUgqUp6RETT21kYM4VjOLqswtSX+HPTY
	 kKXokOrU3v3yRvLo/4EkoTsHJu7tEJG0xmyDC94JF+VzpjIjSvzH0TxKzzZo4TakEtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
	b=LEYAmzkxa0Er2Q+GHJnbQSbNz444oOTVIEi9ZKgXqu2Iv0/B9g9VAH9I5nxtEDD0VJyA
	 TomdZWRrlcRM3CeilKQpDyemKWlgO/V46DZoaF+wkbgZCWr3+3jCeZBnv6R4zCs2MCtZ7
	 maiwxaw59N7fvqF7C/MuS+36BkJbJJAcx/L+hhQCueSMGw/LZW++Ffu8zMvIun/2hxGUi
	 AK4oqFHu81TAASSf4aXrwdWXFDaC8Je2+Tt7+4C6N1s58uR4g7JFM705bpJLd65G2uFzf
	 jQUObjYqYXyjrSc6pMaW4DxU79w4IMjXzVIs2vHVNiyV0oy7pLJek2IBXrv8HYPfEwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gKMf2XRt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4220606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 16:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4220606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gKMf2XRt
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da564d9f2so1294668d50.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 08:27:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401657; cv=none;
        d=google.com; s=arc-20260327;
        b=OvDCzGK62wZVoeJ1VjV/7Yr5KTPywYUvTDW67H4dvCxDjJlwDW0L2aAaNCZWk9dC6r
         3YpN+EojPvLxPWi4jkbnfELiELzkjvsjZcSfklQXztZnRBZ9LHKZ3acY20mFR4BI4OiB
         QeVTeWeary9wrfLS+AEp840zik9XKgMAkz88irE6ZaGbxrixbVykntU076vhR5g35SrI
         vqaqmhA8Bw1yfcNDdmfeIcYkXIuKC+VCPWW8iBl3qF1BL+O94/FymcvyhvXQwk8bI1r4
         YrSWrnpXh72gj5ZSPDJ9T4dtq/40lxBnnKMekqsoE0XqpzGy2keKWurBuU3uHa9Awmaw
         Yhdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        fh=cjsOTNlmFxOAzV405QzwwQbVYAYFs9PUKaugQkEIzTk=;
        b=LMokS+5r2YdEcJS8PQfVhlfHktwDGd2pZaVAb73uk9Sf/CM7X0vhQaWCO2jKJGg+FD
         XpK03Bkf9nJkbLiKp3DQJ6gcpoofeMis0FNdCM2b+1HFxC5Z4c3//6j5lWVnMtJSsD14
         MOF869I7fygFjTWKtTan2LpSXwIAM451bJdBJ7Jn+pqa6ZB8cBOhAMEKGSoM0pptJz0G
         fjv1OHakEDb3kjU7iTUpN5ANLIvFkOQrdqRHtQhpVyYcFvXKc/V1s4u3K0TZD+SIuR3D
         FBo0MxKPpXWb5S6dwLfgOndU4yY46uleVpMmN7vESilAvwKJ5hQtzjHGc2ohBpZ2hHrk
         oF+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1796401657; x=1797006457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        b=gKMf2XRtlkAbAude0bZg+OJ/PB+TFVYkX3zDVfLemfB9uropfQGF9y00qOR4jrgJCQ
         j3rrCChc3knZBVi92ofKf59alKrtgzy2J5Vz3NRXTy0kr4DFVkg3Q/UnXZmwFnCrBn+n
         QuOzYfOaTNnNoPa1W0NWXbcIjsQLThXscWDi5H/cF5ZC1R1vlpUHF9IqOPiXwOboe2vw
         MLr9mtXM1eX5gc5LjGVISKxhuw7C+RiF24h6hubaJWuNX1op7J0BAw3fqJa1CyqO7cVL
         XqOEMwsZuaCtaIG3x2IerAoOeAQ9vwAURUGDNtw5/1PHf8X/YDQ8z7KEFe7rQ8OHS2O0
         9OAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401657; x=1797006457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        b=CGdHCjoPsCaV+YIofzOev5F8uFrhii0lsSscSzaqyx1lUNKIvG7WoH5oJazTcu3cOA
         vLnnh8QxxlGOOByPP5W6pEtWNeMwIFVnl1c8BzOfFM+Fa9n1JmawbEebyAD+DsiIprZW
         ikc1dGPe/p6qRWl/RsIfb9Ak95PTDi7xaUUylWHo7dGwPt3xbmOJnXtiIvc5zsm6eHhH
         A2Rn6Uq9NVz3gSmd6R4MGn55G7eDbuUAHxarmaiffVy1PgfwfSywSOs8FoeFOYZnTrCu
         NOuCsngU15hef6yVAlLVwWK7nYOzvaS+EgBJfddomJ/Q1JtN3/N425jETfN6w/dkF92f
         kWhQ==
X-Forwarded-Encrypted: i=1; AL+hErFJgQUOclVKF1wcKt+YcJNfG7jccx4rTk4eV3LMs1NEqfRgsDdhLWw60vdzZHZdH4FH6jIEO7YX9CGDdvfF6/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uETg5GeDmFvhzkDHfpmMYoZuva0A06xqo0/2CzbgzgFhsCEeo9Y
	9t0vmwHhE3fAdOiXUkj9dm5TTh6GIzgwOrkx1p3jMzpradokmvb17Rv0ll3ekJkNzeoGN1N1mBt
	oWVLN6bdB4STlQmrln6VLKn0Hj3oycDtg9jK4JNEQ8w==
X-Gm-Gg: AZFdTZfFuXxjPErdFmwU+KU1graPUs+xAoBOFssKUdvqQA8sdAWziaoCVg5JCqhrRuy
	15kYMhuatBy+jedbePs2t2kO+jP4kmzJk/PhyVMkuV7JkrCDYzNC8Th6eGtBE05if/NyRZTtpvo
	+CasHCIDZRgdvm+kNPV2rHn46CKiiw0VBJmavhjbNWZtntW/UsTRqzTdgMOHYGdxuDx0zoR0sqQ
	+Hba6q4ffXWAUVdvybfdqmd9G51Y5My1eLynI3K1zkYh+A6cVjg//JR/W7z8KoMMPwR3yhTQbXp
	x9JtIaKza9+pRN8t1FVtK7wfktSIGa0XrajD/qyGs3qid3/r7g2ENComJPEKYib27tUwx7bMlHj
	kONdgonmaOIeP7GiYsbT0oo2uL7Rx8VS2EYt7Z9OVXmeMSnw6PY6cCRBoqBZfUcsbQ4BvIKWjmb
	QTA+9oMSzbY94L9A==
X-Received: by 2002:a05:690e:4012:b0:67d:ad6e:f90b with SMTP id
 956f58d0204a3-67f6ec5827fmr1371554d50.31.1796401656773; Fri, 04 Dec 2026
 08:27:36 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-tcp-l3mdev-exempt-ports-v3-0-f875b1184f26@nexthop.ai>
 <20261127-tcp-l3mdev-exempt-ports-v3-1-f875b1184f26@nexthop.ai> <willemb.ddd823353b4f@google.com>
In-Reply-To: <willemb.ddd823353b4f@google.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Fri, 4 Dec 2026 09:27:25 -0700
X-Gm-Features: Aa3M54p4ynK__tGeoH5S9A5WdrD325YALBQF1Umab1o-ij97gvTNv8rayDRua1U
Message-ID: <CAAv61uR9z2t7TTS=oobVcuoTupUD+pghf-N2k+r6kobhsXC97Q@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/2] tcp: add net.ipv4.tcp_l3mdev_exempt_ports sysctl
To: willemb@google.com
Cc: Kalash Nainwal via B4 Relay <devnull+kalash.nexthop.ai@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Shuah Khan <shuah@kernel.org>, 
	Joel Granados <joel.granados@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:03=E2=80=AFPM <willemb@google.com> wrote:
>
> Kalash Nainwal via B4 Relay wrote:
> > From: Kalash Nainwal <kalash@nexthop.ai>
>
> > With tcp_l3mdev_accept=3D1, an unbound listener also matches connection=
s
> > that arrive in a VRF. If a VRF-bound listener exists on the same port
> > and both use SO_REUSEPORT, the lookup returns whichever is first in the
> > listen bucket, not the VRF-bound one. Since AF_INET and AF_INET6
> > reuseport sockets are inserted at opposite ends of the bucket, the same
> > setup can pick the VRF-bound listener for IPv4 and the unbound one for
> > IPv6.
>
> > This breaks, for example, a BGP daemon with a TCP-MD5 key only on its
> > VRF-bound listener: IPv6 peers in the VRF reach the unbound listener
> > and the session comes up without MD5.
>
> > Add net.ipv4.tcp_l3mdev_exempt_ports, a per-netns port list in the
> > same format as ip_local_reserved_ports. For a listed port, an unbound
> > listener does not match connections that arrive in a VRF, so only a
> > listener bound to the VRF or to the receiving device can take them.
> > Only listener lookup changes. Other ports and default-VRF traffic are
> > not affected. The default is empty.
>
> > This is opt-in rather than a change to the lookup itself. With both
> > listeners present, existing setups get a stable result that depends on
> > creation order and address family; making the bound listener always
> > win would change that for every tcp_l3mdev_accept user.
>
>      This compatibility argument does not justify adding a permanent
> 65536-bit
>      port bitmap sysctl (and 8 KiB per network namespace) instead of fixi=
ng
>      listener lookup:
>
>      1. The current behavior is explicitly documented as unspecified, not=
 a
>         UAPI contract. Documentation/networking/vrf.rst (commit b1165777f=
e0b)
>         already warns that with tcp_l3mdev_accept=3D1 "it is unspecified =
which
>         listening socket will be selected to handle connections for VRF
>         traffic" and calls out this exact TCP-MD5 failure mode.
>
>      2. No deployment can meaningfully rely on the current behavior. Beca=
use
>         inet_hash() prepends AF_INET sockets (LIFO) and appends AF_INET6
>         SO_REUSEPORT sockets (FIFO), the same startup order selects oppos=
ite
>         listeners for IPv4 vs IPv6, and any daemon/VRF restart flips the
>         winner. Worse, whenever the unbound listener sits ahead in the
> bucket,
>         the VRF-bound listener is completely unreachable (it cannot match
>         non-VRF traffic and its own VRF traffic is stolen). For non-reuse=
port
>         listeners, compute_score() already prefers sk_bound_dev_if !=3D 0=
.
>
>      3. Netdev precedent is to fix SO_REUSEPORT short-circuit shadowing i=
n
> the
>         lookup without a sysctl:
>         - d894ba18d4e4 ("soreuseport: fix ordering for mixed v4/v6 socket=
s")
>         - d9fbc7f6431f / 0ee58dad5b06 ("net: tcp[6]: prefer listeners bou=
nd
> to
>           an address")
>         - 8d6c414cd2fb ("net: prefer socket bound to interface when not i=
n
> VRF")
>
>      4. The bitmap sysctl leaves the real bug unfixed everywhere else: ev=
ery
>         unlisted port keeps the IPv4/IPv6 divergence and MD5/AO bypass,
>         non-VRF SO_BINDTODEVICE + unbound SO_REUSEPORT (sdif =3D=3D 0) re=
mains
>         broken regardless of the sysctl, and UDP (udp_l3mdev_accept=3D1,
>         udp[46]_lib_lookup2() when !reuseport_has_conns()) has the same e=
arly
>         return.
>
>      Please drop the sysctl and rework the series to fix device-bound
>      listener preference in inet_lhash2_lookup() / inet6_lhash2_lookup()

Thanks Willem, really appreciate your inputs here.

Ack, I will rework this series. I wasn't too excited about introducing this
exception knob, but I was trying to err on the side of caution to ensure I
don't break some application implicitly relying on this incorrect lookup.

-Kalash
