Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796418482;
	b=ARiMIw4xZzFZsJ9PwcvecwH0GlopAZPP1Wc7yrm2SmF2EC8gAqrdRh05LGLKukKorQlI
	 1G/E6HmSZ9Q9d557+OG9TG8f8IisABU7duFYwg85hkNP6Q3QS4T2hcUlKC565MLemGRgk
	 sbUHRWFJvqpVnt/7e+k//IobROTfEr6y7IyfZ038sD6J1hUN7BKQsuvqCEWbBCRz5S9PO
	 FTLFpUxA7loq9Bvuh6pfm9x2gGIplJL7y3MXr3AlJ6WgaSVpdp0INvDZv1SZeuPYjARyR
	 T7wKgHYrxXQoN7wdD7pSCeUfXW0bZuNSj0LhFqpOJYidOIPukXrtsuPaBL2Pya02yQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
	b=vc9z+R+FxJ8aNU80Mt+bs0/vX7nXKW/3fDLzux8URb7ZE00c7zFEI8yOCXkVIUWWrZ++
	 OcE0OlRi04qZfwOyUL+OTPlF5ePiroB9QUkm1ALoovrsiBAHiTp52CoFfPIqrOR/PBzqy
	 Q9NG2Hm+6ZiJHeDKVFX6+wXoMyFgfFYyujDfc7GACu8WKRRF4Pu9CjNmcOMCPjIkDS9mR
	 ptapKfzu77DZzobaBRzMxA9iYkDCUeQ11qv1MzhajWx5F7QGWj3B7OXuTBRZ+dV6ZpA7a
	 ajcYGfJ6J97Dmr9dRx1Dd7RH2EfU8quBT1ru2bSETQAHNf0NQXz1/qrlE95uwggVb+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SG1v8QUM;
	arc=fail smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D28E606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 21:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D28E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SG1v8QUM
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so514a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 13:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796418480; cv=none;
        d=google.com; s=arc-20260327;
        b=c1rYBD8lXR7MX+UzQEoP8XkRQP23J/YKYAIZlkRHre6f3b8pVY3yFaxoLKCn1zh0Qn
         H25C54MrCoD08lsXggvRUf+dDTp4ulutbbfY8Z+BhqC+rJspP6VmeJNi4B4THVmPNEw0
         Nl+XCV9ZDWYSmbXQd83e/lEBB7SNqi/g09haBaKny0Ku1dxI1W7mf8hAZG2nZMPIGkXa
         MOwjIWGuCJm2MCqu6lF17uafBBfTwsvIeuvYH53oJRzul1TJShOvaWRDoSnP9XRkXEZe
         VSDR2R5+bRyfqtjXmddAcztNoj/KG2cb0oz18topye3FAM8NxqrjQqP/RQwrJcG5KreH
         xNfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        fh=boI2vh8HVupSAC6DKOVUTD1H7mGMvI4gsQlImo6V0sw=;
        b=f6di2DzSrLR7Q5NikaqpW59OcHFoYaOTxtoM4+ItR+ymNmhGqN5IAw2NpddAJmYX1r
         tj25i2BOS6afViQgag2WCe5tYa31/VJCDt9/9LDWvQFcAsPXkfkTaNfwpEPgjoTNStt/
         yPK/DQkARxcFGni+SPYDLSyjv3gRO4O2CIf3BLl9/v9iDGMCoKBMLRHFMaHqCdxE+J3+
         o8OwZe2AXaJhfd2qUaYN8DHQf14gzEMVR3pr87U5WBRHTK/QKuVLfnfl7X5qhlAVs0vP
         z6fBdrNNIJkEM8rPE7s96ymdU2P+gkpOfd0j56k1imcmngOYocESxq4paloCgM78ouRC
         /+Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418480; x=1797023280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        b=SG1v8QUMeZrf10dLfrBmU7vHyb7e6bUDtxzmjbkbQrJpwi02WFqcarLLagAF5AK3hS
         /qnKtGNe76zBUw2q3IhXzfqei5hMJgn3S6tlQgO4TyEHADHBuXCZh1+ujItPT7Lu2oXH
         oIEOGYbBLptju7StBJ6K81TfTxs+CB23PCUgLm6MIshL3RVMuVqd0Tr9M8zhE8mnFAXw
         cqYXF0sh4gxW7JtqONp4BTcoI0dgvfV4IBxD4cR6m5fvvd0vGb5wc8hZLCqDuaO1Jipv
         RJK3nV1e9jcWxfnPC7k2rdh+Rfx+aORqbwVDKkHGB9f7aKykjNYX0P8s5ZFk2XF9wmDM
         M0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418480; x=1797023280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        b=g/eHCsXL5c9t5VC6oWy2rZpr8whBXjD7yvK1VPz5CtHPDjGfObWKWcmeeU5uyDGX31
         c+dq7l11hZ6A6PterZXi9UKsBXaDZV8tLfKJWOLUrbnfr4QRD41zapqtRKoF6eHhf0SY
         3d33CJD465XvZOnK9ZIKztglKtuS9D+NHbJFac12baqGdXy62FtjSujUMbBbBvdQSx/a
         X91hDuyGJz+Qx5IrpQsycO3fZUkxSjCRdmy1mQg7cBVaKxNproxPIDT5C1FRfspzPlCp
         aPGE55QQQ8N+jT/jlGiLIdFg2frIX69vMJAY+0OkFjYlLGP3aJwA/EclvzPIk3Yx3QYC
         TmMg==
