Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852995;
	b=gD8aBkMrBU4DfwMAHdB2FOIPRHlzd5Z96YiQJr3RaanhCb6m/TqJ73LqwX6HOE/q3bsY
	 BrESdYgaOxl9KeC2ls/RJVH5mjPZUhbigKDmlJZ3ASO+vXLiaCnTV5GM69Tb/cJm3wjT2
	 SytCbk0IdKhrd/hFJeiH7i/58DCzUfPeMaUvazAbxJIN3QGHm5UI5YqmsmKpg32GwQMdb
	 qYGL8ev82Gdc3pAWz9h+/T+W0gr0aSeFc4DqN41o+5itn1c5JtYjUaJvSpoy6Vp0KNl21
	 fAp//d+PlqOxLqv6h6Ic/XBpgBvEnP4LBQ/+jFihorf+mIbjgZklLWNTmB9vQdALClw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
	b=4YI/D8fhYETwazf5sZ4LWI2Cbj38xowqcrozRaqfm+nHHhmTAfVZCje+5oUbuzi2Csrt
	 3xc+tOmGr3ZL+tVHHS0GP4B+JD+rmBZcI9q2nNb2yzZJdtXXrVtdKSFgjn381sVFUQjyC
	 xHXkceh7KttbB6yRxgUuaMkMFiMOGTgMiHVWTzXOuyzsYlQ9BWBATRLNedw50ARoL5AhK
	 9RHKiscbAfe9wU0tnCIxglbvucn5TM63kQ5ikrKLiKU7HIspfBkkRJPhXvIPhqqXPza1S
	 ZQAeH0lbGnypcbyTGUDRTBMiA5z9Oxjmj88EG6KpqyxMcDwbvlFi8y3xu/HIqFImGaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6228A606A327
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 21:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6228A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99f22e15866so896310241.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 13:49:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796852993; cv=none;
        d=google.com; s=arc-20260327;
        b=XLm9kGNmeNJZ9xeOO4MjwhCqTBD7GnvlfR2m6CBHfWgK20wN34tu8GehkJ7j7D16uO
         TU1NT8Y1bMhf21pZPEdHIPhlXBW+gkJhre0nKh7jHjezFz2Hd4EwRg5SknL1j2gleCj2
         qRNpdZhz0iokl36p7zc9Ap/cHv+cf3PNYKxcz1c7uHqtEcTU6v6RGxqJtyKWc4ngDIkw
         Bh1VQBQl5ZaBUei8/gJ0og3b7qRjruKosP5dW2iJjX0oeMNawd54XlGRyORuYhyXaiaZ
         5AMKU/Xuh3f64G0cbcgeNkBz5yHUCLF+2s/6ThKOWBVooHPpsTGVKQKChI60oMwThUYg
         xIaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        fh=ogp7yj3+1niM+jH7gDBPhIfmIeuQi9Xw5MOvgeBZv1U=;
        b=AynXi0j0LkKhDj0EGpVuGNnLhrHgcnKpynEizwangzGH5vME+pjgMY3bizK21+RaXN
         RqCslkCgstYzaxzoGgVmUNzys02jT6qohN0/z4JPzmUSZYjbFa43hJcHgBd5IlEKn+2G
         8rWTR9T2dMeAxWqcbS1pbF9Sl8r3LFWFV1rhmm/WqYsL0JygDO1RPBlbwTYS9YT4GGDd
         7EFcIouFls4vUEFGAFz0C7HUU61LmN01RPkV4vQm13zxmDVOuqLGUZz0JBMHi5VHCc+u
         fqoaQ6M0Gw/b9Wj8lWcmc+QPZGdnSYJUT1M6pNewKtN+e+r1jJwhLeomya2DrSIqW/DG
         IGTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796852993; x=1797457793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=JOGfCDVACZBq5vdiy836Zi9vJMq44+t95I1IRSnzBN/j7Yh6tSZQ+Q41hzioy9glcs
         f/iYHLLl9B1I5GiA87xKRCv8h0gssQ3VcxABlYh0pgLpaRSi+CDkUWLPgo8USdb3Ky6V
         rK0NKe1MoZDpswq/dFge/G75nf7wt55nHfIPYt7IfdeAqqYvtEwBDjOJSByIUXvCcBEE
         jzzdI2PE7sihZBJwd/aVbMTInP4dw5pqzDb2Abp2HIF3bE2HHnoKjbfQK9cxTVQ6fmcm
         cv2cgOKgP7sXlHC/2J6e2LBO4gRf5tUfg/ub/tnnt51hRGcmLuhcXDK4h9CWzLns5I8Z
         JoTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852993; x=1797457793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=likveBhx1qzD/tGhxzPiKvF9DeJkogXGlS/QHsoEQbayYRIFaKkFVxPHCvzhmyxPBA
         uMWGPoWOhJvzNO9h+uDvAN9O6DwgK3C6ZlgPOY16qMXVmzOeIcXRdgE+6z8OgG9Boy0G
         QvsWjd5Y8L0KZYYmNlOzGXMeEo3hqLYzXDuh+PddcomhcaD1DBlXqtWNcuu1kIl26YnU
         RJliUreQYeYzMteFFpve+4TSHSrKfoFI/jAwHhZVwbn0TWWB4k+tFTdzACG0fRwB9or/
         4ajTZ4tfDDALmVMKS3gk3zkmE96LJOksKUW/6c/PKhD1oeLyjnQ6oeapI3OtBcfUXHjj
         yFfQ==
