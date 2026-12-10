Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796937924;
	b=A3t/sRvP89drC1GyJRBFLA/0rwM5w8sr7v2Hul02P061z+7LvAXbBarFJVLYUQfs+cKe
	 djEiDEKT5EXL5u8EL4n1a2msiil4dkJNRFhSXfu58rPQD6bPGPR92T9gNTPfgJOQeUnVV
	 o9uWLP0nA5bPoMAfcugGrO8uZmqbKAXP80qPv0TfPAL5lGFJPVy7E4+UlMVngDHMdYGEs
	 jxq9Tk6BuCH/rAr/YfD07g4t3yfYoduOHULOqwUB5PeFIJ0aikhu4Fr9QQO1iNuCmyMkP
	 YT+DDgtlf3JDsKQNdZlxb5enLXlNCslMFZ8gwbup5KpkLZecXnZ1brkScFr9Cg8QUrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
	b=IymOSbWCDGMbNFymK87GVTC7eua9uOHOU7fk/wAMQDaVUZE7DVMAzlLq7GBeJBtGilKa
	 2YA+5n1lROXxvC3SQTF0UcTQwGdFTA5ZPJff4dwzW4qfuSKQL+4+zJ1hzzaQ7yp0xLZUq
	 j6L/piVTPE4DVgZ3PmfwmG4BcxUEoueW+IK7WHUDfwHAImhcoRPUNAS295mpoyCGnF7xN
	 /b3yZktzYKWKkknQT5/oLE4QukeKH+xbOSQOoNiCYQuUuFtAg4C+XtGlqwG2pLbbjFQ8/
	 RmFlQXZMgv9LtlajdKra7o5tqLPH8CmJuu8ITPAac06TOKcVlxj7BbTgciIl+LVoZfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQ2Z8dgE;
	arc=fail smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4B9606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 21:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQ2Z8dgE
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3769a12.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 13:25:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937922; cv=none;
        d=google.com; s=arc-20260327;
        b=aoXoVWribQEKP6ZNX34K5r/8wYFuonDXX1SQBClJ/D6f0uUuwNK1XcOOXbb2ogYig3
         B7Y6Z9bRVpk+DRmje/ggFZGW4p6ja01B+0n7axIo0+4AX2jH8mLBj4+0jEFIIyEwhUwM
         2vG9Lpmc7N2nFqm7+kGUGwxZdvHtcpSQz2jcyxoZrbbLeKKiiKShGk16clty0Ucpf35E
         MhKH3UzuNlgP6FLJbtvGLXWDdck2eQq+eX82a4JDigDUcEEwsRUHteYjum6mX4EPhfmN
         3O/TaaEzQp3F0aMeMnRV/LW0niggbw3DMP8NIhZZMOtmbsxqGNPsoE9HOpU2K7lSe217
         sCwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        fh=jNH6DO0AvJaC+EWNSCOZp/XcE/I+GOcNyzmyVwxU7iY=;
        b=hOaOlc0V9Nrz3+B55nH2QW1GRosXGOGEevk1umOiB6IICIlKjMzVUbMYCxerugCskN
         MsA2u2HL3h0/QIojOq3rhui6CIvCRwBi+hiCgdR9bwtrMUdjT+X7Mmeyvc0E6AkOY/1N
         IRI+1Rcm2sG9UfhTF3Dyq6nLpAIevjEhUtLyexoG1R9PE1ZLGhQt/uLVmzxBGepgMu9V
         FAL9C8pandkocwk7sTKAR7rDVuhT1W98TCx3j7ywSW2/odmfMnkT8ZBOhBeTT8Q6CAzs
         qFX1PE4T1gpNEFmHxLJoq35uXrZVOfZ8DxtUT9iGx6bED1p0tzyTs5k0ACBkAPcxCTXr
         KG/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937922; x=1797542722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        b=mQ2Z8dgEGL6CZszEQMYpXDc32W+R8aFkAwU6wf5H27vkYRddCmiHaO0mKprXNwIK0z
         noOXEP2bkpcQ0awFujvb4+NADZgPpEhQ2KZssQxX7cdMmdk1S15EqDHIhqFyA9IDT+jR
         5ZVrzWIrAkznpDQyhWyvfWDiLPv6Gj4jgzPCStF20ceLswLLpC60X2GputHttbEvbMkq
         RcnR7gxxDfMXvz0UP4h2Atfb0Aye+7a8YtjYCDQk+7Y6S6jnCzQ6b+BtPdSJf39U9fSt
         1Cr1dv2TMYhnMnkK3dJySfrfhU7xt7CjsOmV2sBB5Bo5MFsps0uL79fG0uhbzJj+QQll
         o2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937922; x=1797542722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        b=Pvm82gPHiyVcgAcUOHuE4ZqPG8Ro6gmshNyac7EVCC0Hm7nTvrrZAX/fdu71dF+ned
         A36cKZ/g8s2YGPxovg5sxPELNRf13Q1mkCJwkLpPteDtBBWXTYlbIaU1iGNetrBnZZqG
         5VR0+a6ok4g0s8hAc59wUgdyWJaWMWzZogI0TFMsvC8kx8+AXQXlgYcD9lcQ4Y02l6mh
         lI5kPTyOyaQEyrjBSiDsMMqTEjmjwHBg2LVMiqbyt+W1lNtCejmeVitOznpDymKG05qW
         ipf+UJP5BCXkk6TxQsADtuAvD2PM0EFgQ9KjZ21EeEqlC/wK5gprOaVNL6cKxO0nQuWe
         h89w==
