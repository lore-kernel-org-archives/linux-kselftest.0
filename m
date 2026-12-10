Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796932351;
	b=SCRoi4QIl0RoROc6k9FH5w0oHBp2bUboSWDy72dEL0BTjn1VUJuziSsCDh7stQDPU2Fl
	 pGE5Nhe+U5KE8aFcWlyVpJw+hxDBbV7ZCNudjsGqM9RlC46tzMf8J7tBKRmi+1arIGSn7
	 O2ExD8vb6VU/EtHBFYgfV9OlI1gp0ouD1KjBoj+2Kp0y35SDZyHKwO6LAayoKI7ozgvTJ
	 MG9FfSIpnWocXS0am+iwttJfiqtKYA0BTmW7EHnL8Gfp8Eql+ALqaMc9W+O0E/9T4zlQ/
	 H9sFjYNUX6Adgl8GRLGc3lbVo73H409nA1Y8jOlNEWNB6ExPnWL0PJubeDOLKFKwaMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
	b=iwUjbW+tJtaa4hTtYJP+09AWiSDW7Fb58mCg8JxJJDikWtRe9xmML6FxTrxABABvkB4T
	 DBqgS0+ee7nW4qgdn63xZkfu/Lb2Nn9bX7kAaPwdd6glCLDgrFUMmTMEFTlU40Pyitowx
	 eG8wOl1jJl7uwCTEbQza8gN7ZSa+pXJojsflgauy8seGTJAL21nX5tsg9SZYtTaW6RW6k
	 KbEfMfQdERB4nRtZ9p+6F+OiRaJE3egMQxoDgczSMsHmnj1uJpljbQGp0m18HDYkIULwe
	 2Qa/W6cegaaZbOwa7eK9Ci909B3ontwY8GEljt41EPTorjCuhQfVPNfZKTWmT8Wkjbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K;
	arc=fail smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E415606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 19:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E415606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so2304a12.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 11:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932350; cv=none;
        d=google.com; s=arc-20260327;
        b=B7wEbDZU8I2q+6RN5zkBkJXTRK/3md5nNprhc5hiG4dOX82gHFTdyQpMhoHmn13WDj
         u2CReLQ08m00jTvyVrSD0xSDDE7TLNECHdJnCubdlDkZftnjoYY1DyRCLn6faT5LSUx5
         ZU3DwmdYjggViNMshzsFhyDAXL8F7WodQxru0P2Q6WT9iddCaFliBdKtbLqB/SrfCzwx
         KtazybzCm4eK6LaDEI9QyN/nKQKJgcWEsXPHVBu4QXUooUeIm7BD6967INXSVNxHRsxe
         sbILKRQzGmgqJbw79ty4rFX+AEs/qx5Q/Uh4I3Y1J8Z0biU0JPlFYAFryYMEaAuZH/v1
         8amA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        fh=8V9Rm5bQJboKKiuiyl0x9ATmubQ/FffxhoINPvFceLQ=;
        b=Nr+T4bbZdAJy4ywS0gSC5k2WWH3EVwACHa1TWwS+zEhvpiJlN+PWdCaDe5+UlLS26b
         5dg7bPEmtlu/GtJY4bkqeqhipKe4HVk645sqayRBpCA1lcki7VHORkTh5vJL9v6A67Ld
         akVA6enqcRSeglH5s3pG7X+arzA5jnIrROvVYfPcSEiFQLDVLCZH9TdbyB8p8HGWsvxn
         hb498YghdmmLNfOXQJ6OAOQ3L5tB3pgEXQmytAd2zwvlbRAnUCdf5RLyRflY2A0zq10G
         1x8UujubjeI29uh+hkIuqrsIXV05McCYTO4KRs72Zg95UWKM1uGlxrYvTjUH7Q0tlULM
         haqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796932350; x=1797537150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=dEYQUn6K/p9qTw543/2dUj58bXRrLUsqt+aNHfMAX5lvwev+9oHz4rdnFsObA/H3hk
         r/is+j/+IHWi3+7//uCpvnEuOAAadnKxN9yc6fbmTDM7WQ2nsJsFiBzcqbyNZ6+kKg2a
         SOe7tTReqSOnZwwQCsZrwECjTwTcPms2i2cgcEhYxocDykM/a8zdftMF6I7EYu5epYBd
         fm7Zpe4+eqvNNti7MEgYrlSeTBeq7YjxMHZMzLJaX05qH9agX6SigSxcQV2rD7ZGJJdP
         8gNVHG6IbVCpTxiU2yF3ejJElcIRmUfBl3MdloXt6FSzaeQLk0McPeSjZDcXDMQ5oJ5v
         /Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932350; x=1797537150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=QtZQVmnV2mNa6VEyxG4RN/3N8pHcT5yTUJDuUldLxoskfp02Kk1FbcDV+zSOSPGRJf
         mD8fjDsRUfPA2HFgY/2OqkHCbXdS0p9mxIW6ScvucQKDTa4o3lGKbPm8jTMj9jrSSMfY
         ctUJ+m+/LQzelVHjdTcMO8xQEFBDHi+/tqrHdrJRwavQ0ntnZa4Z7QKekwbzfcKBiEjN
         S+JFq5nuT0ZxrM9NBoeTZQ9E7vFLWOmbRg+pLj0gH8BWI3fwRbYqAcE0mxIwV2LFAgn/
         K7AywTPgZbeNmVYY6be7uQR6o2eyNv7ByekaBECSBeM8ganNbInjBmBc/rM2bmWhiV4Q
         9WrA==