X-Forwarded-Encrypted: i=1; AL+hErEQs8NJDK8nim8caF6Bd1t5Wqhyhb0CTj+o2/9msWDIECIMle8JzmiWJTS/x2lEYflESCBtFNoCGyXZJrsCik8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdH7hOrRJ/wtm3bL+9ijKVxfzDc3jtJLY5gaZzvj1kwZAOpZeY
	5iIoW0LrykKecROxJ05RhA+rzYoFyefGjp9HprG6mt5Z3Vkb9F4dyZXwgq+o3X4Om+AU3HXvgAv
	NCzojn514v6i36VPrIksVTpQzLYjAREDVQxC26J+95w==
X-Gm-Gg: AZFdTZfJYotztXUVogKmCGykf1TyfGchaPCCSRVqwhyV4mCASwqucV7WZfAuEBPXynp
	vZ3ILJ/aeqQTIZiFPwLlSxxc5zNopBNTMj1C+az8fNk+1YRy4RkKS0xnEQD9DJR5sZVVNrR2OnD
	crYFb61zYyRK+FNvlGPtUaRa2aD7Zcv0fcNUL95f57iPIyFMXssMJ0XzLHaKJC6DtSJA5k1ZZEY
	ApOJ0F52OUF3Wj8U6pPlMzBNCuGvQpdu2J5wXeQcNHjbEDX4/7+8VovaLZa4T2uiqJZic45RRFc
	PZ6MnsCGMCN04g9M9LY4DBCqLIg718n0veek2mtQm8jEtGCV0WBErxUWf14rndhLGmh+aIANTew
	QceYVnTH45oJ5hoNcH3aGFYKTMfimfcUbrxlUW6XhDKVp63lFMXYECwA+ambDLYHD2oxk6zaUX7
	KYAGG+zswB3yDjmvbXBt96TxSc/DCbwmnwyCWtDC8W37abQ83ayExzp0u5E7q3RubSQonUm04in
	WA/rWg1t8iJdwpe4xZX7H/o7biOEBFfrTsA2CRCGPwzJCE=
X-Received: by 2002:a05:6102:2d0e:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7db48eaebd3mr2171589137.7.1796852993278; Wed, 09 Dec 2026
 13:49:53 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
 <20261209030310.1207320-2-rjethwani@purestorage.com> <1796814038.1.18709.0@kernel.org>
In-Reply-To: <1796814038.1.18709.0@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 9 Dec 2026 13:49:42 -0800
X-Gm-Features: Aa3M54pNeLK5f7wsbMebrr5jaZShyFad9VHDehSqyrclwSMr9DObxOKEaRS1hmw
Message-ID: <CAKaoeS1Z0tC8Z7YFC-UrmMdR_taGLLXG-rNAe5ykavFxUmCh4g@mail.gmail.com>
Subject: Re: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from
 encrypting its own output
To: Chris Mason <mason@kernel.org>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, John Fastabend <john.fastabend@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, 
	Alice Mikityanska <alice.kernel@fastmail.im>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:31=E2=80=AFAM Chris Mason <mason@kernel.org> wrote=
:
>
> On Tue, Dec 8, 2026, at 10:01 PM, Rishikesh Jethwani wrote:
> > Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
> > skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
> > fragment decrypted skbs") first: otherwise fragments of offload
> > plaintext can also arrive unmarked.
>
> Hi everyone,
>
> This intersected with some TLS fixes claude was making and it flagged
> the patch.   The bots claim they made a reproducer, but I'm not sure if
> the race they mention below is expected.
>
> [ ... ]
>
> > +     /* Pre-offload data or tls_sw_fallback() output */
> > +     if (!skb_is_decrypted(skb))
> > +             return skb;
>
> It looks like TLS data can also be in an unmarked skb, and this lets it o=
ut in
> the clear.
>
> If one thread enables TLS while another one is still in send(), the data =
from
> that send() goes into a new, unmarked skb.  The next TLS record is then a=
dded
> to the same skb, because tcp_sendmsg_locked() doesn't look at the mark.
>
> The bots tested this with a module that makes veth claim TLS offload.  Wi=
th
> patches 1-3, the TLS data was readable on the wire.  Without them, these
> connections hang instead.
>
> The same race can also trigger the new warning in patch 3.
>
> With the change below on top, the peer gets all the data, and the TLS par=
t is
> encrypted.
>
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..63b91b8403e4f 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msg=
hdr *msg, size_t size)
>
>                 trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
>
> +               /* TLS offload data needs an skb of its own. PSP marks it=
s skbs
> +                * without the flag.
> +                */
>                 if (copy <=3D 0 || !tcp_skb_can_collapse_to(skb) ||
> -                   unlikely(skb_frags_readable(skb) !=3D !binding)) {
> +                   unlikely(skb_frags_readable(skb) !=3D !binding) ||
> +                   unlikely(skb_is_decrypted(skb) !=3D
> +                            !!(flags & MSG_SENDPAGE_DECRYPTED) &&
> +                            !psp_sk_assoc(sk))) {
>                         bool first_skb;
>
>  new_segment:
>
> -chris

Hi Chris,

Thanks, the race is real. The application's own racing send() going
out in the clear is defensible, but TLS record data must not.

tcp_write_collapse_fence() only fences the tail at setsockopt() time,
and tcp_skb_can_collapse_to() checks only eor, so the next record lands
in the racing sender's unmarked skb. A TLS-side fence can't fix it: the
TLS push itself can sleep in wait_for_space partway through, so the
check has to be in the tcp_sendmsg_locked() loop, as in your change.

For v5 I'll put your patch first, with Fixes: e8f69799810c ("net/tls:
Add generic NIC offload infrastructure") and Cc stable, and reword
patch 3's commit message, which assumed the fence was enough. May I
post it under your authorship with your Signed-off-by, or would you
prefer Suggested-by?