X-Forwarded-Encrypted: i=1; AL+hErGM2aG4+MsCuOIt/YF7YSTGKQ8uyDeLiON3YoFseTzHkfsKKuyMnma3ZeFO4RaQ46ID++Dk1owTVRs6w88Zr+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfkkm6xcRPXDl/M7Uekmd056VzOQ9c2DZcpwp8w+OvU9NaaTvT
	jKS9LLCYrP3DFjplOgiNHV0H0ZvZVYCCqdy6GXcpUR3pjVkw2I835zGLVJ/Hct3XQMoaO70nKZA
	Ei6YbmX1p0X3TnHVC/YEkdQcehHebOin+RmFsv4tA
X-Gm-Gg: AZFdTZeNfnfOWUZ3wYXJEwK74+LvLwJXfHyfAH+v4z8FdcUv7HSKsPLU1vGKJ3jOsyV
	eCRnpATijE6bYuICgkGLPG18n6zh2mhHoI/t9sL8k1m7F6R08vq8YEadnC/2VWyoyX6A91WiSar
	gfh1f74FmOBnNM//reanq+NbYXOyrE3WiaQVuiRNaIlAcaKbwL/3qV1tQDhwEhT8/rQ//oMO/xW
	ze17qfK+MKi06Ffko2YJF9zAMj8AccGyw5cKsN3AlFYIqi30oOd99pV2jteUTPwRCgkFsJwkG3u
	adaqANDHz8g62d2jT4ig86IKsmEhrv3Yc72w1yR5DWOgu1qdSx6OeNcTf8ZZhRzS2toyXQKd9NF
	9KgGJzNY1rgDxWSR0UeGIbYTXBUj/sX3rJmGIMbG9COdjhZN+tGBW5mvEBMJ+UaS5sp82SB04+H
	hBF/21kkjQF/phyKOEJY8kHahHwfs/+DozkANCnlUABNi3Lg599etECHBQcV/YyCeZ/GsjOQ==
X-Received: by 2002:a05:6402:c4d3:10b0:6bc:c22b:33b with SMTP id
 4fb4d7f45d1cf-6c1a327edeamr2281a12.20.1796937921680; Thu, 10 Dec 2026
 13:25:21 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-5-almasrymina@google.com> <a54906be-b073-440a-935e-6b2ff5897b3a@nvidia.com>
In-Reply-To: <a54906be-b073-440a-935e-6b2ff5897b3a@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:25:10 -0800
X-Gm-Features: Aa3M54oFeH5n3FLyjJFxGTM4EmUEUPG4mAOPI5DTfeZ9czDmNe_6vT_UWeBGmTk
Message-ID: <CAHS8izMHw2KafqxGT3hXJfJFRQ9jWKhYFbyfkiOpL4DYvB21Rw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 4/6] net: devmem: synchronize and unmap all
 device bindings on unregister
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:11=E2=80=AFAM Dragos Tatulea <dtatulea@nvidia.com>=
 wrote:
>
> On 05.12.26 00:10, Mina Almasry wrote:
> > net_devmem_dev_unregister() currently has three issues when tearing dow=
n
> > devmem bindings:
> >
> > 1. For TX bindings, it clears NET_DEVMEM_BINDING_LIVE and immediately
> >    calls net_devmem_dmabuf_binding_unmap() without waiting for an RCU
> >    grace period, racing with in-flight net_devmem_get_binding() lookups
> >    (both direct on dev and leased via binding->vdev).
> > 2. For RX bindings, it skips bindings that still have
> >    NET_DEVMEM_BINDING_LIVE set. If an RX queue fails to close while
> >    userspace still holds the netlink socket open and defers unmapping,
> >    net_devmem_dev_unregister() would skip it too, leaving the dmabuf
> >    mapped past physical device unregistration.
> > 3. It checks !netif_is_queue_leasee(dev), which is now obsolete since
> >    binding->dev always points to the physical device for both RX and TX
> >    bindings.
> >
> > Split net_devmem_dev_unregister() into two passes separated by a single
> > synchronize_net():
> >
> > - First pass clears binding->vdev for any binding referencing dev (both
> >   when unregistering a virtual device and when unregistering the
> >   physical device) and clears NET_DEVMEM_BINDING_LIVE for all bindings
> >   with binding->dev =3D=3D dev.
> > - If any bindings match binding->dev =3D=3D dev, call synchronize_net()=
 once
> >   to wait for in-flight net_devmem_get_binding() RCU readers to finish.
> > - Second pass unmaps every binding with binding->dev =3D=3D dev (both T=
X and
> >   any deferred-unmap RX bindings, regardless of whether LIVE was set)
> >   and clears binding->dev to NULL.
> >
> It is hard to see the forrest for the trees. It would be useful
> to rephrase this to be more focused on the main ideas than the code.
>
> The code is clear though.
>

I actually think this is pretty focused. I'll try to make it more
concise in the next iteration.

FWIW, some folks really like the extra details in the commit messages
for better review and for future git history lookups. It's pretty
subjective, so please give some leeway :-)

--=20
Thanks,
Mina