X-Forwarded-Encrypted: i=1; AL+hErHKg4YPPSfl682Vklt/LOqGQK0372F/5lGDWJaBf5F1LXD6LSk4fhyxkBxIy9AJgc269WyZHzEcZ6ZnomR/eKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAJrtP+m4vkcho0jbsFTvvEfiXoF3td85nBZ9TXDiY5vPI+436
	v8uXOBgdx2n7wwPpybgC13OC4GDPKvUenvPtCo2CaiJus/o5BNNNbIm0UTQb5Ebg7S1dk7Erw7B
	2nxHrEvefcbtAmHtMy42vC+ClmTiK2wqhDhoh1WFF
X-Gm-Gg: AZFdTZcZsVzZs4pSkPFKqFh3Ym89xiFSTKNcW846bvmSsgwOQpVDVHXDVose24dLB+u
	MsTfv/LUi+Z2qPAZfuxhqfhi727Ol64Ac1dW9p/itl1DMrX3T9A+jaWS8igPBuGMQ3HsSu5RRFD
	HeT3EBzMr1up0R6V84KxdMq7Io/95VENCjH8omDwn7Ucz5oi1BypWRebykZnJghXSY7sJFfTQfY
	T0KkfkFKpI/KSNe0OPM3SXexREZ7u2n055VLFNsmWOCwyxKDHefSS1MIUnv99DdQllmKTuwejhF
	lvVwHSFU333cvigNbjd5Nz2WORwmMcWI2KpBgIq/TmKIiP1EtJu/+N2wMtSblkdZSTlXKsOjU1l
	mqQ69DN3wILAJ0vUMguYbGGl6HLCKE4XQam+eR9sYpyXyMkAfV87//PYUeGYqSZrAG1HeJ5fyia
	SphMzY1Fn7Sf05TUYOk9z5yLBifLLsZHQpYp1thl7v3BY85owUezsu6JYwjJZDbnA7iKOkpw==
X-Received: by 2002:a05:6402:c1c8:b0:6bc:c257:9e6c with SMTP id
 4fb4d7f45d1cf-6c013ad409amr69422a12.28.1796932349319; Thu, 10 Dec 2026
 11:52:29 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-2-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-2-bjorn@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:52:17 -0800
