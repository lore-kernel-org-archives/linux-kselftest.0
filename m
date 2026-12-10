Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933454;
	b=zxR/3vqLWO8Ki6H6f9UJiB8s0p76+OpIOlAm4QNcqkEyRb+BytajxVLogpr/2RFtUUN/
	 Wzia+TDy/FmasBBj7GpgsuGM7R9/5XZMc6WjSeEWab9e6ym0T6ghtMP1L5V9DNUwcjs6Z
	 UNgxIzo3LWbrEutZzrwbED9uqDIPXybElHkGep61CGSs40Qh2fUirw48PZulBxNUJ4J1Q
	 topEjQk9euLC6760ZtIN+oxwRt0+/aNekAfIZKcmPwC0YE4EXLbqa+x0PeC8wTJnwDv1Z
	 jH/I+hWbQtUONeySxsFebjMoUxA54Eef7L3whKliWCTh8T0MJ/+NnakemIyOADuz7MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
	b=zWfTc5h1Pv8XfxjGhKhDB41dN7AYAyL9bqKvBv8+4ENpa5mvdkjKWiJhT178a3s2lk6Y
	 JEOTx4u3hs5U87o5u7npTsTbHWTZYpo/Gnwl3nwwY/SIRWbW2d+I/sd5ps8WtvskNMjtM
	 isLwwYt5AObqr+Tp4/PbfvyV2GyrWBLpZjdWlY2DLTawi7SfG43lEsiCju9eaG+eczMwt
	 nQL4bqVYW2+n9bTM0YuXOZiSfl+4nBiVyjafrTP6uhvf0RlRr0EeXX9QrBuI1QfxRJGsD
	 bU9KrzBQcbAqJ4RFOlTPgcUApBD/BXV7AqfRnDnM8U8I/f0fNvXUKo9g/lnACnCZO/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z+dslCaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C41D606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C41D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z+dslCaR
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so197a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:10:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796933453; cv=none;
        d=google.com; s=arc-20260327;
        b=KOWwrfDvmT7m8NDHWAgLweSIjShGvqm1byjK0gwrsweXzPzOFRfnYzbXR6rzKxFM6V
         ifseG3ncEdn2Je0s3Dy9QsWcF/qIhPZi3F8S5n15xcItuj06S/bBNBVE6uzR7JnL5URG
         HhxKrJaSpPDFeXMrbYuBvPmmfQEIb/iHJ/PDeXgxmm+yfDmvxb2I+ufIzMijHLM7hRkb
         qHVIu/1nMgwDgV756nCXGNM0yz3UT8piko+CAZrMrEEQp2sLZFF4qRf+Z9KgxeE2vKKQ
         pczvTyZRIt4VVYltTwDACjNcMHsGIO0yCqngw5LcYSkvqd/V7XqksaceggZ4rd61aEpt
         XJpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
        fh=azGwy446KSAv6ixb6BsGQCNY1pcKITQmC0RuYZKRpHw=;
        b=qB9/i/GmlJ9cbhc7pbia1M9KCXuGNoluWaG8f5Ze6mVo9UKhUhr1smZ7656wo1sOvJ
         ktVQIvgBD2UkE9MuRoLioYKqEYJAfE5oCkkIvD1yehllI9cKuSM6ii3nBsWJU03diE9v
         VyqarQV8sh90Ve7bEvJ8y9XUcLhNqTqUlDK6ah7zp0YIWBd3/h67SBebfvlKZ7cBBY+u
         8giAv6aagIYPDkbepL1AUA7YP6udhcrE5jbPPzgiR2H5XSxd4tOYVwXbGenCoN0KjSuo
         83BjEmN14HamppEr9BvYHWp6gQAXE2oT2YaDSCD4325+15hrchBLRxqwPMYQwTzHqh1B
         obcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796933453; x=1797538253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
        b=Z+dslCaRO+SnC4hBJPnWio8otwv5kdlHGyZ/PkIzKqBncGZIYHEM2obJqYMrMvzsz9
         qsEh2ZqI/9kmd6juwcWD3JsCtb1DbcTjYlCrchJtUM94afd3/CHTPabhIU3jc/Bvb3uy
         XMQbjdvDLdvM9TyM/3ih+FWQ0QHGOVIOADpB2Pw8E+e84vBvfEzheHjAKRWJh8vrt0yG
         RWNv5VrNPjHPV4UTzFqq4eJWsdi+IOwaKbd28BhJYvGqe+Dtzy2bBrkmqDpz+x8ABhHv
         hyS4LswH1eHYqYMHIyZc5HNbgSa+3GMPTPy6ACzZf74XtdjAvkfYcelp+twBjx4UP8b8
         CRIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933453; x=1797538253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
        b=VUixcfmtVhXHwNMDDacNMkcOTGjvhwqqLnONfGvKTsE/K3I1ctWYQnNdRtCQcS/bE6
         Le7cqbXo+/CTkHKK38uZm7tQNL51DTrD2IvuZUb22iCSM1FPmwmCo0vhMkeLUiK2STPD
         uaEbwu4bp4lm0kmRXQnwAL5o6rU1lX64yuojXwYcGlx/u+1rKxNkIU1awOWEbJ8YovgY
         dUVKss3+ZjjF90+/VJe7OC++CtIoDc3JFp/AlEH04cF5WclffBqb05OHlEUkhVthAYS5
         84/cegefbLl6NDta63AAMXqv9JhuZ1p4xmEMUKEnQFTDNEPXYQJEn5M2b6B4BhrY4cyL
         53sQ==