X-Forwarded-Encrypted: i=1; AL+hErF+zyX8vQ4sI/87wXsXU91Q0yCoygHKm2IvRw4pV4ZwQSgE7py2ienodsFgF4Y5m6UPwEZWRjQqyu7iFoRtoFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgllXpLxve8jrJ4Di7GrkSXwThv8UPBagHOp+eyEhyncsi4wRD
	WQkktfBr8Prg7S12c3O25F3WJ/hL23k5HnRJECaEC6tTRWbXj8A5zAqpfTjOCYDuf2rcNL258RO
	aPFzy7rwUwCDEAcMgAsV82TbXA9zcBklWZ/oI6UYq
X-Gm-Gg: AZFdTZec06/BOs6TLzyneE/yhENoKYDkZMVm9dPA4bAZPYS0hzY47qNmmSvsVih0a2z
	4EIeDVE+UavC7Fr94GJClRE8+v7Nx2lZf3oJUO/R1hHzkSJcZtS8coa+dnbLbLAJ1Z7ksOuiufX
	wfXjX95U1xNNAyWZPEwfP9H7AcOCDAmVbFB/vQ7F8uI+HjS5+axzKY+3E5bBwBW/UL/9hFBkh+k
	AH3GIz6A7DV99DYv8iSxqHt8LIRZGuQz5qKjB4zhzrInrKuPVx8AKU09wJlWcpwWoUqKzKjore0
	r+r4PiEVTdFEf57iCRCT4HuJND54HzOSrFW9QTTYc09P1P4FUnV6TaSI01XAs4rdDl7pqSiNuPk
	7YTPwVYces6RkTZVkWAC1SvzeekxX7WylK5ZPsg==
X-Received: by 2002:a05:6402:4593:b0:6bc:c263:6c30 with SMTP id
 4fb4d7f45d1cf-6bcd85e0e61mr16843a12.30.1796418479984; Fri, 04 Dec 2026
 13:07:59 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
 <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
In-Reply-To: <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:07:46 -0800
X-Gm-Features: Aa3M54pUTCHm7NTHgUaLsY6aueChMZN28pfbv2eDPNO52qPxZpANFh0wU3oAYkA
Message-ID: <CAGWr4cQ1MTyULfZPiT1stqa9kYKERkZfkvCbO_p-PjiQj6Ux8A@mail.gmail.com>
Subject: Re: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:32=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> > fragmentless head sk_buff on napi->skb whenever incoming fragments merg=
e
> > into an existing GRO flow. When an unreadable or page_pool-backed skb i=
s
> > cached and later reused for a normal readable packet (for instance acro=
ss
> > queue reconfiguration or shared NAPI instances), leaving skb->unreadabl=
e
> > and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
> > packets, corrupting readability checks and causing skb_gro_receive() to
> > refuse GRO merges due to mismatched pp_recycle state.
> >
> > Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().
> >
> > This issue was found by code inspection while developing per-socket
> > devmem RX and reproduced and verified with the accompanying net_test
> > KUnit tests.
> >
> > Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling=
")
> > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
> > ---
> >  net/core/gro.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/net/core/gro.c b/net/core/gro.c
> > index fb730017fd3ba..c1d07bca1b4eb 100644
> > --- a/net/core/gro.c
> > +++ b/net/core/gro.c
> > @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi=
, struct sk_buff *skb)
> >
> >         skb->encapsulation =3D 0;
> >         skb->ip_summed =3D CHECKSUM_NONE;
> > +       skb->unreadable =3D 0;
> > +       skb->pp_recycle =3D 0;
> >
>
> LGTM for napi_reuse_skb() =E2=80=94 definitely needed (e.g. gve_rx_dqo ca=
n reuse
> napi_get_frags() on copy-on-demand without marking pp_recycle).
>

Thanks for the reviews Mina!

> Side note while we're in gro.c: AFAICT skb_gro_receive() (and
> gro_list_prepare()) only checks p->pp_recycle !=3D skb->pp_recycle and
> doesn't check skb_frags_readable(p) !=3D skb_frags_readable(skb). If a
> shared NAPI or driver ever puts readable pp_recycle=3D1 and unreadable
> pp_recycle=3D1 segments of the same flow through GRO, they could still ge=
t
> merged into a mixed-readability skb/frag_list (which also matters for
> patch 5). Probably worth a separate check in skb_gro_receive() too.
>

Good catch, this seems indeed possible and a check seems reasonable to
me. I'll follow up with a patch for v2.



> Reviewed-by: Mina Almasry <almasrymina@google.com>
>
> --
> Thanks,
> Mina