X-Gm-Features: Aa3M54rea_C6i3cHYuKKnd_4C2CXc82YjJCrss9HPopC5MqWrvqutBCQyuRF_Lo
Message-ID: <CAHS8izMHSyiaxtvqz++x4QixJOuxz-nzmK34nq90=wXKQi59rA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 01/15] xdp: Let memory providers expose
 net_iovs to XDP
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

On Fri, Dec 4, 2026 at 8:27=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Currently, the address helpers give NULL for net_iovs, so XDP cannot
> read them. The AF_XDP provider later in this series backs net_iovs
> with UMEM chunks that XDP must read. As for io_uring zcrx, these are
> user pages pinned with GUP, whose struct page fields mm owns, so they
> cannot be page_pool pages.
>
> Let a net_iov area offer an XDP view, an address per net_iov that XDP
> may read and write. Add xdp_netmem_address() and xdp_frag_address()
> for drivers and the BPF helpers. They give NULL for a net_iov without
> a view.
>
> The stack still treats every net_iov as unreadable, so other readers
> get NULL and fail closed. Such buffers must never become skb frags or
> xdp_frames.
>
> Providers still block native XDP and need header split until the next
> patch adds MP_XDP_ONLY.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xdp: Let memory providers offer XDP a view of their
>       net_iovs".
>     - Name the provider by what it does, AF_XDP with explicit chunk
>       return, and say that MP_XDP_ONLY comes with the next patch.
>     - Bring the comment on unreadable XDP frags up to date, as XDP reads
>       such frags through the view of their provider (Sashiko).
>
>  include/net/netmem.h |  8 ++++++++
>  include/net/xdp.h    | 47 +++++++++++++++++++++++++++++++++++++++++---
>  net/core/filter.c    |  8 ++++----
>  3 files changed, 56 insertions(+), 7 deletions(-)
>
> diff --git a/include/net/netmem.h b/include/net/netmem.h
> index fb693bc1702a..4cf4ee1cd55d 100644
> --- a/include/net/netmem.h
> +++ b/include/net/netmem.h
> @@ -104,6 +104,14 @@ struct net_iov_area {
>         /* Array of net_iovs for this area. */
>         struct net_iov *niovs;
>         size_t num_niovs;
> +       /* XDP view, see xdp_netmem_address(): XDP may read and write net=
_iov i
> +        * at xdp_vaddr + (i << xdp_shift), xdp_vsize bytes in all. NULL =
if the
> +        * provider offers none. The core and the stack take every net_io=
v as
> +        * unreadable either way.
> +        */
> +       void *xdp_vaddr;
> +       size_t xdp_vsize;
> +       unsigned int xdp_shift;
>  };
>

I have to say I don't entirely like this, and I don't understand how
this came to be in v2. In v1 jakub commented that readable net_iovs
shouldn't exist. I responded that maybe they should, and he didn't
respond. I'm not sure I convinced him.

But then this patchset comes with the really weird concept of a
net_iov that is only readable from xdp point of view. The rest of the
stack thinks its unreadable. The cover letter alludes to the design
being discussed offline. Was this discussed with Jakub and he's fine
with __this__? If so, why? net_iov_address() returns NULL but
xdp_net_iov_address() returns a readable address on the exact same
net-iov? Seems like a mess to me. Either it's not readable and
everywhere is not reading it, or it's readable and all the call sites
read it except for the ones that chose not to read it.

And net_iov_area s meant to be exactly a common struct between all mp
agnostic net-iov data. Putting xdp specific data there is not great.

If this was discussed off-list, it would be nice to do so on-list and
include me. I'm curious why this direction. net-iovs maintainence is
complicated enough, and I don't like the idea of these
sometimes-readable netiovs.

Also my naive understanding of XDP is that on XDP_PASS the frags will
be passed to the stack. Are you doing a copy or net-iov to mem
conversion? Or these become unreadable net-iovs on the stack and
things like csum and loopbacking will not work on them?


--=20
Thanks,
Mina