X-Forwarded-Encrypted: i=1; AL+hErFHPn4zOXhx4R2M8NxNE56GdPc5KpqVw9zp5Lyqn3uO+3xy3/jwQy4vNlLPoWWDHbCbjNSUNcfk/nFtCJEw4xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0BeXfsxML3a/NTqj+oZlmK/wyP4fP7A4nL0wbvnvfGonF8TUK
	rVxwozJVS4dGilrFyQKnBeFO+h2RT7ADsze9CCKPF/7THAdHhzZfd5dEE6tJs6YOyKp3rU9rGBs
	X9AR36BAlqwMMa3RUh+3Iw3RnWKbJQvsNct2MEfeF
X-Gm-Gg: AZFdTZcF4lPWu6eNrNzTeYocOE28e6XUfvALqBmC1rPDNocZk6TN9n9yV158tAMVB9b
	guIn76arnYkn0b+eXQJ1bQLOAmJuddQ1OX6rdUrIXZslEmuy5t1+BrvBVipBs84J5+mfe4VnO0h
	DRTe/bKKizB/fXwlP8gfP1rJSqOlGBCVm7/C8i6mfpwqbTAw/MkY/V5RjauX0XTAxcz1YZHYxE4
	OZfLFCiRo6BvsJJ/YapHeNpKaJLYwP48FXB7o85yS8RsEK2g3OjpHkQSRnXHMM67m7LMmjs1/CQ
	1PR48a5+WcftUPZq3m4aecKKsIcGpxxxOyjLg735N0KjgFUputzBFDmhY6jNH/6a2J/m352GNpH
	W9MTx7vWIVD3Fh8TojxPDQRbLaFSoQDWvyZfLElkbaiO+o0zUXXL1xQeFuwb8yZDOxLtN/I2nzZ
	tWvK1fVNh0nd9JqZv08by23y3WxF33Lrli50ZNkv0wSYtZPKMoyFabO9NuKNaezmcFghv6N9ZVH
	5F0LaEByfOhNTJr2OI=
X-Received: by 2002:a05:6402:2387:b0:6a6:7385:3eac with SMTP id
 4fb4d7f45d1cf-6c17baaf704mr6691a12.11.1796933452366; Thu, 10 Dec 2026
 12:10:52 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-3-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-3-bjorn@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:10:40 -0800
X-Gm-Features: Aa3M54qGn2FioqVew3S8HiwIFg6P946DxYptaOZDKeRwEBPwsmXih3j2Qd1KvYw
Message-ID: <CAHS8izPM+tEHrky642cavk6bFVfTks65-rES=1+SBcBjoERZcA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 02/15] net: Add memory providers that only
 feed XDP
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Wei <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, 
	linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:28=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> So far, the core requires header split for memory providers and
