Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754302;
	b=kKCT98pS8JVPPK+PF78Gy7l418F2kk+oNnPVuXhIYf0RozifUu2orJ6Xv/FyTt1dB2cd
	 HEBKAiuk4zLO6zFSj1ojcX1M/eUui4ikhvDya3+yg4EI2FnL7RFLfriUl8gRVTXktwPAZ
	 KvDx5QE1cC5FrUOx1XNrnvxQNxCBoZ37CYYzyvXsHwZyICJkpRfNhwVIjWSPdVVBrbI2L
	 x+MmmepnIoybgEuIruW8psUpZ31Bq7UvF7DBNFW+MrqeqOH6/YyFpeg6XbO/odVbIwTKn
	 cl7EnhczKSlf4Y/PqVZRUjZ0tCYvg+30KwOss7jTYPHSabwkQ70c32qfikazeA7grvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
	b=AN/rY6yazLulnffWOPTlhermIWxZCVBUPF9xvaN3gwnTF7KChNlYIoenDDJUDqIz/1Ed
	 Hm++fgxIhPvwQxFAUNPBjkwn92jqh2dSihkazP5iqkIituhQNw0Vj7cOetuCQiijKShVx
	 FMn2GGbjyMjTWyNLvDFGzpDDBJN64dRW7bEKtEsUemvqDtnVCu7bQQMBsX5hkWKstoBWm
	 fnB6fHh3uAlFXS70EZI1/bJYlBlyQBq7lKZKQVX6vd4TXlk6zKzjhpEVdOqcwKIoQVArA
	 JoAG5z6+ttQiophowk9HwncpG2/RyN+6WYjrOrGI5BY8H98Rci0yZAZvNHaZR07AA6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DsPM514Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45431606A682
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 18:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45431606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DsPM514Q
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so404a12.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 10:24:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754296; cv=none;
        d=google.com; s=arc-20260327;
        b=iVIfmyLeFLsIB0Bc6aFjchCBA5hPkiyX48oTS/ci2MVdvbeQhTSP1S8qd3XWUKBzfc
         lVCCWWO2S3i1/ZuxRy3SXq+2DcmBYHvN3oINlS/f5op5Ny1eQ+yRPHjgQep96BEb/XgB
         80Nt08OW02FWAIWEShxvXkJPywJcR/gOyC01Sr23Drlka/2kHpQDAz+kZsoNkr+WvDvy
         yDQJHXcqLO/zzMa9vxPIkNcX+SYSsHeN/iSvWd7ePYI5kEB7Gt+SkCrn4yHBluvQSbrD
         UbQ+tXpgcZqOyWdnUL1MaQrM67Q6k9Jvzalf05HyZ8wCdRPHtZV4t/znS1lQD1kgFoRF
         Dsog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        fh=S4IoiKMfoTRVtcpw0bO+5N5f3QAKrAjVIyiQtQOhMs4=;
        b=b5O9XyCxmMrRHvEjxmU5Ftj1Oe8MXJJyHjIVu5QoyTkZA4BcSpt7t3epzX0HlAwFV4
         p+GPj3lWmH78JQu01+doZcnUAWJS0tTe2LmTA43Cf4V9UJv6XJxBr9S3l5Q5l6hoS/EC
         luqDwLT0q+AZWTr+z4QH7vl0Xf91ubv5AnFw0q++m0Y6t+9zTLhXSSgFA3LnpETiLGmU
         z5nx3s4T1j5IqaQLa6gxX6g4+i1LVEi94HqkmGVbsRC256y7UrmA20volryVk3M3F0m/
         ue2pqNDb4M7Cj5m/Uog8kE2mG6fh1vJ/nwkrb9N1UrBtaO9W0h6H1HZObvi7nTEisWzu
         h1TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796754296; x=1797359096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        b=DsPM514QdZhR+/ateWit3fY4YDj9IgN9H14jI/vQ5Mk/GD3EyTEIQHcrFtDpRrfLIE
         kZjKqFGKySqsm5hS/QWQW3Z5pbqS7u61XW9Iy0ozP2MHuTtY5PUUKWewQTVBCLHjA4CI
         dLCSY4TkCVbS2Bqjv7FhYKnJwTWC3z4uMBPg4M11AXFRD1qmaEsyM2Qb7q6fHEyNasLl
         XTReI7T8fJz4cTxIlQL8eZQnWqgzTWoTqSQJ47T59+XtctaoO/4BYxfM+SEUikCLdTMU
         BNKzz+lDApHKZRbA8eSEy4+22E4s8iBscSjr0hZXBYNofRz086uyUBSiUJn+kaEirKMo
         SZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754296; x=1797359096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        b=p8DygeRg/EbkO4O5Y6guO/6qdVZqJ/x7GTSRQgcb6g0ReihJAvSQDGQ8D9V0gwwCQr
         MfEW3h/ww5aghYi7gJvCe3KULCczgDpqWHEQLJe3Cqu2K9kXZUUkIQ+MCQhbQxEJQRQv
         QTCXAZ4Z8Qg46wv2PmQ/wCtu1IMGoSaEqSoohU7gpikGZ8z0rwM3wvwO66DDlIcNp3Ws
         qU5EyWhXVxTNZhZD8lmqkoEa/gG5M33v6r6E1BVSYreBdrNjwn6h4ekyXFM8SyKrlMia
         5Tz2hbkRvDSpRDkmtIVGdRgRY+mNP8NPwH+XKiKoHZbmY/LY+3+LZNc17Pj8aVixb9yb
         +zCA==