> refuses native XDP next to them, as they serve payload to the stack.
> The AF_XDP provider later in this series feeds only XDP.
>
> Let a provider declare itself XDP-only with MP_XDP_ONLY, which lifts
> both rules. Drivers opt in with PP_FLAG_ALLOW_XDP_ONLY_NETMEM, and the
> install fails on others.
>
> The provider takes no lock. With the flag, the driver lets one context
> at a time use the queue's buffers, its NAPI or an operation that runs
> only while that NAPI cannot use the rings. It runs that NAPI once
> after the queue starts, so that a queue that starts with FILL empty
> asks for a wakeup, and passes the buffers only to the queue's AF_XDP
> socket.
>
> Add netif_rxq_has_xdp_only_mp() for drivers that size a queue before
> its page pools exist.
>
> Until now, classic zero copy could not bind next to any provider of
> the device. Refuse it only next to providers that block native XDP.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Fold in v1 patch 11, netif_rxq_has_xdp_only_mp(), which drivers
>       call before the page pools of a queue exist.
>     - Refuse classic zero copy, also through netkit, only next to
>       providers that block native XDP, so that it binds next to an
>       XDP-only provider on another queue of the device, in either order
>       (Sashiko).
>     - Say that the private data of such a provider starts with its
>       net_iov area, and that a driver that sets the flag lets one context
>       at a time use the buffers of the queue and runs its NAPI once after
>       a start, as the provider takes no lock.
>     - Say in a comment that the core counts an XDP-only provider as
>       unreadable.
>
>  drivers/net/netkit.c                    |  2 +-
>  include/linux/netdevice.h               |  1 +
>  include/net/netdev_queues.h             |  1 +
>  include/net/page_pool/helpers.h         |  4 +-
>  include/net/page_pool/memory_provider.h | 19 +++++++++
>  include/net/page_pool/types.h           | 23 ++++++++++-
>  net/core/dev.c                          | 21 +++++++++-
>  net/core/netdev_rx_queue.c              | 51 +++++++++++++++++++++----
>  net/core/page_pool.c                    | 16 ++++++--
>  net/ethtool/rings.c                     |  5 ++-
>  net/xdp/xsk_buff_pool.c                 |  2 +-
>  11 files changed, 126 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 82e608e733d9..b1f8e3b9292a 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c
> @@ -289,7 +289,7 @@ static int netkit_xsk(struct net_device *dev, struct =
netdev_bpf *xdp)
>                 ret =3D -EOPNOTSUPP;
>                 goto out;
>         }
> -       if (!create || !dev_get_min_mp_channel_count(phys))
> +       if (!create || !dev_mp_blocks_xdp(phys))
>                 ret =3D phys->netdev_ops->ndo_bpf(phys, &xdp_lower);
>  out:
>         netdev_unlock(phys);
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 694b6d29f680..9e542d793df7 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -4459,6 +4459,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev);
>  u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode);
>
>  u32 dev_get_min_mp_channel_count(const struct net_device *dev);
> +bool dev_mp_blocks_xdp(const struct net_device *dev);
>
>  int __dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
>  int dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
> diff --git a/include/net/netdev_queues.h b/include/net/netdev_queues.h
> index c5335e935b7d..813388778797 100644
> --- a/include/net/netdev_queues.h
> +++ b/include/net/netdev_queues.h
> @@ -235,6 +235,7 @@ void netdev_queue_config(struct net_device *dev, int =
rxq,
>                          struct netdev_queue_config *qcfg);
>
>  bool netif_rxq_has_unreadable_mp(struct net_device *dev, unsigned int rx=
q_idx);
> +bool netif_rxq_has_xdp_only_mp(struct net_device *dev, unsigned int rxq_=
idx);
>
>  /**
>   * DOC: Lockless queue stopping / waking helpers.
> diff --git a/include/net/page_pool/helpers.h b/include/net/page_pool/help=
ers.h
> index 28635ce9454e..e3cca0a8efa1 100644
> --- a/include/net/page_pool/helpers.h
> +++ b/include/net/page_pool/helpers.h
> @@ -513,7 +513,9 @@ static inline void page_pool_nid_changed(struct page_=
pool *pool, int new_nid)
>   * kernel. This will only be the case if user space bound a memory provi=
der (mp)
>   * which returns unreadable memory to the queue served by the page pool.
>   * If %PP_FLAG_ALLOW_UNREADABLE_NETMEM was set but there is no mp bound
> - * this helper will return false. See also netif_rxq_has_unreadable_mp()=
.
> + * this helper will return false. An XDP-only mp is unreadable here too,
> + * though netif_rxq_has_unreadable_mp() leaves it out, as its queue need=
s
> + * no header split.
>   *
>   * Return: true if memory allocated by the page pool may be unreadable
>   */
> diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_p=
ool/memory_provider.h
> index bceb5f7740e2..ae300f9504d0 100644
> --- a/include/net/page_pool/memory_provider.h
> +++ b/include/net/page_pool/memory_provider.h
> @@ -19,6 +19,24 @@ struct sk_buff;
>   * Per-provider custom logic must be delegated to memory_provider_ops ra=
ther
>   * than handled directly in page_pool core code.
>   */
> +
> +/**
> + * enum mp_flags - how a memory provider differs from the default
> + * @MP_XDP_ONLY: Only XDP consumes the buffers: they never reach the sta=
ck.
> + *     They back the RX page pools of the queue that set
> + *     %PP_FLAG_ALLOW_XDP_ONLY_NETMEM, so header split is not needed, an=
d
> + *     native XDP may run next to them.
> + *     XDP may read them, but userspace may write them at any time,
> + *     so the kernel must keep its own data out of them.
> + *     The core finds the &net_iov_area of such a provider at the start
> + *     of &page_pool.mp_priv, which must point to a struct that begins
> + *     with one. The driver uses the buffers of the queue from one
> + *     context at a time, see %PP_FLAG_ALLOW_XDP_ONLY_NETMEM.
> + */
> +enum mp_flags {
> +       MP_XDP_ONLY             =3D BIT(0),
> +};
> +

My gut feeling is that this is a bad violation of layering and
separation of concerns. mp's are meant to be (and should be) dumb
memory providers. Even the pp - a higher level allocator - never puts
restrictions on where the mem allocated from it goes :(

And what does 'they never reach the stack' concretely mean? Will these
net-iovs never be part of an sk_buff? How are we going to make sure
that never happens in posterity? Add checks to every callsite that
adds a frag to an skb that it's one that can be added? Or is there an
easily-maintainable way to do this I'm not aware of?



--=20
Thanks,
Mina