X-Forwarded-Encrypted: i=1; AL+hErHC2u0VjiB9TXFQxRqu87QNUZyO7AsOGlTXqFzfD7QST5fvBn4pzG6iHUZSvUX28305BKAQJHR+JF+rJKkEeUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRGuN6SqiKy8WX0tCJndhD6YiImAns+n7n3ZBT9AthqBFkOqxx
	qzWxoUi0F/q0VLh2AMcQ/COBIdg/HuDqClKtJSxA/BXCNXl6o/OZb6btVvXRTKzXPg9NgbDTC3L
	8PS7EZZsLa2WZHIq5sPCvVGgZNZIKjfX1/fY/IENN
X-Gm-Gg: AZFdTZdm780pEBKKS5XOw5g7e+E7RDhCZGWFQj1AGWXJBa/08JKNB0IC0lr7dvByRCw
	/lUbSoZsGAUJURFdYE6Zk95V9lPgsVhxjFW/xYRiVtgZIfm6HsFG6V4tC7Q629ZoT6vjsnh73Wb
	plzFnp81PT3VBIMj+0NjqKtrrV0yFkjHJXQwRv+2RaoZuq7leRKt1BNZNDECIy+//+hS6lcAlde
	JJpomHQv2aY5i97ekUTOIKRI6PurwQD3X5R+90dt6WrKVZHYupCvdTUgISq2FrfrmTezkx78Z5g
	V88GWPilfx3WpW08cGU/oHeqLCBbf6deyNOg0T53p8vL1VNfttXFT7ck9BmVq/cg8C10YsKY1ND
	iTct424hJmanSK8EWmOETC+rOALk3TfcVZzaEV+5yo7ONSwi4e/hOJG6gfg2gkeEv7eiIrAEndX
	6RrygVs5HojwPq99DqkxUJvyXtYrmcd0jaoiouUw==
X-Received: by 2002:a05:6402:4f:b0:6bc:c262:57d7 with SMTP id
 4fb4d7f45d1cf-6bd6e13a8ebmr57469a12.29.1796754295212; Tue, 08 Dec 2026
 10:24:55 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-6-almasrymina@google.com> <179651566429.3148.3695287259978976134@kernel.org>
In-Reply-To: <179651566429.3148.3695287259978976134@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Tue, 8 Dec 2026 10:24:43 -0800
X-Gm-Features: Aa3M54pQX50uC3lTlu3rjGn1NAfsr8uFQ77NMx1sRrD-yDOkhEhJTdyWXTGCmS4
Message-ID: <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com, 
	bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net, 
	dw@davidwei.uk, asml.silence@gmail.com, axboe@kernel.dk, bestswngs@gmail.com, 
	io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:07=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
> > diff --git a/include/net/page_pool/memory_provider.h b/include/net/page=
_pool/memory_provider.h
> > index bceb5f7740e2f..82eac3feefc94 100644
> > --- a/include/net/page_pool/memory_provider.h
> > +++ b/include/net/page_pool/memory_provider.h
> > @@ -26,7 +26,12 @@ struct memory_provider_ops {
> >       void (*destroy)(struct page_pool *pool);
> >       int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
> >                      struct netdev_rx_queue *rxq);
> > -     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
> > +     /* Called under netdev_lock(rxq->dev) on device unregister or que=
ue
> > +      * unlease. If @busy is true, closing @rxq failed and hardware ma=
y
> > +      * still be using the page pool.
> > +      */
> > +     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq,
> > +                       bool busy);
> >  };
> >
> >  bool net_mp_niov_set_dma_addr(struct net_iov *niov, dma_addr_t addr);
> > diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> > index 20597bfa146d6..ed44835a783b5 100644
> > --- a/io_uring/zcrx.c
> > +++ b/io_uring/zcrx.c
> > @@ -1457,7 +1457,8 @@ static int io_pp_nl_fill(void *mp_priv, struct sk=
_buff *rsp,
> >       return 0;
> >  }
> >
> > -static void io_pp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq=
)
> > +static void io_pp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq=
,
> > +                         bool busy)
> >  {
> >       struct io_zcrx_ifq *ifq =3D mp_priv;
> >
>
> [Severity: High]
> The new comment above says that when busy is true, hardware may still be
> using the page pool. io_pp_uninstall() never reads busy, though, and
> still unmaps every time:
>

This is pre-existing in io_uring/zcrx, not introduced or changed by this
series.

Before this series, netif_rxq_cleanup_unlease() already ignored the
return value of __netif_mp_close_rxq() and unconditionally called
__netif_mp_uninstall_rxq() -> io_pp_uninstall(), which always calls
io_zcrx_unmap_areas() and io_zcrx_drop_netdev().

Fixing this properly for both io_pp_uninstall() and io_close_queue()
needs deferred-unmap / unregister tracking on the io_uring/zcrx side, so
it should be handled in a separate net patch rather than bundled into
this net-next devmem lease series.

--=20
Thanks,
Mina
